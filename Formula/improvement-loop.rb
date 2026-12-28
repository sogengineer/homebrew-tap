class ImprovementLoop < Formula
  desc "Unattended improvement loop for your repository, run by coding agents"
  homepage "https://github.com/sogengineer/improvement-loop-skills"
  license "MIT"

  bottle do
    root_url "https://github.com/sogengineer/improvement-loop-skills/releases/download/v1.28.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "6da7865193c420078cc6e21f432f21701f31fabaf5f9eb2fbe24cb453175c633"
    sha256 cellar: :any_skip_relocation, ventura:       "c9a89d45745d46f8372ee427047156f16d2f7fd228e08a47356c9f7b8fbc204f"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "1bed6db86e109698d71702a40784d55da2d34a7106ecb1b3ff53381897fef89b"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "740e6e8641e915aaa47b4e35e557eb34d7e9e895dc6f2c95e06422be1f3a7fb9"
  end

  depends_on "gh"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/sogengineer/improvement-loop-skills/releases/download/v1.28.0/improvement-loop-1.28.0.arm64_ventura.bottle.tar.gz"
      sha256 "6da7865193c420078cc6e21f432f21701f31fabaf5f9eb2fbe24cb453175c633"
    end
    on_intel do
      url "https://github.com/sogengineer/improvement-loop-skills/releases/download/v1.28.0/improvement-loop-1.28.0.ventura.bottle.tar.gz"
      sha256 "c9a89d45745d46f8372ee427047156f16d2f7fd228e08a47356c9f7b8fbc204f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sogengineer/improvement-loop-skills/releases/download/v1.28.0/improvement-loop-1.28.0.arm64_linux.bottle.tar.gz"
      sha256 "1bed6db86e109698d71702a40784d55da2d34a7106ecb1b3ff53381897fef89b"
    end
    on_intel do
      url "https://github.com/sogengineer/improvement-loop-skills/releases/download/v1.28.0/improvement-loop-1.28.0.x86_64_linux.bottle.tar.gz"
      sha256 "740e6e8641e915aaa47b4e35e557eb34d7e9e895dc6f2c95e06422be1f3a7fb9"
    end
  end

  def install
    prefix.install Dir["#{version}/*"]
  end

  def caveats
    <<~EOS
      仕上げに、次の1行を流します（入れた後と、上げた後に毎回）。
        loopctl-setup
      Claude Code にスキルを登録し、フックの実行ファイルと、Mac なら Loop Board のアプリを置きます。
    EOS
  end

  test do
    assert_match "loopctl", shell_output("#{bin}/loopctl 2>&1", 2)
  end
end

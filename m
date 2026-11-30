From: "udf" <tabhooked@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-command-time: 2020-11-15 -> 2026-02-23
Date: Mon, 30 Nov 2026 21:16:01 +0000
Message-ID: <595799.patch.a380ebcbeda7@nixpkgs.nixlore.dev>
In-Reply-To: <595799@nixpkgs.nixlore.dev>
References: <595799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595799/commits/a380ebcbeda752d7f1a38e3399f27404efb73658
X-GitHub-Login: udf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-command-time/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-command-time/package.nix b/pkgs/by-name/zs/zsh-command-time/package.nix
index bfb95f2cf0cb..700d5f5321d6 100644
--- a/pkgs/by-name/zs/zsh-command-time/package.nix
+++ b/pkgs/by-name/zs/zsh-command-time/package.nix
@@ -9,18 +9,17 @@
 #     source ${pkgs.zsh-command-time}/share/zsh/plugins/command-time/command-time.plugin.zsh
 #     ZSH_COMMAND_TIME_COLOR="yellow"
 #     ZSH_COMMAND_TIME_MIN_SECONDS=3
-#     ZSH_COMMAND_TIME_ECHO=1
 #   '';
 
 stdenv.mkDerivation {
-  version = "2020-11-15";
+  version = "2026-02-23";
   pname = "zsh-command-time";
 
   src = fetchFromGitHub {
     owner = "popstas";
     repo = "zsh-command-time";
-    rev = "803d26eef526bff1494d1a584e46a6e08d25d918";
-    hash = "sha256-ndHVFcz+XmUW0zwFq7pBXygdRKyPLjDZNmTelhd5bv8=";
+    rev = "f163ac1d41f8645d1d055393e52692e2ee185e5f";
+    hash = "sha256-6Dy5uCzLgBJZIepFvylPhsaK4URinAwbJW7XmSBGj7M=";
   };
 
   strictDeps = true;

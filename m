From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/77] graalvmPackages.*: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:58:56 +0000
Message-ID: <541166.patch.0d745b7d7096@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/0d745b7d709671a1eddd2874af881b2aedac1c62
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/graalvm/community-edition/update.sh | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/compilers/graalvm/community-edition/update.sh b/pkgs/development/compilers/graalvm/community-edition/update.sh
index 30f1782e53b9..88c233e6d20f 100755
--- a/pkgs/development/compilers/graalvm/community-edition/update.sh
+++ b/pkgs/development/compilers/graalvm/community-edition/update.sh
@@ -82,14 +82,12 @@ if [[ "$product" == "graalvm-ce" ]]; then
     [aarch64-linux]="linux-aarch64"
     [x86_64-linux]="linux-x64"
     [aarch64-darwin]="macos-aarch64"
-    [x86_64-darwin]="macos-x64"
   )
 else
   declare -r -A platforms=(
     [aarch64-linux]="linux-aarch64"
     [x86_64-linux]="linux-amd64"
     [aarch64-darwin]="macos-aarch64"
-    [x86_64-darwin]="macos-amd64"
   )
 fi
 

From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 74/77] swiftlint: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:57 +0000
Message-ID: <541166.patch.5fbfef30940d@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/5fbfef30940d78c12602b9605f1a0a73e8c6a7c5
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swiftlint/update.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sw/swiftlint/update.sh b/pkgs/by-name/sw/swiftlint/update.sh
index 0839de6e5565..6cfec190556e 100755
--- a/pkgs/by-name/sw/swiftlint/update.sh
+++ b/pkgs/by-name/sw/swiftlint/update.sh
@@ -19,7 +19,6 @@ echo "Updating swiftlint from $old_version to $version"
 declare -A platforms=(
     [x86_64-linux]="swiftlint_linux_amd64.zip"
     [aarch64-linux]="swiftlint_linux_arm64.zip"
-    [x86_64-darwin]="portable_swiftlint.zip"
     [aarch64-darwin]="portable_swiftlint.zip"
 )
 

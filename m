From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/77] python3Packages.frida-python: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:46 +0000
Message-ID: <541166.patch.064627d7e7c8@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/064627d7e7c8a7619b16ba854274397e1199d770
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/frida-python/update.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/frida-python/update.sh b/pkgs/development/python-modules/frida-python/update.sh
index 2dde81527470..88132590f18c 100755
--- a/pkgs/development/python-modules/frida-python/update.sh
+++ b/pkgs/development/python-modules/frida-python/update.sh
@@ -11,7 +11,6 @@ sed -i "s/version = \".*\"/version = \"$latest\"/" "$dir/default.nix"
 for system_platform in \
   "x86_64-linux|manylinux1_x86_64" \
   "aarch64-linux|manylinux2014_aarch64" \
-  "x86_64-darwin|macosx_10_13_x86_64" \
   "aarch64-darwin|macosx_11_0_arm64"
 do
   system="${system_platform%%|*}"

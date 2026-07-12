From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/77] python3Packages.semgrep: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:58:59 +0000
Message-ID: <541166.patch.1979feac56fc@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/1979feac56fc1ea173c8e3863e311e440d645965
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/semgrep/update.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/semgrep/update.sh b/pkgs/development/python-modules/semgrep/update.sh
index c5eecc39491f..58d492de5dce 100755
--- a/pkgs/development/python-modules/semgrep/update.sh
+++ b/pkgs/development/python-modules/semgrep/update.sh
@@ -105,7 +105,6 @@ update_core_platform() {
 # update_core_platform <nix-system> <pypi-arch> <pypi-distro>
 update_core_platform "x86_64-linux" "x86_64" "manylinux"
 update_core_platform "aarch64-linux" "aarch64" "manylinux"
-update_core_platform "x86_64-darwin" "x86_64" "macosx"
 update_core_platform "aarch64-darwin" "arm64" "macosx"
 
 OLD_PWD=$PWD

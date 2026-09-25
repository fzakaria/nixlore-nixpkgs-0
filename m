From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] pmount: fix homepage
Date: Fri, 25 Sep 2026 22:34:02 +0000
Message-ID: <566993.patch.62fc2ca29ff2@nixpkgs.nixlore.dev>
In-Reply-To: <566993@nixpkgs.nixlore.dev>
References: <566993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566993/commits/62fc2ca29ff28d875230621191c85b66a55c4c5b
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pm/pmount/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pm/pmount/package.nix b/pkgs/by-name/pm/pmount/package.nix
index ce6fec43aa6b..b6c98e782caa 100644
--- a/pkgs/by-name/pm/pmount/package.nix
+++ b/pkgs/by-name/pm/pmount/package.nix
@@ -95,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = false; # fails 1 out of 1 tests with "Error: could not open fstab-type file: No such file or directory"
 
   meta = {
-    homepage = "https://bazaar.launchpad.net/~fourmond/pmount/main/files";
+    homepage = "https://salsa.debian.org/debian/pmount";
     description = "Mount removable devices as normal user";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;

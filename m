From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bwbasic: 3.30 -> 3.40
Date: Sat, 25 Oct 2025 12:33:23 +0000
Message-ID: <455526.patch.b69b206007a4@nixpkgs.nixlore.dev>
In-Reply-To: <455526@nixpkgs.nixlore.dev>
References: <455526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455526/commits/b69b206007a42d9c56c7aacc85ed6df8b8efa930
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bw/bwbasic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bw/bwbasic/package.nix b/pkgs/by-name/bw/bwbasic/package.nix
index 6f5d2d25d739..cd905e96d633 100644
--- a/pkgs/by-name/bw/bwbasic/package.nix
+++ b/pkgs/by-name/bw/bwbasic/package.nix
@@ -8,11 +8,11 @@
 
 gccStdenv.mkDerivation (finalAttrs: {
   pname = "bwbasic";
-  version = "3.30";
+  version = "3.40";
 
   src = fetchurl {
     url = "mirror://sourceforge/project/bwbasic/bwbasic/version%20${finalAttrs.version}/bwbasic-${finalAttrs.version}.zip";
-    hash = "sha256-Cab8/DvYjw6K8c46ZTJImISa0vJt5UeFDB+ZTSVfkGQ=";
+    hash = "sha256-tWiUIqCdBarhFDSX0iV55VxOEh7iuAbnOLSDuMAAog8=";
   };
 
   nativeBuildInputs = [

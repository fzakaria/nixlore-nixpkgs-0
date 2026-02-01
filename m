From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] bwbasic: 3.30 -> 3.40
Date: Sun, 01 Feb 2026 07:41:37 +0000
Message-ID: <485860.patch.494f9928d0b3@nixpkgs.nixlore.dev>
In-Reply-To: <485860@nixpkgs.nixlore.dev>
References: <485860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485860/commits/494f9928d0b33d6dad8e826594e50a6c86b9371c
X-GitHub-Login: MiniHarinn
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

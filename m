From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.snakemake-logger-plugin-rich: 0.5.0 -> 0.5.1
Date: Wed, 04 Nov 2026 11:41:17 +0000
Message-ID: <583159.patch.1d4a7daf59a0@nixpkgs.nixlore.dev>
In-Reply-To: <583159@nixpkgs.nixlore.dev>
References: <583159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583159/commits/1d4a7daf59a0d21362c9aad1334a5093c35a088d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/snakemake-logger-plugin-rich/default.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/snakemake-logger-plugin-rich/default.nix b/pkgs/development/python-modules/snakemake-logger-plugin-rich/default.nix
index 309cd192666a..d0d56fb7e01f 100644
--- a/pkgs/development/python-modules/snakemake-logger-plugin-rich/default.nix
+++ b/pkgs/development/python-modules/snakemake-logger-plugin-rich/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "snakemake-logger-plugin-rich";
-  version = "0.5.0";
+  version = "0.5.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
     owner = "cademirch";
     repo = "snakemake-logger-plugin-rich";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SoxmCp12S8PE3/qbEpa1VGccPS/VRmaqfSEOB1D+nyk=";
+    hash = "sha256-zOjidIhGpK9RG9gkxQnR316n8VFyXAm5Luh6QdAlkpg=";
   };
 
   build-system = [

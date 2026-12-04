From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vhs: 0.12.1 -> 2.0.0
Date: Fri, 04 Dec 2026 10:14:17 +0000
Message-ID: <597449.patch.c37dd74f5f55@nixpkgs.nixlore.dev>
In-Reply-To: <597449@nixpkgs.nixlore.dev>
References: <597449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597449/commits/c37dd74f5f5562cdb9cc5588281959bc0620727a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vh/vhs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vh/vhs/package.nix b/pkgs/by-name/vh/vhs/package.nix
index db51dc202384..46936cb292da 100644
--- a/pkgs/by-name/vh/vhs/package.nix
+++ b/pkgs/by-name/vh/vhs/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "vhs";
-  version = "0.12.1";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "charmbracelet";
     repo = "vhs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9O9f/3B42BhhJ5LWNyHrQtaOKwVnAZR309Dvbpx3d4g=";
+    hash = "sha256-FWep70PjlYVqNIOEU2wrw6/Qgmi0xOCAs2rbY1gaY5Q=";
   };
 
-  vendorHash = "sha256-ZGlXyM4oRZSCY/Ulc55NcFylHnQKqA/TXjpcWGdmhwo=";
+  vendorHash = "sha256-Sq5R+z4DyMiyIzb6+7IEq2F5DIvmVSJj2NpqIgQeHhE=";
 
   nativeBuildInputs = [
     installShellFiles

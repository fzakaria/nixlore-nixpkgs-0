From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grav_2: 2.2.3 -> 2.2.5
Date: Thu, 08 Oct 2026 19:19:05 +0000
Message-ID: <571831.patch.00e26c0cffb3@nixpkgs.nixlore.dev>
In-Reply-To: <571831@nixpkgs.nixlore.dev>
References: <571831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571831/commits/00e26c0cffb315f9a42de6b7e676dcc1019ddfa6
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grav_2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grav_2/package.nix b/pkgs/by-name/gr/grav_2/package.nix
index e75b2f203be3..7eecc0276630 100644
--- a/pkgs/by-name/gr/grav_2/package.nix
+++ b/pkgs/by-name/gr/grav_2/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "grav";
-  version = "2.2.3";
+  version = "2.2.5";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -18,7 +18,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     in
     fetchzip {
       url = "https://github.com/getgrav/grav/releases/download/${v}/grav-admin-v${v}.zip";
-      hash = "sha256-0tLr6H9asZtRvMD61x/A2Gp8konQFx72Qdk7FxNtXYw=";
+      hash = "sha256-s08nboy7aKx/KFc1YpbuKphTWykpNFuhwdDrz4Tt1I8=";
     };
 
   patches = [

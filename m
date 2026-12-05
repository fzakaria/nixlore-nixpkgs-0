From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mo-viewer: 1.8.0 -> 1.8.2
Date: Sat, 05 Dec 2026 07:30:05 +0000
Message-ID: <597831.patch.b823d533dc79@nixpkgs.nixlore.dev>
In-Reply-To: <597831@nixpkgs.nixlore.dev>
References: <597831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597831/commits/b823d533dc7902a91382b47906e4361ae660de17
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mo-viewer/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mo/mo-viewer/package.nix b/pkgs/by-name/mo/mo-viewer/package.nix
index 940fc7924741..5d56d6d4b61a 100644
--- a/pkgs/by-name/mo/mo-viewer/package.nix
+++ b/pkgs/by-name/mo/mo-viewer/package.nix
@@ -16,13 +16,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "mo-viewer";
-  version = "1.8.0";
+  version = "1.8.2";
 
   src = fetchFromGitHub {
     owner = "k1LoW";
     repo = "mo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ITHJJT3xbA2HXwU2YVetyKlmNmlhwdFTiY0azH6Mgtk=";
+    hash = "sha256-PI53zs/E3grJhfXfUjhdwQgAbwk0klbexYFzwB6q7ZA=";
   };
 
   frontend = stdenvNoCC.mkDerivation (finalFrontendAttrs: {
@@ -52,7 +52,7 @@ buildGoModule (finalAttrs: {
       sourceRoot = "${finalFrontendAttrs.src.name}/internal/frontend";
       pnpm = pnpm_10;
       fetcherVersion = 4;
-      hash = "sha256-PpDGiEZXh5vjaiIZku4fInnu9xrdMyY4RYCkw0Eapa4=";
+      hash = "sha256-RXQZJAl0fFvX77XINvcsnTnSy4br84zN8La+lEN1M+o=";
     };
 
     nativeBuildInputs = [
@@ -74,7 +74,7 @@ buildGoModule (finalAttrs: {
     '';
   });
 
-  vendorHash = "sha256-k5yOrB+3kVwC2DEJ63I+EycaT6BZPmkkRLixaDntETU=";
+  vendorHash = "sha256-nWqJpCJ309kHb4VZD2sXgVxdmmattTClkMR4mpx6G5A=";
 
   preBuild = ''
     cp -r ${finalAttrs.frontend} internal/static/dist

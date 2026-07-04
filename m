From: "Daniel Thwaites" <danth@danth.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: largely remove danth from maintainers
Date: Sat, 04 Jul 2026 17:54:26 +0000
Message-ID: <538448.patch.3bc78b00e83b@nixpkgs.nixlore.dev>
In-Reply-To: <538448@nixpkgs.nixlore.dev>
References: <538448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538448/commits/3bc78b00e83b6d90be3543647b1a7b682f8d298c
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not used most of these in a while, so have no interest in
maintaining them any more.
---
 nixos/modules/programs/firefox.nix                | 1 -
 nixos/modules/services/web-apps/ocis.nix          | 1 -
 pkgs/by-name/as/ascii-image-converter/package.nix | 2 +-
 pkgs/by-name/he/helix-unwrapped/package.nix       | 1 -
 pkgs/by-name/oc/ocis_5-bin/package.nix            | 1 -
 pkgs/by-name/st/starship/package.nix              | 1 -
 6 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
index 180e61231b07..243231e51470 100644
--- a/nixos/modules/programs/firefox.nix
+++ b/nixos/modules/programs/firefox.nix
@@ -327,7 +327,6 @@ in
   };
 
   meta.maintainers = with lib.maintainers; [
-    danth
     linsui
   ];
 }
diff --git a/nixos/modules/services/web-apps/ocis.nix b/nixos/modules/services/web-apps/ocis.nix
index 98cc7d43d200..004010abc157 100644
--- a/nixos/modules/services/web-apps/ocis.nix
+++ b/nixos/modules/services/web-apps/ocis.nix
@@ -202,7 +202,6 @@ in
 
   meta.maintainers = with lib.maintainers; [
     bhankas
-    danth
     ramblurr
   ];
 }
diff --git a/pkgs/by-name/as/ascii-image-converter/package.nix b/pkgs/by-name/as/ascii-image-converter/package.nix
index b968f64cfb46..9af4b4cecf33 100644
--- a/pkgs/by-name/as/ascii-image-converter/package.nix
+++ b/pkgs/by-name/as/ascii-image-converter/package.nix
@@ -21,7 +21,7 @@ buildGoModule (finalAttrs: {
     description = "Convert images into ASCII art on the console";
     homepage = "https://github.com/TheZoraiz/ascii-image-converter#readme";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ danth ];
+    maintainers = [ ];
     mainProgram = "ascii-image-converter";
   };
 })
diff --git a/pkgs/by-name/he/helix-unwrapped/package.nix b/pkgs/by-name/he/helix-unwrapped/package.nix
index 5b520dc6bbfd..fff6eed11b78 100644
--- a/pkgs/by-name/he/helix-unwrapped/package.nix
+++ b/pkgs/by-name/he/helix-unwrapped/package.nix
@@ -83,7 +83,6 @@ rustPlatform.buildRustPackage (
       mainProgram = "hx";
       maintainers = with lib.maintainers; [
         aciceri
-        danth
         yusdacra
       ];
     };
diff --git a/pkgs/by-name/oc/ocis_5-bin/package.nix b/pkgs/by-name/oc/ocis_5-bin/package.nix
index 5d94b5be63ff..47ff4aace7e7 100644
--- a/pkgs/by-name/oc/ocis_5-bin/package.nix
+++ b/pkgs/by-name/oc/ocis_5-bin/package.nix
@@ -67,7 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       ramblurr
       bhankas
-      danth
       ramblurr
     ];
 
diff --git a/pkgs/by-name/st/starship/package.nix b/pkgs/by-name/st/starship/package.nix
index 6185cb2f5979..877f887a9569 100644
--- a/pkgs/by-name/st/starship/package.nix
+++ b/pkgs/by-name/st/starship/package.nix
@@ -65,7 +65,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/starship/starship/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [
-      danth
       Frostman
       da157
       sigmasquadron

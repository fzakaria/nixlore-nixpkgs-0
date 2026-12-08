From: "bvcxza" <175357591+bvcxza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monero-cli & monero-gui: 0.18.5.4 -> 0.18.5.5
Date: Tue, 08 Dec 2026 17:36:15 +0000
Message-ID: <599500.patch.665d8872378e@nixpkgs.nixlore.dev>
In-Reply-To: <599500@nixpkgs.nixlore.dev>
References: <599500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599500/commits/665d8872378ea267c121ce9798296a7a9d930662
X-GitHub-Login: bvcxza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/monero-project/monero/releases/tag/v0.18.5.5
https://github.com/monero-project/monero-gui/releases/tag/v0.18.5.5
https://github.com/monero-project/monero/compare/v0.18.5.4...v0.18.5.5
---
 pkgs/by-name/mo/monero-cli/package.nix | 8 ++++----
 pkgs/by-name/mo/monero-gui/package.nix | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mo/monero-cli/package.nix b/pkgs/by-name/mo/monero-cli/package.nix
index e83582c769d9..af062f85208f 100644
--- a/pkgs/by-name/mo/monero-cli/package.nix
+++ b/pkgs/by-name/mo/monero-cli/package.nix
@@ -26,8 +26,8 @@ let
   supercop = fetchFromGitHub {
     owner = "monero-project";
     repo = "supercop";
-    rev = "633500ad8c8759995049ccd022107d1fa8a1bbc9";
-    hash = "sha256-26UmESotSWnQ21VbAYEappLpkEMyl0jiuCaezRYd/sE=";
+    rev = "7934c2ee48ec167e2bd8b2b049f8e1c99d757b7e";
+    hash = "sha256-+zpze6CwTTVZ2TfTsnrnzU9P+PJ4xPbKB17/oeXaRwU=";
   };
   trezor-common = fetchFromGitHub {
     owner = "trezor";
@@ -38,13 +38,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "monero-cli";
-  version = "0.18.5.4"; # update monero-gui as well
+  version = "0.18.5.5"; # update monero-gui as well
 
   src = fetchFromGitHub {
     owner = "monero-project";
     repo = "monero";
     rev = "v${version}";
-    hash = "sha256-tJs55DvYwrp0e4T84eilBccntRPcns1aLYK3wLIrX7A=";
+    hash = "sha256-PI8uDXA7qELZJSfF/AyPlPBwkcuJa/f6kXLquk5Inho=";
   };
 
   patches = [
diff --git a/pkgs/by-name/mo/monero-gui/package.nix b/pkgs/by-name/mo/monero-gui/package.nix
index 50aaab9c5430..a0da569c426a 100644
--- a/pkgs/by-name/mo/monero-gui/package.nix
+++ b/pkgs/by-name/mo/monero-gui/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "monero-gui";
-  version = "0.18.5.4"; # update monero-cli as well
+  version = "0.18.5.5"; # update monero-cli as well
 
   src = fetchFromGitHub {
     owner = "monero-project";
     repo = "monero-gui";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-z/R7zUVxXr9VXRtRKPh0DX40NbSDcYP1B7yasFGFKvM=";
+    hash = "sha256-/ZfmfolAcwSijsFDXFXKyfZwlm94mLOWN5cRvQ9qWzw=";
   };
 
   nativeBuildInputs = [

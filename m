From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluejay: update upstream to Codeberg
Date: Wed, 28 Oct 2026 16:19:47 +0000
Message-ID: <580116.patch.baa5167245c0@nixpkgs.nixlore.dev>
In-Reply-To: <580116@nixpkgs.nixlore.dev>
References: <580116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580116/commits/baa5167245c071ddb5cd626da3267de7e8f15f9b
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluejay/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bl/bluejay/package.nix b/pkgs/by-name/bl/bluejay/package.nix
index c00bf78935e9..5502dda74ba3 100644
--- a/pkgs/by-name/bl/bluejay/package.nix
+++ b/pkgs/by-name/bl/bluejay/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   cmake,
   ninja,
   kdePackages,
@@ -12,7 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "bluejay";
   version = "1.0.3";
 
-  src = fetchFromGitHub {
+  src = fetchFromCodeberg {
     owner = "EbonJaeger";
     repo = "bluejay";
     tag = "v${finalAttrs.version}";
@@ -44,8 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     mainProgram = "bluejay";
     description = "Bluetooth manager written in Qt";
-    homepage = "https://github.com/EbonJaeger/bluejay";
-    changelog = "https://github.com/EbonJaeger/bluejay/releases/tag/v${finalAttrs.version}";
+    homepage = "https://codeberg.org/EbonJaeger/bluejay";
+    changelog = "https://codeberg.org/EbonJaeger/bluejay/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mpl20;
     platforms = lib.platforms.linux;
     maintainers = [ ];

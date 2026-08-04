From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] budgie-control-center: 2.1.1 -> 2.1.2
Date: Tue, 04 Aug 2026 18:49:58 +0000
Message-ID: <549248.patch.105c156043a6@nixpkgs.nixlore.dev>
In-Reply-To: <549248@nixpkgs.nixlore.dev>
References: <549248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549248/commits/105c156043a658a284a8e067be4d51bc1b598beb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/BuddiesOfBudgie/budgie-control-center/compare/v2.1.1...v2.1.2
---
 pkgs/by-name/bu/budgie-control-center/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bu/budgie-control-center/package.nix b/pkgs/by-name/bu/budgie-control-center/package.nix
index fb265d926d59..d884edddb99c 100644
--- a/pkgs/by-name/bu/budgie-control-center/package.nix
+++ b/pkgs/by-name/bu/budgie-control-center/package.nix
@@ -35,7 +35,6 @@
   libpwquality,
   librsvg,
   libsecret,
-  libwacom,
   libxml2,
   libxslt,
   meson,
@@ -69,14 +68,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "budgie-control-center";
-  version = "2.1.1";
+  version = "2.1.2";
 
   src = fetchFromGitHub {
     owner = "BuddiesOfBudgie";
     repo = "budgie-control-center";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-UiKMYLQ44U4w9MdSTp/AJg3scOoSCeG6gXUBCrM9pc8=";
+    hash = "sha256-y/3qXIn8HI4S7K02ovZGT4ec/KJ93k/U82g4Rw3ZJQA=";
   };
 
   patches = [
@@ -127,7 +126,6 @@ stdenv.mkDerivation (finalAttrs: {
     libpulseaudio
     libpwquality
     libsecret
-    libwacom
     libxml2
     modemmanager
     networkmanager

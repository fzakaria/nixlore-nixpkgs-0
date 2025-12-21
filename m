From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] angryoxide: 0.8.32 -> 0.9.2
Date: Sun, 21 Dec 2025 00:31:20 +0000
Message-ID: <472841.patch.d0f8d042a965@nixpkgs.nixlore.dev>
In-Reply-To: <472841@nixpkgs.nixlore.dev>
References: <472841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472841/commits/d0f8d042a965e98eaa1a2e61f50ad1dd3a40066b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/angryoxide/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/angryoxide/package.nix b/pkgs/by-name/an/angryoxide/package.nix
index e896edfbe506..f15951147eb9 100644
--- a/pkgs/by-name/an/angryoxide/package.nix
+++ b/pkgs/by-name/an/angryoxide/package.nix
@@ -19,13 +19,13 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "angryoxide";
-  version = "0.8.32";
+  version = "0.9.2";
 
   src = fetchFromGitHub {
     owner = "Ragnt";
     repo = "AngryOxide";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Sla5lvyqZho9JE4QVS9r0fx5+DVlU90c8OSfO4/f0B4=";
+    hash = "sha256-OMNpAp+SmwFlNFlsL3DVgUYja+4o26B7AbR8JMz/4JA=";
   };
 
   postPatch = ''
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ln -s ${libwifi} libs/libwifi
   '';
 
-  cargoHash = "sha256-mry4l0a7DZOWkrChU40OVRCBjKwI39cyZtvEBA5tro0=";
+  cargoHash = "sha256-dktJEcX4IbhwDyfptA6PZaAcvF6RRC+jWTspnHaof4s=";
 
   nativeBuildInputs = [
     pkg-config

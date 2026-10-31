From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signify: 32 -> 33
Date: Sat, 31 Oct 2026 14:24:29 +0000
Message-ID: <581421.patch.eda85dfe2e77@nixpkgs.nixlore.dev>
In-Reply-To: <581421@nixpkgs.nixlore.dev>
References: <581421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581421/commits/eda85dfe2e7703ef85a75ce0f09a1a2858a84626
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://codeberg.org/aperezdc/signify/releases/tag/v33
Diff: https://codeberg.org/aperezdc/signify/compare/v32...v33
---
 pkgs/by-name/si/signify/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/signify/package.nix b/pkgs/by-name/si/signify/package.nix
index 1b1d37b22eb7..4f9e13f160a4 100644
--- a/pkgs/by-name/si/signify/package.nix
+++ b/pkgs/by-name/si/signify/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "signify";
-  version = "32";
+  version = "33";
 
   src = fetchFromCodeberg {
     owner = "aperezdc";
     repo = "signify";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-y2A+Szt451CmaWOc2Y2vBSwSgziJsSnTjNClbdyxG2U=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cBeCnhLwhRnIVa/naNl5AysSg5RncnOtQpmTHNicHAo=";
   };
 
   doCheck = true;
@@ -36,6 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
       for fast signing and verification of messages using small public keys.
     '';
     homepage = "https://codeberg.org/aperezdc/signify";
+    changelog = "https://codeberg.org/aperezdc/signify/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.isc;
     maintainers = [ lib.maintainers.rlupton20 ];
     platforms = lib.platforms.linux;

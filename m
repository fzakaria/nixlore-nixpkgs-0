From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] readeck: 0.23.5 -> 0.23.6
Date: Tue, 24 Nov 2026 03:21:38 +0000
Message-ID: <592404.patch.238f2b3ad830@nixpkgs.nixlore.dev>
In-Reply-To: <592404@nixpkgs.nixlore.dev>
References: <592404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592404/commits/238f2b3ad830fa1cfb98fc6e8d0c121f4d1b9678
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://codeberg.org/readeck/readeck/releases/tag/0.23.6
---
 pkgs/by-name/re/readeck/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/readeck/package.nix b/pkgs/by-name/re/readeck/package.nix
index a7b5108ae3f4..ed37121b1f0d 100644
--- a/pkgs/by-name/re/readeck/package.nix
+++ b/pkgs/by-name/re/readeck/package.nix
@@ -13,13 +13,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "readeck";
-  version = "0.23.5";
+  version = "0.23.6";
 
   src = fetchFromCodeberg {
     owner = "readeck";
     repo = "readeck";
     tag = finalAttrs.version;
-    hash = "sha256-PnoFdkZbVW9inpD9ZIqmPWzcW4kMWWkAUTn1/yXF/JQ=";
+    hash = "sha256-M+Jv2W8QWsNg0tVzRG8Mql0y+Lr+zl9x7V2IbL8ZfdI=";
   };
 
   nativeBuildInputs = [
@@ -69,10 +69,10 @@ buildGoModule (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     src = "${finalAttrs.src}/web";
-    hash = "sha256-H8l9cpGYbLhbaU4PsU6KBhr8QZGh5sihE+3XdFwQRTg=";
+    hash = "sha256-adMpMQRDWCwSplPzghuI5NclRW9BZUSmbgsBDeIGRA0=";
   };
 
-  vendorHash = "sha256-9BTNWePXmmKUMWM1evhgIMYipHX+pxozONZCbcCt8lo=";
+  vendorHash = "sha256-82Benb/uN6kXRBPHN51UBTCjr02aYyTXw/CcKSQ2bj0=";
 
   passthru = {
     tests = { inherit (nixosTests) readeck; };

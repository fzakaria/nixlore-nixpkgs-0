From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plus42: 1.5.3 -> 1.5.4
Date: Thu, 26 Nov 2026 14:57:28 +0000
Message-ID: <593674.patch.daa0f74407a0@nixpkgs.nixlore.dev>
In-Reply-To: <593674@nixpkgs.nixlore.dev>
References: <593674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593674/commits/daa0f74407a09bbbaf87e5bf612fbac89bfbafbc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 853671d1e52732ee156c0fc610decae997f91190)
---
 pkgs/by-name/pl/plus42/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plus42/package.nix b/pkgs/by-name/pl/plus42/package.nix
index 16bb2e37fb00..4d0b6a39b9d5 100644
--- a/pkgs/by-name/pl/plus42/package.nix
+++ b/pkgs/by-name/pl/plus42/package.nix
@@ -11,11 +11,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "plus42";
-  version = "1.5.3";
+  version = "1.5.4";
 
   src = fetchurl {
     url = "https://thomasokken.com/plus42/upstream/plus42-upstream-${finalAttrs.version}.tgz";
-    hash = "sha256-ZxXmlPpWwtjQxw6nE4QP54EkduQkqCuJr9pVBCBV1/I=";
+    hash = "sha256-V50fRDecqSXv7t5Y/TfC9nSQdVUFpUWMV3PIPKhrY4k=";
   };
 
   nativeBuildInputs = [

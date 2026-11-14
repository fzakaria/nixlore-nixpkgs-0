From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plus42: 1.5.1 -> 1.5.3
Date: Sat, 14 Nov 2026 16:43:51 +0000
Message-ID: <588266.patch.7c4a4ccb2ce7@nixpkgs.nixlore.dev>
In-Reply-To: <588266@nixpkgs.nixlore.dev>
References: <588266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588266/commits/7c4a4ccb2ce71104a01ef46a34d020e7bcf99a03
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plus42/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plus42/package.nix b/pkgs/by-name/pl/plus42/package.nix
index b16ccca0ec11..16bb2e37fb00 100644
--- a/pkgs/by-name/pl/plus42/package.nix
+++ b/pkgs/by-name/pl/plus42/package.nix
@@ -11,11 +11,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "plus42";
-  version = "1.5.1";
+  version = "1.5.3";
 
   src = fetchurl {
     url = "https://thomasokken.com/plus42/upstream/plus42-upstream-${finalAttrs.version}.tgz";
-    hash = "sha256-hCM+nZw5yyZ1tIQ5JB5kTyjGChm9mxyYfhKlxfpQkbw=";
+    hash = "sha256-ZxXmlPpWwtjQxw6nE4QP54EkduQkqCuJr9pVBCBV1/I=";
   };
 
   nativeBuildInputs = [

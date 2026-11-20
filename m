From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tsukimi: 26.10.1 -> 26.11.1
Date: Fri, 20 Nov 2026 10:20:36 +0000
Message-ID: <590797.patch.556dbadecf09@nixpkgs.nixlore.dev>
In-Reply-To: <590797@nixpkgs.nixlore.dev>
References: <590797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590797/commits/556dbadecf09c2ffbeec13c93bf05c46520b6be1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsukimi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ts/tsukimi/package.nix b/pkgs/by-name/ts/tsukimi/package.nix
index 530dcaf60dad..611bee4b43cd 100644
--- a/pkgs/by-name/ts/tsukimi/package.nix
+++ b/pkgs/by-name/ts/tsukimi/package.nix
@@ -28,18 +28,18 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "tsukimi";
-  version = "26.10.1";
+  version = "26.11.1";
 
   src = fetchFromGitHub {
     owner = "tsukinaha";
     repo = "tsukimi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j5qiZ4v0TTwEu8l112O9sAXGo9LDaWnzRkte+IHo+50=";
+    hash = "sha256-GZ90FVYTD1OEWbCFB5zxTe9vGkHDDrStSYtznWgp8Zc=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-ukE/5/jFP7sR5WaWg3zYMPyA3/4IKaUfVYpmfhqAFkk=";
+    hash = "sha256-VxEaJb4ovfc+08NWkXLRHHa22LJcDGdUhFQZa1cBG1c=";
   };
 
   nativeBuildInputs = [

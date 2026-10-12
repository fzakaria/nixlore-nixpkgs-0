From: "Bart Louwers" <bart@emeel.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bobby: 50.0.2 -> 51.0.2
Date: Mon, 12 Oct 2026 19:53:28 +0000
Message-ID: <573337.patch.dbf841432098@nixpkgs.nixlore.dev>
In-Reply-To: <573337@nixpkgs.nixlore.dev>
References: <573337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573337/commits/dbf841432098615f27c9e23107ea84ba78068791
X-GitHub-Login: louwers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/bo/bobby/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/bobby/package.nix b/pkgs/by-name/bo/bobby/package.nix
index 5b61c8e5ffb9..1a1e94501dfa 100644
--- a/pkgs/by-name/bo/bobby/package.nix
+++ b/pkgs/by-name/bo/bobby/package.nix
@@ -19,18 +19,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bobby";
-  version = "50.0.2";
+  version = "51.0.2";
 
   src = fetchFromGitHub {
     owner = "hbons";
     repo = "bobby";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/N7CmzPwUdGkHIZujCGW3LvsGM6DdXrcm2kH6XlVGDA=";
+    hash = "sha256-eTQlUQIfvxTIKr6p6yCVf789yKuwn9Br1bld4u9B3tY=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-TT3ceAy44sfyKZ7wmH3C4nj5TyfiJlu4vBWAaGs+pGg=";
+    hash = "sha256-WdrpkkAMCmR4/Kc0b1spIDLuu+iOkMNX/DBTmYoDiXs=";
   };
 
   buildInputs = [

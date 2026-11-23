From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lethe: 1.0.1 -> 1.5.0
Date: Mon, 23 Nov 2026 06:30:39 +0000
Message-ID: <591985.patch.8316b0546314@nixpkgs.nixlore.dev>
In-Reply-To: <591985@nixpkgs.nixlore.dev>
References: <591985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591985/commits/8316b0546314c961e02ff25a441bd297c09c0971
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lethe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lethe/package.nix b/pkgs/by-name/le/lethe/package.nix
index c19f9fa72a42..800ca58a997a 100644
--- a/pkgs/by-name/le/lethe/package.nix
+++ b/pkgs/by-name/le/lethe/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lethe";
-  version = "1.0.1";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "kostassoid";
     repo = "lethe";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-YDPD+7ZWNWL+/3o6BfIxAkzuXFlqjur6cNJlMgKKERA=";
+    sha256 = "sha256-nhiilGNWsWBFZV32TqVdKCQJCPN2WLYeXCVRBK7uTQY=";
   };
 
-  cargoHash = "sha256-7YQ+fBdz10HT5/AlxWSC7uMMlV4hCiY29bKgjUSgc44=";
+  cargoHash = "sha256-MazZz6N+NKlgDrGs9sTiblYDUg9l3ItXFbB1NRk1LTw=";
 
   meta = {
     description = "Tool to wipe drives in a secure way";

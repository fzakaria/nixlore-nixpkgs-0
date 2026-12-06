From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.luasandbox: 4.1.4 -> 4.2.1
Date: Sun, 06 Dec 2026 16:41:59 +0000
Message-ID: <598366.patch.3d1ab7424c04@nixpkgs.nixlore.dev>
In-Reply-To: <598366@nixpkgs.nixlore.dev>
References: <598366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598366/commits/3d1ab7424c0492c5a439e5aa0942330f68c97bf3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/luasandbox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/luasandbox/default.nix b/pkgs/development/php-packages/luasandbox/default.nix
index 3f4b9357c04f..4d6cf8cea398 100644
--- a/pkgs/development/php-packages/luasandbox/default.nix
+++ b/pkgs/development/php-packages/luasandbox/default.nix
@@ -9,13 +9,13 @@
 
 buildPecl (finalAttrs: {
   pname = "luasandbox";
-  version = "4.1.4";
+  version = "4.2.1";
 
   src = fetchFromGitHub {
     owner = "wikimedia";
     repo = "mediawiki-php-luasandbox";
     tag = finalAttrs.version;
-    hash = "sha256-9P+222eKSKRHkq+IydYf14k2azUJWByHX0we4IdAKkI=";
+    hash = "sha256-BL2nJcZr0f4nJ6C5ICssQmThDmNDdsStbYdgDmP1BsU=";
   };
 
   nativeBuildInputs = [ pkg-config ];

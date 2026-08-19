From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] phpExtensions.luasandbox: 4.1.3 -> 4.1.4
Date: Wed, 19 Aug 2026 10:13:58 +0000
Message-ID: <554240.patch.09dcef41561f@nixpkgs.nixlore.dev>
In-Reply-To: <554240@nixpkgs.nixlore.dev>
References: <554240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554240/commits/09dcef41561f13f4346cfe9c36c7a5f820903367
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/luasandbox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/luasandbox/default.nix b/pkgs/development/php-packages/luasandbox/default.nix
index 1f6e937e5459..b1d388fe0e9d 100644
--- a/pkgs/development/php-packages/luasandbox/default.nix
+++ b/pkgs/development/php-packages/luasandbox/default.nix
@@ -8,13 +8,13 @@
 
 buildPecl rec {
   pname = "luasandbox";
-  version = "4.1.3";
+  version = "4.1.4";
 
   src = fetchFromGitHub {
     owner = "wikimedia";
     repo = "mediawiki-php-luasandbox";
     tag = version;
-    hash = "sha256-YQ7mxrAjtpYCThy0UPHlB0bkf86qpKqXxH4XV0hB+YU=";
+    hash = "sha256-9P+222eKSKRHkq+IydYf14k2azUJWByHX0we4IdAKkI=";
   };
 
   nativeBuildInputs = [ pkg-config ];

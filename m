From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.phalcon: 5.22.1 -> 5.23.0
Date: Sat, 17 Oct 2026 04:58:20 +0000
Message-ID: <575128.patch.0c78c4a6cd3b@nixpkgs.nixlore.dev>
In-Reply-To: <575128@nixpkgs.nixlore.dev>
References: <575128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575128/commits/0c78c4a6cd3ba0228078848543c31bf689a4dc22
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/phalcon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/phalcon/default.nix b/pkgs/development/php-packages/phalcon/default.nix
index 600d2e233cac..6ed72adfaee6 100644
--- a/pkgs/development/php-packages/phalcon/default.nix
+++ b/pkgs/development/php-packages/phalcon/default.nix
@@ -9,13 +9,13 @@
 
 buildPecl rec {
   pname = "phalcon";
-  version = "5.22.1";
+  version = "5.23.0";
 
   src = fetchFromGitHub {
     owner = "phalcon";
     repo = "cphalcon";
     tag = "v${version}";
-    hash = "sha256-eMb11feNg7BTEBy+FjQGAqDC0sBfdGqOzr6gLe/LWHY=";
+    hash = "sha256-Eh52Hnf6GB4T3a68lqWQTDAQ+WAEWEPrQn0eh3XKZxI=";
   };
 
   internalDeps = [

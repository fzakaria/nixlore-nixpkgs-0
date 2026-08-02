From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.excimer: 1.2.6 -> 1.2.7
Date: Sun, 02 Aug 2026 03:50:27 +0000
Message-ID: <548311.patch.4fda1184d3a5@nixpkgs.nixlore.dev>
In-Reply-To: <548311@nixpkgs.nixlore.dev>
References: <548311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548311/commits/4fda1184d3a53e5e2b485f6f72d668f4729f534e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/excimer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/excimer/default.nix b/pkgs/development/php-packages/excimer/default.nix
index 1c0346280aed..d7f822b972cc 100644
--- a/pkgs/development/php-packages/excimer/default.nix
+++ b/pkgs/development/php-packages/excimer/default.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  version = "1.2.6";
+  version = "1.2.7";
 in
 buildPecl {
   inherit version;
@@ -15,7 +15,7 @@ buildPecl {
     owner = "wikimedia";
     repo = "mediawiki-php-excimer";
     tag = version;
-    hash = "sha256-LnmhItq7OpxXXE6EnTOXZVdfo+MTa2Ud9j16rs8dTBo=";
+    hash = "sha256-pUdu0qg0pVwGfnclGfv8AVTo85whTApax7CyQ371ELM=";
   };
 
   meta = {

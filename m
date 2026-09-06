From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.snuffleupagus: 0.13.0 -> 0.14.0
Date: Sun, 06 Sep 2026 03:52:38 +0000
Message-ID: <560407.patch.16b87b3af002@nixpkgs.nixlore.dev>
In-Reply-To: <560407@nixpkgs.nixlore.dev>
References: <560407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560407/commits/16b87b3af0024a449e65858df8183acd714f77e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/snuffleupagus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/snuffleupagus/default.nix b/pkgs/development/php-packages/snuffleupagus/default.nix
index de71fbcb53f1..cf1189cedbc7 100644
--- a/pkgs/development/php-packages/snuffleupagus/default.nix
+++ b/pkgs/development/php-packages/snuffleupagus/default.nix
@@ -10,13 +10,13 @@
 
 buildPecl rec {
   pname = "snuffleupagus";
-  version = "0.13.0";
+  version = "0.14.0";
 
   src = fetchFromGitHub {
     owner = "jvoisin";
     repo = "snuffleupagus";
     rev = "v${version}";
-    hash = "sha256-14Hci2/f1kSV/lCAlFTNrv/WLJxeh+Wyf0QF0+xoedc=";
+    hash = "sha256-pSLJsAi6Ex5E8ZeNuIlXSFutBbBMmvYdUzosFNSzqfg=";
   };
 
   buildInputs = [

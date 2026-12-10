From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.mailparse: 3.2.1 -> 3.2.2
Date: Thu, 10 Dec 2026 08:16:35 +0000
Message-ID: <600227.patch.c3e9f3830522@nixpkgs.nixlore.dev>
In-Reply-To: <600227@nixpkgs.nixlore.dev>
References: <600227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600227/commits/c3e9f3830522dc19a5d03f4635c0a83d2e5d07b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/mailparse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/mailparse/default.nix b/pkgs/development/php-packages/mailparse/default.nix
index 12ae03b1f885..6d0fcbc2bb1c 100644
--- a/pkgs/development/php-packages/mailparse/default.nix
+++ b/pkgs/development/php-packages/mailparse/default.nix
@@ -7,8 +7,8 @@
 buildPecl {
   pname = "mailparse";
 
-  version = "3.2.1";
-  hash = "sha256-qfCSroTzLxUUmgmponi7INN5TL+1eJPqtJM4FNerL9U=";
+  version = "3.2.2";
+  hash = "sha256-PXIZQj5y4BvFJbKzMHck6/WCCrpkKhIsvUh29QwdsHM=";
 
   internalDeps = [ php.extensions.mbstring ];
   postConfigure = ''

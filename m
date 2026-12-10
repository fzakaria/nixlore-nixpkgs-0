From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] phpExtensions.mailparse: 3.2.1 -> 3.2.2
Date: Thu, 10 Dec 2026 17:37:06 +0000
Message-ID: <600436.patch.37ecd55e3b25@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/37ecd55e3b253a3d5b77d51d3553e4af14ab04b3
X-GitHub-Login: bfortz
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

From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.mailparse: 3.1.8 -> 3.1.9
Date: Wed, 18 Feb 2026 14:31:13 +0000
Message-ID: <491783.patch.ab72e08da961@nixpkgs.nixlore.dev>
In-Reply-To: <491783@nixpkgs.nixlore.dev>
References: <491783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491783/commits/ab72e08da9617d767d330390177254c155fbe642
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9fca47a50d57f2516e33e5a197db4d75f7efe32a)
---
 pkgs/development/php-packages/mailparse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/mailparse/default.nix b/pkgs/development/php-packages/mailparse/default.nix
index a96aaaf5bce7..7a2f0f993280 100644
--- a/pkgs/development/php-packages/mailparse/default.nix
+++ b/pkgs/development/php-packages/mailparse/default.nix
@@ -7,8 +7,8 @@
 buildPecl {
   pname = "mailparse";
 
-  version = "3.1.8";
-  hash = "sha256-Wb6rTvhRdwxJW6egcmq0DgmBNUaaEdnI5mWwiclu/C8=";
+  version = "3.1.9";
+  hash = "sha256-7LPTydyffOA0GC1Hi3JKw8sCCY78aaOcA1NPCxkgkis=";
 
   internalDeps = [ php.extensions.mbstring ];
   postConfigure = ''

From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] phpExtensions.mailparse: 3.1.9 -> 3.2.0
Date: Tue, 17 Nov 2026 15:26:37 +0000
Message-ID: <589556.patch.3d6d7f5ddf3e@nixpkgs.nixlore.dev>
In-Reply-To: <589556@nixpkgs.nixlore.dev>
References: <589556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589556/commits/3d6d7f5ddf3efd70fefb04d20393e39b1d63fc9a
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/mailparse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/mailparse/default.nix b/pkgs/development/php-packages/mailparse/default.nix
index 7a2f0f993280..090b8f93c2b5 100644
--- a/pkgs/development/php-packages/mailparse/default.nix
+++ b/pkgs/development/php-packages/mailparse/default.nix
@@ -7,8 +7,8 @@
 buildPecl {
   pname = "mailparse";
 
-  version = "3.1.9";
-  hash = "sha256-7LPTydyffOA0GC1Hi3JKw8sCCY78aaOcA1NPCxkgkis=";
+  version = "3.2.0";
+  hash = "sha256-zFERrhe/o278xe8j3PdbZQFZOsJkwZaq0+Oc1K12UzI=";
 
   internalDeps = [ php.extensions.mbstring ];
   postConfigure = ''

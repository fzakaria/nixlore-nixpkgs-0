From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.amqp: 2.1.2 -> 2.2.0
Date: Tue, 17 Feb 2026 19:12:13 +0000
Message-ID: <491471.patch.c6e1d4bb322b@nixpkgs.nixlore.dev>
In-Reply-To: <491471@nixpkgs.nixlore.dev>
References: <491471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491471/commits/c6e1d4bb322b6cb76270c44455f5c2dec6e6c0bc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 527dd0c7df69fa64d846746a3e971466053c9bfb)
---
 pkgs/development/php-packages/amqp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/amqp/default.nix b/pkgs/development/php-packages/amqp/default.nix
index b27663e75875..f5395bbefd6c 100644
--- a/pkgs/development/php-packages/amqp/default.nix
+++ b/pkgs/development/php-packages/amqp/default.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  version = "2.1.2";
+  version = "2.2.0";
 in
 buildPecl {
   inherit version;
@@ -16,7 +16,7 @@ buildPecl {
     owner = "php-amqp";
     repo = "php-amqp";
     rev = "v${version}";
-    sha256 = "sha256-jVD5dq2kgFnprj190W9hnLG+9yPLWm19AjoGBBz6v8c=";
+    sha256 = "sha256-HgwuQWxJFno24yo26qM30Qb8s3L9mYVntvMxC2MYxTk=";
   };
 
   buildInputs = [ rabbitmq-c ];

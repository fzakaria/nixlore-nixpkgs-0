From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.amqp: move env variable into env for structuredAttrs
Date: Mon, 25 May 2026 16:00:08 +0000
Message-ID: <524075.patch.73c55047b4d8@nixpkgs.nixlore.dev>
In-Reply-To: <524075@nixpkgs.nixlore.dev>
References: <524075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524075/commits/73c55047b4d8f18d7f7b68d33fadc9d15e2a6077
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/amqp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/amqp/default.nix b/pkgs/development/php-packages/amqp/default.nix
index f5395bbefd6c..8b542ff2ff2a 100644
--- a/pkgs/development/php-packages/amqp/default.nix
+++ b/pkgs/development/php-packages/amqp/default.nix
@@ -21,7 +21,7 @@ buildPecl {
 
   buildInputs = [ rabbitmq-c ];
 
-  AMQP_DIR = rabbitmq-c;
+  env.AMQP_DIR = rabbitmq-c;
 
   meta = {
     changelog = "https://github.com/php-amqp/php-amqp/releases/tag/v${version}";

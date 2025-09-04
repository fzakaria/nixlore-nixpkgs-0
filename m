From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] php8*Extensions.rdkafka: 6.0.4 -> 6.0.5
Date: Thu, 04 Sep 2025 07:52:54 +0000
Message-ID: <440080.patch.dacd21ca9d14@nixpkgs.nixlore.dev>
In-Reply-To: <440080@nixpkgs.nixlore.dev>
References: <440080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440080/commits/dacd21ca9d14bee6e4a7e5b602e1cfd42855087e
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://pecl.php.net/package-changelog.php?package=rdkafka&release=6.0.5
---
 pkgs/development/php-packages/rdkafka/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/rdkafka/default.nix b/pkgs/development/php-packages/rdkafka/default.nix
index d7cd9e89b813..0d9a400d0428 100644
--- a/pkgs/development/php-packages/rdkafka/default.nix
+++ b/pkgs/development/php-packages/rdkafka/default.nix
@@ -7,8 +7,8 @@
 
 buildPecl {
   pname = "rdkafka";
-  version = "6.0.4";
-  hash = "sha256-DZc5YxOjFnruSZqVFtqFzKJa+Y5fS1XaxVVBAJvzWlk=";
+  version = "6.0.5";
+  hash = "sha256-Cva2ZcljyMfREJzsc4A0N42ciGPL9hLAvTI15RmnCPE=";
 
   buildInputs = [
     rdkafka

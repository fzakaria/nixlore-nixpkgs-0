From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] phpExtensions.decimal: 1.5.0 -> 2.0.1
Date: Tue, 17 Nov 2026 15:26:33 +0000
Message-ID: <589556.patch.166e8baadff5@nixpkgs.nixlore.dev>
In-Reply-To: <589556@nixpkgs.nixlore.dev>
References: <589556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589556/commits/166e8baadff5629f6aa902008ea16000bc8e0e1f
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://pecl.php.net/package-changelog.php?package=decimal&release=2.0.1
---
 pkgs/development/php-packages/decimal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/decimal/default.nix b/pkgs/development/php-packages/decimal/default.nix
index bcc6fb510c98..09955bf0720d 100644
--- a/pkgs/development/php-packages/decimal/default.nix
+++ b/pkgs/development/php-packages/decimal/default.nix
@@ -5,13 +5,13 @@
   php,
 }:
 let
-  version = "1.5.0";
+  version = "2.0.1";
 in
 buildPecl {
   pname = "decimal";
 
   version = version;
-  hash = "sha256-it8w8hOLYwtCZoDYhaP5k5TD/pQLtj37K2lSESF80ok=";
+  hash = "sha256-Am4w9xAW0l8mf5s4q4CpS+1HeeBen/X0jZsIvxwY0gQ=";
 
   # The source is a PECL tarball and PECL lacks releases that GitHub tags have (2.0.2)
   passthru.updateScript = null;

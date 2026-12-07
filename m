From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.snuffleupagus: unbreak on PHP 8.6
Date: Mon, 07 Dec 2026 15:05:55 +0000
Message-ID: <598795.patch.9aaeb8f165f6@nixpkgs.nixlore.dev>
In-Reply-To: <598795@nixpkgs.nixlore.dev>
References: <598795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598795/commits/9aaeb8f165f60fb27be042514db020f15c67af93
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 139f5680f9bd76346fc88425f8a8fbf1733892c8)
---
 pkgs/development/php-packages/snuffleupagus/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/php-packages/snuffleupagus/default.nix b/pkgs/development/php-packages/snuffleupagus/default.nix
index 8dcc5f7ce2c8..a8caea6d9382 100644
--- a/pkgs/development/php-packages/snuffleupagus/default.nix
+++ b/pkgs/development/php-packages/snuffleupagus/default.nix
@@ -37,7 +37,6 @@ buildPecl (finalAttrs: {
   '';
 
   meta = {
-    broken = lib.versionAtLeast php.version "8.6";
     description = "Security module for php7 and php8 - Killing bugclasses and virtual-patching the rest";
     homepage = "https://github.com/jvoisin/snuffleupagus";
     license = lib.licenses.lgpl3Only;

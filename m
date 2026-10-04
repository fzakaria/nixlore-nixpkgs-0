From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/38] php86Extensions.snuffleupagus: mark broken
Date: Sun, 04 Oct 2026 22:07:50 +0000
Message-ID: <570303.patch.d32080da8b54@nixpkgs.nixlore.dev>
In-Reply-To: <570303@nixpkgs.nixlore.dev>
References: <570303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570303/commits/d32080da8b540e8cb230cd2c9cd26fb430926039
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2f5b3a6a3e2d4cb9169f12bcdb2221bf17c64037)
---
 pkgs/development/php-packages/snuffleupagus/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/php-packages/snuffleupagus/default.nix b/pkgs/development/php-packages/snuffleupagus/default.nix
index cf1189cedbc7..722bbd7eaff5 100644
--- a/pkgs/development/php-packages/snuffleupagus/default.nix
+++ b/pkgs/development/php-packages/snuffleupagus/default.nix
@@ -37,6 +37,7 @@ buildPecl rec {
   '';
 
   meta = {
+    broken = lib.versionAtLeast php.version "8.6";
     description = "Security module for php7 and php8 - Killing bugclasses and virtual-patching the rest";
     homepage = "https://github.com/jvoisin/snuffleupagus";
     license = lib.licenses.lgpl3Only;

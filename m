From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] phpExtensions.msgpack: 3.0.0 -> 3.0.1
Date: Tue, 17 Nov 2026 15:26:38 +0000
Message-ID: <589556.patch.ecf8b8f3aec5@nixpkgs.nixlore.dev>
In-Reply-To: <589556@nixpkgs.nixlore.dev>
References: <589556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589556/commits/ecf8b8f3aec5f4326e6071811e02521876fb9c2f
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://pecl.php.net/package-info.php?package=msgpack&version=3.0.1
---
 pkgs/development/php-packages/msgpack/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/msgpack/default.nix b/pkgs/development/php-packages/msgpack/default.nix
index d5284836973a..8c1f5e3a48aa 100644
--- a/pkgs/development/php-packages/msgpack/default.nix
+++ b/pkgs/development/php-packages/msgpack/default.nix
@@ -5,10 +5,10 @@
 }:
 
 buildPecl rec {
-  version = "3.0.0";
+  version = "3.0.1";
   pname = "msgpack";
 
-  sha256 = "sha256-VTBqhHl9OZxrJpGB7EhGNPGL6hMwu9nXQFBDxZfeac0=";
+  sha256 = "sha256-4wvjVat5qupFaGkvvWBz/Xx/UOqNPPEu3OQPwMkh2Gg=";
 
   meta = {
     broken = lib.versionAtLeast php.version "8.6";

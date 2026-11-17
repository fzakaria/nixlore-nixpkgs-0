From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] phpExtensions.igbinary: 3.2.14 -> 3.2.16
Date: Tue, 17 Nov 2026 15:26:35 +0000
Message-ID: <589556.patch.210831ee2086@nixpkgs.nixlore.dev>
In-Reply-To: <589556@nixpkgs.nixlore.dev>
References: <589556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589556/commits/210831ee2086d1c9a3bd19e12c6d03f217ea3f2e
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/igbinary/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/igbinary/default.nix b/pkgs/development/php-packages/igbinary/default.nix
index f93f16a06e03..05efe2e5581b 100644
--- a/pkgs/development/php-packages/igbinary/default.nix
+++ b/pkgs/development/php-packages/igbinary/default.nix
@@ -5,8 +5,8 @@
 }:
 buildPecl {
   pname = "igbinary";
-  version = "3.2.14";
-  sha256 = "sha256-YzcUek+4iAclZmdIN72pko7gbufwEUtDOLhsgWIykl0=";
+  version = "3.2.16";
+  sha256 = "sha256-i/JdRlq8eXPZ4smjA5pfjupjWyO8FHcBf/OZn/lYNto=";
 
   configureFlags = [ "--enable-igbinary" ];
   makeFlags = [ "phpincludedir=$(dev)/include" ];

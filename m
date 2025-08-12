From: "t-monaghan" <tom.monaghan@cultureamp.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shortcat: 0.11.4 -> 0.12.2
Date: Tue, 12 Aug 2025 04:28:24 +0000
Message-ID: <432990.patch.c0387a60af81@nixpkgs.nixlore.dev>
In-Reply-To: <432990@nixpkgs.nixlore.dev>
References: <432990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432990/commits/c0387a60af81ada4fedbf5cd9968bebab92ac399
X-GitHub-Login: t-monaghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shortcat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shortcat/package.nix b/pkgs/by-name/sh/shortcat/package.nix
index b853926c0807..6134861412d3 100644
--- a/pkgs/by-name/sh/shortcat/package.nix
+++ b/pkgs/by-name/sh/shortcat/package.nix
@@ -7,11 +7,11 @@
 }:
 stdenv.mkDerivation rec {
   pname = "shortcat";
-  version = "0.11.4";
+  version = "0.12.2";
 
   src = fetchurl {
     url = "https://files.shortcat.app/releases/v${version}/Shortcat.zip";
-    sha256 = "sha256-0uhAGU5y98oOLAlM7Uu4dWyK85RfNR5c8z3U7LHi8g8=";
+    sha256 = "sha256-jmp9mBMYID0Zcu/o6ICYPS8QGHhSwcLz072jG3zR2mM=";
   };
 
   sourceRoot = "Shortcat.app";

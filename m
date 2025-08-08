From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] ansel: remove pcre from buildInputs
Date: Fri, 08 Aug 2025 20:20:11 +0000
Message-ID: <432089.patch.a1d176f3a3b9@nixpkgs.nixlore.dev>
In-Reply-To: <432089@nixpkgs.nixlore.dev>
References: <432089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432089/commits/a1d176f3a3b93da501e21ac1407c9d3734192992
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream documentation does not require it
We do not have any error message or warning without it either
---
 pkgs/by-name/an/ansel/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index f8b85d6b96af..6902a97d6de6 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -49,7 +49,6 @@
   openexr,
   openjpeg,
   osm-gps-map,
-  pcre,
   pcre2,
   perlPackages,
   pkg-config,
@@ -157,7 +156,6 @@ stdenv.mkDerivation {
     openexr
     openjpeg
     osm-gps-map
-    pcre
     pcre2
     perlPackages.Po4a
     pugixml

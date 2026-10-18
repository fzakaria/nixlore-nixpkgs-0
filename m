From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] kakoune-cr: pin crystal 1.20
Date: Sun, 18 Oct 2026 02:19:12 +0000
Message-ID: <575465.patch.71d3a972235e@nixpkgs.nixlore.dev>
In-Reply-To: <575465@nixpkgs.nixlore.dev>
References: <575465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575465/commits/71d3a972235eef25e263deefa7b85752219a2930
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kakoune-cr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/kakoune-cr/package.nix b/pkgs/by-name/ka/kakoune-cr/package.nix
index 8ce871205455..26a562d4c9e3 100644
--- a/pkgs/by-name/ka/kakoune-cr/package.nix
+++ b/pkgs/by-name/ka/kakoune-cr/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  crystal,
+  crystal_1_20,
   fetchFromGitHub,
   fetchurl,
   jq,
@@ -12,7 +12,7 @@ let
     hash = "sha256-JxhIEmjiGrisaarA1sX1AfzNjHNIm9xjyPs/nG1uL/U=";
   };
 in
-crystal.buildCrystalPackage rec {
+crystal_1_20.buildCrystalPackage rec {
   pname = "kakoune.cr";
   version = "0-unstable-2021-11-12";
 

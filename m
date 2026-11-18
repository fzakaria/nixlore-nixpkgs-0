From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] docbook_sgml_dtd_41: use stdenvNoCC
Date: Wed, 18 Nov 2026 15:03:42 +0000
Message-ID: <589949.patch.cb1e12d8c539@nixpkgs.nixlore.dev>
In-Reply-To: <589949@nixpkgs.nixlore.dev>
References: <589949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589949/commits/cb1e12d8c5395400a24dba50f7a1e2a068ed1cd4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docbook_sgml_dtd_41/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/docbook_sgml_dtd_41/package.nix b/pkgs/by-name/do/docbook_sgml_dtd_41/package.nix
index d6e4233fe47d..5ecd57e20e20 100644
--- a/pkgs/by-name/do/docbook_sgml_dtd_41/package.nix
+++ b/pkgs/by-name/do/docbook_sgml_dtd_41/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchurl,
   unzip,
 }:
@@ -19,7 +19,7 @@ let
 
 in
 
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   pname = "docbook-sgml";
   version = "4.1";
 

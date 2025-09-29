From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gnucash: 5.12 -> 5.13
Date: Mon, 29 Sep 2025 06:28:48 +0000
Message-ID: <447086.patch.b7894e3485ba@nixpkgs.nixlore.dev>
In-Reply-To: <447086@nixpkgs.nixlore.dev>
References: <447086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447086/commits/b7894e3485baee5e91543ed6186ae6426dcd8965
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Gnucash/gnucash/releases/tag/5.13
Diff: https://github.com/Gnucash/gnucash/compare/5.12...5.13
---
 pkgs/by-name/gn/gnucash/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gn/gnucash/package.nix b/pkgs/by-name/gn/gnucash/package.nix
index e48743dd7211..34143f76310d 100644
--- a/pkgs/by-name/gn/gnucash/package.nix
+++ b/pkgs/by-name/gn/gnucash/package.nix
@@ -37,12 +37,12 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "gnucash";
-  version = "5.12";
+  version = "5.13";
 
   # raw source code doesn't work out of box; fetchFromGitHub not usable
   src = fetchurl {
     url = "https://github.com/Gnucash/gnucash/releases/download/${version}/gnucash-${version}.tar.bz2";
-    hash = "sha256-s1tHVr4SvP2+1URo8wRD+lPyOFIKnOrVveLmxHc/vzk=";
+    hash = "sha256-CC7swzK3IvIj0/JRJibr5e9j+UqvXECeh1JsZURkrvU=";
   };
 
   nativeBuildInputs = [
@@ -125,8 +125,8 @@ stdenv.mkDerivation rec {
     src = fetchFromGitHub {
       owner = "Gnucash";
       repo = "gnucash-docs";
-      rev = version;
-      hash = "sha256-9hXOgHdNtTcPOf44L2RrfOTXAgJi2Xu6gWnjDU7gHjU=";
+      tag = version;
+      hash = "sha256-EVK36JzK8BPe6St4FhhZEqdc07oaiePJ/EH2NHm3r1U=";
     };
 
     nativeBuildInputs = [ cmake ];

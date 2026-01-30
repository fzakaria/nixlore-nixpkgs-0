From: "nemonical" <admin@nemonical.art>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freenet: 1503 -> 1504
Date: Fri, 30 Jan 2026 21:37:57 +0000
Message-ID: <485472.patch.4c11bfeaacf0@nixpkgs.nixlore.dev>
In-Reply-To: <485472@nixpkgs.nixlore.dev>
References: <485472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485472/commits/4c11bfeaacf0ed9b1d1930aa4238d2aabc375c09
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 49ca79d452c57fe18f4b03b04fecc17b4369c31e)
---
 pkgs/by-name/fr/freenet/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fr/freenet/package.nix b/pkgs/by-name/fr/freenet/package.nix
index 394a76eab253..0fd742f85905 100644
--- a/pkgs/by-name/fr/freenet/package.nix
+++ b/pkgs/by-name/fr/freenet/package.nix
@@ -26,8 +26,8 @@ let
     name = "freenet-seednodes";
     owner = "hyphanet";
     repo = "seedrefs";
-    rev = "8e8b3574b63e649e03f67d23d3dfa461b7a0ba4a";
-    hash = "sha256-OCXBfhgheOH8XZjUhvJpNQ1I73rCwUfgyl/xkZt3JeM=";
+    rev = "b34dbc4d021c58c4a108214a71a9e1ab986c4e14";
+    hash = "sha256-c04gKNPZtiIdmKmPJ71iXIEXzOoBMw32I2rAsN1+a8Q=";
     postFetch = ''
       cat $out/* > $out/seednodes.fref
     '';
@@ -36,13 +36,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "freenet";
-  version = "01503";
+  version = "01504";
 
   src = fetchFromGitHub {
-    owner = "freenet";
+    owner = "hyphanet";
     repo = "fred";
     tag = "build${version}";
-    hash = "sha256-SjHQssCwPjSoaxsLmaov4bRoz+6XSlHfiOoxWxlRn60=";
+    hash = "sha256-a+yRsJ4+gi2UiVeWLsbTgFbzekCSnOJO++9fLVWX0C0=";
   };
 
   nativeBuildInputs = [

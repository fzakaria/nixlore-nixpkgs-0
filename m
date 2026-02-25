From: "Jonas Rembser" <jonas.rembser@cern.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] root: 6.38.00 -> 6.38.02
Date: Wed, 25 Feb 2026 09:57:21 +0000
Message-ID: <493967.patch.61878d569eb0@nixpkgs.nixlore.dev>
In-Reply-To: <493967@nixpkgs.nixlore.dev>
References: <493967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493967/commits/61878d569eb08443403ba73fa580f3253e5cc2cf
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ROOT 6.38.02 contains many changes and bugfixes, so it's worth to
upgrade:

https://root.cern/doc/v638/release-notes.html#release-6.38.02
---
 pkgs/by-name/ro/root/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
index 6e64db1d9e9f..c110d1941458 100644
--- a/pkgs/by-name/ro/root/package.nix
+++ b/pkgs/by-name/ro/root/package.nix
@@ -54,7 +54,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "root";
-  version = "6.38.00";
+  version = "6.38.02";
 
   passthru = {
     tests = import ./tests { inherit callPackage; };
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://root.cern.ch/download/root_v${finalAttrs.version}.source.tar.gz";
-    hash = "sha256-pEKUIsRg+DLN5RSlgN0gKx08luiRnCQ2PD1C+M9azNw=";
+    hash = "sha256-d9NNK8oOpyCs/UN5i8tdCaKFhAE7TQopEII8hn1L+kI=";
   };
 
   clad_src = fetchFromGitHub {

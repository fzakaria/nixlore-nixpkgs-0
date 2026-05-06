From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] filebench: 1.4.9.1 -> 1.5-alpha3-unstable-2020-02-20
Date: Wed, 06 May 2026 05:18:50 +0000
Message-ID: <517140.patch.24092365ce6d@nixpkgs.nixlore.dev>
In-Reply-To: <517140@nixpkgs.nixlore.dev>
References: <517140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517140/commits/24092365ce6d08df34310c8884c28708c72d7f1e
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filebench/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fi/filebench/package.nix b/pkgs/by-name/fi/filebench/package.nix
index ed608e49aac3..1fd8500f7f2c 100644
--- a/pkgs/by-name/fi/filebench/package.nix
+++ b/pkgs/by-name/fi/filebench/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   autoreconfHook,
   bison,
   flex,
@@ -9,11 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "filebench";
-  version = "1.4.9.1";
+  version = "1.5-alpha3-unstable-2020-02-20";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/filebench/filebench-${finalAttrs.version}.tar.gz";
-    sha256 = "13hmx67lsz367sn8lrvz1780mfczlbiz8v80gig9kpkpf009yksc";
+  src = fetchFromGitHub {
+    owner = "filebench";
+    repo = "filebench";
+    rev = "22620e602cbbebad90c0bd041896ebccf70dbf5f";
+    hash = "sha256-IVQSEUZOC+X3C994tnk0n3NI7yu2yPAWlPA7zdSbvlg=";
   };
 
   nativeBuildInputs = [

From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] vmTools: remove unused commonCentOSPackages
Date: Wed, 11 Feb 2026 11:08:48 +0000
Message-ID: <489386.patch.686f52f7a33a@nixpkgs.nixlore.dev>
In-Reply-To: <489386@nixpkgs.nixlore.dev>
References: <489386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489386/commits/686f52f7a33a4511cdbe9dc0a1b4fad632831087
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/default.nix | 23 -----------------------
 1 file changed, 23 deletions(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 4d4965a9f7e2..67a2ecc2c7cc 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -1336,28 +1336,6 @@ let
     "unzip"
   ];
 
-  commonCentOSPackages = [
-    "autoconf"
-    "automake"
-    "basesystem"
-    "bzip2"
-    "curl"
-    "diffutils"
-    "centos-release"
-    "findutils"
-    "gawk"
-    "gcc-c++"
-    "gzip"
-    "make"
-    "patch"
-    "perl"
-    "pkgconfig"
-    "rpm"
-    "rpm-build"
-    "tar"
-    "unzip"
-  ];
-
   commonCentOSStreamPackages = [
     "autoconf"
     "automake"
@@ -1503,7 +1481,6 @@ in
 {
   inherit
     buildRPM
-    commonCentOSPackages
     commonDebPackages
     commonDebianPackages
     commonFedoraPackages

From: "Matt Pasquini" <matt.pasquini@coupa.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] percona-toolkit: Bump to 3.7.1
Date: Tue, 08 Sep 2026 14:43:29 +0000
Message-ID: <561290.patch.ec5f15ff32c3@nixpkgs.nixlore.dev>
In-Reply-To: <561290@nixpkgs.nixlore.dev>
References: <561290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561290/commits/ec5f15ff32c33b41e17feafa1ff90cd0ad16b12f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5e087228e29533e4bd155e90c19f5d0ac32acd5b)
---
 pkgs/development/perl-modules/Percona-Toolkit/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/perl-modules/Percona-Toolkit/default.nix b/pkgs/development/perl-modules/Percona-Toolkit/default.nix
index 43794e71f105..d0226110de88 100644
--- a/pkgs/development/perl-modules/Percona-Toolkit/default.nix
+++ b/pkgs/development/perl-modules/Percona-Toolkit/default.nix
@@ -12,13 +12,13 @@
 }:
 
 let
-  version = "3.7.0";
+  version = "3.7.1";
 
   src = fetchFromGitHub {
     owner = "percona";
     repo = "percona-toolkit";
     rev = "v${version}";
-    sha256 = "sha256-NpLUHIdGnuNJmSYBYErU7yzFkxKRFQVWJHJqJ2q4U5E=";
+    sha256 = "sha256-bdEc+vaWxEN5jzd1bcScBj1QV7Oz7Xn3XWeW6TvkE/E=";
 
     # needed for build script
     leaveDotGit = true;
@@ -29,7 +29,7 @@ let
       pname = "Percona-Toolkit go-bindings";
       inherit src version;
 
-      vendorHash = "sha256-HAaoVYK6av085zSG0ZRpbmUgEA2UEt7CGWF/834e+z4=";
+      vendorHash = "sha256-+MToOAyY8UiNKWSMR4Mhw5foJPBoturoxWhX84tjfro=";
     }).goModules;
 in
 buildPerlPackage {

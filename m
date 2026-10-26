From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/41] perl5Packages.PDL: 2.100 -> 2.106, fix non-reproducible build
Date: Mon, 26 Oct 2026 11:58:52 +0000
Message-ID: <579193.patch.7af8ff6b2726@nixpkgs.nixlore.dev>
In-Reply-To: <579193@nixpkgs.nixlore.dev>
References: <579193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579193/commits/7af8ff6b27268f89233a9dfcc7490ba7365051b6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 2.101 makes the build reproducible:
https://metacpan.org/release/ETJ/PDL-2.106/source/Changes
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 8528a4081ae5..06e4aa8db7b1 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -27997,10 +27997,10 @@ with self;
 
   PDL = buildPerlPackage {
     pname = "PDL";
-    version = "2.100";
+    version = "2.106";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETJ/PDL-2.100.tar.gz";
-      hash = "sha256-iqpu35AlWj0LTQBH1icOESS/HhrNJBSATocxC2s5vkA=";
+      url = "mirror://cpan/authors/id/E/ET/ETJ/PDL-2.106.tar.gz";
+      hash = "sha256-9QDnQNMn4iGYWsNfOPXh5Cvy46aQwO2SesntF9nYJBs=";
     };
 
     # FIXME: Why are these libraries in `nativeBuildInputs`?

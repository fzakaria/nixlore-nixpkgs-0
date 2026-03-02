From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] perlPackages.IOAsync: 0.802 -> 0.805
Date: Mon, 02 Mar 2026 09:00:39 +0000
Message-ID: <495754.patch.01464bff6590@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/01464bff6590208d2f600a1994c38c5b2659e336
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index db98e4e4b0c8..efbc84baf5c8 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -17698,10 +17698,10 @@ with self;
 
   IOAsync = buildPerlModule {
     pname = "IO-Async";
-    version = "0.802";
+    version = "0.805";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PE/PEVANS/IO-Async-0.802.tar.gz";
-      hash = "sha256-5YJzFXd2fEfqxDXvKQRmPUp1Cw5oAqSmGJo38Mswhzg";
+      url = "mirror://cpan/authors/id/P/PE/PEVANS/IO-Async-0.805.tar.gz";
+      hash = "sha256-d/mXt0lT299jp1D8/0M40b+s2JEA4fsnw0c/CiIqmgw=";
     };
     preCheck = "rm t/50resolver.t"; # this test fails with "Temporary failure in name resolution" in sandbox
     propagatedBuildInputs = [
@@ -17709,11 +17709,9 @@ with self;
       StructDumb
     ];
     buildInputs = [
-      TestFatal
+      ModuleBuild
       TestFutureIOImpl
-      TestIdentity
       TestMetricsAny
-      TestRefcount
     ];
     meta = {
       description = "Asynchronous event-driven programming";

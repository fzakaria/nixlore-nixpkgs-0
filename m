From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] perlPackages.MaxMindDBWriter: 0.300003 -> 0.300004
Date: Mon, 02 Mar 2026 09:01:26 +0000
Message-ID: <495754.patch.e10e0b4c3700@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/e10e0b4c37007ef45c9a4d8af6b165b3853da5c2
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index f97d386b80bd..bff282ec7073 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -21558,25 +21558,37 @@ with self;
 
   MaxMindDBWriter = buildPerlModule {
     pname = "MaxMind-DB-Writer";
-    version = "0.300003";
+    version = "0.300004";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MAXMIND/MaxMind-DB-Writer-0.300003.tar.gz";
-      hash = "sha256-ulP1upZfekd/ZxZNl7R1oMESCIcv7fI4mIVQ2SvN6z4=";
+      url = "mirror://cpan/authors/id/M/MA/MAXMIND/MaxMind-DB-Writer-0.300004.tar.gz";
+      hash = "sha256-mVaTQrXUnerhaFLO3/DONhDiBwHBWKFrg8yZuJCmR+s=";
     };
     propagatedBuildInputs = [
-      DigestSHA1
+      DataDumperConcise
+      DataIEEE754
+      MathInt128
+      MathInt64
+      MaxMindDBCommon
       MaxMindDBReader
+      Moose
       MooseXParamsValidate
       MooseXStrictConstructor
       NetWorks
       SerealDecoder
       SerealEncoder
+      TestDeep
+      namespaceautoclean
     ];
     buildInputs = [
+      DataPrinter
       DevelRefcount
       JSON
+      ListAllUtils
+      MaxMindDBCommon
+      MaxMindDBReader
+      ModuleBuild
+      NetWorks
       TestBits
-      TestDeep
       TestFatal
       TestHexDifferences
       TestRequires

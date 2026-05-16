From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/4]_various:_Normalize_${version}_for_Perl_packages_G?= =?utf-8?q?=E2=80=93M?=
Date: Sat, 16 May 2026 22:14:14 +0000
Message-ID: <521110.patch.f51e51121902@nixpkgs.nixlore.dev>
In-Reply-To: <521110@nixpkgs.nixlore.dev>
References: <521110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521110/commits/f51e511219025e83f33e3d5313760c337db495e2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- perlPackages.HTMLRewriteAttributes: 0.05 -> 0.06
---
 pkgs/top-level/perl-packages.nix | 1926 +++++++++++++++---------------
 1 file changed, 963 insertions(+), 963 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 73ce62c9b855..191240ec9b40 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -14592,11 +14592,11 @@ with self;
     };
   };
 
-  GamesSolitaireVerify = buildPerlModule {
+  GamesSolitaireVerify = buildPerlModule rec {
     pname = "Games-Solitaire-Verify";
     version = "0.2403";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SH/SHLOMIF/Games-Solitaire-Verify-0.2403.tar.gz";
+      url = "mirror://cpan/authors/id/S/SH/SHLOMIF/Games-Solitaire-Verify-${version}.tar.gz";
       hash = "sha256-5atHXIK6HLCIrSj0I8pRTUaUTWrjw+tV6WNunn8dyJM=";
     };
     buildInputs = [
@@ -14618,11 +14618,11 @@ with self;
     };
   };
 
-  GD = buildPerlPackage {
+  GD = buildPerlPackage rec {
     pname = "GD";
     version = "2.78";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RU/RURBAN/GD-2.78.tar.gz";
+      url = "mirror://cpan/authors/id/R/RU/RURBAN/GD-${version}.tar.gz";
       hash = "sha256-aDEFS/VCS09cI9NifT0UhEgPb5wsZmMiIpFfKFG+buQ=";
     };
 
@@ -14664,11 +14664,11 @@ with self;
     };
   };
 
-  GDGraph = buildPerlPackage {
+  GDGraph = buildPerlPackage rec {
     pname = "GDGraph";
     version = "1.56";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BP/BPS/GDGraph-1.56.tar.gz";
+      url = "mirror://cpan/authors/id/B/BP/BPS/GDGraph-${version}.tar.gz";
       hash = "sha256-b0nMTlkBVIDbnJtrGK/YxQvjCIZoe2lBFRPQbziXERM=";
     };
     propagatedBuildInputs = [ GDText ];
@@ -14685,11 +14685,11 @@ with self;
     };
   };
 
-  GDSecurityImage = buildPerlPackage {
+  GDSecurityImage = buildPerlPackage rec {
     pname = "GD-SecurityImage";
     version = "1.75";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BU/BURAK/GD-SecurityImage-1.75.tar.gz";
+      url = "mirror://cpan/authors/id/B/BU/BURAK/GD-SecurityImage-${version}.tar.gz";
       hash = "sha256-Pd4k2ay6lRzd5bVp0eQsrZRs/bUSgORGnzNv1f4MjqY=";
     };
     propagatedBuildInputs = [ GD ];
@@ -14702,11 +14702,11 @@ with self;
     };
   };
 
-  GDText = buildPerlPackage {
+  GDText = buildPerlPackage rec {
     pname = "GDTextUtil";
     version = "0.86";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MV/MVERB/GDTextUtil-0.86.tar.gz";
+      url = "mirror://cpan/authors/id/M/MV/MVERB/GDTextUtil-${version}.tar.gz";
       hash = "sha256-iG7L+Fz+lPQTXuVonEhHqa54PsuZ5nWeEsc08t1hFrw=";
     };
     propagatedBuildInputs = [ GD ];
@@ -14719,11 +14719,11 @@ with self;
     };
   };
 
-  GeoIP = buildPerlPackage {
+  GeoIP = buildPerlPackage rec {
     pname = "Geo-IP";
     version = "1.51";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MAXMIND/Geo-IP-1.51.tar.gz";
+      url = "mirror://cpan/authors/id/M/MA/MAXMIND/Geo-IP-${version}.tar.gz";
       hash = "sha256-FjAgMV1cVEGDaseeCKd7Qo8nf9CQvqT6gNpwd7JDaro=";
     };
     makeMakerFlags = [
@@ -14740,11 +14740,11 @@ with self;
     };
   };
 
-  GeoIP2 = buildPerlPackage {
+  GeoIP2 = buildPerlPackage rec {
     pname = "GeoIP2";
     version = "2.006002";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MAXMIND/GeoIP2-2.006002.tar.gz";
+      url = "mirror://cpan/authors/id/M/MA/MAXMIND/GeoIP2-${version}.tar.gz";
       hash = "sha256-CQVCqO7pvTwS5ZxLZWJMidAf/ZQgTx8Hah20CybAmDQ=";
     };
     propagatedBuildInputs = [
@@ -14770,11 +14770,11 @@ with self;
     };
   };
 
-  GetoptArgvFile = buildPerlPackage {
+  GetoptArgvFile = buildPerlPackage rec {
     pname = "Getopt-ArgvFile";
     version = "1.11";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JS/JSTENZEL/Getopt-ArgvFile-1.11.tar.gz";
+      url = "mirror://cpan/authors/id/J/JS/JSTENZEL/Getopt-ArgvFile-${version}.tar.gz";
       hash = "sha256-NwmqUTzm/XHRpVoC400vCQAX1TUKm9RHAFZTybCDWyI=";
     };
     meta = {
@@ -14784,11 +14784,11 @@ with self;
     };
   };
 
-  GetoptLong = buildPerlPackage {
+  GetoptLong = buildPerlPackage rec {
     pname = "Getopt-Long";
     version = "2.58";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JV/JV/Getopt-Long-2.58.tar.gz";
+      url = "mirror://cpan/authors/id/J/JV/JV/Getopt-Long-${version}.tar.gz";
       hash = "sha256-EwXtRuoh95QwTpeqPc06OFGQWXhenbdBXa8sIYUGxWk=";
     };
     meta = {
@@ -14800,11 +14800,11 @@ with self;
     };
   };
 
-  GetoptLongDescriptive = buildPerlPackage {
+  GetoptLongDescriptive = buildPerlPackage rec {
     pname = "Getopt-Long-Descriptive";
     version = "0.114";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RJ/RJBS/Getopt-Long-Descriptive-0.114.tar.gz";
+      url = "mirror://cpan/authors/id/R/RJ/RJBS/Getopt-Long-Descriptive-${version}.tar.gz";
       hash = "sha256-QQ6EIRSpy/0/06X9JIqWcDwHxdh5sqpfnbAzPyMnYBY=";
     };
     buildInputs = [
@@ -14827,11 +14827,11 @@ with self;
     };
   };
 
-  GetoptTabular = buildPerlPackage {
+  GetoptTabular = buildPerlPackage rec {
     pname = "Getopt-Tabular";
     version = "0.3";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GW/GWARD/Getopt-Tabular-0.3.tar.gz";
+      url = "mirror://cpan/authors/id/G/GW/GWARD/Getopt-Tabular-${version}.tar.gz";
       hash = "sha256-m98GdjO1kTEngg9OgDXtxT0INy+qzla6a/oAyWiiU3c=";
     };
     meta = {
@@ -14843,11 +14843,11 @@ with self;
     };
   };
 
-  Git = buildPerlPackage {
+  Git = buildPerlPackage rec {
     pname = "Git";
     version = "0.42";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MS/MSOUTH/Git-0.42.tar.gz";
+      url = "mirror://cpan/authors/id/M/MS/MSOUTH/Git-${version}.tar.gz";
       hash = "sha256-lGmp85jzor8rBQBWbuQdP/b65GBBKhNxhXZ6HMR4Om0=";
     };
     propagatedBuildInputs = [ Error ];
@@ -14861,11 +14861,11 @@ with self;
     };
   };
 
-  GitAutofixup = buildPerlPackage {
+  GitAutofixup = buildPerlPackage rec {
     pname = "App-Git-Autofixup";
-    version = "0.005000";
+    version = "0.005";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TO/TORBIAK/App-Git-Autofixup-0.005.tar.gz";
+      url = "mirror://cpan/authors/id/T/TO/TORBIAK/App-Git-Autofixup-${version}.tar.gz";
       hash = "sha256-4mPAOzbD+mDZ7co5xyMyA2x1u6645pYw4Q4yHRqYUTM=";
     };
     meta = {
@@ -14876,11 +14876,11 @@ with self;
     };
   };
 
-  GitPurePerl = buildPerlPackage {
+  GitPurePerl = buildPerlPackage rec {
     pname = "Git-PurePerl";
     version = "0.53";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BR/BROQ/Git-PurePerl-0.53.tar.gz";
+      url = "mirror://cpan/authors/id/B/BR/BROQ/Git-PurePerl-${version}.tar.gz";
       hash = "sha256-mHx0NmzEw37ghAUPmF+iVDWcicElB/W4v8ZgfeU41ag=";
     };
     buildInputs = [ Testutf8 ];
@@ -14904,11 +14904,11 @@ with self;
     };
   };
 
-  GitRepository = buildPerlPackage {
+  GitRepository = buildPerlPackage rec {
     pname = "Git-Repository";
     version = "1.325";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BO/BOOK/Git-Repository-1.325.tar.gz";
+      url = "mirror://cpan/authors/id/B/BO/BOOK/Git-Repository-${version}.tar.gz";
       hash = "sha256-mypPoZT0oOtFI1XQyAhyfl6cFsFFrH0kw+qW0Kvv7UM=";
     };
     buildInputs = [ TestRequiresGit ];
@@ -14926,11 +14926,11 @@ with self;
     };
   };
 
-  GitVersionCompare = buildPerlPackage {
+  GitVersionCompare = buildPerlPackage rec {
     pname = "Git-Version-Compare";
     version = "1.005";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BO/BOOK/Git-Version-Compare-1.005.tar.gz";
+      url = "mirror://cpan/authors/id/B/BO/BOOK/Git-Version-Compare-${version}.tar.gz";
       hash = "sha256-NX/e2eVflesvUWoY9dwbRyCp3u+eLA52vNX+SuubPLs=";
     };
     buildInputs = [ TestNoWarnings ];
@@ -14943,11 +14943,11 @@ with self;
     };
   };
 
-  Glib = buildPerlPackage {
+  Glib = buildPerlPackage rec {
     pname = "Glib";
     version = "1.3294";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/X/XA/XAOC/Glib-1.3294.tar.gz";
+      url = "mirror://cpan/authors/id/X/XA/XAOC/Glib-${version}.tar.gz";
       hash = "sha256-1xX1qGvMGHB13oXnrlvAewcU1u3BlqktpDmG76ROXLs=";
     };
     nativeBuildInputs = [
@@ -14967,11 +14967,11 @@ with self;
     };
   };
 
-  GlibObjectIntrospection = buildPerlPackage {
+  GlibObjectIntrospection = buildPerlPackage rec {
     pname = "Glib-Object-Introspection";
     version = "0.051";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/X/XA/XAOC/Glib-Object-Introspection-0.051.tar.gz";
+      url = "mirror://cpan/authors/id/X/XA/XAOC/Glib-Object-Introspection-${version}.tar.gz";
       hash = "sha256-ZWlhHcyArBSCx8IiZLGujJw1HUmDUR65psX0ehAVAIk=";
     };
     patches = [
@@ -15012,11 +15012,11 @@ with self;
     };
   };
 
-  GnuPGInterface = buildPerlPackage {
+  GnuPGInterface = buildPerlPackage rec {
     pname = "GnuPG-Interface";
     version = "1.03";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BP/BPS/GnuPG-Interface-1.03.tar.gz";
+      url = "mirror://cpan/authors/id/B/BP/BPS/GnuPG-Interface-${version}.tar.gz";
       hash = "sha256-WvVmMPD6wpDXJCGD9kSaoOAoKfRhHcYrxunps4CPGHo=";
     };
     buildInputs = [
@@ -15037,11 +15037,11 @@ with self;
     };
   };
 
-  GoferTransporthttp = buildPerlPackage {
+  GoferTransporthttp = buildPerlPackage rec {
     pname = "GoferTransport-http";
     version = "1.017";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TI/TIMB/GoferTransport-http-1.017.tar.gz";
+      url = "mirror://cpan/authors/id/T/TI/TIMB/GoferTransport-http-${version}.tar.gz";
       hash = "sha256-9z7/4+p6+hkHzol3yHOHq7DUQE+FpySuJjeymnMVSps=";
     };
     propagatedBuildInputs = [
@@ -15059,11 +15059,11 @@ with self;
     };
   };
 
-  GooCanvas = buildPerlPackage {
+  GooCanvas = buildPerlPackage rec {
     pname = "Goo-Canvas";
     version = "0.06";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/Y/YE/YEWENBIN/Goo-Canvas-0.06.tar.gz";
+      url = "mirror://cpan/authors/id/Y/YE/YEWENBIN/Goo-Canvas-${version}.tar.gz";
       hash = "sha256-DFiMUH7tXmLRLtHMHkkcb/Oh9ZxPs9Q14UIUs3qzklE=";
     };
     propagatedBuildInputs = [
@@ -15081,11 +15081,11 @@ with self;
     };
   };
 
-  GooCanvas2 = buildPerlPackage {
+  GooCanvas2 = buildPerlPackage rec {
     pname = "GooCanvas2";
     version = "0.06";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PE/PERLMAX/GooCanvas2-0.06.tar.gz";
+      url = "mirror://cpan/authors/id/P/PE/PERLMAX/GooCanvas2-${version}.tar.gz";
       hash = "sha256-4kyHhz4ZBj3U1eLHCcqs+MCuiIEEQ5W7hl3CtP3WO1A=";
     };
     buildInputs = [ pkgs.gtk3 ];
@@ -15122,11 +15122,11 @@ with self;
     };
   };
 
-  GoogleProtocolBuffers = buildPerlPackage {
+  GoogleProtocolBuffers = buildPerlPackage rec {
     pname = "Google-ProtocolBuffers";
     version = "0.12";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SA/SAXJAZMAN/protobuf/Google-ProtocolBuffers-0.12.tar.gz";
+      url = "mirror://cpan/authors/id/S/SA/SAXJAZMAN/protobuf/Google-ProtocolBuffers-${version}.tar.gz";
       hash = "sha256-s4RJxguaJxLd5IFIXMerA7KgrBw/1ICzhT5BEawpTXE=";
     };
     propagatedBuildInputs = [
@@ -15145,11 +15145,11 @@ with self;
     };
   };
 
-  gotofile = buildPerlPackage {
+  gotofile = buildPerlPackage rec {
     pname = "goto-file";
     version = "0.005";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/EX/EXODIST/goto-file-0.005.tar.gz";
+      url = "mirror://cpan/authors/id/E/EX/EXODIST/goto-file-${version}.tar.gz";
       hash = "sha256-xs3V7kps3L2/MU2SpPmYXbzfnkJYBIyudhJcBSqjH3c=";
     };
     buildInputs = [ Test2Suite ];
@@ -15162,11 +15162,11 @@ with self;
     };
   };
 
-  Graph = buildPerlPackage {
+  Graph = buildPerlPackage rec {
     pname = "Graph";
     version = "0.9727";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETJ/Graph-0.9727.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETJ/Graph-${version}.tar.gz";
       hash = "sha256-OSqJFtyVExq+jJE9/Kx2mEhL9IZrQq9fcEPABi50Iik=";
     };
     propagatedBuildInputs = [
@@ -15182,11 +15182,11 @@ with self;
     };
   };
 
-  GraphicsColor = buildPerlPackage {
+  GraphicsColor = buildPerlPackage rec {
     pname = "Graphics-Color";
     version = "0.31";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GP/GPHAT/Graphics-Color-0.31.tar.gz";
+      url = "mirror://cpan/authors/id/G/GP/GPHAT/Graphics-Color-${version}.tar.gz";
       hash = "sha256-+qj+1bLYDlFgr5duXbIkLAs1VVQs4QQldf9raUWHoz0=";
     };
     buildInputs = [
@@ -15211,11 +15211,11 @@ with self;
     };
   };
 
-  GraphicsTIFF = buildPerlPackage {
+  GraphicsTIFF = buildPerlPackage rec {
     pname = "Graphics-TIFF";
     version = "20";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RA/RATCLIFFE/Graphics-TIFF-20.tar.gz";
+      url = "mirror://cpan/authors/id/R/RA/RATCLIFFE/Graphics-TIFF-${version}.tar.gz";
       hash = "sha256-PlXMIJRl4GQBmiFaUvBf9RBAKX0CA5P+n7PeJ60CDjU=";
     };
     nativeBuildInputs = [ pkgs.pkg-config ];
@@ -15239,11 +15239,11 @@ with self;
     };
   };
 
-  GraphicsToolkitColor = buildPerlPackage {
+  GraphicsToolkitColor = buildPerlPackage rec {
     pname = "Graphics-Toolkit-Color";
     version = "1.71";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/L/LI/LICHTKIND/Graphics-Toolkit-Color-1.71.tar.gz";
+      url = "mirror://cpan/authors/id/L/LI/LICHTKIND/Graphics-Toolkit-Color-${version}.tar.gz";
       hash = "sha256-NOiLb2hY9H2ZYQHxWC8esA23+G4Snl8dYb9/m922LvI=";
     };
     buildInputs = [ TestWarn ];
@@ -15256,11 +15256,11 @@ with self;
     };
   };
 
-  GraphViz = buildPerlPackage {
+  GraphViz = buildPerlPackage rec {
     pname = "GraphViz";
     version = "2.26";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETJ/GraphViz-2.26.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETJ/GraphViz-${version}.tar.gz";
       hash = "sha256-ml0lILMmK/MEdSct12SkRfjn+TG++Ivg49O/9EXacyg=";
     };
 
@@ -15283,11 +15283,11 @@ with self;
     };
   };
 
-  GraphViz2 = buildPerlPackage {
+  GraphViz2 = buildPerlPackage rec {
     pname = "GraphViz2";
     version = "2.67";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETJ/GraphViz2-2.67.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETJ/GraphViz2-${version}.tar.gz";
       hash = "sha256-h8hcbt/86k+W5rSAD2+VEq6rGeuNOzSDAachMxvLhYA=";
     };
 
@@ -15320,11 +15320,11 @@ with self;
     };
   };
 
-  grepmail = buildPerlPackage {
+  grepmail = buildPerlPackage rec {
     pname = "grepmail";
     version = "5.3111";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DC/DCOPPIT/grepmail-5.3111.tar.gz";
+      url = "mirror://cpan/authors/id/D/DC/DCOPPIT/grepmail-${version}.tar.gz";
       hash = "sha256-0JhOP3ob4XrgFFdfcMFngVGlvMliIYXcWgUstjJxp2E=";
     };
     buildInputs = [
@@ -15347,11 +15347,11 @@ with self;
     };
   };
 
-  GrowlGNTP = buildPerlModule {
+  GrowlGNTP = buildPerlModule rec {
     pname = "Growl-GNTP";
     version = "0.21";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MATTN/Growl-GNTP-0.21.tar.gz";
+      url = "mirror://cpan/authors/id/M/MA/MATTN/Growl-GNTP-${version}.tar.gz";
       hash = "sha256-KHl/jkJ0BnIFhMr9EOeAp47CtWnFVaGHQ9dFU9X1CD8=";
     };
     buildInputs = [ ModuleBuildTiny ];
@@ -15368,11 +15368,11 @@ with self;
     };
   };
 
-  GSSAPI = buildPerlPackage {
+  GSSAPI = buildPerlPackage rec {
     pname = "GSSAPI";
     version = "0.28";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/A/AG/AGROLMS/GSSAPI-0.28.tar.gz";
+      url = "mirror://cpan/authors/id/A/AG/AGROLMS/GSSAPI-${version}.tar.gz";
       hash = "sha256-fY8se2F2L7TsctLsKBKQ8vh/nH0pgnPaRSVDKmXncNY=";
     };
     propagatedBuildInputs = [ pkgs.krb5.dev ];
@@ -15393,11 +15393,11 @@ with self;
     };
   };
 
-  Gtk2 = buildPerlPackage {
+  Gtk2 = buildPerlPackage rec {
     pname = "Gtk2";
     version = "1.24993";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/X/XA/XAOC/Gtk2-1.24993.tar.gz";
+      url = "mirror://cpan/authors/id/X/XA/XAOC/Gtk2-${version}.tar.gz";
       hash = "sha256-ScRDdDsu7+EadoACck9/akxI78lP8806VZ+357aTyWc=";
     };
 
@@ -15421,11 +15421,11 @@ with self;
     };
   };
 
-  Gtk2TrayIcon = buildPerlPackage {
+  Gtk2TrayIcon = buildPerlPackage rec {
     pname = "Gtk2-TrayIcon";
     version = "0.07";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/X/XA/XAOC/Gtk2-TrayIcon-0.07.tar.gz";
+      url = "mirror://cpan/authors/id/X/XA/XAOC/Gtk2-TrayIcon-${version}.tar.gz";
       hash = "sha256-OfwrmabmE9qeqXfYy1MD+l4H5poVJIk03hIXqXuWRVQ=";
     };
     propagatedBuildInputs = [
@@ -15439,11 +15439,11 @@ with self;
     };
   };
 
-  Gtk2AppIndicator = buildPerlPackage {
+  Gtk2AppIndicator = buildPerlPackage rec {
     pname = "Gtk2-AppIndicator";
     version = "0.15";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/O/OE/OESTERHOL/Gtk2-AppIndicator-0.15.tar.gz";
+      url = "mirror://cpan/authors/id/O/OE/OESTERHOL/Gtk2-AppIndicator-${version}.tar.gz";
       hash = "sha256-olywceIU+4m0RQqkYFAx6uibeWHhSbDW6PSRwZwUqQo=";
     };
     propagatedBuildInputs = [
@@ -15462,11 +15462,11 @@ with self;
     };
   };
 
-  Gtk2ImageView = buildPerlPackage {
+  Gtk2ImageView = buildPerlPackage rec {
     pname = "Gtk2-ImageView";
     version = "0.05";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RA/RATCLIFFE/Gtk2-ImageView-0.05.tar.gz";
+      url = "mirror://cpan/authors/id/R/RA/RATCLIFFE/Gtk2-ImageView-${version}.tar.gz";
       hash = "sha256-CHGGw2k6zxlkUc9ZzIt/XPmnsFq+INMty8uggilT+4A=";
     };
     buildInputs = [
@@ -15484,11 +15484,11 @@ with self;
     };
   };
 
-  Gtk2Unique = buildPerlPackage {
+  Gtk2Unique = buildPerlPackage rec {
     pname = "Gtk2-Unique";
     version = "0.07";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/X/XA/XAOC/Gtk2-Unique-0.07.tar.gz";
+      url = "mirror://cpan/authors/id/X/XA/XAOC/Gtk2-Unique-${version}.tar.gz";
       hash = "sha256-nOX2ikFgC8z31u/eMMBwqxFOk57XqKx8O3rZE5mJGGc=";
     };
     propagatedBuildInputs = [
@@ -15568,11 +15568,11 @@ with self;
     };
   };
 
-  Gtk3SimpleList = buildPerlPackage {
+  Gtk3SimpleList = buildPerlPackage rec {
     pname = "Gtk3-SimpleList";
     version = "0.21";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TV/TVIGNAUD/Gtk3-SimpleList-0.21.tar.gz";
+      url = "mirror://cpan/authors/id/T/TV/TVIGNAUD/Gtk3-SimpleList-${version}.tar.gz";
       hash = "sha256-HURlEAvzvAR0opRppAb9AzVituNzYYgSEAA3KrKtqIQ=";
     };
     propagatedBuildInputs = [ Gtk3 ];
@@ -15583,11 +15583,11 @@ with self;
     };
   };
 
-  Guard = buildPerlPackage {
+  Guard = buildPerlPackage rec {
     pname = "Guard";
     version = "1.023";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/ML/MLEHMANN/Guard-1.023.tar.gz";
+      url = "mirror://cpan/authors/id/M/ML/MLEHMANN/Guard-${version}.tar.gz";
       hash = "sha256-NMTd+R/JPRCQ2G2hTfcG0XWxYQxnNywB4SzpVV1N0dw=";
     };
     meta = {
@@ -15599,11 +15599,11 @@ with self;
     };
   };
 
-  HamAPRSFAP = buildPerlPackage {
+  HamAPRSFAP = buildPerlPackage rec {
     pname = "Ham-APRS-FAP";
     version = "1.21";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/H/HE/HESSU/Ham-APRS-FAP-1.21.tar.gz";
+      url = "mirror://cpan/authors/id/H/HE/HESSU/Ham-APRS-FAP-${version}.tar.gz";
       hash = "sha256-4BtFXUb0RxDbzyG2+oQ/CTWM5g7uHEFBvHTgogTToCA=";
     };
     propagatedBuildInputs = [ DateCalc ];
@@ -15617,11 +15617,11 @@ with self;
     };
   };
 
-  Hailo = buildPerlPackage {
+  Hailo = buildPerlPackage rec {
     pname = "Hailo";
     version = "0.75";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/A/AV/AVAR/Hailo-0.75.tar.gz";
+      url = "mirror://cpan/authors/id/A/AV/AVAR/Hailo-${version}.tar.gz";
       hash = "sha256-u6mcsM+j7oYy3YmQbG5voF/muzZ/IoLoiQnO/Y+RdMI=";
     };
     buildInputs = [
@@ -15671,11 +15671,11 @@ with self;
     };
   };
 
-  HashDiff = buildPerlPackage {
+  HashDiff = buildPerlPackage rec {
     pname = "Hash-Diff";
     version = "0.010";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BO/BOLAV/Hash-Diff-0.010.tar.gz";
+      url = "mirror://cpan/authors/id/B/BO/BOLAV/Hash-Diff-${version}.tar.gz";
       hash = "sha256-vJpKo47JjwqYKJ41q/mhfC8qMjmiIJoymADglwqi4MU=";
     };
     propagatedBuildInputs = [ HashMerge ];
@@ -15690,11 +15690,11 @@ with self;
     };
   };
 
-  HashFlatten = buildPerlPackage {
+  HashFlatten = buildPerlPackage rec {
     pname = "Hash-Flatten";
     version = "1.19";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BB/BBC/Hash-Flatten-1.19.tar.gz";
+      url = "mirror://cpan/authors/id/B/BB/BBC/Hash-Flatten-${version}.tar.gz";
       hash = "sha256-cMbEnYtsRgdGQXpQmO3SoP0x/YuGxUv4SS6FPB9OS5g=";
     };
     buildInputs = [ TestAssertions ];
@@ -15705,11 +15705,11 @@ with self;
     };
   };
 
-  HashMerge = buildPerlPackage {
+  HashMerge = buildPerlPackage rec {
     pname = "Hash-Merge";
     version = "0.302";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/H/HE/HERMES/Hash-Merge-0.302.tar.gz";
+      url = "mirror://cpan/authors/id/H/HE/HERMES/Hash-Merge-${version}.tar.gz";
       hash = "sha256-rgUi92U5YIth3eFGcOeWd+DzkQNoMvcKIfMa3eJThkQ=";
     };
     propagatedBuildInputs = [ CloneChoose ];
@@ -15727,11 +15727,11 @@ with self;
     };
   };
 
-  HashMergeSimple = buildPerlPackage {
+  HashMergeSimple = buildPerlPackage rec {
     pname = "Hash-Merge-Simple";
     version = "0.051";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RO/ROKR/Hash-Merge-Simple-0.051.tar.gz";
+      url = "mirror://cpan/authors/id/R/RO/ROKR/Hash-Merge-Simple-${version}.tar.gz";
       hash = "sha256-HFYyeHPS8E1XInd/BEhj2WiRBGaZd0DVWnVAccYoe3M=";
     };
     buildInputs = [
@@ -15751,11 +15751,11 @@ with self;
     };
   };
 
-  HashMoreUtils = buildPerlPackage {
+  HashMoreUtils = buildPerlPackage rec {
     pname = "Hash-MoreUtils";
     version = "0.06";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RE/REHSACK/Hash-MoreUtils-0.06.tar.gz";
+      url = "mirror://cpan/authors/id/R/RE/REHSACK/Hash-MoreUtils-${version}.tar.gz";
       hash = "sha256-25qPuGfVB1PDgIiaXlQHVlG14IybO3IctyIMCINUfeg=";
     };
     meta = {
@@ -15768,11 +15768,11 @@ with self;
     };
   };
 
-  HashMultiValue = buildPerlPackage {
+  HashMultiValue = buildPerlPackage rec {
     pname = "Hash-MultiValue";
     version = "0.16";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/A/AR/ARISTOTLE/Hash-MultiValue-0.16.tar.gz";
+      url = "mirror://cpan/authors/id/A/AR/ARISTOTLE/Hash-MultiValue-${version}.tar.gz";
       hash = "sha256-Zhgd96po4nhvr2iVyIsYuVyACo5Ob7TAf9F2QQo8c/Q=";
     };
     meta = {
@@ -15785,11 +15785,11 @@ with self;
     };
   };
 
-  HashOrdered = buildPerlPackage {
+  HashOrdered = buildPerlPackage rec {
     pname = "Hash-Ordered";
     version = "0.014";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DA/DAGOLDEN/Hash-Ordered-0.014.tar.gz";
+      url = "mirror://cpan/authors/id/D/DA/DAGOLDEN/Hash-Ordered-${version}.tar.gz";
       hash = "sha256-jcNs15FVrjerij3l/ZEg/7qaMeQJJYwoUp7FJRxZdHs=";
     };
     buildInputs = [
@@ -15804,11 +15804,11 @@ with self;
     };
   };
 
-  HashSafeKeys = buildPerlPackage {
+  HashSafeKeys = buildPerlPackage rec {
     pname = "Hash-SafeKeys";
     version = "0.04";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MO/MOB/Hash-SafeKeys-0.04.tar.gz";
+      url = "mirror://cpan/authors/id/M/MO/MOB/Hash-SafeKeys-${version}.tar.gz";
       hash = "sha256-pSStO/naZ3wfi+bhWXG3ZXVAj3RJI9onZHro8dPDfMw=";
     };
     meta = {
@@ -15820,11 +15820,11 @@ with self;
     };
   };
 
-  HashSharedMem = buildPerlModule {
+  HashSharedMem = buildPerlModule rec {
     pname = "Hash-SharedMem";
     version = "0.005";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/Z/ZE/ZEFRAM/Hash-SharedMem-0.005.tar.gz";
+      url = "mirror://cpan/authors/id/Z/ZE/ZEFRAM/Hash-SharedMem-${version}.tar.gz";
       hash = "sha256-Mkd2gIYC973EStqpN4lTZUVAKakm+mEfMhyb9rlAu14=";
     };
     env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isAarch64 "-mno-outline-atomics";
@@ -15839,11 +15839,11 @@ with self;
     };
   };
 
-  HashStoredIterator = buildPerlModule {
+  HashStoredIterator = buildPerlModule rec {
     pname = "Hash-StoredIterator";
     version = "0.008";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MS/MSCHWERN/Hash-StoredIterator-0.008.tar.gz";
+      url = "mirror://cpan/authors/id/M/MS/MSCHWERN/Hash-StoredIterator-${version}.tar.gz";
       hash = "sha256-ucvE3NgjPo0dfxSB3beaSl+dtxgMs+8CtLy+4F5l6gw=";
     };
     buildInputs = [ Test2Suite ];
@@ -15856,11 +15856,11 @@ with self;
     };
   };
 
-  HashUtilFieldHashCompat = buildPerlPackage {
+  HashUtilFieldHashCompat = buildPerlPackage rec {
     pname = "Hash-Util-FieldHash-Compat";
     version = "0.11";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/Hash-Util-FieldHash-Compat-0.11.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/Hash-Util-FieldHash-Compat-${version}.tar.gz";
       hash = "sha256-ZC5Gp1tTe6EUILMPiwNAPJCgahVFjNgAnzOf6eXzdBs=";
     };
     meta = {
@@ -15872,11 +15872,11 @@ with self;
     };
   };
 
-  HeapFibonacci = buildPerlPackage {
+  HeapFibonacci = buildPerlPackage rec {
     pname = "Heap";
     version = "0.80";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JM/JMM/Heap-0.80.tar.gz";
+      url = "mirror://cpan/authors/id/J/JM/JMM/Heap-${version}.tar.gz";
       hash = "sha256-zNop88kxdq0P3/9N1vXkrJCzcMuksCg4a3NDv2QTm94=";
     };
     meta = {
@@ -15888,11 +15888,11 @@ with self;
     };
   };
 
-  HookLexWrap = buildPerlPackage {
+  HookLexWrap = buildPerlPackage rec {
     pname = "Hook-LexWrap";
     version = "0.26";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/Hook-LexWrap-0.26.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/Hook-LexWrap-${version}.tar.gz";
       hash = "sha256-tgvcX5j5T5KUsGre+CsdmW2hktXxg/n0NLYQ/RE37C0=";
     };
     buildInputs = [ pkgs.unzip ];
@@ -15906,11 +15906,11 @@ with self;
     };
   };
 
-  HTMLClean = buildPerlPackage {
+  HTMLClean = buildPerlPackage rec {
     pname = "HTML-Clean";
     version = "1.4";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/A/AZ/AZJADFTRE/HTML-Clean-1.4.tar.gz";
+      url = "mirror://cpan/authors/id/A/AZ/AZJADFTRE/HTML-Clean-${version}.tar.gz";
       hash = "sha256-pn1KvadR/DxrSjUYU3eoi8pbZRxgszN5gEtOkKF4hwY=";
     };
     meta = {
@@ -15923,11 +15923,11 @@ with self;
     };
   };
 
-  HTMLElementExtended = buildPerlPackage {
+  HTMLElementExtended = buildPerlPackage rec {
     pname = "HTML-Element-Extended";
     version = "1.18";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MS/MSISK/HTML-Element-Extended-1.18.tar.gz";
+      url = "mirror://cpan/authors/id/M/MS/MSISK/HTML-Element-Extended-${version}.tar.gz";
       hash = "sha256-8+8a8Qjyf+8V6+xmR58lHOCKpJvQCwRiycgMhrS2sys=";
     };
     propagatedBuildInputs = [ HTMLTree ];
@@ -15940,11 +15940,11 @@ with self;
     };
   };
 
-  HTMLEscape = buildPerlModule {
+  HTMLEscape = buildPerlModule rec {
     pname = "HTML-Escape";
     version = "1.11";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TO/TOKUHIROM/HTML-Escape-1.11.tar.gz";
+      url = "mirror://cpan/authors/id/T/TO/TOKUHIROM/HTML-Escape-${version}.tar.gz";
       hash = "sha256-Wl7viWUA0epsJKkIXs++mkOr7mjPxmwD+InSostoml0=";
     };
     buildInputs = [
@@ -15961,11 +15961,11 @@ with self;
     };
   };
 
-  HTMLFromANSI = buildPerlPackage {
+  HTMLFromANSI = buildPerlPackage rec {
     pname = "HTML-FromANSI";
     version = "2.03";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/N/NU/NUFFIN/HTML-FromANSI-2.03.tar.gz";
+      url = "mirror://cpan/authors/id/N/NU/NUFFIN/HTML-FromANSI-${version}.tar.gz";
       hash = "sha256-IXdjRe1wGywEx7CTgK+UP5mEzH+ZYkCHrqRdtfwJw1k=";
     };
     propagatedBuildInputs = [
@@ -15982,11 +15982,11 @@ with self;
     };
   };
 
-  HTMLForm = buildPerlPackage {
+  HTMLForm = buildPerlPackage rec {
     pname = "HTML-Form";
     version = "6.11";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SI/SIMBABQUE/HTML-Form-6.11.tar.gz";
+      url = "mirror://cpan/authors/id/S/SI/SIMBABQUE/HTML-Form-${version}.tar.gz";
       hash = "sha256-Q7+qcIc5NIfS1RJhoap/b4Gpex2P73pI/PbvMrFtZFQ=";
     };
     buildInputs = [ TestWarnings ];
@@ -16004,11 +16004,11 @@ with self;
     };
   };
 
-  HTMLFormatter = buildPerlPackage {
+  HTMLFormatter = buildPerlPackage rec {
     pname = "HTML-Formatter";
     version = "2.16";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/N/NI/NIGELM/HTML-Formatter-2.16.tar.gz";
+      url = "mirror://cpan/authors/id/N/NI/NIGELM/HTML-Formatter-${version}.tar.gz";
       hash = "sha256-ywoN2Kpei6nKIUzkUb9N8zqgnBPpB+jTCC3a/rMBUcw=";
     };
     buildInputs = [
@@ -16029,11 +16029,11 @@ with self;
     };
   };
 
-  HTMLFormatExternal = buildPerlPackage {
+  HTMLFormatExternal = buildPerlPackage rec {
     pname = "HTML-FormatExternal";
     version = "26";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/K/KR/KRYDE/HTML-FormatExternal-26.tar.gz";
+      url = "mirror://cpan/authors/id/K/KR/KRYDE/HTML-FormatExternal-${version}.tar.gz";
       hash = "sha256-PFnyM9CxBoaoWu0MmUARzsaGJtoBKN6pC1xP3BdGz8M=";
     };
     propagatedBuildInputs = [
@@ -16048,11 +16048,11 @@ with self;
     };
   };
 
-  HTMLFormatTextWithLinks = buildPerlModule {
+  HTMLFormatTextWithLinks = buildPerlModule rec {
     pname = "HTML-FormatText-WithLinks";
     version = "0.15";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/ST/STRUAN/HTML-FormatText-WithLinks-0.15.tar.gz";
+      url = "mirror://cpan/authors/id/S/ST/STRUAN/HTML-FormatText-WithLinks-${version}.tar.gz";
       hash = "sha256-f8wat561j7l9Q+W90U4heRolCiBJmJGMYtahcRMYM7E=";
     };
     propagatedBuildInputs = [ HTMLFormatter ];
@@ -16065,11 +16065,11 @@ with self;
     };
   };
 
-  HTMLFormatTextWithLinksAndTables = buildPerlPackage {
+  HTMLFormatTextWithLinksAndTables = buildPerlPackage rec {
     pname = "HTML-FormatText-WithLinks-AndTables";
     version = "0.07";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DA/DALEEVANS/HTML-FormatText-WithLinks-AndTables-0.07.tar.gz";
+      url = "mirror://cpan/authors/id/D/DA/DALEEVANS/HTML-FormatText-WithLinks-AndTables-${version}.tar.gz";
       hash = "sha256-gJ7i8RcFcGszxUMStce+5nSDjyvqrtr4y5RecCquObY=";
     };
     propagatedBuildInputs = [ HTMLFormatTextWithLinks ];
@@ -16082,11 +16082,11 @@ with self;
     };
   };
 
-  HTMLFormFu = buildPerlPackage {
+  HTMLFormFu = buildPerlPackage rec {
     pname = "HTML-FormFu";
     version = "2.07";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CF/CFRANKS/HTML-FormFu-2.07.tar.gz";
+      url = "mirror://cpan/authors/id/C/CF/CFRANKS/HTML-FormFu-${version}.tar.gz";
       hash = "sha256-Ty8Bf3qHVPu26RIGyI7RPHVqFOO+oXgYjDuXdGNm6zI=";
     };
     buildInputs = [
@@ -16126,11 +16126,11 @@ with self;
     };
   };
 
-  HTMLFormFuMultiForm = buildPerlPackage {
+  HTMLFormFuMultiForm = buildPerlPackage rec {
     pname = "HTML-FormFu-MultiForm";
     version = "1.03";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/N/NI/NIGELM/HTML-FormFu-MultiForm-1.03.tar.gz";
+      url = "mirror://cpan/authors/id/N/NI/NIGELM/HTML-FormFu-MultiForm-${version}.tar.gz";
       hash = "sha256-NvAM12u4luTaCd0rsOXYkGZ/cMePVCUa9NJYyCFJFZ8=";
     };
     propagatedBuildInputs = [
@@ -16148,11 +16148,11 @@ with self;
     };
   };
 
-  HTMLFormHandler = buildPerlPackage {
+  HTMLFormHandler = buildPerlPackage rec {
     pname = "HTML-FormHandler";
     version = "0.40068";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GS/GSHANK/HTML-FormHandler-0.40068.tar.gz";
+      url = "mirror://cpan/authors/id/G/GS/GSHANK/HTML-FormHandler-${version}.tar.gz";
       hash = "sha256-63t43aMSV1LMi8wDltOXf70o2jPS1ExQQq1tNdbN6Cc=";
     };
     # a single test is failing on perl 5.20
@@ -16187,11 +16187,11 @@ with self;
     };
   };
 
-  HTMLGumbo = buildPerlModule {
+  HTMLGumbo = buildPerlModule rec {
     pname = "HTML-Gumbo";
     version = "0.18";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RU/RUZ/HTML-Gumbo-0.18.tar.gz";
+      url = "mirror://cpan/authors/id/R/RU/RUZ/HTML-Gumbo-${version}.tar.gz";
       hash = "sha256-v1C2HCRlbMP8lYYC2AqcfQFyR6842Nv6Dp3sW3VCXV8=";
     };
     propagatedBuildInputs = [ AlienLibGumbo ];
@@ -16204,11 +16204,11 @@ with self;
     };
   };
 
-  HTMLMason = buildPerlPackage {
+  HTMLMason = buildPerlPackage rec {
     pname = "HTML-Mason";
     version = "1.60";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DR/DROLSKY/HTML-Mason-1.60.tar.gz";
+      url = "mirror://cpan/authors/id/D/DR/DROLSKY/HTML-Mason-${version}.tar.gz";
       hash = "sha256-qgu9WmtjxiyJVfjFXsCF43DXktZSZrbDtcXweIu8d+Y=";
     };
     buildInputs = [ TestDeep ];
@@ -16229,11 +16229,11 @@ with self;
     };
   };
 
-  HTMLMasonPSGIHandler = buildPerlPackage {
+  HTMLMasonPSGIHandler = buildPerlPackage rec {
     pname = "HTML-Mason-PSGIHandler";
     version = "0.53";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RU/RUZ/HTML-Mason-PSGIHandler-0.53.tar.gz";
+      url = "mirror://cpan/authors/id/R/RU/RUZ/HTML-Mason-PSGIHandler-${version}.tar.gz";
       hash = "sha256-6v18dlXfqCYd80RrkxooPTAwaHe4OsRnHEnP906n8As=";
     };
     buildInputs = [ Plack ];
@@ -16251,11 +16251,11 @@ with self;
     };
   };
 
-  HTMLParser = buildPerlPackage {
+  HTMLParser = buildPerlPackage rec {
     pname = "HTML-Parser";
     version = "3.81";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/O/OA/OALDERS/HTML-Parser-3.81.tar.gz";
+      url = "mirror://cpan/authors/id/O/OA/OALDERS/HTML-Parser-${version}.tar.gz";
       hash = "sha256-wJEKXI+S+IF+3QbM/SJLocLr6MEPVR8DJYeh/IPWL/I=";
     };
     propagatedBuildInputs = [
@@ -16272,11 +16272,11 @@ with self;
     };
   };
 
-  HTMLTagCloud = buildPerlModule {
+  HTMLTagCloud = buildPerlModule rec {
     pname = "HTML-TagCloud";
     version = "0.38";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RO/ROBERTSD/HTML-TagCloud-0.38.tar.gz";
+      url = "mirror://cpan/authors/id/R/RO/ROBERTSD/HTML-TagCloud-${version}.tar.gz";
       hash = "sha256-SYCZRy3vhmtEi/YvQYLfrfWUcuE/JMuGZKZxynm2cBU=";
     };
     meta = {
@@ -16288,11 +16288,11 @@ with self;
     };
   };
 
-  HTMLQuoted = buildPerlPackage {
+  HTMLQuoted = buildPerlPackage rec {
     pname = "HTML-Quoted";
     version = "0.04";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TS/TSIBLEY/HTML-Quoted-0.04.tar.gz";
+      url = "mirror://cpan/authors/id/T/TS/TSIBLEY/HTML-Quoted-${version}.tar.gz";
       hash = "sha256-i0HzE/3BgS8C9vbDfVjyEshP3PeCf3/UsDCQfzncZQw=";
     };
     propagatedBuildInputs = [ HTMLParser ];
@@ -16305,11 +16305,11 @@ with self;
     };
   };
 
-  HTMLRewriteAttributes = buildPerlPackage {
+  HTMLRewriteAttributes = buildPerlPackage rec {
     pname = "HTML-RewriteAttributes";
-    version = "0.05";
+    version = "0.06";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BP/BPS/HTML-RewriteAttributes-0.06.tar.gz";
+      url = "mirror://cpan/authors/id/B/BP/BPS/HTML-RewriteAttributes-${version}.tar.gz";
       hash = "sha256-vGQgAmEUL5pffgeG3FqySmMwvBm9Hj6btLbXwxYhtyI=";
     };
     propagatedBuildInputs = [ HTMLParser ];
@@ -16322,11 +16322,11 @@ with self;
     };
   };
 
-  HTMLSelectorXPath = buildPerlPackage {
+  HTMLSelectorXPath = buildPerlPackage rec {
     pname = "HTML-Selector-XPath";
     version = "0.28";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CO/CORION/HTML-Selector-XPath-0.28.tar.gz";
+      url = "mirror://cpan/authors/id/C/CO/CORION/HTML-Selector-XPath-${version}.tar.gz";
       hash = "sha256-QycX8D7Szz1kETDP09ShU/Ca1PhW2gB4E3kv4LLljQ8=";
     };
     buildInputs = [ TestBase ];
@@ -16339,11 +16339,11 @@ with self;
     };
   };
 
-  HTMLScrubber = buildPerlPackage {
+  HTMLScrubber = buildPerlPackage rec {
     pname = "HTML-Scrubber";
     version = "0.19";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/N/NI/NIGELM/HTML-Scrubber-0.19.tar.gz";
+      url = "mirror://cpan/authors/id/N/NI/NIGELM/HTML-Scrubber-${version}.tar.gz";
       hash = "sha256-rihVePhWX5FUxj5CNHBLV7aDX3ei+C/+ckiZ1FMmK7E=";
     };
     propagatedBuildInputs = [ HTMLParser ];
@@ -16360,11 +16360,11 @@ with self;
     };
   };
 
-  HTMLStripScripts = buildPerlPackage {
+  HTMLStripScripts = buildPerlPackage rec {
     pname = "HTML-StripScripts";
     version = "1.06";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DR/DRTECH/HTML-StripScripts-1.06.tar.gz";
+      url = "mirror://cpan/authors/id/D/DR/DRTECH/HTML-StripScripts-${version}.tar.gz";
       hash = "sha256-Iiv7fsH9+kZeMto9xKvtLtxzZLvhno48UTx9WFsBCa0=";
     };
     meta = {
@@ -16376,11 +16376,11 @@ with self;
     };
   };
 
-  HTMLStripScriptsParser = buildPerlPackage {
+  HTMLStripScriptsParser = buildPerlPackage rec {
     pname = "HTML-StripScripts-Parser";
     version = "1.03";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DR/DRTECH/HTML-StripScripts-Parser-1.03.tar.gz";
+      url = "mirror://cpan/authors/id/D/DR/DRTECH/HTML-StripScripts-Parser-${version}.tar.gz";
       hash = "sha256-R4waTkbrd/p7zpa6KIFo8LmMJ/JQ4A3GMSNlCBrtNAc=";
     };
     propagatedBuildInputs = [
@@ -16396,11 +16396,11 @@ with self;
     };
   };
 
-  HTMLTableExtract = buildPerlPackage {
+  HTMLTableExtract = buildPerlPackage rec {
     pname = "HTML-TableExtract";
     version = "2.15";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MS/MSISK/HTML-TableExtract-2.15.tar.gz";
+      url = "mirror://cpan/authors/id/M/MS/MSISK/HTML-TableExtract-${version}.tar.gz";
       hash = "sha256-hsWcnVjaPKF02l5i9aD7AvTaArGx4B355dFLtl5MPs8=";
     };
     preCheck = ''
@@ -16417,11 +16417,11 @@ with self;
     };
   };
 
-  HTMLTagset = buildPerlPackage {
+  HTMLTagset = buildPerlPackage rec {
     pname = "HTML-Tagset";
     version = "3.20";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PE/PETDANCE/HTML-Tagset-3.20.tar.gz";
+      url = "mirror://cpan/authors/id/P/PE/PETDANCE/HTML-Tagset-${version}.tar.gz";
       hash = "sha256-rbF9rJ42zQEfUkOIHJc5QX/RAvznYPjeTpvkxxMRCOI=";
     };
     meta = {
@@ -16433,11 +16433,11 @@ with self;
     };
   };
 
-  HTMLTemplate = buildPerlPackage {
+  HTMLTemplate = buildPerlPackage rec {
     pname = "HTML-Template";
     version = "2.97";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SA/SAMTREGAR/HTML-Template-2.97.tar.gz";
+      url = "mirror://cpan/authors/id/S/SA/SAMTREGAR/HTML-Template-${version}.tar.gz";
       hash = "sha256-ZUevYfOqhXk/hhYZCTjWd9eZX7O3IMFiWAQLyTXiEp8=";
     };
     propagatedBuildInputs = [ CGI ];
@@ -16451,11 +16451,11 @@ with self;
     };
   };
 
-  HTMLTidy = buildPerlPackage {
+  HTMLTidy = buildPerlPackage rec {
     pname = "HTML-Tidy";
     version = "1.60";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PE/PETDANCE/HTML-Tidy-1.60.tar.gz";
+      url = "mirror://cpan/authors/id/P/PE/PETDANCE/HTML-Tidy-${version}.tar.gz";
       hash = "sha256-vPv2XWh/jmcs9gyYIbzWXV6McqeCcrZ7sKwcaZoT18c=";
     };
 
@@ -16472,11 +16472,11 @@ with self;
     };
   };
 
-  HTMLTiny = buildPerlPackage {
+  HTMLTiny = buildPerlPackage rec {
     pname = "HTML-Tiny";
     version = "1.08";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/A/AR/ARISTOTLE/HTML-Tiny-1.08.tar.gz";
+      url = "mirror://cpan/authors/id/A/AR/ARISTOTLE/HTML-Tiny-${version}.tar.gz";
       hash = "sha256-DwHfDJ/ICz2dooi6q/jApTdHRE964euWAOevxKPc/rU=";
     };
     meta = {
@@ -16488,11 +16488,11 @@ with self;
     };
   };
 
-  HTMLTokeParserSimple = buildPerlModule {
+  HTMLTokeParserSimple = buildPerlModule rec {
     pname = "HTML-TokeParser-Simple";
     version = "3.16";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/O/OV/OVID/HTML-TokeParser-Simple-3.16.tar.gz";
+      url = "mirror://cpan/authors/id/O/OV/OVID/HTML-TokeParser-Simple-${version}.tar.gz";
       hash = "sha256-7RETXGg55uDq+WlS5qw1Oi8i67QKchZZZx5dLcwOSp0=";
     };
     propagatedBuildInputs = [
@@ -16508,11 +16508,11 @@ with self;
     };
   };
 
-  HTMLTree = buildPerlModule {
+  HTMLTree = buildPerlModule rec {
     pname = "HTML-Tree";
     version = "5.07";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/K/KE/KENTNL/HTML-Tree-5.07.tar.gz";
+      url = "mirror://cpan/authors/id/K/KE/KENTNL/HTML-Tree-${version}.tar.gz";
       hash = "sha256-8DdNuEcxwgS4bB1bkJdf7w0wqGvZ3vkZND5VTjGp278=";
     };
     buildInputs = [ TestFatal ];
@@ -16527,11 +16527,11 @@ with self;
     };
   };
 
-  HTMLTreeBuilderXPath = buildPerlPackage {
+  HTMLTreeBuilderXPath = buildPerlPackage rec {
     pname = "HTML-TreeBuilder-XPath";
     version = "0.14";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MI/MIROD/HTML-TreeBuilder-XPath-0.14.tar.gz";
+      url = "mirror://cpan/authors/id/M/MI/MIROD/HTML-TreeBuilder-XPath-${version}.tar.gz";
       hash = "sha256-Jeu9skRKClma5eekV9deCe/N8yZqXFcAsUA8y3SIpPM=";
     };
     propagatedBuildInputs = [
@@ -16547,11 +16547,11 @@ with self;
     };
   };
 
-  HTMLWidget = buildPerlPackage {
+  HTMLWidget = buildPerlPackage rec {
     pname = "HTML-Widget";
     version = "1.11";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CF/CFRANKS/HTML-Widget-1.11.tar.gz";
+      url = "mirror://cpan/authors/id/C/CF/CFRANKS/HTML-Widget-${version}.tar.gz";
       hash = "sha256-vkLfQFWSXOalob818eB60SvEP2VJ91JJAuozMFoOggs=";
     };
     doCheck = false;
@@ -16574,11 +16574,11 @@ with self;
     };
   };
 
-  HTTPAcceptLanguage = buildPerlModule {
+  HTTPAcceptLanguage = buildPerlModule rec {
     pname = "HTTP-AcceptLanguage";
     version = "0.02";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/Y/YA/YAPPO/HTTP-AcceptLanguage-0.02.tar.gz";
+      url = "mirror://cpan/authors/id/Y/YA/YAPPO/HTTP-AcceptLanguage-${version}.tar.gz";
       hash = "sha256-LmBfVk7J66tlVI/17sk/nF3qvv7XBzpyneCuKE5OQq8=";
     };
     buildInputs = [ ModuleBuildTiny ];
@@ -16592,11 +16592,11 @@ with self;
     };
   };
 
-  HTTPBody = buildPerlPackage {
+  HTTPBody = buildPerlPackage rec {
     pname = "HTTP-Body";
     version = "1.23";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GE/GETTY/HTTP-Body-1.23.tar.gz";
+      url = "mirror://cpan/authors/id/G/GE/GETTY/HTTP-Body-${version}.tar.gz";
       hash = "sha256-7OmB9BYWNaL7piFdAlcZXlOMTyNDhFMFAd/bahvY1jY=";
     };
     buildInputs = [ TestDeep ];
@@ -16610,11 +16610,11 @@ with self;
     };
   };
 
-  HTTPCookieJar = buildPerlPackage {
+  HTTPCookieJar = buildPerlPackage rec {
     pname = "HTTP-CookieJar";
     version = "0.014";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DA/DAGOLDEN/HTTP-CookieJar-0.014.tar.gz";
+      url = "mirror://cpan/authors/id/D/DA/DAGOLDEN/HTTP-CookieJar-${version}.tar.gz";
       hash = "sha256-cJTqXJH1NtJjuF6Dq06alj4RxECM4I7K5VP6nAzEfnM=";
     };
     propagatedBuildInputs = [ HTTPDate ];
@@ -16632,11 +16632,11 @@ with self;
     };
   };
 
-  HTTPCookies = buildPerlPackage {
+  HTTPCookies = buildPerlPackage rec {
     pname = "HTTP-Cookies";
     version = "6.10";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/O/OA/OALDERS/HTTP-Cookies-6.10.tar.gz";
+      url = "mirror://cpan/authors/id/O/OA/OALDERS/HTTP-Cookies-${version}.tar.gz";
       hash = "sha256-4282Yzxc5rXkuHb/z3R4fMXv4HNt1/SHvdc8FPC9cAc=";
     };
     propagatedBuildInputs = [ HTTPMessage ];
@@ -16650,11 +16650,11 @@ with self;
     };
   };
 
-  HTTPDaemon = buildPerlPackage {
+  HTTPDaemon = buildPerlPackage rec {
     pname = "HTTP-Daemon";
     version = "6.16";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/O/OA/OALDERS/HTTP-Daemon-6.16.tar.gz";
+      url = "mirror://cpan/authors/id/O/OA/OALDERS/HTTP-Daemon-${version}.tar.gz";
       hash = "sha256-s40JJyXm+k4MTcKkfhVwcEkbr6Db4Wx4o1joBqp+Fz0=";
     };
     buildInputs = [
@@ -16673,11 +16673,11 @@ with self;
     };
   };
 
-  HTTPDaemonSSL = buildPerlPackage {
+  HTTPDaemonSSL = buildPerlPackage rec {
     pname = "HTTP-Daemon-SSL";
     version = "1.05-01-5";
     src = fetchurl {
-      url = "https://salsa.debian.org/perl-team/modules/packages/libhttp-daemon-ssl-perl/-/archive/debian/1.05-01-5/libhttp-daemon-ssl-perl-debian-1.05-01-5.tar.gz";
+      url = "https://salsa.debian.org/perl-team/modules/packages/libhttp-daemon-ssl-perl/-/archive/debian/${version}/libhttp-daemon-ssl-perl-debian-${version}.tar.gz";
       hash = "sha256-2J4W3SAPgktQ8N+CTSm9fddaUlfzq074sj14fe5zHVc=";
     };
     patches = [
@@ -16685,22 +16685,22 @@ with self;
       # https://sources.debian.org/patches/libhttp-daemon-ssl-perl/1.05-01-5/
       (fetchpatch2 {
         name = "testmodule.diff";
-        url = "https://sources.debian.org/data/main/libh/libhttp-daemon-ssl-perl/1.05-01-5/debian/patches/testmodule.diff";
+        url = "https://sources.debian.org/data/main/libh/libhttp-daemon-ssl-perl/${version}/debian/patches/testmodule.diff";
         hash = "sha256-pVPtQLlMYr7Bm8QprJbCyfY+6SyZ/v7uuqvX3k/GnGs=";
       })
       (fetchpatch2 {
         name = "testpost.diff";
-        url = "https://sources.debian.org/data/main/libh/libhttp-daemon-ssl-perl/1.05-01-5/debian/patches/testpost.diff";
+        url = "https://sources.debian.org/data/main/libh/libhttp-daemon-ssl-perl/${version}/debian/patches/testpost.diff";
         hash = "sha256-clI4u2uYGPow8k3YjnjQFam5IK/xlW8SsJvJ/pwMm4o=";
       })
       (fetchpatch2 {
         name = "IO-Socket-SSL_2.078.patch";
-        url = "https://sources.debian.org/data/main/libh/libhttp-daemon-ssl-perl/1.05-01-5/debian/patches/IO-Socket-SSL_2.078.patch";
+        url = "https://sources.debian.org/data/main/libh/libhttp-daemon-ssl-perl/${version}/debian/patches/IO-Socket-SSL_2.078.patch";
         hash = "sha256-EoZPj7mlDm+KKAuXTdIhlyWAFjG9H8tqeZj42ZwV4no=";
       })
       (fetchpatch2 {
         name = "IO-Socket-SSL_2.079.patch";
-        url = "https://sources.debian.org/data/main/libh/libhttp-daemon-ssl-perl/1.05-01-5/debian/patches/IO-Socket-SSL_2.079.patch";
+        url = "https://sources.debian.org/data/main/libh/libhttp-daemon-ssl-perl/${version}/debian/patches/IO-Socket-SSL_2.079.patch";
         hash = "sha256-xT533707i+ZCn1/qDZJU/oW8j+Sk8WWbIPulddJPb1w=";
       })
     ];
@@ -16719,11 +16719,11 @@ with self;
     };
   };
 
-  HTTPDate = buildPerlPackage {
+  HTTPDate = buildPerlPackage rec {
     pname = "HTTP-Date";
     version = "6.06";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/O/OA/OALDERS/HTTP-Date-6.06.tar.gz";
+      url = "mirror://cpan/authors/id/O/OA/OALDERS/HTTP-Date-${version}.tar.gz";
       hash = "sha256-e2hRkcasw+dz0fwCyV7h+frpT3d4MXX154wYHMktK1I=";
     };
     propagatedBuildInputs = [ TimeDate ];
@@ -16737,11 +16737,11 @@ with self;
     };
   };
 
-  HTTPEntityParser = buildPerlModule {
+  HTTPEntityParser = buildPerlModule rec {
     pname = "HTTP-Entity-Parser";
     version = "0.25";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/K/KA/KAZEBURO/HTTP-Entity-Parser-0.25.tar.gz";
+      url = "mirror://cpan/authors/id/K/KA/KAZEBURO/HTTP-Entity-Parser-${version}.tar.gz";
       hash = "sha256-OozQ2Muj0XzYwE7oLXNB36okfb3ZSknrlLU/aeSD7Do=";
     };
     propagatedBuildInputs = [
@@ -16765,11 +16765,11 @@ with self;
     };
   };
 
-  HTTPDAV = buildPerlPackage {
+  HTTPDAV = buildPerlPackage rec {
     pname = "HTTP-DAV";
     version = "0.49";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CO/COSIMO/HTTP-DAV-0.49.tar.gz";
+      url = "mirror://cpan/authors/id/C/CO/COSIMO/HTTP-DAV-${version}.tar.gz";
       hash = "sha256-MzOd+ewQbeN9hgnP0NPAg8z7sGwWxlG1s4UaVtF6lXw=";
     };
     propagatedBuildInputs = [ XMLDOM ];
@@ -16783,11 +16783,11 @@ with self;
     };
   };
 
-  HTTPHeadersActionPack = buildPerlPackage {
+  HTTPHeadersActionPack = buildPerlPackage rec {
     pname = "HTTP-Headers-ActionPack";
     version = "0.09";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DR/DROLSKY/HTTP-Headers-ActionPack-0.09.tar.gz";
+      url = "mirror://cpan/authors/id/D/DR/DROLSKY/HTTP-Headers-ActionPack-${version}.tar.gz";
       hash = "sha256-x4ERq4V+SMaYJJA9S2zoKT/v/GtdZw21UKdn+FOsx9o=";
     };
     buildInputs = [
@@ -16810,11 +16810,11 @@ with self;
     };
   };
 
-  HTTPHeadersFast = buildPerlModule {
+  HTTPHeadersFast = buildPerlModule rec {
     pname = "HTTP-Headers-Fast";
     version = "0.22";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TO/TOKUHIROM/HTTP-Headers-Fast-0.22.tar.gz";
+      url = "mirror://cpan/authors/id/T/TO/TOKUHIROM/HTTP-Headers-Fast-${version}.tar.gz";
       hash = "sha256-zEMdtoSW3YhNtLwMC3ESwfSk8dxoxPWjyqdXoedIG0g=";
     };
     buildInputs = [
@@ -16832,11 +16832,11 @@ with self;
     };
   };
 
-  HTTPLite = buildPerlPackage {
+  HTTPLite = buildPerlPackage rec {
     pname = "HTTP-Lite";
     version = "2.44";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/N/NE/NEILB/HTTP-Lite-2.44.tar.gz";
+      url = "mirror://cpan/authors/id/N/NE/NEILB/HTTP-Lite-${version}.tar.gz";
       hash = "sha256-OOQ9eRHPwU46OPA4K2zHptVZMH0jsQnOc6x9JKmz53w=";
     };
     buildInputs = [ CGI ];
@@ -16849,11 +16849,11 @@ with self;
     };
   };
 
-  HTTPMessage = buildPerlPackage {
+  HTTPMessage = buildPerlPackage rec {
     pname = "HTTP-Message";
     version = "6.45";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/O/OA/OALDERS/HTTP-Message-6.45.tar.gz";
+      url = "mirror://cpan/authors/id/O/OA/OALDERS/HTTP-Message-${version}.tar.gz";
       hash = "sha256-AcuEBmEqP3OIQtHpcxOuTYdIcNG41tZjMfFgAJQ9TL4=";
     };
     buildInputs = [
@@ -16878,11 +16878,11 @@ with self;
     };
   };
 
-  HTTPMultiPartParser = buildPerlPackage {
+  HTTPMultiPartParser = buildPerlPackage rec {
     pname = "HTTP-MultiPartParser";
     version = "0.02";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CH/CHANSEN/HTTP-MultiPartParser-0.02.tar.gz";
+      url = "mirror://cpan/authors/id/C/CH/CHANSEN/HTTP-MultiPartParser-${version}.tar.gz";
       hash = "sha256-Xt3aFZ9U0W+GjgMkQKwrAk5VqsSJMYcbYmJ/GhbQCxI=";
     };
     buildInputs = [ TestDeep ];
@@ -16895,11 +16895,11 @@ with self;
     };
   };
 
-  HTTPNegotiate = buildPerlPackage {
+  HTTPNegotiate = buildPerlPackage rec {
     pname = "HTTP-Negotiate";
     version = "6.01";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GA/GAAS/HTTP-Negotiate-6.01.tar.gz";
+      url = "mirror://cpan/authors/id/G/GA/GAAS/HTTP-Negotiate-${version}.tar.gz";
       hash = "sha256-HHKcHqYxAOh4QFzafWb5rf0+1PHWysrKDukVLfco4BY=";
     };
     propagatedBuildInputs = [ HTTPMessage ];
@@ -16912,11 +16912,11 @@ with self;
     };
   };
 
-  HTTPParserXS = buildPerlPackage {
+  HTTPParserXS = buildPerlPackage rec {
     pname = "HTTP-Parser-XS";
     version = "0.17";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/K/KA/KAZUHO/HTTP-Parser-XS-0.17.tar.gz";
+      url = "mirror://cpan/authors/id/K/KA/KAZUHO/HTTP-Parser-XS-${version}.tar.gz";
       hash = "sha256-eU5oM+MmsQ0kNp+c2/wWZxBe9lkej0HlYaPUGnAnqAk=";
     };
     meta = {
@@ -16928,11 +16928,11 @@ with self;
     };
   };
 
-  HTTPProxy = buildPerlPackage {
+  HTTPProxy = buildPerlPackage rec {
     pname = "HTTP-Proxy";
     version = "0.304";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BO/BOOK/HTTP-Proxy-0.304.tar.gz";
+      url = "mirror://cpan/authors/id/B/BO/BOOK/HTTP-Proxy-${version}.tar.gz";
       hash = "sha256-sFKQU07HNiXCGgVl/DUXCJDasWOEPZUzHCksI/UExp0=";
     };
     propagatedBuildInputs = [ LWP ];
@@ -16947,11 +16947,11 @@ with self;
     };
   };
 
-  HTTPRequestAsCGI = buildPerlPackage {
+  HTTPRequestAsCGI = buildPerlPackage rec {
     pname = "HTTP-Request-AsCGI";
     version = "1.2";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/F/FL/FLORA/HTTP-Request-AsCGI-1.2.tar.gz";
+      url = "mirror://cpan/authors/id/F/FL/FLORA/HTTP-Request-AsCGI-${version}.tar.gz";
       hash = "sha256-lFv7B8bRr1J3P7eEW6YuOnQRGzXL0tXkPvgxnlWsvOo=";
     };
     propagatedBuildInputs = [
@@ -16967,11 +16967,11 @@ with self;
     };
   };
 
-  HTTPResponseEncoding = buildPerlPackage {
+  HTTPResponseEncoding = buildPerlPackage rec {
     pname = "HTTP-Response-Encoding";
     version = "0.06";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DA/DANKOGAI/HTTP-Response-Encoding-0.06.tar.gz";
+      url = "mirror://cpan/authors/id/D/DA/DANKOGAI/HTTP-Response-Encoding-${version}.tar.gz";
       hash = "sha256-EBZ7jiOKaCAEqw16zL6dduri21evB8WuLfqAgHSkqKo=";
     };
     propagatedBuildInputs = [ HTTPMessage ];
@@ -16985,11 +16985,11 @@ with self;
     };
   };
 
-  HTTPServerSimple = buildPerlPackage {
+  HTTPServerSimple = buildPerlPackage rec {
     pname = "HTTP-Server-Simple";
     version = "0.52";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BP/BPS/HTTP-Server-Simple-0.52.tar.gz";
+      url = "mirror://cpan/authors/id/B/BP/BPS/HTTP-Server-Simple-${version}.tar.gz";
       hash = "sha256-2JOfpPEr1rjAQ1N/0L+WsFWsNoa5zdn6dz3KauZ5y0w=";
     };
     doCheck = false;
@@ -17003,11 +17003,11 @@ with self;
     };
   };
 
-  HTTPServerSimpleAuthen = buildPerlPackage {
+  HTTPServerSimpleAuthen = buildPerlPackage rec {
     pname = "HTTP-Server-Simple-Authen";
     version = "0.04";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MI/MIYAGAWA/HTTP-Server-Simple-Authen-0.04.tar.gz";
+      url = "mirror://cpan/authors/id/M/MI/MIYAGAWA/HTTP-Server-Simple-Authen-${version}.tar.gz";
       hash = "sha256-Ld3Iq53ImGmAFR5LqDamu/CR9Fzxlb4XaOvbSpk+1Zs=";
     };
     propagatedBuildInputs = [
@@ -17023,11 +17023,11 @@ with self;
     };
   };
 
-  HTTPServerSimpleMason = buildPerlPackage {
+  HTTPServerSimpleMason = buildPerlPackage rec {
     pname = "HTTP-Server-Simple-Mason";
     version = "0.14";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JE/JESSE/HTTP-Server-Simple-Mason-0.14.tar.gz";
+      url = "mirror://cpan/authors/id/J/JE/JESSE/HTTP-Server-Simple-Mason-${version}.tar.gz";
       hash = "sha256-t6Sdjm5Vv/Cx8CeNlRaFRmsUMkO2+eWeBx9UcsoqAlo=";
     };
     propagatedBuildInputs = [
@@ -17044,11 +17044,11 @@ with self;
     };
   };
 
-  HTTPServerSimplePSGI = buildPerlPackage {
+  HTTPServerSimplePSGI = buildPerlPackage rec {
     pname = "HTTP-Server-Simple-PSGI";
     version = "0.16";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MI/MIYAGAWA/HTTP-Server-Simple-PSGI-0.16.tar.gz";
+      url = "mirror://cpan/authors/id/M/MI/MIYAGAWA/HTTP-Server-Simple-PSGI-${version}.tar.gz";
       hash = "sha256-X3zLhFMEO5cnhJKnVzKBFuEeA1LyhUooqcY05ukTHbo=";
     };
     propagatedBuildInputs = [ HTTPServerSimple ];
@@ -17062,11 +17062,11 @@ with self;
     };
   };
 
-  HTTPTinyCache = buildPerlPackage {
+  HTTPTinyCache = buildPerlPackage rec {
     pname = "HTTP-Tiny-Cache";
     version = "0.002";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PE/PERLANCAR/HTTP-Tiny-Cache-0.002.tar.gz";
+      url = "mirror://cpan/authors/id/P/PE/PERLANCAR/HTTP-Tiny-Cache-${version}.tar.gz";
       hash = "sha256-c323zxncN4By2Rysdnh/sorNg8DRB85OTrS708kRhiE=";
     };
     propagatedBuildInputs = [
@@ -17084,11 +17084,11 @@ with self;
     };
   };
 
-  HTTPTinyish = buildPerlPackage {
+  HTTPTinyish = buildPerlPackage rec {
     pname = "HTTP-Tinyish";
     version = "0.18";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MI/MIYAGAWA/HTTP-Tinyish-0.18.tar.gz";
+      url = "mirror://cpan/authors/id/M/MI/MIYAGAWA/HTTP-Tinyish-${version}.tar.gz";
       hash = "sha256-gDgLjTPGv6lrsBBPpqQcJ9zE6cg6SN8frTkJf1/c/eU=";
     };
     propagatedBuildInputs = [
@@ -17105,11 +17105,11 @@ with self;
     };
   };
 
-  iCalParser = buildPerlPackage {
+  iCalParser = buildPerlPackage rec {
     pname = "iCal-Parser";
     version = "1.21";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RI/RIXED/iCal-Parser-1.21.tar.gz";
+      url = "mirror://cpan/authors/id/R/RI/RIXED/iCal-Parser-${version}.tar.gz";
       hash = "sha256-DXk5pkSo5nAX7HI509lgTzmGu5pP+Avmj+cpnr/SJww=";
     };
     propagatedBuildInputs = [
@@ -17146,11 +17146,11 @@ with self;
     };
   };
 
-  Imager = buildPerlPackage {
+  Imager = buildPerlPackage rec {
     pname = "Imager";
     version = "1.025";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TO/TONYC/Imager-1.025.tar.gz";
+      url = "mirror://cpan/authors/id/T/TO/TONYC/Imager-${version}.tar.gz";
       hash = "sha256-TwJ1y7HgEdfz/sYE3GtgwaxvAt78KYs9A31ur3vqcFg=";
     };
     buildInputs = [
@@ -17177,11 +17177,11 @@ with self;
     };
   };
 
-  ImagerQRCode = buildPerlPackage {
+  ImagerQRCode = buildPerlPackage rec {
     pname = "Imager-QRCode";
     version = "0.035";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/K/KU/KURIHARA/Imager-QRCode-0.035.tar.gz";
+      url = "mirror://cpan/authors/id/K/KU/KURIHARA/Imager-QRCode-${version}.tar.gz";
       hash = "sha256-KoSN66Kes5QsRHCaaFPjGKyrDEaMv+27m6rlR2ADJRM=";
     };
     propagatedBuildInputs = [ Imager ];
@@ -17195,11 +17195,11 @@ with self;
     };
   };
 
-  ImageInfo = buildPerlPackage {
+  ImageInfo = buildPerlPackage rec {
     pname = "Image-Info";
     version = "1.44";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SR/SREZIC/Image-Info-1.44.tar.gz";
+      url = "mirror://cpan/authors/id/S/SR/SREZIC/Image-Info-${version}.tar.gz";
       hash = "sha256-y3/GXdHv/gHrR8HHmlLdFlT0KOOpfbHvI7EmzgFjbw0=";
     };
     propagatedBuildInputs = [ IOStringy ];
@@ -17212,12 +17212,12 @@ with self;
     };
   };
 
-  ImageSane = buildPerlPackage {
+  ImageSane = buildPerlPackage rec {
     pname = "Image-Sane";
     version = "5";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RA/RATCLIFFE/Image-Sane-5.tar.gz";
-      hash = "sha256-Ipqg6fBJ76dg88L25h2dU5r0PY92S1Cm4DBktHKaNf8=";
+      url = "mirror://cpan/authors/id/R/RA/RATCLIFFE/Image-Sane-${version}.tar.gz";
+      hash = "sha2${version}6-Ipqg6fBJ76dg88L2${version}h2dU${version}r0PY92S1Cm4DBktHKaNf8=";
     };
     buildInputs = [
       pkgs.sane-backends
@@ -17239,11 +17239,11 @@ with self;
     };
   };
 
-  ImageScale = buildPerlPackage {
+  ImageScale = buildPerlPackage rec {
     pname = "Image-Scale";
     version = "0.14";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/A/AG/AGRUNDMA/Image-Scale-0.14.tar.gz";
+      url = "mirror://cpan/authors/id/A/AG/AGRUNDMA/Image-Scale-${version}.tar.gz";
       hash = "sha256-8JxfBmO4dzg2WsKBnhhrkJq+ue2F2DvBXudocslHzfg=";
     };
     buildInputs = [
@@ -17264,11 +17264,11 @@ with self;
     };
   };
 
-  ImageSize = buildPerlPackage {
+  ImageSize = buildPerlPackage rec {
     pname = "Image-Size";
     version = "3.300";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RJ/RJRAY/Image-Size-3.300.tar.gz";
+      url = "mirror://cpan/authors/id/R/RJ/RJRAY/Image-Size-${version}.tar.gz";
       hash = "sha256-U8mx+GUxzeBg7mNwnR/ac8q8DPLVgdKbIrAUeBufAms=";
     };
     buildInputs = [ ModuleBuild ];
@@ -17283,11 +17283,11 @@ with self;
     };
   };
 
-  ImageOCRTesseract = buildPerlPackage {
+  ImageOCRTesseract = buildPerlPackage rec {
     pname = "Image-OCR-Tesseract";
     version = "1.26";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/L/LE/LEOCHARRE/Image-OCR-Tesseract-1.26.tar.gz";
+      url = "mirror://cpan/authors/id/L/LE/LEOCHARRE/Image-OCR-Tesseract-${version}.tar.gz";
       hash = "sha256-mNkEJmpwYvCcm0b3fE6UUp4f6ZM54/g/2h+SAT8AfOo=";
     };
     nativeBuildInputs = [
@@ -17325,11 +17325,11 @@ with self;
     };
   };
 
-  IMAPClient = buildPerlPackage {
+  IMAPClient = buildPerlPackage rec {
     pname = "IMAP-Client";
     version = "0.13";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CO/CONTEB/IMAP-Client-0.13.tar.gz";
+      url = "mirror://cpan/authors/id/C/CO/CONTEB/IMAP-Client-${version}.tar.gz";
       hash = "sha256-inovpVt1qFPEgBQXeDk62sKUts0gfN9UFA9nwS8kypU=";
     };
     doCheck = false; # nondeterministic
@@ -17342,11 +17342,11 @@ with self;
     };
   };
 
-  Importer = buildPerlPackage {
+  Importer = buildPerlPackage rec {
     pname = "Importer";
     version = "0.026";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/EX/EXODIST/Importer-0.026.tar.gz";
+      url = "mirror://cpan/authors/id/E/EX/EXODIST/Importer-${version}.tar.gz";
       hash = "sha256-4I+oThPLmYt6iX/I7Jw0WfzBcWr/Jcw0Pjbvh1iRsO8=";
     };
     meta = {
@@ -17358,11 +17358,11 @@ with self;
     };
   };
 
-  ImportInto = buildPerlPackage {
+  ImportInto = buildPerlPackage rec {
     pname = "Import-Into";
     version = "1.002005";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/H/HA/HAARG/Import-Into-1.002005.tar.gz";
+      url = "mirror://cpan/authors/id/H/HA/HAARG/Import-Into-${version}.tar.gz";
       hash = "sha256-vZ53o/tmK0C0OxjTKAzTUu35+tjZQoPlGBgcwc6fBWc=";
     };
     propagatedBuildInputs = [ ModuleRuntime ];
@@ -17375,11 +17375,11 @@ with self;
     };
   };
 
-  IO = buildPerlPackage {
+  IO = buildPerlPackage rec {
     pname = "IO";
     version = "1.51";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TO/TODDR/IO-1.51.tar.gz";
+      url = "mirror://cpan/authors/id/T/TO/TODDR/IO-${version}.tar.gz";
       hash = "sha256-VJPqVZmHKM0rfsuCNMWPtdXfJwmNDwet3KIkRNdhbOA=";
     };
     doCheck = false;
@@ -17392,11 +17392,11 @@ with self;
     };
   };
 
-  IOAIO = buildPerlPackage {
+  IOAIO = buildPerlPackage rec {
     pname = "IO-AIO";
     version = "4.73";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/ML/MLEHMANN/IO-AIO-4.73.tar.gz";
+      url = "mirror://cpan/authors/id/M/ML/MLEHMANN/IO-AIO-${version}.tar.gz";
       hash = "sha256-mltHx4Ak+rdmPR5a90ob6rRQ19Y7poV+MbP9gobkrFo=";
     };
     buildInputs = [ CanaryStability ];
@@ -17411,11 +17411,11 @@ with self;
     };
   };
 
-  IOAll = buildPerlPackage {
+  IOAll = buildPerlPackage rec {
     pname = "IO-All";
     version = "0.87";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/F/FR/FREW/IO-All-0.87.tar.gz";
+      url = "mirror://cpan/authors/id/F/FR/FREW/IO-All-${version}.tar.gz";
       hash = "sha256-VOIdJQwCKRJ+MLd6NGHhAHeFTsJE8m+2cPG0Re1MTVs=";
     };
     meta = {
@@ -17428,11 +17428,11 @@ with self;
     };
   };
 
-  IOAsync = buildPerlModule {
+  IOAsync = buildPerlModule rec {
     pname = "IO-Async";
     version = "0.802";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PE/PEVANS/IO-Async-0.802.tar.gz";
+      url = "mirror://cpan/authors/id/P/PE/PEVANS/IO-Async-${version}.tar.gz";
       hash = "sha256-5YJzFXd2fEfqxDXvKQRmPUp1Cw5oAqSmGJo38Mswhzg";
     };
     preCheck = "rm t/50resolver.t"; # this test fails with "Temporary failure in name resolution" in sandbox
@@ -17456,11 +17456,11 @@ with self;
     };
   };
 
-  IOAsyncSSL = buildPerlModule {
+  IOAsyncSSL = buildPerlModule rec {
     pname = "IO-Async-SSL";
     version = "0.25";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PE/PEVANS/IO-Async-SSL-0.25.tar.gz";
+      url = "mirror://cpan/authors/id/P/PE/PEVANS/IO-Async-SSL-${version}.tar.gz";
       hash = "sha256-Te9IXbHv9OE5tLWRIgLA/WHDrtLOw1vVq4v3u9g/WnU=";
     };
     buildInputs = [ TestIdentity ];
@@ -17478,11 +17478,11 @@ with self;
     };
   };
 
-  IOCapture = buildPerlPackage {
+  IOCapture = buildPerlPackage rec {
     pname = "IO-Capture";
     version = "0.05";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RE/REYNOLDS/IO-Capture-0.05.tar.gz";
+      url = "mirror://cpan/authors/id/R/RE/REYNOLDS/IO-Capture-${version}.tar.gz";
       hash = "sha256-wsFaJUynT7jFfSXXtsvK/3ejtPtWlUI/H4C7Qjq//qk=";
     };
     meta = {
@@ -17494,11 +17494,11 @@ with self;
     };
   };
 
-  IOCaptureOutput = buildPerlPackage {
+  IOCaptureOutput = buildPerlPackage rec {
     pname = "IO-CaptureOutput";
     version = "1.1105";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DA/DAGOLDEN/IO-CaptureOutput-1.1105.tar.gz";
+      url = "mirror://cpan/authors/id/D/DA/DAGOLDEN/IO-CaptureOutput-${version}.tar.gz";
       hash = "sha256-rpkAn8oSc4APFp7LgvTtHMbHZ5XxVr7lwAkwBdVy9Ic=";
     };
     meta = {
@@ -17511,11 +17511,11 @@ with self;
     };
   };
 
-  IOCompress = buildPerlPackage {
+  IOCompress = buildPerlPackage rec {
     pname = "IO-Compress";
     version = "2.206";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PM/PMQS/IO-Compress-2.206.tar.gz";
+      url = "mirror://cpan/authors/id/P/PM/PMQS/IO-Compress-${version}.tar.gz";
       hash = "sha256-fTBiuaSU91fo0GFPIg2D8icxu9oa6198/w5yqD9DPTU=";
     };
     propagatedBuildInputs = [
@@ -17537,11 +17537,11 @@ with self;
 
   IOCompressBrotli = callPackage ../development/perl-modules/IOCompressBrotli { };
 
-  IODigest = buildPerlPackage {
+  IODigest = buildPerlPackage rec {
     pname = "IO-Digest";
     version = "0.11";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CL/CLKAO/IO-Digest-0.11.tar.gz";
+      url = "mirror://cpan/authors/id/C/CL/CLKAO/IO-Digest-${version}.tar.gz";
       hash = "sha256-j/z4Wn9iE+XpQUCtzCsXntAkmOrchDCUV+kE3sk/f5I=";
     };
     propagatedBuildInputs = [ PerlIOviadynamic ];
@@ -17554,11 +17554,11 @@ with self;
     };
   };
 
-  IOHTML = buildPerlPackage {
+  IOHTML = buildPerlPackage rec {
     pname = "IO-HTML";
     version = "1.004";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CJ/CJM/IO-HTML-1.004.tar.gz";
+      url = "mirror://cpan/authors/id/C/CJ/CJM/IO-HTML-${version}.tar.gz";
       hash = "sha256-yHst9ZRju/LDlZZ3PftcA73g9+EFGvM5+WP1jBy9i/U=";
     };
     meta = {
@@ -17570,11 +17570,11 @@ with self;
     };
   };
 
-  IOHandleUtil = buildPerlModule {
+  IOHandleUtil = buildPerlModule rec {
     pname = "IO-Handle-Util";
     version = "0.02";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/IO-Handle-Util-0.02.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/IO-Handle-Util-${version}.tar.gz";
       hash = "sha256-jblmqRPaxORkIwcCqiIr84r+ISGT5ja8DzzGUbrezO4=";
     };
     propagatedBuildInputs = [
@@ -17595,11 +17595,11 @@ with self;
     };
   };
 
-  IOInterface = buildPerlModule {
+  IOInterface = buildPerlModule rec {
     pname = "IO-Interface";
     version = "1.09";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/L/LD/LDS/IO-Interface-1.09.tar.gz";
+      url = "mirror://cpan/authors/id/L/LD/LDS/IO-Interface-${version}.tar.gz";
       hash = "sha256-5j6BxS6x4OYOwtmD9VUtJJPhFxeZJclnV/I8S9n6cTo=";
     };
     nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ pkgs.ld-is-cc-hook ];
@@ -17612,11 +17612,11 @@ with self;
     };
   };
 
-  IOInteractive = buildPerlPackage {
+  IOInteractive = buildPerlPackage rec {
     pname = "IO-Interactive";
     version = "1.025";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BD/BDFOY/IO-Interactive-1.025.tar.gz";
+      url = "mirror://cpan/authors/id/B/BD/BDFOY/IO-Interactive-${version}.tar.gz";
       hash = "sha256-yh7G+6t6AnXdLpz2e3yw4ARYY/MVMyEMfcVEYxtqqqc=";
     };
     meta = {
@@ -17626,11 +17626,11 @@ with self;
     };
   };
 
-  IOInteractiveTiny = buildPerlPackage {
+  IOInteractiveTiny = buildPerlPackage rec {
     pname = "IO-Interactive-Tiny";
     version = "0.2";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DM/DMUEY/IO-Interactive-Tiny-0.2.tar.gz";
+      url = "mirror://cpan/authors/id/D/DM/DMUEY/IO-Interactive-Tiny-${version}.tar.gz";
       hash = "sha256-RcBpZQXH5DR4RfXNJRK3sbx4+85MvtK1gAgoP8lepfk=";
     };
     meta = {
@@ -17639,11 +17639,11 @@ with self;
     };
   };
 
-  IOLockedFile = buildPerlPackage {
+  IOLockedFile = buildPerlPackage rec {
     pname = "IO-LockedFile";
     version = "0.23";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RA/RANI/IO-LockedFile-0.23.tar.gz";
+      url = "mirror://cpan/authors/id/R/RA/RANI/IO-LockedFile-${version}.tar.gz";
       hash = "sha256-sdt+amvxvh4GFabstc6+eLAOKHsSfVhW0/FrNd1H+LU=";
     };
     meta = {
@@ -17655,11 +17655,11 @@ with self;
     };
   };
 
-  IOMultiplex = buildPerlPackage {
+  IOMultiplex = buildPerlPackage rec {
     pname = "IO-Multiplex";
     version = "1.16";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BB/BBB/IO-Multiplex-1.16.tar.gz";
+      url = "mirror://cpan/authors/id/B/BB/BBB/IO-Multiplex-${version}.tar.gz";
       hash = "sha256-dNIsRLWtLnGQ4nhuihfXS79M74m00RV7ozWYtaJyDa0=";
     };
     meta = {
@@ -17671,11 +17671,11 @@ with self;
     };
   };
 
-  IOPager = buildPerlPackage {
+  IOPager = buildPerlPackage rec {
     version = "2.10";
     pname = "IO-Pager";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JP/JPIERCE/IO-Pager-2.10.tgz";
+      url = "mirror://cpan/authors/id/J/JP/JPIERCE/IO-Pager-${version}.tgz";
       hash = "sha256-vLTYwtKAyANLglkcwLnrZ6AE+QzpqgWXn8YHEwessZU=";
     };
     propagatedBuildInputs = [
@@ -17693,11 +17693,11 @@ with self;
     };
   };
 
-  IOPrompt = buildPerlModule {
+  IOPrompt = buildPerlModule rec {
     pname = "IO-Prompt";
     version = "0.997004";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DC/DCONWAY/IO-Prompt-0.997004.tar.gz";
+      url = "mirror://cpan/authors/id/D/DC/DCONWAY/IO-Prompt-${version}.tar.gz";
       hash = "sha256-8XuzBe5qyLWyA+bYJuuUDE8/bW9L/nGcOzoiX0b1hhU=";
     };
     propagatedBuildInputs = [
@@ -17714,11 +17714,11 @@ with self;
     };
   };
 
-  IOSessionData = buildPerlPackage {
+  IOSessionData = buildPerlPackage rec {
     pname = "IO-SessionData";
     version = "1.03";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PH/PHRED/IO-SessionData-1.03.tar.gz";
+      url = "mirror://cpan/authors/id/P/PH/PHRED/IO-SessionData-${version}.tar.gz";
       hash = "sha256-ZKRxKj7bs/0QIw2ylsKcjGbwZq37wMPfakglj+85Ld0=";
     };
     outputs = [
@@ -17734,11 +17734,11 @@ with self;
     };
   };
 
-  IOSocketINET6 = buildPerlModule {
+  IOSocketINET6 = buildPerlModule rec {
     pname = "IO-Socket-INET6";
     version = "2.73";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SH/SHLOMIF/IO-Socket-INET6-2.73.tar.gz";
+      url = "mirror://cpan/authors/id/S/SH/SHLOMIF/IO-Socket-INET6-${version}.tar.gz";
       hash = "sha256-ttp0aFMlPVtKxDGRtPaaRxlZXuE6fKZ2qAVM825tFrs=";
     };
     propagatedBuildInputs = [ Socket6 ];
@@ -17752,11 +17752,11 @@ with self;
     };
   };
 
-  IOSocketSSL = buildPerlPackage {
+  IOSocketSSL = buildPerlPackage rec {
     pname = "IO-Socket-SSL";
     version = "2.083";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SU/SULLR/IO-Socket-SSL-2.083.tar.gz";
+      url = "mirror://cpan/authors/id/S/SU/SULLR/IO-Socket-SSL-${version}.tar.gz";
       hash = "sha256-kE7yh2VECpfYqaDfWX+MPX88sKBT0bCCwQvtA7yAIGk=";
     };
     propagatedBuildInputs = [
@@ -17779,11 +17779,11 @@ with self;
     };
   };
 
-  IOSocketSocks = buildPerlPackage {
+  IOSocketSocks = buildPerlPackage rec {
     pname = "IO-Socket-Socks";
     version = "0.74";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/O/OL/OLEG/IO-Socket-Socks-0.74.tar.gz";
+      url = "mirror://cpan/authors/id/O/OL/OLEG/IO-Socket-Socks-${version}.tar.gz";
       hash = "sha256-N/Bxos9LqPCQoil8ZIK3osUJ61Lc1s5dgDXU7ixoJLE=";
     };
     meta = {
@@ -17792,11 +17792,11 @@ with self;
     };
   };
 
-  IOSocketTimeout = buildPerlModule {
+  IOSocketTimeout = buildPerlModule rec {
     pname = "IO-Socket-Timeout";
     version = "0.32";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DA/DAMS/IO-Socket-Timeout-0.32.tar.gz";
+      url = "mirror://cpan/authors/id/D/DA/DAMS/IO-Socket-Timeout-${version}.tar.gz";
       hash = "sha256-7fkV1sxmvuQ1A6ptwrNzNm846v9wFYIYPa0Qy4rfKXI=";
     };
     buildInputs = [
@@ -17814,11 +17814,11 @@ with self;
     };
   };
 
-  IOString = buildPerlPackage {
+  IOString = buildPerlPackage rec {
     pname = "IO-String";
     version = "1.08";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GA/GAAS/IO-String-1.08.tar.gz";
+      url = "mirror://cpan/authors/id/G/GA/GAAS/IO-String-${version}.tar.gz";
       hash = "sha256-Kj9K2EQtkHB4DljvQ3ItGdHuIagDv3yCBod6EEgt5aA=";
     };
     meta = {
@@ -17830,11 +17830,11 @@ with self;
     };
   };
 
-  IOStringy = buildPerlPackage {
+  IOStringy = buildPerlPackage rec {
     pname = "IO-Stringy";
     version = "2.113";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CA/CAPOEIRAB/IO-Stringy-2.113.tar.gz";
+      url = "mirror://cpan/authors/id/C/CA/CAPOEIRAB/IO-Stringy-${version}.tar.gz";
       hash = "sha256-USIPyvn2amObadJR17B1e/QgL0+d69Rb3TQaaspi/k4=";
     };
     meta = {
@@ -17846,11 +17846,11 @@ with self;
     };
   };
 
-  IOStty = buildPerlModule {
+  IOStty = buildPerlModule rec {
     pname = "IO-Stty";
     version = "0.04";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TO/TODDR/IO-Stty-0.04.tar.gz";
+      url = "mirror://cpan/authors/id/T/TO/TODDR/IO-Stty-${version}.tar.gz";
       hash = "sha256-XJUJ8ahpPYKH+gE97wv4eqZM2ScThGHvjetVUDxmUcI=";
     };
     buildPhase = "make";
@@ -17866,11 +17866,11 @@ with self;
     };
   };
 
-  IOTee = buildPerlPackage {
+  IOTee = buildPerlPackage rec {
     pname = "IO-Tee";
     version = "0.66";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/N/NE/NEILB/IO-Tee-0.66.tar.gz";
+      url = "mirror://cpan/authors/id/N/NE/NEILB/IO-Tee-${version}.tar.gz";
       hash = "sha256-LZznIGUW+cMIY6NnqhwrmzVwLjabCrqhX5n7LMCFUuA=";
     };
     meta = {
@@ -17882,11 +17882,11 @@ with self;
     };
   };
 
-  IOTieCombine = buildPerlPackage {
+  IOTieCombine = buildPerlPackage rec {
     pname = "IO-TieCombine";
     version = "1.005";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RJ/RJBS/IO-TieCombine-1.005.tar.gz";
+      url = "mirror://cpan/authors/id/R/RJ/RJBS/IO-TieCombine-${version}.tar.gz";
       hash = "sha256-QC1NuDALPScWMvSZXgreMp2JKAp+R/K634s4r25Vaa8=";
     };
     meta = {
@@ -17921,11 +17921,11 @@ with self;
     };
   };
 
-  IPCConcurrencyLimit = buildPerlPackage {
+  IPCConcurrencyLimit = buildPerlPackage rec {
     pname = "IPC-ConcurrencyLimit";
     version = "0.17";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MATTK/IPC-ConcurrencyLimit-0.17.tar.gz";
+      url = "mirror://cpan/authors/id/M/MA/MATTK/IPC-ConcurrencyLimit-${version}.tar.gz";
       hash = "sha256-Lk11vlLpD8YFg31ajp+yacCofdPTYfMBLA/5Sl+9z+8=";
     };
     buildInputs = [ ExtUtilsMakeMaker ];
@@ -17942,11 +17942,11 @@ with self;
     };
   };
 
-  IPCountry = buildPerlPackage {
+  IPCountry = buildPerlPackage rec {
     pname = "IP-Country";
     version = "2.28";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/N/NW/NWETTERS/IP-Country-2.28.tar.gz";
+      url = "mirror://cpan/authors/id/N/NW/NWETTERS/IP-Country-${version}.tar.gz";
       hash = "sha256-iNuDOlqyLtBstT1vIFcl47U3GyVFlgU3OIhekfoQX3U=";
     };
     propagatedBuildInputs = [ GeographyCountries ];
@@ -17957,11 +17957,11 @@ with self;
     };
   };
 
-  GeographyCountries = buildPerlPackage {
+  GeographyCountries = buildPerlPackage rec {
     pname = "Geography-Countries";
     version = "2009041301";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/A/AB/ABIGAIL/Geography-Countries-2009041301.tar.gz";
+      url = "mirror://cpan/authors/id/A/AB/ABIGAIL/Geography-Countries-${version}.tar.gz";
       hash = "sha256-SMQuQOgoG6fJgXQ6hUxI5t7y1R6wkl6myW4lx0SX8g8=";
     };
     meta = {
@@ -17970,11 +17970,11 @@ with self;
     };
   };
 
-  IPCRun = buildPerlPackage {
+  IPCRun = buildPerlPackage rec {
     pname = "IPC-Run";
     version = "20231003.0";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TO/TODDR/IPC-Run-20231003.0.tar.gz";
+      url = "mirror://cpan/authors/id/T/TO/TODDR/IPC-Run-${version}.tar.gz";
       hash = "sha256-6yW731kT0pF5fvG/6ZjxUTC0VdPtAqrN5oVvCyXk/lc=";
     };
     doCheck = false; # attempts a network connection to localhost
@@ -17989,11 +17989,11 @@ with self;
     };
   };
 
-  IPCRun3 = buildPerlPackage {
+  IPCRun3 = buildPerlPackage rec {
     pname = "IPC-Run3";
     version = "0.048";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RJ/RJBS/IPC-Run3-0.048.tar.gz";
+      url = "mirror://cpan/authors/id/R/RJ/RJBS/IPC-Run3-${version}.tar.gz";
       hash = "sha256-PYHDzBtc/2nMqTYeLG443wNSJRrntB4v8/68hQ5GNWU=";
     };
     meta = {
@@ -18006,11 +18006,11 @@ with self;
     };
   };
 
-  IPCShareable = buildPerlPackage {
+  IPCShareable = buildPerlPackage rec {
     pname = "IPC-Shareable";
     version = "1.13";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/ST/STEVEB/IPC-Shareable-1.13.tar.gz";
+      url = "mirror://cpan/authors/id/S/ST/STEVEB/IPC-Shareable-${version}.tar.gz";
       hash = "sha256-RW5mX3Kj+3ulqOcOMhz8nIJZ3vsxEbUZQK0IyrnADms=";
     };
     # remove t/04-key.t pulling in Mock::Sub, it'd get skipped anyways.
@@ -18033,11 +18033,11 @@ with self;
     };
   };
 
-  IPCShareLite = buildPerlPackage {
+  IPCShareLite = buildPerlPackage rec {
     pname = "IPC-ShareLite";
     version = "0.17";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/A/AN/ANDYA/IPC-ShareLite-0.17.tar.gz";
+      url = "mirror://cpan/authors/id/A/AN/ANDYA/IPC-ShareLite-${version}.tar.gz";
       hash = "sha256-FNQGuR2pbWUh0NGoLSKjBidHZSJrhrClbn/93Plq578=";
     };
     meta = {
@@ -18049,11 +18049,11 @@ with self;
     };
   };
 
-  IPCSystemSimple = buildPerlPackage {
+  IPCSystemSimple = buildPerlPackage rec {
     pname = "IPC-System-Simple";
     version = "1.30";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JK/JKEENAN/IPC-System-Simple-1.30.tar.gz";
+      url = "mirror://cpan/authors/id/J/JK/JKEENAN/IPC-System-Simple-${version}.tar.gz";
       hash = "sha256-Iub1IitQXuUTBY/co1q3oeq4BTm5jlykqSOnCorpup4=";
     };
     meta = {
@@ -18066,11 +18066,11 @@ with self;
     };
   };
 
-  IPCSysV = buildPerlPackage {
+  IPCSysV = buildPerlPackage rec {
     pname = "IPC-SysV";
     version = "2.09";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MH/MHX/IPC-SysV-2.09.tar.gz";
+      url = "mirror://cpan/authors/id/M/MH/MHX/IPC-SysV-${version}.tar.gz";
       hash = "sha256-GJdUHHTVSP0QB+tsB/NBnTx1ddgFamK1ulJwohZtLb0=";
     };
     meta = {
@@ -18082,11 +18082,11 @@ with self;
     };
   };
 
-  IRCUtils = buildPerlPackage {
+  IRCUtils = buildPerlPackage rec {
     pname = "IRC-Utils";
     version = "0.12";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/H/HI/HINRIK/IRC-Utils-0.12.tar.gz";
+      url = "mirror://cpan/authors/id/H/HI/HINRIK/IRC-Utils-${version}.tar.gz";
       hash = "sha256-x9YxHrbHnpg4M8nmtOjUJtB6mHTSD0vGQbMTuZybyKA=";
     };
     meta = {
@@ -18102,11 +18102,11 @@ with self;
 
   ImageExifTool = callPackage ../development/perl-modules/ImageExifTool { };
 
-  Inline = buildPerlPackage {
+  Inline = buildPerlPackage rec {
     pname = "Inline";
     version = "0.86";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/I/IN/INGY/Inline-0.86.tar.gz";
+      url = "mirror://cpan/authors/id/I/IN/INGY/Inline-${version}.tar.gz";
       hash = "sha256-UQp94tARsNuAsIdOjA9zkAEJkQAK4TXP90dN8ebVHjo=";
     };
     buildInputs = [ TestWarn ];
@@ -18126,11 +18126,11 @@ with self;
     };
   };
 
-  InlineC = buildPerlPackage {
+  InlineC = buildPerlPackage rec {
     pname = "Inline-C";
     version = "0.82";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETJ/Inline-C-0.82.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETJ/Inline-C-${version}.tar.gz";
       hash = "sha256-EPvPHhWNHI134d2TTjeRZbEmpFwTZFrQvp3AfRUd0Mw=";
     };
     buildInputs = [
@@ -18158,12 +18158,12 @@ with self;
     };
   };
 
-  InlineJava = buildPerlPackage {
+  InlineJava = buildPerlPackage rec {
     pname = "Inline-Java";
     version = "0.67";
 
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETJ/Inline-Java-0.67.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETJ/Inline-Java-${version}.tar.gz";
       hash = "sha256-9YVLMcvOFjwz4mJN0jFODA2X4JRDcbcYjlkBuj9vpMk=";
     };
 
@@ -18190,11 +18190,11 @@ with self;
     };
   };
 
-  IteratorSimple = buildPerlPackage {
+  IteratorSimple = buildPerlPackage rec {
     pname = "Iterator-Simple";
     version = "0.07";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MI/MICHAEL/Iterator-Simple-0.07.tar.gz";
+      url = "mirror://cpan/authors/id/M/MI/MICHAEL/Iterator-Simple-${version}.tar.gz";
       hash = "sha256-y1dNBju0gcj7nLV4GkZFiWqg4e5xW6lHz3ZvH/Tp60Q=";
     };
     meta = {
@@ -18206,11 +18206,11 @@ with self;
     };
   };
 
-  IPCSignal = buildPerlPackage {
+  IPCSignal = buildPerlPackage rec {
     pname = "IPC-Signal";
     version = "1.00";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RO/ROSCH/IPC-Signal-1.00.tar.gz";
+      url = "mirror://cpan/authors/id/R/RO/ROSCH/IPC-Signal-${version}.tar.gz";
       hash = "sha256-fCH5yMLQwPDw9G533nw9h53VYmaN3wUlh1w4zvIHb9A=";
     };
     meta = {
@@ -18222,11 +18222,11 @@ with self;
     };
   };
 
-  JavaScriptMinifierXS = buildPerlPackage {
+  JavaScriptMinifierXS = buildPerlPackage rec {
     pname = "JavaScript-Minifier-XS";
     version = "0.15";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GT/GTERMARS/JavaScript-Minifier-XS-0.15.tar.gz";
+      url = "mirror://cpan/authors/id/G/GT/GTERMARS/JavaScript-Minifier-XS-${version}.tar.gz";
       hash = "sha256-XZsDT1jwtv9bZGR708WpzgWypw7e4zn7wxc67nR8wFA=";
     };
     buildInputs = [ TestDiagINC ];
@@ -18240,11 +18240,11 @@ with self;
     };
   };
 
-  JavaScriptValueEscape = buildPerlModule {
+  JavaScriptValueEscape = buildPerlModule rec {
     pname = "JavaScript-Value-Escape";
     version = "0.07";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/K/KA/KAZEBURO/JavaScript-Value-Escape-0.07.tar.gz";
+      url = "mirror://cpan/authors/id/K/KA/KAZEBURO/JavaScript-Value-Escape-${version}.tar.gz";
       hash = "sha256-msvaNwjt4R9r6uXxEvGIw6kCOk0myOzYmqgru2kxo9w=";
     };
     meta = {
@@ -18257,11 +18257,11 @@ with self;
     };
   };
 
-  JSON = buildPerlPackage {
+  JSON = buildPerlPackage rec {
     pname = "JSON";
     version = "4.10";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/I/IS/ISHIGAKI/JSON-4.10.tar.gz";
+      url = "mirror://cpan/authors/id/I/IS/ISHIGAKI/JSON-${version}.tar.gz";
       hash = "sha256-34tRQ9mn3pnEe1XxoXC9H2n3EZNcGGptwKtW3QV1jjU=";
     };
     # Force core provided JSON::PP backend when cross building since dynamic
@@ -18281,11 +18281,11 @@ with self;
     };
   };
 
-  JSONAny = buildPerlPackage {
+  JSONAny = buildPerlPackage rec {
     pname = "JSON-Any";
     version = "1.40";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/JSON-Any-1.40.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/JSON-Any-${version}.tar.gz";
       hash = "sha256-CDJWJVpICU/ZrBI54P6ooQojg6nNHvSxxyZO3htEAKs=";
     };
     buildInputs = [
@@ -18304,11 +18304,11 @@ with self;
     };
   };
 
-  JSONCreate = buildPerlPackage {
+  JSONCreate = buildPerlPackage rec {
     pname = "JSON-Create";
     version = "0.35";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BK/BKB/JSON-Create-0.35.tar.gz";
+      url = "mirror://cpan/authors/id/B/BK/BKB/JSON-Create-${version}.tar.gz";
       hash = "sha256-X67+DYM7gTJWiGUwjzI5082qG4oezJtWJNzx774QaD4=";
     };
     propagatedBuildInputs = [
@@ -18324,11 +18324,11 @@ with self;
     };
   };
 
-  JSONMaybeXS = buildPerlPackage {
+  JSONMaybeXS = buildPerlPackage rec {
     pname = "JSON-MaybeXS";
     version = "1.004005";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/JSON-MaybeXS-1.004005.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/JSON-MaybeXS-${version}.tar.gz";
       hash = "sha256-9ba8GfV55mtymfh0i4rD4XGTbcTn/LcqiiV6m9SCozE=";
     };
     buildInputs = [ TestNeeds ];
@@ -18341,11 +18341,11 @@ with self;
     };
   };
 
-  JSONPP = buildPerlPackage {
+  JSONPP = buildPerlPackage rec {
     pname = "JSON-PP";
     version = "4.16";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/I/IS/ISHIGAKI/JSON-PP-4.16.tar.gz";
+      url = "mirror://cpan/authors/id/I/IS/ISHIGAKI/JSON-PP-${version}.tar.gz";
       hash = "sha256-i8LxYrr8QmRcSJkFrXJUDw08KEs2DJYpkJUYPDDMl4k=";
     };
     meta = {
@@ -18358,11 +18358,11 @@ with self;
     };
   };
 
-  JSONPPCompat5006 = buildPerlPackage {
+  JSONPPCompat5006 = buildPerlPackage rec {
     pname = "JSON-PP-Compat5006";
     version = "1.09";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MAKAMAKA/JSON-PP-Compat5006-1.09.tar.gz";
+      url = "mirror://cpan/authors/id/M/MA/MAKAMAKA/JSON-PP-Compat5006-${version}.tar.gz";
       hash = "sha256-GXAw31JjX5u+Ja8QdC7qW9dJcUcxGMETEfyry2LjcWo=";
     };
     meta = {
@@ -18374,11 +18374,11 @@ with self;
     };
   };
 
-  JSONParse = buildPerlPackage {
+  JSONParse = buildPerlPackage rec {
     pname = "JSON-Parse";
     version = "0.62";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BK/BKB/JSON-Parse-0.62.tar.gz";
+      url = "mirror://cpan/authors/id/B/BK/BKB/JSON-Parse-${version}.tar.gz";
       hash = "sha256-YnMYD5OSSXQB3dbYIHBvWqhsG+iIkd1qq02Qa1z/Ztk=";
     };
     meta = {
@@ -18391,11 +18391,11 @@ with self;
     };
   };
 
-  JSONValidator = buildPerlPackage {
+  JSONValidator = buildPerlPackage rec {
     pname = "JSON-Validator";
     version = "5.14";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JH/JHTHORSEN/JSON-Validator-5.14.tar.gz";
+      url = "mirror://cpan/authors/id/J/JH/JHTHORSEN/JSON-Validator-${version}.tar.gz";
       hash = "sha256-YISl1AdeQhqTj/su6XuFBPqjXoZtD3tbWBETr17ijhs=";
     };
     buildInputs = [ TestDeep ];
@@ -18411,11 +18411,11 @@ with self;
     };
   };
 
-  JSONWebToken = buildPerlModule {
+  JSONWebToken = buildPerlModule rec {
     pname = "JSON-WebToken";
     version = "0.10";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/X/XA/XAICRON/JSON-WebToken-0.10.tar.gz";
+      url = "mirror://cpan/authors/id/X/XA/XAICRON/JSON-WebToken-${version}.tar.gz";
       hash = "sha256-d8GCqYUo8XFNgq/FSNWztNyT5nBpEou5uUE/JM8HJIs=";
     };
     buildInputs = [
@@ -18436,11 +18436,11 @@ with self;
     };
   };
 
-  JSONXS = buildPerlPackage {
+  JSONXS = buildPerlPackage rec {
     pname = "JSON-XS";
     version = "4.03";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/ML/MLEHMANN/JSON-XS-4.03.tar.gz";
+      url = "mirror://cpan/authors/id/M/ML/MLEHMANN/JSON-XS-${version}.tar.gz";
       hash = "sha256-UVU29F8voafojIgkUzdY0BIdJnq5y0U6G1iHyKVrkGg=";
     };
     patches = [ ../development/perl-modules/JSON-XS-CVE-2025-40928.patch ];
@@ -18456,11 +18456,11 @@ with self;
     };
   };
 
-  JSONXSVersionOneAndTwo = buildPerlPackage {
+  JSONXSVersionOneAndTwo = buildPerlPackage rec {
     pname = "JSON-XS-VersionOneAndTwo";
     version = "0.31";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/L/LB/LBROCARD/JSON-XS-VersionOneAndTwo-0.31.tar.gz";
+      url = "mirror://cpan/authors/id/L/LB/LBROCARD/JSON-XS-VersionOneAndTwo-${version}.tar.gz";
       hash = "sha256-5gksTZYfrnd6z3/pn7PNbltxD+yFdlprkEF0gOTJSjQ=";
     };
     propagatedBuildInputs = [ JSONXS ];
@@ -18473,11 +18473,11 @@ with self;
     };
   };
 
-  Later = buildPerlPackage {
+  Later = buildPerlPackage rec {
     version = "0.21";
     pname = "Object-Realize-Later";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MARKOV/Object-Realize-Later-0.21.tar.gz";
+      url = "mirror://cpan/authors/id/M/MA/MARKOV/Object-Realize-Later-${version}.tar.gz";
       hash = "sha256-j3uWQMyONOqSvPbAEEmgPBReDrRuViJ14o3d06jW2Nk=";
     };
     meta = {
@@ -18586,11 +18586,11 @@ with self;
     };
   };
 
-  LEOCHARRECLI = buildPerlPackage {
+  LEOCHARRECLI = buildPerlPackage rec {
     pname = "LEOCHARRE-CLI";
     version = "1.19";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/L/LE/LEOCHARRE/LEOCHARRE-CLI-1.19.tar.gz";
+      url = "mirror://cpan/authors/id/L/LE/LEOCHARRE/LEOCHARRE-CLI-${version}.tar.gz";
       hash = "sha256-N4NfEe41MmJBtNMDaK4bwZWlBBSzZi2z4TuGW9Uvzek=";
     };
     propagatedBuildInputs = [
@@ -18609,11 +18609,11 @@ with self;
     };
   };
 
-  LEOCHARREDebug = buildPerlPackage {
+  LEOCHARREDebug = buildPerlPackage rec {
     pname = "LEOCHARRE-Debug";
     version = "1.03";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/L/LE/LEOCHARRE/LEOCHARRE-Debug-1.03.tar.gz";
+      url = "mirror://cpan/authors/id/L/LE/LEOCHARRE/LEOCHARRE-Debug-${version}.tar.gz";
       hash = "sha256-wWZao6vUV8yGJLjEGMb4vfWPs6aG+O7VFc9+k1FN8ZI=";
     };
     meta = {
@@ -18625,11 +18625,11 @@ with self;
     };
   };
 
-  LexicalSealRequireHints = buildPerlModule {
+  LexicalSealRequireHints = buildPerlModule rec {
     pname = "Lexical-SealRequireHints";
     version = "0.012";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/Z/ZE/ZEFRAM/Lexical-SealRequireHints-0.012.tar.gz";
+      url = "mirror://cpan/authors/id/Z/ZE/ZEFRAM/Lexical-SealRequireHints-${version}.tar.gz";
       hash = "sha256-wyvcOOBvjWyQdlu74xaMNYJH2n2uhbgLqEotoXY3V90=";
     };
     meta = {
@@ -18710,11 +18710,11 @@ with self;
     };
   };
 
-  libintl-perl = buildPerlPackage {
+  libintl-perl = buildPerlPackage rec {
     pname = "libintl-perl";
     version = "1.33";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GU/GUIDO/libintl-perl-1.33.tar.gz";
+      url = "mirror://cpan/authors/id/G/GU/GUIDO/libintl-perl-${version}.tar.gz";
       hash = "sha256-USbtqczQ7rENuC3e9jy8r329dx54zA+xEMw7WmuGeec=";
     };
     meta = {
@@ -18723,11 +18723,11 @@ with self;
     };
   };
 
-  libnet = buildPerlPackage {
+  libnet = buildPerlPackage rec {
     pname = "libnet";
     version = "3.15";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SH/SHAY/libnet-3.15.tar.gz";
+      url = "mirror://cpan/authors/id/S/SH/SHAY/libnet-${version}.tar.gz";
       hash = "sha256-px9NtYDhp2fWk2+qW6848fpheCQ0LaB4tWEoPob49KI=";
     };
     meta = {
@@ -18739,11 +18739,11 @@ with self;
     };
   };
 
-  librelative = buildPerlPackage {
+  librelative = buildPerlPackage rec {
     pname = "lib-relative";
     version = "1.002";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DB/DBOOK/lib-relative-1.002.tar.gz";
+      url = "mirror://cpan/authors/id/D/DB/DBOOK/lib-relative-${version}.tar.gz";
       hash = "sha256-5EcCFRZ8QGkXYD54vk2TESz2kTzTQq64ALQS4BHIp4s=";
     };
     meta = {
@@ -18753,11 +18753,11 @@ with self;
     };
   };
 
-  libwwwperl = buildPerlPackage {
+  libwwwperl = buildPerlPackage rec {
     pname = "libwww-perl";
     version = "6.72";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/O/OA/OALDERS/libwww-perl-6.72.tar.gz";
+      url = "mirror://cpan/authors/id/O/OA/OALDERS/libwww-perl-${version}.tar.gz";
       hash = "sha256-6bg1T9XiC+IHr+I93VhPzVm/gpmNwHfez2hLodrloF0=";
     };
     buildInputs = [
@@ -18791,11 +18791,11 @@ with self;
     };
   };
 
-  libxml_perl = buildPerlPackage {
+  libxml_perl = buildPerlPackage rec {
     pname = "libxml-perl";
     version = "0.08";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/K/KM/KMACLEOD/libxml-perl-0.08.tar.gz";
+      url = "mirror://cpan/authors/id/K/KM/KMACLEOD/libxml-perl-${version}.tar.gz";
       hash = "sha256-RXEFm3tdSLfOUrATieldeYv1zyAgUjwVP/J7SYFTycs=";
     };
     propagatedBuildInputs = [ XMLParser ];
@@ -18808,11 +18808,11 @@ with self;
     };
   };
 
-  LinguaENFindNumber = buildPerlPackage {
+  LinguaENFindNumber = buildPerlPackage rec {
     pname = "Lingua-EN-FindNumber";
     version = "1.32";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/N/NE/NEILB/Lingua-EN-FindNumber-1.32.tar.gz";
+      url = "mirror://cpan/authors/id/N/NE/NEILB/Lingua-EN-FindNumber-${version}.tar.gz";
       hash = "sha256-HRdtHIY/uYRL0Z0sKk5ooO1z2hWPckqJQFuQ236NvQQ=";
     };
     propagatedBuildInputs = [ LinguaENWords2Nums ];
@@ -18826,11 +18826,11 @@ with self;
     };
   };
 
-  LinguaENInflect = buildPerlPackage {
+  LinguaENInflect = buildPerlPackage rec {
     pname = "Lingua-EN-Inflect";
     version = "1.905";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DC/DCONWAY/Lingua-EN-Inflect-1.905.tar.gz";
+      url = "mirror://cpan/authors/id/D/DC/DCONWAY/Lingua-EN-Inflect-${version}.tar.gz";
       hash = "sha256-BcKew0guVyMTpg2iGBsLMMXbfPAfiudhatZ+G2YmMpY=";
     };
     meta = {
@@ -18842,11 +18842,11 @@ with self;
     };
   };
 
-  LinguaENInflectNumber = buildPerlPackage {
+  LinguaENInflectNumber = buildPerlPackage rec {
     pname = "Lingua-EN-Inflect-Number";
     version = "1.12";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/N/NE/NEILB/Lingua-EN-Inflect-Number-1.12.tar.gz";
+      url = "mirror://cpan/authors/id/N/NE/NEILB/Lingua-EN-Inflect-Number-${version}.tar.gz";
       hash = "sha256-Zvszg4USdG9cWX6AJk/qZmQ/fyZXDsL5IFthNa1nrL8=";
     };
     propagatedBuildInputs = [ LinguaENInflect ];
@@ -18860,11 +18860,11 @@ with self;
     };
   };
 
-  LinguaENInflectPhrase = buildPerlPackage {
+  LinguaENInflectPhrase = buildPerlPackage rec {
     pname = "Lingua-EN-Inflect-Phrase";
     version = "0.20";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RK/RKITOVER/Lingua-EN-Inflect-Phrase-0.20.tar.gz";
+      url = "mirror://cpan/authors/id/R/RK/RKITOVER/Lingua-EN-Inflect-Phrase-${version}.tar.gz";
       hash = "sha256-VQWJEamfF1XePrRJqZ/765LYjAH/XcYFEaJGeQUN3qg=";
     };
     buildInputs = [ TestNoWarnings ];
@@ -18883,11 +18883,11 @@ with self;
     };
   };
 
-  LinguaENNumberIsOrdinal = buildPerlPackage {
+  LinguaENNumberIsOrdinal = buildPerlPackage rec {
     pname = "Lingua-EN-Number-IsOrdinal";
     version = "0.05";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RK/RKITOVER/Lingua-EN-Number-IsOrdinal-0.05.tar.gz";
+      url = "mirror://cpan/authors/id/R/RK/RKITOVER/Lingua-EN-Number-IsOrdinal-${version}.tar.gz";
       hash = "sha256-KNVpVADA9OK9IJeTy3T22iuSVzVqrLKUfGA0JeCWGNY=";
     };
     buildInputs = [
@@ -18905,11 +18905,11 @@ with self;
     };
   };
 
-  LinguaENTagger = buildPerlPackage {
+  LinguaENTagger = buildPerlPackage rec {
     pname = "Lingua-EN-Tagger";
     version = "0.31";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/A/AC/ACOBURN/Lingua-EN-Tagger-0.31.tar.gz";
+      url = "mirror://cpan/authors/id/A/AC/ACOBURN/Lingua-EN-Tagger-${version}.tar.gz";
       hash = "sha256-lJ6Mh+SAj3uglrl5Ig/wgbvgO21XiQ0u7NS4Ouhy6ZM=";
     };
     propagatedBuildInputs = [
@@ -18923,11 +18923,11 @@ with self;
     };
   };
 
-  LinguaENWords2Nums = buildPerlPackage {
+  LinguaENWords2Nums = buildPerlPackage rec {
     pname = "Lingua-EN-Words2Nums";
     version = "0.18";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JO/JOEY/Lingua-EN-Words2Nums-0.18.tar.gz";
+      url = "mirror://cpan/authors/id/J/JO/JOEY/Lingua-EN-Words2Nums-${version}.tar.gz";
       hash = "sha256-aGVWeXzSpOqgZvGbvwOrJcBieCksnq0vGH39kDHqHYU=";
     };
     meta = {
@@ -18939,11 +18939,11 @@ with self;
     };
   };
 
-  LinguaPTStemmer = buildPerlPackage {
+  LinguaPTStemmer = buildPerlPackage rec {
     pname = "Lingua-PT-Stemmer";
     version = "0.02";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/N/NE/NEILB/Lingua-PT-Stemmer-0.02.tar.gz";
+      url = "mirror://cpan/authors/id/N/NE/NEILB/Lingua-PT-Stemmer-${version}.tar.gz";
       hash = "sha256-WW3wH4q3n//9RQ6Ug2pUQ3HYpMk6FffojqLxt5xGhJ0=";
     };
     meta = {
@@ -18956,11 +18956,11 @@ with self;
     };
   };
 
-  LinguaStem = buildPerlModule {
+  LinguaStem = buildPerlModule rec {
     pname = "Lingua-Stem";
     version = "2.31";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SN/SNOWHARE/Lingua-Stem-2.31.tar.gz";
+      url = "mirror://cpan/authors/id/S/SN/SNOWHARE/Lingua-Stem-${version}.tar.gz";
       hash = "sha256-qhqZMrZCflmCU+YajM0NBMxVn66dWNh3TCAncItjAmQ=";
     };
     doCheck = false;
@@ -18983,11 +18983,11 @@ with self;
     };
   };
 
-  LinguaStemFr = buildPerlPackage {
+  LinguaStemFr = buildPerlPackage rec {
     pname = "Lingua-Stem-Fr";
     version = "0.02";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SD/SDP/Lingua-Stem-Fr-0.02.tar.gz";
+      url = "mirror://cpan/authors/id/S/SD/SDP/Lingua-Stem-Fr-${version}.tar.gz";
       hash = "sha256-nU9ks6iJihhTQyGFJtWsaKSh+ObEQY1rqV1i9fnV2W8=";
     };
     meta = {
@@ -18999,11 +18999,11 @@ with self;
     };
   };
 
-  LinguaStemIt = buildPerlPackage {
+  LinguaStemIt = buildPerlPackage rec {
     pname = "Lingua-Stem-It";
     version = "0.02";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/A/AC/ACALPINI/Lingua-Stem-It-0.02.tar.gz";
+      url = "mirror://cpan/authors/id/A/AC/ACALPINI/Lingua-Stem-It-${version}.tar.gz";
       hash = "sha256-OOZz+3T+ARWILlrbJnTesIH6tyHXKO4qgRQWPVDIB4g=";
     };
     meta = {
@@ -19015,11 +19015,11 @@ with self;
     };
   };
 
-  LinguaStemRu = buildPerlPackage {
+  LinguaStemRu = buildPerlPackage rec {
     pname = "Lingua-Stem-Ru";
     version = "0.04";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/N/NE/NEILB/Lingua-Stem-Ru-0.04.tar.gz";
+      url = "mirror://cpan/authors/id/N/NE/NEILB/Lingua-Stem-Ru-${version}.tar.gz";
       hash = "sha256-EnDOt0dk/blYNwqAiDSvl26H9pqFRw+LxGJYeX6rUig=";
     };
     meta = {
@@ -19032,11 +19032,11 @@ with self;
     };
   };
 
-  LinguaStemSnowballDa = buildPerlPackage {
+  LinguaStemSnowballDa = buildPerlPackage rec {
     pname = "Lingua-Stem-Snowball-Da";
     version = "1.01";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CI/CINE/Lingua-Stem-Snowball-Da-1.01.tar.gz";
+      url = "mirror://cpan/authors/id/C/CI/CINE/Lingua-Stem-Snowball-Da-${version}.tar.gz";
       hash = "sha256-Ljm+TuAVx+xHwrBnhYAYp0BuONUSHWVcikaHSt+poFY=";
     };
     meta = {
@@ -19045,11 +19045,11 @@ with self;
     };
   };
 
-  LinguaTranslit = buildPerlPackage {
+  LinguaTranslit = buildPerlPackage rec {
     pname = "Lingua-Translit";
     version = "0.29";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/A/AL/ALINKE/Lingua-Translit-0.29.tar.gz";
+      url = "mirror://cpan/authors/id/A/AL/ALINKE/Lingua-Translit-${version}.tar.gz";
       hash = "sha256-GtL6vAB52tcIt9nVVDfJ67GS5hC/lgryWUWFi5JZd1I=";
     };
     doCheck = false;
@@ -19063,11 +19063,11 @@ with self;
     };
   };
 
-  LinkEmbedder = buildPerlPackage {
+  LinkEmbedder = buildPerlPackage rec {
     pname = "LinkEmbedder";
     version = "1.20";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JH/JHTHORSEN/LinkEmbedder-1.20.tar.gz";
+      url = "mirror://cpan/authors/id/J/JH/JHTHORSEN/LinkEmbedder-${version}.tar.gz";
       hash = "sha256-sd6LTiXHIplEOeesA0vorjeiCUijG/SF8iu0hvzI3KU=";
     };
     buildInputs = [ TestDeep ];
@@ -19080,11 +19080,11 @@ with self;
     };
   };
 
-  LinuxACL = buildPerlPackage {
+  LinuxACL = buildPerlPackage rec {
     pname = "Linux-ACL";
     version = "0.05";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/N/NA/NAZAROV/Linux-ACL-0.05.tar.gz";
+      url = "mirror://cpan/authors/id/N/NA/NAZAROV/Linux-ACL-${version}.tar.gz";
       hash = "sha256-MSlAwfYPR8T8k/oKnSpiZCX6qDcEDIwvGtWO4J9i83E=";
     };
     buildInputs = [ pkgs.acl ];
@@ -19102,11 +19102,11 @@ with self;
     };
   };
 
-  LinuxDesktopFiles = buildPerlModule {
+  LinuxDesktopFiles = buildPerlModule rec {
     pname = "Linux-DesktopFiles";
     version = "0.25";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TR/TRIZEN/Linux-DesktopFiles-0.25.tar.gz";
+      url = "mirror://cpan/authors/id/T/TR/TRIZEN/Linux-DesktopFiles-${version}.tar.gz";
       hash = "sha256-YDd6dPupD6RlIA7hx0MNvd5p1FTYX57hAcA5gDoH5fU=";
     };
     meta = {
@@ -19116,11 +19116,11 @@ with self;
     };
   };
 
-  LinuxDistribution = buildPerlModule {
+  LinuxDistribution = buildPerlModule rec {
     pname = "Linux-Distribution";
     version = "0.23";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CH/CHORNY/Linux-Distribution-0.23.tar.gz";
+      url = "mirror://cpan/authors/id/C/CH/CHORNY/Linux-Distribution-${version}.tar.gz";
       hash = "sha256-YD4n2mB7PocqZp16ZtdZgvCWkVPqstSyDDQTR7Tr2l8=";
     };
     # The tests fail if the distro it's built on isn't in the supported list.
@@ -19136,11 +19136,11 @@ with self;
     };
   };
 
-  LinuxFD = buildPerlModule {
+  LinuxFD = buildPerlModule rec {
     pname = "Linux-FD";
     version = "0.014";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/L/LE/LEONT/Linux-FD-0.014.tar.gz";
+      url = "mirror://cpan/authors/id/L/LE/LEONT/Linux-FD-${version}.tar.gz";
       hash = "sha256-eDHcJkxG2bh/dkNhdNdmFBRSQ2Mwg+CQqrTZo1LwQ60=";
     };
     buildInputs = [ TestException ];
@@ -19155,11 +19155,11 @@ with self;
     };
   };
 
-  LinuxInotify2 = buildPerlPackage {
+  LinuxInotify2 = buildPerlPackage rec {
     pname = "Linux-Inotify2";
     version = "2.3";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/ML/MLEHMANN/Linux-Inotify2-2.3.tar.gz";
+      url = "mirror://cpan/authors/id/M/ML/MLEHMANN/Linux-Inotify2-${version}.tar.gz";
       hash = "sha256-y5kVD5/6UdvDvl7pjY6RyYzf6uIuuI5xjyzzZ78nDRc=";
     };
     propagatedBuildInputs = [ commonsense ];
@@ -19174,11 +19174,11 @@ with self;
     };
   };
 
-  Linuxusermod = buildPerlPackage {
+  Linuxusermod = buildPerlPackage rec {
     pname = "Linux-usermod";
     version = "0.69";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/V/VI/VIDUL/Linux-usermod-0.69.tar.gz";
+      url = "mirror://cpan/authors/id/V/VI/VIDUL/Linux-usermod-${version}.tar.gz";
       hash = "sha256-l8oYajxBa/ae1i2gRvGmDYjYm45u0lAIsvlueH3unWA=";
     };
     meta = {
@@ -19191,11 +19191,11 @@ with self;
     };
   };
 
-  ListAllUtils = buildPerlPackage {
+  ListAllUtils = buildPerlPackage rec {
     pname = "List-AllUtils";
     version = "0.19";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DR/DROLSKY/List-AllUtils-0.19.tar.gz";
+      url = "mirror://cpan/authors/id/D/DR/DROLSKY/List-AllUtils-${version}.tar.gz";
       hash = "sha256-MKgUarIad4e4xW1YKc+afysVJ207P8oHM2rDjTAC/7w=";
     };
     propagatedBuildInputs = [
@@ -19209,11 +19209,11 @@ with self;
     };
   };
 
-  ListBinarySearch = buildPerlPackage {
+  ListBinarySearch = buildPerlPackage rec {
     pname = "List-BinarySearch";
     version = "0.25";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DA/DAVIDO/List-BinarySearch-0.25.tar.gz";
+      url = "mirror://cpan/authors/id/D/DA/DAVIDO/List-BinarySearch-${version}.tar.gz";
       hash = "sha256-yBEwcb1gQANe6KsBzxtyqRBXQZLx0XkQKud1qXPy6Co=";
     };
     meta = {
@@ -19225,11 +19225,11 @@ with self;
     };
   };
 
-  ListCompare = buildPerlPackage {
+  ListCompare = buildPerlPackage rec {
     pname = "List-Compare";
     version = "0.55";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JK/JKEENAN/List-Compare-0.55.tar.gz";
+      url = "mirror://cpan/authors/id/J/JK/JKEENAN/List-Compare-${version}.tar.gz";
       hash = "sha256-zHGUeYNledUrArwyjtgKmPZ53wQ6mbVxCrLBkWaeuDc=";
     };
     buildInputs = [ CaptureTiny ];
@@ -19243,11 +19243,11 @@ with self;
     };
   };
 
-  ListMoreUtils = buildPerlPackage {
+  ListMoreUtils = buildPerlPackage rec {
     pname = "List-MoreUtils";
     version = "0.430";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RE/REHSACK/List-MoreUtils-0.430.tar.gz";
+      url = "mirror://cpan/authors/id/R/RE/REHSACK/List-MoreUtils-${version}.tar.gz";
       hash = "sha256-Y7H3hCzULZtTjR404DMN5f8VWeTCc3NCUGQYJ29kZSc=";
     };
     propagatedBuildInputs = [
@@ -19264,11 +19264,11 @@ with self;
     };
   };
 
-  ListMoreUtilsXS = buildPerlPackage {
+  ListMoreUtilsXS = buildPerlPackage rec {
     pname = "List-MoreUtils-XS";
     version = "0.430";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RE/REHSACK/List-MoreUtils-XS-0.430.tar.gz";
+      url = "mirror://cpan/authors/id/R/RE/REHSACK/List-MoreUtils-XS-${version}.tar.gz";
       hash = "sha256-6M5G1XwXnuzYdYKT6UAP8wCq8g/v4KnRW5/iMCucskI=";
     };
     meta = {
@@ -19278,11 +19278,11 @@ with self;
     };
   };
 
-  ListSomeUtils = buildPerlPackage {
+  ListSomeUtils = buildPerlPackage rec {
     pname = "List-SomeUtils";
     version = "0.59";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DR/DROLSKY/List-SomeUtils-0.59.tar.gz";
+      url = "mirror://cpan/authors/id/D/DR/DROLSKY/List-SomeUtils-${version}.tar.gz";
       hash = "sha256-+rMDcuTGe/WkYGLaONHQyHVief6tqGbrQ5+ilXGi3Hs=";
     };
     buildInputs = [ TestLeakTrace ];
@@ -19297,11 +19297,11 @@ with self;
     };
   };
 
-  ListUtilsBy = buildPerlModule {
+  ListUtilsBy = buildPerlModule rec {
     pname = "List-UtilsBy";
     version = "0.12";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PE/PEVANS/List-UtilsBy-0.12.tar.gz";
+      url = "mirror://cpan/authors/id/P/PE/PEVANS/List-UtilsBy-${version}.tar.gz";
       hash = "sha256-//EoH9Rp/pgrGlgES+z9lw8xO/86JuHHsrP0wKXtceA=";
     };
     meta = {
@@ -19313,11 +19313,11 @@ with self;
     };
   };
 
-  LocaleCodes = buildPerlPackage {
+  LocaleCodes = buildPerlPackage rec {
     pname = "Locale-Codes";
     version = "3.76";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SB/SBECK/Locale-Codes-3.76.tar.gz";
+      url = "mirror://cpan/authors/id/S/SB/SBECK/Locale-Codes-${version}.tar.gz";
       hash = "sha256-Qo00GFUJ7fbaYoYoAJcohrsCwySTRU/L4Y+Zmk9DXzk=";
     };
     buildInputs = [ TestInter ];
@@ -19331,13 +19331,13 @@ with self;
     };
   };
 
-  LocaleGettext = buildPerlPackage {
+  LocaleGettext = buildPerlPackage rec {
     pname = "gettext";
     version = "1.07";
     strictDeps = true;
     buildInputs = [ pkgs.gettext ];
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PV/PVANDRY/gettext-1.07.tar.gz";
+      url = "mirror://cpan/authors/id/P/PV/PVANDRY/gettext-${version}.tar.gz";
       hash = "sha256-kJ1HlUaX58BCGPlykVt4e9EkTXXjvQFiC8Fn1bvEnBU=";
     };
     env.LANG = "C";
@@ -19350,11 +19350,11 @@ with self;
     };
   };
 
-  LocaleMaketextLexiconGetcontext = buildPerlPackage {
+  LocaleMaketextLexiconGetcontext = buildPerlPackage rec {
     pname = "Locale-Maketext-Lexicon-Getcontext";
     version = "0.05";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SA/SAPER/Locale-Maketext-Lexicon-Getcontext-0.05.tar.gz";
+      url = "mirror://cpan/authors/id/S/SA/SAPER/Locale-Maketext-Lexicon-Getcontext-${version}.tar.gz";
       hash = "sha256-dcsz35RypZYt5UCC9CxqdrJg/EBboQylMkb7H4LAkgg=";
     };
     propagatedBuildInputs = [ LocaleMaketextLexicon ];
@@ -19364,11 +19364,11 @@ with self;
     };
   };
 
-  LocaleMOFile = buildPerlPackage {
+  LocaleMOFile = buildPerlPackage rec {
     pname = "Locale-MO-File";
     version = "0.09";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/ST/STEFFENW/Locale-MO-File-0.09.tar.gz";
+      url = "mirror://cpan/authors/id/S/ST/STEFFENW/Locale-MO-File-${version}.tar.gz";
       hash = "sha256-lwNtw/Cds3BSrp2aUUSH6IS1bZDHbKEtbKtAXSNWSj8=";
     };
     propagatedBuildInputs = [
@@ -19393,11 +19393,11 @@ with self;
     };
   };
 
-  LocaleMaketextFuzzy = buildPerlPackage {
+  LocaleMaketextFuzzy = buildPerlPackage rec {
     pname = "Locale-Maketext-Fuzzy";
     version = "0.11";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/A/AU/AUDREYT/Locale-Maketext-Fuzzy-0.11.tar.gz";
+      url = "mirror://cpan/authors/id/A/AU/AUDREYT/Locale-Maketext-Fuzzy-${version}.tar.gz";
       hash = "sha256-N4UXHOt4zHZxMZo6bYztmxkOCX382bKp68gEzRooL5Y=";
     };
     meta = {
@@ -19406,11 +19406,11 @@ with self;
     };
   };
 
-  LocaleMaketextLexicon = buildPerlPackage {
+  LocaleMaketextLexicon = buildPerlPackage rec {
     pname = "Locale-Maketext-Lexicon";
     version = "1.00";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DR/DRTECH/Locale-Maketext-Lexicon-1.00.tar.gz";
+      url = "mirror://cpan/authors/id/D/DR/DRTECH/Locale-Maketext-Lexicon-${version}.tar.gz";
       hash = "sha256-tz9rBKWNPw446/IRWkwVMvGk7vb6xcaipEnk4Uwd3Hw=";
     };
     meta = {
@@ -19421,11 +19421,11 @@ with self;
     };
   };
 
-  LocaleMsgfmt = buildPerlPackage {
+  LocaleMsgfmt = buildPerlPackage rec {
     pname = "Locale-Msgfmt";
     version = "0.15";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/A/AZ/AZAWAWI/Locale-Msgfmt-0.15.tar.gz";
+      url = "mirror://cpan/authors/id/A/AZ/AZAWAWI/Locale-Msgfmt-${version}.tar.gz";
       hash = "sha256-wydoMcvuz1i+AggbzBgL00jao12iGnc3t7A4pZ9kOrQ=";
     };
     meta = {
@@ -19437,11 +19437,11 @@ with self;
     };
   };
 
-  LocalePO = buildPerlPackage {
+  LocalePO = buildPerlPackage rec {
     pname = "Locale-PO";
     version = "0.27";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CO/COSIMO/Locale-PO-0.27.tar.gz";
+      url = "mirror://cpan/authors/id/C/CO/COSIMO/Locale-PO-${version}.tar.gz";
       hash = "sha256-PJlKS2Pm5Og2xveak/UZIcq3fJDJdT/g+LVCkiDVFrk=";
     };
     propagatedBuildInputs = [ FileSlurp ];
@@ -19454,11 +19454,11 @@ with self;
     };
   };
 
-  LocaleTextDomainOO = buildPerlPackage {
+  LocaleTextDomainOO = buildPerlPackage rec {
     pname = "Locale-TextDomain-OO";
     version = "1.036";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/ST/STEFFENW/Locale-TextDomain-OO-1.036.tar.gz";
+      url = "mirror://cpan/authors/id/S/ST/STEFFENW/Locale-TextDomain-OO-${version}.tar.gz";
       hash = "sha256-tReD4aiWICE+oqg+RbrsOqhunL4en6W590+HSbBUDjg=";
     };
     propagatedBuildInputs = [
@@ -19489,11 +19489,11 @@ with self;
     };
   };
 
-  LocaleTextDomainOOUtil = buildPerlPackage {
+  LocaleTextDomainOOUtil = buildPerlPackage rec {
     pname = "Locale-TextDomain-OO-Util";
     version = "4.002";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/ST/STEFFENW/Locale-TextDomain-OO-Util-4.002.tar.gz";
+      url = "mirror://cpan/authors/id/S/ST/STEFFENW/Locale-TextDomain-OO-Util-${version}.tar.gz";
       hash = "sha256-PF+gf2Xtd8Ap4g0kahBAQRSPGptH4332PzflHQK9RqA=";
     };
     propagatedBuildInputs = [ namespaceautoclean ];
@@ -19511,11 +19511,11 @@ with self;
     };
   };
 
-  LocaleUtilsPlaceholderBabelFish = buildPerlPackage {
+  LocaleUtilsPlaceholderBabelFish = buildPerlPackage rec {
     pname = "Locale-Utils-PlaceholderBabelFish";
     version = "0.006";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/ST/STEFFENW/Locale-Utils-PlaceholderBabelFish-0.006.tar.gz";
+      url = "mirror://cpan/authors/id/S/ST/STEFFENW/Locale-Utils-PlaceholderBabelFish-${version}.tar.gz";
       hash = "sha256-LhwAU5ljqeyr0se5te+QpWBna7A0giUXYin8jqS0pMw=";
     };
     propagatedBuildInputs = [
@@ -19538,11 +19538,11 @@ with self;
     };
   };
 
-  LocaleUtilsPlaceholderMaketext = buildPerlPackage {
+  LocaleUtilsPlaceholderMaketext = buildPerlPackage rec {
     pname = "Locale-Utils-PlaceholderMaketext";
     version = "1.005";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/ST/STEFFENW/Locale-Utils-PlaceholderMaketext-1.005.tar.gz";
+      url = "mirror://cpan/authors/id/S/ST/STEFFENW/Locale-Utils-PlaceholderMaketext-${version}.tar.gz";
       hash = "sha256-UChgS9jzPY0yymkp+9DagP9L30KN6ARfs/Bbp9FdNOs=";
     };
     propagatedBuildInputs = [
@@ -19564,11 +19564,11 @@ with self;
     };
   };
 
-  LocaleUtilsPlaceholderNamed = buildPerlPackage {
+  LocaleUtilsPlaceholderNamed = buildPerlPackage rec {
     pname = "Locale-Utils-PlaceholderNamed";
     version = "1.004";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/ST/STEFFENW/Locale-Utils-PlaceholderNamed-1.004.tar.gz";
+      url = "mirror://cpan/authors/id/S/ST/STEFFENW/Locale-Utils-PlaceholderNamed-${version}.tar.gz";
       hash = "sha256-b9eOojm1w1m6lCJ1N2b2OO5PkM0hdRpZs4YVXipFpr0=";
     };
     propagatedBuildInputs = [
@@ -19590,11 +19590,11 @@ with self;
     };
   };
 
-  locallib = buildPerlPackage {
+  locallib = buildPerlPackage rec {
     pname = "local-lib";
     version = "2.000029";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/H/HA/HAARG/local-lib-2.000029.tar.gz";
+      url = "mirror://cpan/authors/id/H/HA/HAARG/local-lib-${version}.tar.gz";
       hash = "sha256-jfh6EMFMjpCcW0fFcB5LgYfVGeUlHofIBwmwK7M+/dc=";
     };
     propagatedBuildInputs = [ ModuleBuild ];
@@ -19607,11 +19607,11 @@ with self;
     };
   };
 
-  LockFileSimple = buildPerlPackage {
+  LockFileSimple = buildPerlPackage rec {
     pname = "LockFile-Simple";
     version = "0.208";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SC/SCHWIGON/lockfile-simple/LockFile-Simple-0.208.tar.gz";
+      url = "mirror://cpan/authors/id/S/SC/SCHWIGON/lockfile-simple/LockFile-Simple-${version}.tar.gz";
       hash = "sha256-Rcd4lrKloKRfYgKm+BP0N/+LKD+EocYNDE83MIAq86I=";
     };
     meta = {
@@ -19623,11 +19623,11 @@ with self;
     };
   };
 
-  LogAny = buildPerlPackage {
+  LogAny = buildPerlPackage rec {
     pname = "Log-Any";
     version = "1.717";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PR/PREACTION/Log-Any-1.717.tar.gz";
+      url = "mirror://cpan/authors/id/P/PR/PREACTION/Log-Any-${version}.tar.gz";
       hash = "sha256-VmSdoPOQAjDJ49KSUssKdIBvst3r0igFrNc2iVmmW8o=";
     };
     # Syslog test fails.
@@ -19642,11 +19642,11 @@ with self;
     };
   };
 
-  LogAnyAdapterLog4perl = buildPerlPackage {
+  LogAnyAdapterLog4perl = buildPerlPackage rec {
     pname = "Log-Any-Adapter-Log4perl";
     version = "0.09";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PR/PREACTION/Log-Any-Adapter-Log4perl-0.09.tar.gz";
+      url = "mirror://cpan/authors/id/P/PR/PREACTION/Log-Any-Adapter-Log4perl-${version}.tar.gz";
       hash = "sha256-EZfT5BIhS+IIgAz3v1BXsf6hVCRTmip5J8/kb3FuwaU=";
     };
     propagatedBuildInputs = [
@@ -19663,11 +19663,11 @@ with self;
     };
   };
 
-  LogAnyAdapterTAP = buildPerlPackage {
+  LogAnyAdapterTAP = buildPerlPackage rec {
     pname = "Log-Any-Adapter-TAP";
     version = "0.003003";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/N/NE/NERDVANA/Log-Any-Adapter-TAP-0.003003.tar.gz";
+      url = "mirror://cpan/authors/id/N/NE/NERDVANA/Log-Any-Adapter-TAP-${version}.tar.gz";
       hash = "sha256-Ex8GibK0KxsxRJcUxu2o+BHdlqfIZ0jx4DsjnP0BIcA=";
     };
     propagatedBuildInputs = [
@@ -19684,11 +19684,11 @@ with self;
     };
   };
 
-  LogContextual = buildPerlPackage {
+  LogContextual = buildPerlPackage rec {
     pname = "Log-Contextual";
     version = "0.008001";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/F/FR/FREW/Log-Contextual-0.008001.tar.gz";
+      url = "mirror://cpan/authors/id/F/FR/FREW/Log-Contextual-${version}.tar.gz";
       hash = "sha256-uTy8+7h5bVHINuOwAkPNpWMICMFSwU7uXyDKCclFGZM=";
     };
     buildInputs = [ TestFatal ];
@@ -19707,11 +19707,11 @@ with self;
     };
   };
 
-  LogDispatch = buildPerlPackage {
+  LogDispatch = buildPerlPackage rec {
     pname = "Log-Dispatch";
     version = "2.71";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DR/DROLSKY/Log-Dispatch-2.71.tar.gz";
+      url = "mirror://cpan/authors/id/D/DR/DROLSKY/Log-Dispatch-${version}.tar.gz";
       hash = "sha256-nWDZZIw1zidUcx603rfwWAns4b1jO3TXR5Wu2exzJXA=";
     };
     propagatedBuildInputs = [
@@ -19732,11 +19732,11 @@ with self;
     };
   };
 
-  LogDispatchFileRotate = buildPerlPackage {
+  LogDispatchFileRotate = buildPerlPackage rec {
     pname = "Log-Dispatch-FileRotate";
     version = "1.38";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MS/MSCHOUT/Log-Dispatch-FileRotate-1.38.tar.gz";
+      url = "mirror://cpan/authors/id/M/MS/MSCHOUT/Log-Dispatch-FileRotate-${version}.tar.gz";
       hash = "sha256-tV1s7ePwoGQmSI+/pVT0VhMgsBTBAjiTztKVCOW85Ow=";
     };
     propagatedBuildInputs = [
@@ -19757,11 +19757,11 @@ with self;
     };
   };
 
-  LogfileRotate = buildPerlPackage {
+  LogfileRotate = buildPerlPackage rec {
     pname = "Logfile-Rotate";
     version = "1.04";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PA/PAULG/Logfile-Rotate-1.04.tar.gz";
+      url = "mirror://cpan/authors/id/P/PA/PAULG/Logfile-Rotate-${version}.tar.gz";
       hash = "sha256-gQ+LfM2GV9Ox71PNR1glR4Rc67WCArBVObNAhjjK2j4=";
     };
     meta = {
@@ -19775,11 +19775,11 @@ with self;
     };
   };
 
-  Logger = buildPerlPackage {
+  Logger = buildPerlPackage rec {
     pname = "Log-ger";
     version = "0.040";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PE/PERLANCAR/Log-ger-0.040.tar.gz";
+      url = "mirror://cpan/authors/id/P/PE/PERLANCAR/Log-ger-${version}.tar.gz";
       hash = "sha256-6JEdM4ePoWmeQ+jQpU7V1WEEA4Z/9cM5+TQQPRfsZLA=";
     };
     meta = {
@@ -19793,11 +19793,11 @@ with self;
     };
   };
 
-  LogHandler = buildPerlModule {
+  LogHandler = buildPerlModule rec {
     pname = "Log-Handler";
     version = "0.90";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BL/BLOONIX/Log-Handler-0.90.tar.gz";
+      url = "mirror://cpan/authors/id/B/BL/BLOONIX/Log-Handler-${version}.tar.gz";
       hash = "sha256-OlyA5xKEVHcPg6yrjL0+cOXsPVmmHcMnkqF48LMb900=";
     };
     propagatedBuildInputs = [ ParamsValidate ];
@@ -19810,11 +19810,11 @@ with self;
     };
   };
 
-  LogMessage = buildPerlPackage {
+  LogMessage = buildPerlPackage rec {
     pname = "Log-Message";
     version = "0.08";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BI/BINGOS/Log-Message-0.08.tar.gz";
+      url = "mirror://cpan/authors/id/B/BI/BINGOS/Log-Message-${version}.tar.gz";
       hash = "sha256-vWl91iqvJtEY6fCggTQp3rHFRORQFVmHm2H8vf6Z/kY=";
     };
     meta = {
@@ -19826,11 +19826,11 @@ with self;
     };
   };
 
-  LogMessageSimple = buildPerlPackage {
+  LogMessageSimple = buildPerlPackage rec {
     pname = "Log-Message-Simple";
     version = "0.10";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BI/BINGOS/Log-Message-Simple-0.10.tar.gz";
+      url = "mirror://cpan/authors/id/B/BI/BINGOS/Log-Message-Simple-${version}.tar.gz";
       hash = "sha256-qhLRpMCsJguU1Ej6Af66JCqKhctsv9xmQy47W0aK3ZY=";
     };
     propagatedBuildInputs = [ LogMessage ];
@@ -19843,11 +19843,11 @@ with self;
     };
   };
 
-  LogTrace = buildPerlPackage {
+  LogTrace = buildPerlPackage rec {
     pname = "Log-Trace";
     version = "1.070";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BB/BBC/Log-Trace-1.070.tar.gz";
+      url = "mirror://cpan/authors/id/B/BB/BBC/Log-Trace-${version}.tar.gz";
       hash = "sha256-nsuCWO8wwvJN7/SRckDQ/nMkLaWyGSQC95gVsJLtNuM=";
     };
     meta = {
@@ -19856,11 +19856,11 @@ with self;
     };
   };
 
-  MCE = buildPerlPackage {
+  MCE = buildPerlPackage rec {
     pname = "MCE";
     version = "1.901";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MARIOROY/MCE-1.901.tar.gz";
+      url = "mirror://cpan/authors/id/M/MA/MARIOROY/MCE-${version}.tar.gz";
       hash = "sha256-3RRrHpmFPjPBzbtowgJK7nQGeseDlNUbgdH6so9Q0TU=";
     };
     meta = {
@@ -19873,11 +19873,11 @@ with self;
     };
   };
 
-  MCEShared = buildPerlPackage {
+  MCEShared = buildPerlPackage rec {
     pname = "MCE-Shared";
     version = "1.893";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MARIOROY/MCE-Shared-1.893.tar.gz";
+      url = "mirror://cpan/authors/id/M/MA/MARIOROY/MCE-Shared-${version}.tar.gz";
       hash = "sha256-+kxIet+w2zyPK2qidNM9j4J/ojTGMbs689lPpKPJRi8=";
     };
     propagatedBuildInputs = [ MCE ];
@@ -19891,11 +19891,11 @@ with self;
     };
   };
 
-  LogLog4perl = buildPerlPackage {
+  LogLog4perl = buildPerlPackage rec {
     pname = "Log-Log4perl";
     version = "1.57";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETJ/Log-Log4perl-1.57.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETJ/Log-Log4perl-${version}.tar.gz";
       hash = "sha256-D4/Ldjio89tMeX35T9vFYBN0kULy+Uy8lbQ8n8oJahM=";
     };
     meta = {
@@ -19909,11 +19909,11 @@ with self;
     };
   };
 
-  LogDispatchArray = buildPerlPackage {
+  LogDispatchArray = buildPerlPackage rec {
     pname = "Log-Dispatch-Array";
     version = "1.005";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RJ/RJBS/Log-Dispatch-Array-1.005.tar.gz";
+      url = "mirror://cpan/authors/id/R/RJ/RJBS/Log-Dispatch-Array-${version}.tar.gz";
       hash = "sha256-MRZAt6ln+N18m7QaInBzVlY21w30/MHUT+2KgiOzR8o=";
     };
     buildInputs = [ TestDeep ];
@@ -19928,11 +19928,11 @@ with self;
     };
   };
 
-  LogDispatchouli = buildPerlPackage {
+  LogDispatchouli = buildPerlPackage rec {
     pname = "Log-Dispatchouli";
     version = "3.007";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RJ/RJBS/Log-Dispatchouli-3.007.tar.gz";
+      url = "mirror://cpan/authors/id/R/RJ/RJBS/Log-Dispatchouli-${version}.tar.gz";
       hash = "sha256-mIEYlllSukmo+nkaZTaIDIkBf0651ywXRe1n0VwNJyw=";
     };
     buildInputs = [
@@ -19954,11 +19954,11 @@ with self;
     };
   };
 
-  LogJournald = buildPerlModule {
+  LogJournald = buildPerlModule rec {
     pname = "Log-Journald";
     version = "0.30";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/L/LK/LKUNDRAK/Log-Journald-0.30.tar.gz";
+      url = "mirror://cpan/authors/id/L/LK/LKUNDRAK/Log-Journald-${version}.tar.gz";
       hash = "sha256-VZks+aHh+4M/QoMAUlv6fPftRrg+xBT4KgkXibN9CKM=";
     };
     nativeBuildInputs = [ pkgs.pkg-config ];
@@ -19976,11 +19976,11 @@ with self;
     };
   };
 
-  LogLogLite = buildPerlPackage {
+  LogLogLite = buildPerlPackage rec {
     pname = "Log-LogLite";
     version = "0.82";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RA/RANI/Log-LogLite-0.82.tar.gz";
+      url = "mirror://cpan/authors/id/R/RA/RANI/Log-LogLite-${version}.tar.gz";
       hash = "sha256-BQn7i8VDrJZ1pI6xplpjUoYIxsP99ioZ4XBzUA5RGms=";
     };
     propagatedBuildInputs = [ IOLockedFile ];
@@ -19993,11 +19993,11 @@ with self;
     };
   };
 
-  LongJump = buildPerlPackage {
+  LongJump = buildPerlPackage rec {
     pname = "Long-Jump";
     version = "0.000001";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/EX/EXODIST/Long-Jump-0.000001.tar.gz";
+      url = "mirror://cpan/authors/id/E/EX/EXODIST/Long-Jump-${version}.tar.gz";
       hash = "sha256-1dZFbYaZK1Wdj2b8kJYPkZKSzTgDwTQD+qxXV2LHevQ=";
     };
     buildInputs = [ Test2Suite ];
@@ -20010,11 +20010,11 @@ with self;
     };
   };
 
-  LWP = buildPerlPackage {
+  LWP = buildPerlPackage rec {
     pname = "libwww-perl";
     version = "6.72";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/O/OA/OALDERS/libwww-perl-6.72.tar.gz";
+      url = "mirror://cpan/authors/id/O/OA/OALDERS/libwww-perl-${version}.tar.gz";
       hash = "sha256-6bg1T9XiC+IHr+I93VhPzVm/gpmNwHfez2hLodrloF0=";
     };
     propagatedBuildInputs = [
@@ -20050,11 +20050,11 @@ with self;
     };
   };
 
-  LWPAuthenOAuth = buildPerlPackage {
+  LWPAuthenOAuth = buildPerlPackage rec {
     pname = "LWP-Authen-OAuth";
     version = "1.02";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TI/TIMBRODY/LWP-Authen-OAuth-1.02.tar.gz";
+      url = "mirror://cpan/authors/id/T/TI/TIMBRODY/LWP-Authen-OAuth-${version}.tar.gz";
       hash = "sha256-544L196AAs+0dgBzJY1VXvVbLCfAepSz2KIWahf9lrw=";
     };
     propagatedBuildInputs = [ LWP ];
@@ -20067,11 +20067,11 @@ with self;
     };
   };
 
-  LWPMediaTypes = buildPerlPackage {
+  LWPMediaTypes = buildPerlPackage rec {
     pname = "LWP-MediaTypes";
     version = "6.04";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/O/OA/OALDERS/LWP-MediaTypes-6.04.tar.gz";
+      url = "mirror://cpan/authors/id/O/OA/OALDERS/LWP-MediaTypes-${version}.tar.gz";
       hash = "sha256-jxvKEtqxahwqfAOknF5YzOQab+yVGfCq37qNrZl5Gdk=";
     };
     buildInputs = [ TestFatal ];
@@ -20085,11 +20085,11 @@ with self;
     };
   };
 
-  LWPProtocolConnect = buildPerlPackage {
+  LWPProtocolConnect = buildPerlPackage rec {
     pname = "LWP-Protocol-connect";
     version = "6.09";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BE/BENNING/LWP-Protocol-connect-6.09.tar.gz";
+      url = "mirror://cpan/authors/id/B/BE/BENNING/LWP-Protocol-connect-${version}.tar.gz";
       hash = "sha256-nyUjlHdeI6pCwxdmEeWTBjirUo1RkBELRzGqWwvzWhU=";
     };
     buildInputs = [ TestException ];
@@ -20103,11 +20103,11 @@ with self;
     };
   };
 
-  LWPProtocolHttps = buildPerlPackage {
+  LWPProtocolHttps = buildPerlPackage rec {
     pname = "LWP-Protocol-https";
     version = "6.11";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/O/OA/OALDERS/LWP-Protocol-https-6.11.tar.gz";
+      url = "mirror://cpan/authors/id/O/OA/OALDERS/LWP-Protocol-https-${version}.tar.gz";
       hash = "sha256-ATLdvwNmFWXKhQUPKlCU+5Jjy7w8yxpNnEGsm7CDuRc=";
     };
     patches = [ ../development/perl-modules/lwp-protocol-https-cert-file.patch ];
@@ -20132,11 +20132,11 @@ with self;
     };
   };
 
-  LWPProtocolhttp10 = buildPerlPackage {
+  LWPProtocolhttp10 = buildPerlPackage rec {
     pname = "LWP-Protocol-http10";
     version = "6.03";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GA/GAAS/LWP-Protocol-http10-6.03.tar.gz";
+      url = "mirror://cpan/authors/id/G/GA/GAAS/LWP-Protocol-http10-${version}.tar.gz";
       hash = "sha256-8/+pEfnVkYHxcXkQ6iZiCQXCmLdNww99TlE57jAguNM=";
     };
     propagatedBuildInputs = [ LWP ];
@@ -20149,11 +20149,11 @@ with self;
     };
   };
 
-  LWPUserAgentCached = buildPerlPackage {
+  LWPUserAgentCached = buildPerlPackage rec {
     pname = "LWP-UserAgent-Cached";
     version = "0.08";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/O/OL/OLEG/LWP-UserAgent-Cached-0.08.tar.gz";
+      url = "mirror://cpan/authors/id/O/OL/OLEG/LWP-UserAgent-Cached-${version}.tar.gz";
       hash = "sha256-Pc5atMeAQWVs54Vk92Az5b0ew4b1TS57MHQK5I7nh8M=";
     };
     propagatedBuildInputs = [ LWP ];
@@ -20166,11 +20166,11 @@ with self;
     };
   };
 
-  LWPUserAgentDNSHosts = buildPerlModule {
+  LWPUserAgentDNSHosts = buildPerlModule rec {
     pname = "LWP-UserAgent-DNS-Hosts";
     version = "0.14";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MASAKI/LWP-UserAgent-DNS-Hosts-0.14.tar.gz";
+      url = "mirror://cpan/authors/id/M/MA/MASAKI/LWP-UserAgent-DNS-Hosts-${version}.tar.gz";
       hash = "sha256-mWl5RD8Ib/yLNmvbukSGWR2T+SF7wgSz5dZrlHIghx8=";
     };
     propagatedBuildInputs = [
@@ -20194,11 +20194,11 @@ with self;
     };
   };
 
-  LWPUserAgentDetermined = buildPerlPackage {
+  LWPUserAgentDetermined = buildPerlPackage rec {
     pname = "LWP-UserAgent-Determined";
     version = "1.07";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/A/AL/ALEXMV/LWP-UserAgent-Determined-1.07.tar.gz";
+      url = "mirror://cpan/authors/id/A/AL/ALEXMV/LWP-UserAgent-Determined-${version}.tar.gz";
       hash = "sha256-BtjVDozTaSoRy0+0Si+E5UdqmPDi5qSg386fZ+Vd21M=";
     };
     propagatedBuildInputs = [ LWP ];
@@ -20211,11 +20211,11 @@ with self;
     };
   };
 
-  LWPUserAgentMockable = buildPerlModule {
+  LWPUserAgentMockable = buildPerlModule rec {
     pname = "LWP-UserAgent-Mockable";
     version = "1.18";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MJ/MJEMMESON/LWP-UserAgent-Mockable-1.18.tar.gz";
+      url = "mirror://cpan/authors/id/M/MJ/MJEMMESON/LWP-UserAgent-Mockable-${version}.tar.gz";
       hash = "sha256-JYZPUOOlIZ+J00oYQlmFSUWussXtSBjzbw8wIShUQyQ=";
     };
     propagatedBuildInputs = [
@@ -20240,11 +20240,11 @@ with self;
     };
   };
 
-  LWPxParanoidAgent = buildPerlPackage {
+  LWPxParanoidAgent = buildPerlPackage rec {
     pname = "LWPx-ParanoidAgent";
     version = "1.12";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SA/SAXJAZMAN/lwp/LWPx-ParanoidAgent-1.12.tar.gz";
+      url = "mirror://cpan/authors/id/S/SA/SAXJAZMAN/lwp/LWPx-ParanoidAgent-${version}.tar.gz";
       hash = "sha256-zAQa7bdOGDzfkcvryhx71tdk/e5o+9yE8r4IveTg0D0=";
     };
     doCheck = false; # 3 tests fail, probably because they try to connect to the network
@@ -20263,11 +20263,11 @@ with self;
 
   maatkit = callPackage ../development/perl-modules/maatkit { };
 
-  MacPasteboard = buildPerlPackage {
+  MacPasteboard = buildPerlPackage rec {
     pname = "Mac-Pasteboard";
     version = "0.103";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/W/WY/WYANT/Mac-Pasteboard-0.103.tar.gz";
+      url = "mirror://cpan/authors/id/W/WY/WYANT/Mac-Pasteboard-${version}.tar.gz";
       hash = "sha256-L16N0tsNZEVVhITKbULYOcWpfuiqGyUOaU1n1bf2Y0w=";
     };
     meta = {
@@ -20281,11 +20281,11 @@ with self;
     };
   };
 
-  MacPropertyList = buildPerlPackage {
+  MacPropertyList = buildPerlPackage rec {
     pname = "Mac-PropertyList";
     version = "1.504";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BD/BDFOY/Mac-PropertyList-1.504.tar.gz";
+      url = "mirror://cpan/authors/id/B/BD/BDFOY/Mac-PropertyList-${version}.tar.gz";
       hash = "sha256-aIl96Yw2j76c22iF1H3qADxG7Ho3MmNSPvZkVwc7eq4=";
     };
     propagatedBuildInputs = [ XMLEntities ];
@@ -20296,11 +20296,11 @@ with self;
     };
   };
 
-  MacSysProfile = buildPerlPackage {
+  MacSysProfile = buildPerlPackage rec {
     pname = "Mac-SysProfile";
     version = "0.05";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DM/DMUEY/Mac-SysProfile-0.05.tar.gz";
+      url = "mirror://cpan/authors/id/D/DM/DMUEY/Mac-SysProfile-${version}.tar.gz";
       hash = "sha256-QDOXa3dbOcwqaTtyoC1l71p7oDveTU2w3/RuEmx9n2w=";
     };
     propagatedBuildInputs = [ MacPropertyList ];
@@ -20314,11 +20314,11 @@ with self;
     };
   };
 
-  MailAuthenticationResults = buildPerlPackage {
+  MailAuthenticationResults = buildPerlPackage rec {
     pname = "Mail-AuthenticationResults";
     version = "2.20230112";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MB/MBRADSHAW/Mail-AuthenticationResults-2.20230112.tar.gz";
+      url = "mirror://cpan/authors/id/M/MB/MBRADSHAW/Mail-AuthenticationResults-${version}.tar.gz";
       hash = "sha256-wtFEyuAiX4vJ0PX60cPxOdJ89TT85+rHB2T79m/SI0E=";
     };
     buildInputs = [ TestException ];
@@ -20335,11 +20335,11 @@ with self;
     };
   };
 
-  MailDMARC = buildPerlPackage {
+  MailDMARC = buildPerlPackage rec {
     pname = "Mail-DMARC";
     version = "1.20230215";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MB/MBRADSHAW/Mail-DMARC-1.20230215.tar.gz";
+      url = "mirror://cpan/authors/id/M/MB/MBRADSHAW/Mail-DMARC-${version}.tar.gz";
       hash = "sha256-V9z1R1nLkkSOVukUE0D2E0QnTFjZ3WWqkKqczw5+uQM=";
     };
     buildInputs = [
@@ -20387,11 +20387,11 @@ with self;
     };
   };
 
-  MailMaildir = buildPerlPackage {
+  MailMaildir = buildPerlPackage rec {
     version = "1.0.0";
     pname = "Mail-Maildir";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/Z/ZE/ZEROALTI/Mail-Maildir-100/Mail-Maildir-1.0.0.tar.bz2";
+      url = "mirror://cpan/authors/id/Z/ZE/ZEROALTI/Mail-Maildir-100/Mail-Maildir-${version}.tar.bz2";
       hash = "sha256-RF6s2ixmN5ApbXGbypzHKYVUX6GgkBRhdnFgo6/DM88=";
     };
     meta = {
@@ -20403,11 +20403,11 @@ with self;
     };
   };
 
-  MailBox = buildPerlPackage {
+  MailBox = buildPerlPackage rec {
     version = "3.010";
     pname = "Mail-Box";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MARKOV/Mail-Box-3.010.tar.gz";
+      url = "mirror://cpan/authors/id/M/MA/MARKOV/Mail-Box-${version}.tar.gz";
       hash = "sha256-rhlPolDFRcm5FT4/tRA8qyn3nPKs1On9dc7FMiAalWQ=";
     };
 
@@ -20428,11 +20428,11 @@ with self;
     };
   };
 
-  MailMboxMessageParser = buildPerlPackage {
+  MailMboxMessageParser = buildPerlPackage rec {
     pname = "Mail-Mbox-MessageParser";
     version = "1.5111";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DC/DCOPPIT/Mail-Mbox-MessageParser-1.5111.tar.gz";
+      url = "mirror://cpan/authors/id/D/DC/DCOPPIT/Mail-Mbox-MessageParser-${version}.tar.gz";
       hash = "sha256-VyPAqpzBC6ue0eO/2dXJX3FZ5xwaR1QU6xrx3uOkYjc=";
     };
     buildInputs = [
@@ -20453,11 +20453,11 @@ with self;
     };
   };
 
-  MailMessage = buildPerlPackage {
+  MailMessage = buildPerlPackage rec {
     pname = "Mail-Message";
     version = "3.013";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MARKOV/Mail-Message-3.013.tar.gz";
+      url = "mirror://cpan/authors/id/M/MA/MARKOV/Mail-Message-${version}.tar.gz";
       hash = "sha256-yK1YiNsBWkUOti7Cqj6mbcLdwRtwpdtsjKGn+fgg6B8=";
     };
     propagatedBuildInputs = [
@@ -20477,11 +20477,11 @@ with self;
     };
   };
 
-  MailDKIM = buildPerlPackage {
+  MailDKIM = buildPerlPackage rec {
     pname = "Mail-DKIM";
     version = "1.20230911";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MB/MBRADSHAW/Mail-DKIM-1.20230911.tar.gz";
+      url = "mirror://cpan/authors/id/M/MB/MBRADSHAW/Mail-DKIM-${version}.tar.gz";
       hash = "sha256-kecxcoK3JM+9LJtuZjDvFDKISLb8UgPv1w3sL7hyaMo=";
     };
     propagatedBuildInputs = [
@@ -20506,11 +20506,11 @@ with self;
     };
   };
 
-  MailIMAPClient = buildPerlPackage {
+  MailIMAPClient = buildPerlPackage rec {
     pname = "Mail-IMAPClient";
     version = "3.43";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PL/PLOBBES/Mail-IMAPClient-3.43.tar.gz";
+      url = "mirror://cpan/authors/id/P/PL/PLOBBES/Mail-IMAPClient-${version}.tar.gz";
       hash = "sha256-CTyX+sFbR6j+TSk27y3zd6v3fMirdAktISi7lF0ftG8=";
     };
     propagatedBuildInputs = [ ParseRecDescent ];
@@ -20523,11 +20523,11 @@ with self;
     };
   };
 
-  MailPOP3Client = buildPerlPackage {
+  MailPOP3Client = buildPerlPackage rec {
     pname = "Mail-POP3Client";
     version = "2.21";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SD/SDOWD/Mail-POP3Client-2.21.tar.gz";
+      url = "mirror://cpan/authors/id/S/SD/SDOWD/Mail-POP3Client-${version}.tar.gz";
       hash = "sha256-sW7yFJtuNXOHPx5ZDk1RNmxZlLi1MV3xaSXRe4niSQE=";
     };
     meta = {
@@ -20539,11 +20539,11 @@ with self;
     };
   };
 
-  MailRFC822Address = buildPerlPackage {
+  MailRFC822Address = buildPerlPackage rec {
     pname = "Mail-RFC822-Address";
     version = "0.3";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PD/PDWARREN/Mail-RFC822-Address-0.3.tar.gz";
+      url = "mirror://cpan/authors/id/P/PD/PDWARREN/Mail-RFC822-Address-${version}.tar.gz";
       hash = "sha256-NR70EE7LZ17K5pAIJD+ugkPRp+U8aB7rdZ57eBaEyKc=";
     };
     meta = {
@@ -20552,11 +20552,11 @@ with self;
     };
   };
 
-  MailSender = buildPerlPackage {
+  MailSender = buildPerlPackage rec {
     pname = "Mail-Sender";
     version = "0.903";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CA/CAPOEIRAB/Mail-Sender-0.903.tar.gz";
+      url = "mirror://cpan/authors/id/C/CA/CAPOEIRAB/Mail-Sender-${version}.tar.gz";
       hash = "sha256-RBPrSfUgqDGBUYEcywWo1UKXOq2iCqUDrTL5/8mKOb8=";
     };
     meta = {
@@ -20569,11 +20569,11 @@ with self;
     };
   };
 
-  MailSendmail = buildPerlPackage {
+  MailSendmail = buildPerlPackage rec {
     pname = "Mail-Sendmail";
     version = "0.80";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/N/NE/NEILB/Mail-Sendmail-0.80.tar.gz";
+      url = "mirror://cpan/authors/id/N/NE/NEILB/Mail-Sendmail-${version}.tar.gz";
       hash = "sha256-W4qYy1zDnYBEGjiqsBCIXd+A5vzY5uAxQ5LLI+fCaOQ=";
     };
     # The test suite simply loads the module and attempts to send an email to
@@ -20597,11 +20597,11 @@ with self;
     };
   };
 
-  MailSPF = buildPerlPackage {
+  MailSPF = buildPerlPackage rec {
     pname = "Mail-SPF";
     version = "2.9.0";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JM/JMEHNLE/mail-spf/Mail-SPF-v2.9.0.tar.gz";
+      url = "mirror://cpan/authors/id/J/JM/JMEHNLE/mail-spf/Mail-SPF-v${version}.tar.gz";
       hash = "sha256-YctZFfHHrMepMf/Bv8EpG9+sVV4qRusjkbmV6p7LYWI=";
     };
     # remove this patch patches = [ ../development/perl-modules/Mail-SPF.patch ];
@@ -20627,11 +20627,11 @@ with self;
     };
   };
 
-  MailTools = buildPerlPackage {
+  MailTools = buildPerlPackage rec {
     pname = "MailTools";
     version = "2.21";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MARKOV/MailTools-2.21.tar.gz";
+      url = "mirror://cpan/authors/id/M/MA/MARKOV/MailTools-${version}.tar.gz";
       hash = "sha256-Stm9aCa28DonJzMkZrG30piQyNmaMrSzsKjZJu4aRMs=";
     };
     propagatedBuildInputs = [ TimeDate ];
@@ -20645,11 +20645,11 @@ with self;
     };
   };
 
-  MailTransport = buildPerlPackage {
+  MailTransport = buildPerlPackage rec {
     pname = "Mail-Transport";
     version = "3.005";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MARKOV/Mail-Transport-3.005.tar.gz";
+      url = "mirror://cpan/authors/id/M/MA/MARKOV/Mail-Transport-${version}.tar.gz";
       hash = "sha256-0Ny5P3BcEoXYCONN59htvijR7WaqKn3oMPZlH8NRlqM=";
     };
     propagatedBuildInputs = [ MailMessage ];
@@ -20663,11 +20663,11 @@ with self;
     };
   };
 
-  MathBase85 = buildPerlPackage {
+  MathBase85 = buildPerlPackage rec {
     pname = "Math-Base85";
     version = "0.5";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PT/PTC/Math-Base85-0.5.tar.gz";
+      url = "mirror://cpan/authors/id/P/PT/PTC/Math-Base85-${version}.tar.gz";
       hash = "sha256-CwX3+2UKh5ezktjqkPLnK/uNCFBcmi4LlV39RacqNOU=";
     };
     meta = {
@@ -20679,11 +20679,11 @@ with self;
     };
   };
 
-  MathBaseConvert = buildPerlPackage {
+  MathBaseConvert = buildPerlPackage rec {
     pname = "Math-Base-Convert";
     version = "0.11";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MI/MIKER/Math-Base-Convert-0.11.tar.gz";
+      url = "mirror://cpan/authors/id/M/MI/MIKER/Math-Base-Convert-${version}.tar.gz";
       hash = "sha256-jAlxNV8kyTt553rVSkVwCQoaWY/Lm4b1wX66QvOLQOA=";
     };
     meta = {
@@ -20695,11 +20695,11 @@ with self;
     };
   };
 
-  MathLibm = buildPerlPackage {
+  MathLibm = buildPerlPackage rec {
     pname = "Math-Libm";
     version = "1.00";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DS/DSLEWART/Math-Libm-1.00.tar.gz";
+      url = "mirror://cpan/authors/id/D/DS/DSLEWART/Math-Libm-${version}.tar.gz";
       hash = "sha256-v9MJ8oOsjLm/AK+MfDoQvyWr/WQoYcICLvr/CkpSwnY=";
     };
     meta = {
@@ -20711,11 +20711,11 @@ with self;
     };
   };
 
-  MathCalcParser = buildPerlPackage {
+  MathCalcParser = buildPerlPackage rec {
     pname = "Math-Calc-Parser";
     version = "1.005";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DB/DBOOK/Math-Calc-Parser-1.005.tar.gz";
+      url = "mirror://cpan/authors/id/D/DB/DBOOK/Math-Calc-Parser-${version}.tar.gz";
       hash = "sha256-r8PrSWqzo6MBs0N68H4ZfrdDwGCQ8BAdrPggMC8rf3U=";
     };
     buildInputs = [ TestNeeds ];
@@ -20728,11 +20728,11 @@ with self;
     };
   };
 
-  MathCalcUnits = buildPerlPackage {
+  MathCalcUnits = buildPerlPackage rec {
     pname = "Math-Calc-Units";
     version = "1.07";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SF/SFINK/Math-Calc-Units-1.07.tar.gz";
+      url = "mirror://cpan/authors/id/S/SF/SFINK/Math-Calc-Units-${version}.tar.gz";
       hash = "sha256-YePP2ye7O+4nvrlxJN2TB2DhA57cHreBbC9WJ3Zfj48=";
     };
     meta = {
@@ -20745,11 +20745,11 @@ with self;
     };
   };
 
-  MathBigInt = buildPerlPackage {
+  MathBigInt = buildPerlPackage rec {
     pname = "Math-BigInt";
     version = "1.999842";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PJ/PJACKLAM/Math-BigInt-1.999842.tar.gz";
+      url = "mirror://cpan/authors/id/P/PJ/PJACKLAM/Math-BigInt-${version}.tar.gz";
       hash = "sha256-VGAcUMaZPn7hPYw6wzRs8VpNgGMUnNu+husB5WEORnU=";
     };
     meta = {
@@ -20761,11 +20761,11 @@ with self;
     };
   };
 
-  MathBigIntGMP = buildPerlPackage {
+  MathBigIntGMP = buildPerlPackage rec {
     pname = "Math-BigInt-GMP";
     version = "1.6013";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PJ/PJACKLAM/Math-BigInt-GMP-1.6013.tar.gz";
+      url = "mirror://cpan/authors/id/P/PJ/PJACKLAM/Math-BigInt-GMP-${version}.tar.gz";
       hash = "sha256-yxqS4CJn1AUV+OA6TiEvZv0wfJdMu9MT4j3jL98Q9rU=";
     };
     buildInputs = [ pkgs.gmp ];
@@ -20782,11 +20782,11 @@ with self;
     };
   };
 
-  MathBigIntLite = buildPerlPackage {
+  MathBigIntLite = buildPerlPackage rec {
     pname = "Math-BigInt-Lite";
     version = "0.29";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PJ/PJACKLAM/Math-BigInt-Lite-0.29.tar.gz";
+      url = "mirror://cpan/authors/id/P/PJ/PJACKLAM/Math-BigInt-Lite-${version}.tar.gz";
       hash = "sha256-R4YN/KYxl4txxKqZkaGynk7LrzYbW7nrOVl1t//Nd/U=";
     };
     propagatedBuildInputs = [ MathBigInt ];
@@ -20799,11 +20799,11 @@ with self;
     };
   };
 
-  MathClipper = buildPerlModule {
+  MathClipper = buildPerlModule rec {
     pname = "Math-Clipper";
     version = "1.29";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SH/SHELDRAKE/Math-Clipper-1.29.tar.gz";
+      url = "mirror://cpan/authors/id/S/SH/SHELDRAKE/Math-Clipper-${version}.tar.gz";
       hash = "sha256-UyfE8TOGbenXmzGGV/Zp7LSZhgVQs5aGmNRyiHr4dZM=";
     };
     nativeBuildInputs = [ pkgs.ld-is-cc-hook ];
@@ -20823,11 +20823,11 @@ with self;
     };
   };
 
-  MathConvexHullMonotoneChain = buildPerlPackage {
+  MathConvexHullMonotoneChain = buildPerlPackage rec {
     pname = "Math-ConvexHull-MonotoneChain";
     version = "0.01";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SM/SMUELLER/Math-ConvexHull-MonotoneChain-0.01.tar.gz";
+      url = "mirror://cpan/authors/id/S/SM/SMUELLER/Math-ConvexHull-MonotoneChain-${version}.tar.gz";
       hash = "sha256-KIvEWQgmMkVUj5FIKrEkiGjdne5Ef5yibK15YT47lPU=";
     };
     meta = {
@@ -20839,11 +20839,11 @@ with self;
     };
   };
 
-  MathFibonacci = buildPerlPackage {
+  MathFibonacci = buildPerlPackage rec {
     pname = "Math-Fibonacci";
     version = "1.5";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/V/VI/VIPUL/Math-Fibonacci-1.5.tar.gz";
+      url = "mirror://cpan/authors/id/V/VI/VIPUL/Math-Fibonacci-${version}.tar.gz";
       hash = "sha256-cKgobpRVjfmdyS9S2D4eIKe494UrzDod59njOCYLmbo=";
     };
     meta = {
@@ -20852,11 +20852,11 @@ with self;
     };
   };
 
-  MathGMP = buildPerlPackage {
+  MathGMP = buildPerlPackage rec {
     pname = "Math-GMP";
     version = "2.25";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SH/SHLOMIF/Math-GMP-2.25.tar.gz";
+      url = "mirror://cpan/authors/id/S/SH/SHLOMIF/Math-GMP-${version}.tar.gz";
       hash = "sha256-OCtx5Udi9jnppCqbBpNBUZh7pX0Ru3DTXjvsiNUEUM4=";
     };
     buildInputs = [
@@ -20871,11 +20871,11 @@ with self;
     };
   };
 
-  MathGMPz = buildPerlPackage {
+  MathGMPz = buildPerlPackage rec {
     pname = "Math-GMPz";
     version = "0.59";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SI/SISYPHUS/Math-GMPz-0.59.tar.gz";
+      url = "mirror://cpan/authors/id/S/SI/SISYPHUS/Math-GMPz-${version}.tar.gz";
       hash = "sha256-mmrN45G0Ff5f7HwUyCTVUf/j+W81rycYRWuJ3jpkEaQ=";
     };
     buildInputs = [
@@ -20894,11 +20894,11 @@ with self;
     };
   };
 
-  MathGeometryVoronoi = buildPerlPackage {
+  MathGeometryVoronoi = buildPerlPackage rec {
     pname = "Math-Geometry-Voronoi";
     version = "1.3";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SA/SAMTREGAR/Math-Geometry-Voronoi-1.3.tar.gz";
+      url = "mirror://cpan/authors/id/S/SA/SAMTREGAR/Math-Geometry-Voronoi-${version}.tar.gz";
       hash = "sha256-cgdeTpiDzuUURrqVESZMjDKgFagPSlZIo/azgsU0QCw=";
     };
     propagatedBuildInputs = [
@@ -20914,11 +20914,11 @@ with self;
     };
   };
 
-  MathInt128 = buildPerlPackage {
+  MathInt128 = buildPerlPackage rec {
     pname = "Math-Int128";
     version = "0.22";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SA/SALVA/Math-Int128-0.22.tar.gz";
+      url = "mirror://cpan/authors/id/S/SA/SALVA/Math-Int128-${version}.tar.gz";
       hash = "sha256-pjDKQBdThmlV8Rc4SKtbSsStXKatkIfxHN+R3ehRGbw=";
     };
     propagatedBuildInputs = [ MathInt64 ];
@@ -20933,11 +20933,11 @@ with self;
     };
   };
 
-  MathInt64 = buildPerlPackage {
+  MathInt64 = buildPerlPackage rec {
     pname = "Math-Int64";
     version = "0.54";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SA/SALVA/Math-Int64-0.54.tar.gz";
+      url = "mirror://cpan/authors/id/S/SA/SALVA/Math-Int64-${version}.tar.gz";
       hash = "sha256-3PxR5phDfqa5zv4CdiFcVs22p/hePiSitrQYnxlg01E=";
     };
     meta = {
@@ -20983,11 +20983,11 @@ with self;
     };
   };
 
-  MathPlanePath = buildPerlPackage {
+  MathPlanePath = buildPerlPackage rec {
     pname = "Math-PlanePath";
     version = "129";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/K/KR/KRYDE/Math-PlanePath-129.tar.gz";
+      url = "mirror://cpan/authors/id/K/KR/KRYDE/Math-PlanePath-${version}.tar.gz";
       hash = "sha256-jaFdDk1Qd7bF0gN2WyiFv3KOUJ4y3pJkYFwIYhN+OX4=";
     };
     propagatedBuildInputs = [
@@ -21005,11 +21005,11 @@ with self;
     };
   };
 
-  MathPrimeUtil = buildPerlPackage {
+  MathPrimeUtil = buildPerlPackage rec {
     pname = "Math-Prime-Util";
     version = "0.73";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DA/DANAJ/Math-Prime-Util-0.73.tar.gz";
+      url = "mirror://cpan/authors/id/D/DA/DANAJ/Math-Prime-Util-${version}.tar.gz";
       hash = "sha256-Svpt2M25dJm9TsppJYYYEsKdn1oPGsJ62dLZybVgKJQ=";
     };
     propagatedBuildInputs = [ MathPrimeUtilGMP ];
@@ -21025,11 +21025,11 @@ with self;
     };
   };
 
-  MathPrimeUtilGMP = buildPerlPackage {
+  MathPrimeUtilGMP = buildPerlPackage rec {
     pname = "Math-Prime-Util-GMP";
     version = "0.52";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DA/DANAJ/Math-Prime-Util-GMP-0.52.tar.gz";
+      url = "mirror://cpan/authors/id/D/DA/DANAJ/Math-Prime-Util-GMP-${version}.tar.gz";
       hash = "sha256-JpfH/Vx+Nf3sf1DtVqZ76Aei8iZXWJ5jfa01knRAA74=";
     };
     buildInputs = [ pkgs.gmp ];
@@ -21046,11 +21046,11 @@ with self;
     };
   };
 
-  MathProvablePrime = buildPerlPackage {
+  MathProvablePrime = buildPerlPackage rec {
     pname = "Math-ProvablePrime";
     version = "0.51";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/F/FE/FELIPE/Math-ProvablePrime-0.51.tar.gz";
+      url = "mirror://cpan/authors/id/F/FE/FELIPE/Math-ProvablePrime-${version}.tar.gz";
       hash = "sha256-D7YWRJ+weorR6KgJxwghthjlPcD/3ayWVnYY3jPEbBE=";
     };
     buildInputs = [
@@ -21071,11 +21071,11 @@ with self;
     };
   };
 
-  MathRandom = buildPerlPackage {
+  MathRandom = buildPerlPackage rec {
     pname = "Math-Random";
     version = "0.72";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GR/GROMMEL/Math-Random-0.72.tar.gz";
+      url = "mirror://cpan/authors/id/G/GR/GROMMEL/Math-Random-${version}.tar.gz";
       hash = "sha256-vgUiMogR2W3lBdnrrD0JY1kCb6jVw497uZmnjsW8JUw=";
     };
     meta = {
@@ -21088,11 +21088,11 @@ with self;
     };
   };
 
-  MathRandomISAAC = buildPerlPackage {
+  MathRandomISAAC = buildPerlPackage rec {
     pname = "Math-Random-ISAAC";
     version = "1.004";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JA/JAWNSY/Math-Random-ISAAC-1.004.tar.gz";
+      url = "mirror://cpan/authors/id/J/JA/JAWNSY/Math-Random-ISAAC-${version}.tar.gz";
       hash = "sha256-J3PwL78gfpdF52oDffCL9ajMmH7SPFcEDOf3sVYfK3w=";
     };
     buildInputs = [ TestNoWarnings ];
@@ -21108,11 +21108,11 @@ with self;
     };
   };
 
-  MathRandomMTAuto = buildPerlPackage {
+  MathRandomMTAuto = buildPerlPackage rec {
     pname = "Math-Random-MT-Auto";
     version = "6.23";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JD/JDHEDDEN/Math-Random-MT-Auto-6.23.tar.gz";
+      url = "mirror://cpan/authors/id/J/JD/JDHEDDEN/Math-Random-MT-Auto-${version}.tar.gz";
       hash = "sha256-WLy1rTFilk/1oMTS3LqgICwshdnEcElvO3qZh1d3YxM=";
     };
     propagatedBuildInputs = [ ObjectInsideOut ];
@@ -21122,11 +21122,11 @@ with self;
     };
   };
 
-  MathRandomSecure = buildPerlPackage {
+  MathRandomSecure = buildPerlPackage rec {
     pname = "Math-Random-Secure";
     version = "0.080001";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/F/FR/FREW/Math-Random-Secure-0.080001.tar.gz";
+      url = "mirror://cpan/authors/id/F/FR/FREW/Math-Random-Secure-${version}.tar.gz";
       hash = "sha256-v6Sk6BfspyIGfB/z2hKrWrgNbFfapeXnq5NQyixx6zU=";
     };
     buildInputs = [
@@ -21145,11 +21145,11 @@ with self;
     };
   };
 
-  MathRound = buildPerlPackage {
+  MathRound = buildPerlPackage rec {
     pname = "Math-Round";
     version = "0.07";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GR/GROMMEL/Math-Round-0.07.tar.gz";
+      url = "mirror://cpan/authors/id/G/GR/GROMMEL/Math-Round-${version}.tar.gz";
       hash = "sha256-c6cymoblSlwppEA4LlgDCVtY8zEp5hod8Ak7SCTekyc=";
     };
     meta = {
@@ -21161,11 +21161,11 @@ with self;
     };
   };
 
-  MathVecStat = buildPerlPackage {
+  MathVecStat = buildPerlPackage rec {
     pname = "Math-VecStat";
     version = "0.08";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/A/AS/ASPINELLI/Math-VecStat-0.08.tar.gz";
+      url = "mirror://cpan/authors/id/A/AS/ASPINELLI/Math-VecStat-${version}.tar.gz";
       hash = "sha256-QJqODksQJcjoD2KPZal3iqd6soUWFAbKSmwJexNlbQ0=";
     };
     meta = {
@@ -21177,11 +21177,11 @@ with self;
     };
   };
 
-  MaxMindDBCommon = buildPerlPackage {
+  MaxMindDBCommon = buildPerlPackage rec {
     pname = "MaxMind-DB-Common";
     version = "0.040001";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MAXMIND/MaxMind-DB-Common-0.040001.tar.gz";
+      url = "mirror://cpan/authors/id/M/MA/MAXMIND/MaxMind-DB-Common-${version}.tar.gz";
       hash = "sha256-a8bfS9NjANB6pKX4GYrmaUyn4xPAOBCciNvDqZeyG9c=";
     };
     propagatedBuildInputs = [
@@ -21197,11 +21197,11 @@ with self;
     };
   };
 
-  MaxMindDBReader = buildPerlPackage {
+  MaxMindDBReader = buildPerlPackage rec {
     pname = "MaxMind-DB-Reader";
     version = "1.000014";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MAXMIND/MaxMind-DB-Reader-1.000014.tar.gz";
+      url = "mirror://cpan/authors/id/M/MA/MAXMIND/MaxMind-DB-Reader-${version}.tar.gz";
       hash = "sha256-OCAHj5yWf5qIch6kDKBeSZnBxTAb68HRGQYPntXOOak=";
     };
     propagatedBuildInputs = [
@@ -21224,11 +21224,11 @@ with self;
     };
   };
 
-  MaxMindDBReaderXS = buildPerlModule {
+  MaxMindDBReaderXS = buildPerlModule rec {
     pname = "MaxMind-DB-Reader-XS";
     version = "1.000009";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MAXMIND/MaxMind-DB-Reader-XS-1.000009.tar.gz";
+      url = "mirror://cpan/authors/id/M/MA/MAXMIND/MaxMind-DB-Reader-XS-${version}.tar.gz";
       hash = "sha256-qm+4f+0Z1UnymxNd55l+6SsSJ9Ymyw6JBgCpHK3DBTo=";
     };
     propagatedBuildInputs = [
@@ -21250,11 +21250,11 @@ with self;
     };
   };
 
-  MaxMindDBWriter = buildPerlModule {
+  MaxMindDBWriter = buildPerlModule rec {
     pname = "MaxMind-DB-Writer";
     version = "0.300003";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MAXMIND/MaxMind-DB-Writer-0.300003.tar.gz";
+      url = "mirror://cpan/authors/id/M/MA/MAXMIND/MaxMind-DB-Writer-${version}.tar.gz";
       hash = "sha256-ulP1upZfekd/ZxZNl7R1oMESCIcv7fI4mIVQ2SvN6z4=";
     };
     propagatedBuildInputs = [
@@ -21287,11 +21287,11 @@ with self;
     };
   };
 
-  Memoize = buildPerlPackage {
+  Memoize = buildPerlPackage rec {
     pname = "Memoize";
     version = "1.16";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/A/AR/ARISTOTLE/Memoize-1.16.tar.gz";
+      url = "mirror://cpan/authors/id/A/AR/ARISTOTLE/Memoize-${version}.tar.gz";
       hash = "sha256-CRlSvPSS7O41ueW41ykgxYAjRB15IIwduHg3xcV4B74=";
     };
     meta = {
@@ -21303,11 +21303,11 @@ with self;
     };
   };
 
-  MemoizeExpireLRU = buildPerlPackage {
+  MemoizeExpireLRU = buildPerlPackage rec {
     pname = "Memoize-ExpireLRU";
     version = "0.56";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/N/NE/NEILB/Memoize-ExpireLRU-0.56.tar.gz";
+      url = "mirror://cpan/authors/id/N/NE/NEILB/Memoize-ExpireLRU-${version}.tar.gz";
       hash = "sha256-7oNjAcu6uaJLBfxlft+pS3/YV42YNuVmoZHQpbAc1/Y=";
     };
     meta = {
@@ -21320,11 +21320,11 @@ with self;
     };
   };
 
-  MemoryProcess = buildPerlPackage {
+  MemoryProcess = buildPerlPackage rec {
     pname = "Memory-Process";
     version = "0.06";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SK/SKIM/Memory-Process-0.06.tar.gz";
+      url = "mirror://cpan/authors/id/S/SK/SKIM/Memory-Process-${version}.tar.gz";
       hash = "sha256-NYFEiP/SnJdiFiXqOz1wCvv6YO0FW9dZ1OWNnI/UTk4=";
     };
     buildInputs = [
@@ -21343,11 +21343,11 @@ with self;
     };
   };
 
-  MemoryUsage = buildPerlPackage {
+  MemoryUsage = buildPerlPackage rec {
     pname = "Memory-Usage";
     version = "0.201";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DO/DONEILL/Memory-Usage-0.201.tar.gz";
+      url = "mirror://cpan/authors/id/D/DO/DONEILL/Memory-Usage-${version}.tar.gz";
       hash = "sha256-jyr60h5Ap0joHIwPPkDKcYwU3bn7LYgL+9KK6RPOU0k=";
     };
     meta = {
@@ -21359,11 +21359,11 @@ with self;
     };
   };
 
-  Menlo = buildPerlPackage {
+  Menlo = buildPerlPackage rec {
     pname = "Menlo";
     version = "1.9019";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MI/MIYAGAWA/Menlo-1.9019.tar.gz";
+      url = "mirror://cpan/authors/id/M/MI/MIYAGAWA/Menlo-${version}.tar.gz";
       hash = "sha256-O1c/aOezo2qHyGC+JYWZMw+sJItRiFTftWV6xIPcpWU=";
     };
     propagatedBuildInputs = [
@@ -21390,11 +21390,11 @@ with self;
     };
   };
 
-  MenloLegacy = buildPerlPackage {
+  MenloLegacy = buildPerlPackage rec {
     pname = "Menlo-Legacy";
     version = "1.9022";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MI/MIYAGAWA/Menlo-Legacy-1.9022.tar.gz";
+      url = "mirror://cpan/authors/id/M/MI/MIYAGAWA/Menlo-Legacy-${version}.tar.gz";
       hash = "sha256-pqysP+4xioBLQ53lSsvHwn8LRM/a2FUbvJzUWYarwgE=";
     };
     propagatedBuildInputs = [ Menlo ];
@@ -21408,11 +21408,11 @@ with self;
     };
   };
 
-  meta = buildPerlModule {
+  meta = buildPerlModule rec {
     pname = "meta";
     version = "0.012";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PE/PEVANS/meta-0.012.tar.gz";
+      url = "mirror://cpan/authors/id/P/PE/PEVANS/meta-${version}.tar.gz";
       hash = "sha256-Fx0J0wn4APVTTQE4tXMDmpYfEDtDaKhBC3dogzFuuFk=";
     };
     buildInputs = [ Test2Suite ];
@@ -21425,11 +21425,11 @@ with self;
     };
   };
 
-  MetaBuilder = buildPerlModule {
+  MetaBuilder = buildPerlModule rec {
     pname = "Meta-Builder";
     version = "0.004";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/EX/EXODIST/Meta-Builder-0.004.tar.gz";
+      url = "mirror://cpan/authors/id/E/EX/EXODIST/Meta-Builder-${version}.tar.gz";
       hash = "sha256-rLSZqnIG652yHrhTV6dFIb/jva5KZBbVCnx1uTnPVv4=";
     };
     buildInputs = [
@@ -21445,11 +21445,11 @@ with self;
     };
   };
 
-  MetaCPANClient = buildPerlPackage {
+  MetaCPANClient = buildPerlPackage rec {
     pname = "MetaCPAN-Client";
     version = "2.030000";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MI/MICKEY/MetaCPAN-Client-2.030000.tar.gz";
+      url = "mirror://cpan/authors/id/M/MI/MICKEY/MetaCPAN-Client-${version}.tar.gz";
       hash = "sha256-2bdlxSN3VPFyYmljgqc4XZCy0BmGl5gXhisWZLBt068=";
     };
 
@@ -21485,11 +21485,11 @@ with self;
     };
   };
 
-  MethodSignaturesSimple = buildPerlPackage {
+  MethodSignaturesSimple = buildPerlPackage rec {
     pname = "Method-Signatures-Simple";
     version = "1.07";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RH/RHESA/Method-Signatures-Simple-1.07.tar.gz";
+      url = "mirror://cpan/authors/id/R/RH/RHESA/Method-Signatures-Simple-${version}.tar.gz";
       hash = "sha256-yM19Rxl3zIh2BEGSq9mKga/d/yomu5oQu+NY76Nx2tw=";
     };
     propagatedBuildInputs = [ DevelDeclare ];
@@ -21502,11 +21502,11 @@ with self;
     };
   };
 
-  MetricsAny = buildPerlModule {
+  MetricsAny = buildPerlModule rec {
     pname = "Metrics-Any";
     version = "0.10";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PE/PEVANS/Metrics-Any-0.10.tar.gz";
+      url = "mirror://cpan/authors/id/P/PE/PEVANS/Metrics-Any-${version}.tar.gz";
       hash = "sha256-qQ6t+civJKUWu5obZwYfZBhT+QuP7p/8JNK7lyDouZs=";
     };
     buildInputs = [ Test2Suite ];
@@ -21520,12 +21520,12 @@ with self;
   };
 
   # TODO: use CPAN version
-  MHonArc = buildPerlPackage {
+  MHonArc = buildPerlPackage rec {
     pname = "MHonArc";
     version = "2.6.24";
 
     src = fetchurl {
-      url = "mirror://cpan/authors/id/L/LD/LDIDRY/MHonArc-2.6.24.tar.gz";
+      url = "mirror://cpan/authors/id/L/LD/LDIDRY/MHonArc-${version}.tar.gz";
       hash = "sha256-RX3HN07lnLdaBynlHO8vLFK0gYD3Odj9lW6hmIKBXzM=";
     };
 
@@ -21544,11 +21544,11 @@ with self;
     };
   };
 
-  MIMECharset = buildPerlPackage {
+  MIMECharset = buildPerlPackage rec {
     pname = "MIME-Charset";
     version = "1.013.1";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/N/NE/NEZUMI/MIME-Charset-1.013.1.tar.gz";
+      url = "mirror://cpan/authors/id/N/NE/NEZUMI/MIME-Charset-${version}.tar.gz";
       hash = "sha256-G7em4MDSUfI9bmC/hMmt78W3TuxYR1v+5NORB+YIcPA=";
     };
     meta = {
@@ -21560,11 +21560,11 @@ with self;
     };
   };
 
-  mimeConstruct = buildPerlPackage {
+  mimeConstruct = buildPerlPackage rec {
     pname = "mime-construct";
     version = "1.11";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RO/ROSCH/mime-construct-1.11.tar.gz";
+      url = "mirror://cpan/authors/id/R/RO/ROSCH/mime-construct-${version}.tar.gz";
       hash = "sha256-TNe7YbUdQRktFJjBBRqmpMzXWusJtx0uxwanCEpKkwM=";
     };
     outputs = [ "out" ];
@@ -21580,11 +21580,11 @@ with self;
     '';
   };
 
-  MIMEEncWords = buildPerlPackage {
+  MIMEEncWords = buildPerlPackage rec {
     pname = "MIME-EncWords";
     version = "1.014.3";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/N/NE/NEZUMI/MIME-EncWords-1.014.3.tar.gz";
+      url = "mirror://cpan/authors/id/N/NE/NEZUMI/MIME-EncWords-${version}.tar.gz";
       hash = "sha256-6a+1SGEdTn5sULfwa70rG7KAjjeoEN7vtTfGevVIUjg=";
     };
     propagatedBuildInputs = [ MIMECharset ];
@@ -21599,11 +21599,11 @@ with self;
     };
   };
 
-  MIMELite = buildPerlPackage {
+  MIMELite = buildPerlPackage rec {
     pname = "MIME-Lite";
     version = "3.033";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RJ/RJBS/MIME-Lite-3.033.tar.gz";
+      url = "mirror://cpan/authors/id/R/RJ/RJBS/MIME-Lite-${version}.tar.gz";
       hash = "sha256-eKJ58dLiQlUcNH75ehP8Z1dmYCy4TCqAxWlAD082i6s=";
     };
     propagatedBuildInputs = [ EmailDateFormat ];
@@ -21616,11 +21616,11 @@ with self;
     };
   };
 
-  MIMELiteHTML = buildPerlPackage {
+  MIMELiteHTML = buildPerlPackage rec {
     pname = "MIME-Lite-HTML";
     version = "1.24";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/A/AL/ALIAN/MIME-Lite-HTML-1.24.tar.gz";
+      url = "mirror://cpan/authors/id/A/AL/ALIAN/MIME-Lite-HTML-${version}.tar.gz";
       hash = "sha256-22A8y/ZlO80oz6gk1y5RHq0Bn8ivufGFTshy2y082No=";
     };
     doCheck = false;
@@ -21637,11 +21637,11 @@ with self;
     };
   };
 
-  MIMETools = buildPerlPackage {
+  MIMETools = buildPerlPackage rec {
     pname = "MIME-tools";
     version = "5.509";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DS/DSKOLL/MIME-tools-5.509.tar.gz";
+      url = "mirror://cpan/authors/id/D/DS/DSKOLL/MIME-tools-${version}.tar.gz";
       hash = "sha256-ZFefDJI9gdmiGUWG5Hw0dVGeJkbktcECqJIHWfrPaXM=";
     };
     propagatedBuildInputs = [ MailTools ];
@@ -21655,11 +21655,11 @@ with self;
     };
   };
 
-  MIMETypes = buildPerlPackage {
+  MIMETypes = buildPerlPackage rec {
     pname = "MIME-Types";
     version = "2.24";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MARKOV/MIME-Types-2.24.tar.gz";
+      url = "mirror://cpan/authors/id/M/MA/MARKOV/MIME-Types-${version}.tar.gz";
       hash = "sha256-Yp42HyKyIL5QwtpzVOI8BFF1dwmgPCWiLzFg7blMtl8=";
     };
     meta = {
@@ -21672,11 +21672,11 @@ with self;
     };
   };
 
-  Minion = buildPerlPackage {
+  Minion = buildPerlPackage rec {
     pname = "Minion";
     version = "10.31";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SR/SRI/Minion-10.31.tar.gz";
+      url = "mirror://cpan/authors/id/S/SR/SRI/Minion-${version}.tar.gz";
       hash = "sha256-MGj5kDPmnfCBRbWEqR7iJPTpfcYkLhAiIegiCj8oUDs=";
     };
     propagatedBuildInputs = [
@@ -21691,11 +21691,11 @@ with self;
     };
   };
 
-  MinionBackendRedis = buildPerlModule {
+  MinionBackendRedis = buildPerlModule rec {
     pname = "Minion-Backend-Redis";
     version = "0.003";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DF/DFUG/Minion-Backend-Redis-0.003.tar.gz";
+      url = "mirror://cpan/authors/id/D/DF/DFUG/Minion-Backend-Redis-${version}.tar.gz";
       hash = "sha256-zXZRIQbfHKmQF75fObSmXgSCawzZQxe3GsAWGzXzI6A=";
     };
     buildInputs = [ ModuleBuildTiny ];
@@ -21713,11 +21713,11 @@ with self;
     };
   };
 
-  MinionBackendSQLite = buildPerlModule {
+  MinionBackendSQLite = buildPerlModule rec {
     pname = "Minion-Backend-SQLite";
     version = "5.0.7";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DB/DBOOK/Minion-Backend-SQLite-v5.0.7.tar.gz";
+      url = "mirror://cpan/authors/id/D/DB/DBOOK/Minion-Backend-SQLite-v${version}.tar.gz";
       hash = "sha256-zd49IrGv+n32seErKlLp88G2gci1k6G+TeO+aOTaXHI=";
     };
     buildInputs = [ ModuleBuildTiny ];
@@ -21733,11 +21733,11 @@ with self;
     };
   };
 
-  MinionBackendmysql = buildPerlPackage {
+  MinionBackendmysql = buildPerlPackage rec {
     pname = "Minion-Backend-mysql";
     version = "1.003";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PR/PREACTION/Minion-Backend-mysql-1.003.tar.gz";
+      url = "mirror://cpan/authors/id/P/PR/PREACTION/Minion-Backend-mysql-${version}.tar.gz";
       hash = "sha256-aaJcJAyw5NTvTxqjKgTt+Nolt+jTqCDP1kVhWZ7aRUI=";
     };
     buildInputs = [ Testmysqld ];
@@ -21756,11 +21756,11 @@ with self;
     };
   };
 
-  MixinLinewise = buildPerlPackage {
+  MixinLinewise = buildPerlPackage rec {
     pname = "Mixin-Linewise";
     version = "0.111";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RJ/RJBS/Mixin-Linewise-0.111.tar.gz";
+      url = "mirror://cpan/authors/id/R/RJ/RJBS/Mixin-Linewise-${version}.tar.gz";
       hash = "sha256-0o6IUWzptSlcMWMdzM3A/I8qt9ilzIdrsbIBMQh7Ads=";
     };
     propagatedBuildInputs = [
@@ -21777,11 +21777,11 @@ with self;
     };
   };
 
-  MLDBM = buildPerlModule {
+  MLDBM = buildPerlModule rec {
     pname = "MLDBM";
     version = "2.05";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CH/CHORNY/MLDBM-2.05.tar.gz";
+      url = "mirror://cpan/authors/id/C/CH/CHORNY/MLDBM-${version}.tar.gz";
       hash = "sha256-WGiA7QwggBq79nNHR+E+AgPt7+zm68TyDdtQWfAqF6I=";
     };
     meta = {
@@ -21795,11 +21795,11 @@ with self;
 
   MNI-Perllib = callPackage ../development/perl-modules/MNI { };
 
-  Mo = buildPerlPackage {
+  Mo = buildPerlPackage rec {
     pname = "Mo";
     version = "0.40";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TI/TINITA/Mo-0.40.tar.gz";
+      url = "mirror://cpan/authors/id/T/TI/TINITA/Mo-${version}.tar.gz";
       hash = "sha256-kdJBUjkfjCeX7jUDkTja6m3j7gO98+G4ck+lx1VAzrk=";
     };
     meta = {
@@ -21813,11 +21813,11 @@ with self;
     };
   };
 
-  MockConfig = buildPerlPackage {
+  MockConfig = buildPerlPackage rec {
     pname = "Mock-Config";
     version = "0.03";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RU/RURBAN/Mock-Config-0.03.tar.gz";
+      url = "mirror://cpan/authors/id/R/RU/RURBAN/Mock-Config-${version}.tar.gz";
       hash = "sha256-pbg0V1fKTyuTNfW+FOk+u7UChlIzp1W/U7xxVt7sABs=";
     };
     meta = {
@@ -21829,12 +21829,12 @@ with self;
     };
   };
 
-  ModernPerl = buildPerlPackage {
+  ModernPerl = buildPerlPackage rec {
     pname = "Modern-Perl";
     version = "1.20230106";
 
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CH/CHROMATIC/Modern-Perl-1.20230106.tar.gz";
+      url = "mirror://cpan/authors/id/C/CH/CHROMATIC/Modern-Perl-${version}.tar.gz";
       hash = "sha256-BFncq4DOgrY0Yf2B7pTgbpplFdmPP7wxmDjdHmAoUfc=";
     };
     meta = {
@@ -21847,11 +21847,11 @@ with self;
     };
   };
 
-  Modulecpmfile = buildPerlModule {
+  Modulecpmfile = buildPerlModule rec {
     pname = "Module-cpmfile";
     version = "0.006";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SK/SKAJI/Module-cpmfile-0.006.tar.gz";
+      url = "mirror://cpan/authors/id/S/SK/SKAJI/Module-cpmfile-${version}.tar.gz";
       hash = "sha256-G8l24pN3JIlsn26unl3KmB4n+YQwuS3icO41FP0ArA8=";
     };
     buildInputs = [
@@ -21870,11 +21870,11 @@ with self;
     };
   };
 
-  ModuleBuild = buildPerlPackage {
+  ModuleBuild = buildPerlPackage rec {
     pname = "Module-Build";
     version = "0.4234";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/L/LE/LEONT/Module-Build-0.4234.tar.gz";
+      url = "mirror://cpan/authors/id/L/LE/LEONT/Module-Build-${version}.tar.gz";
       hash = "sha256-Zq6sYSdBi+XkcerTdEZIx2a9AUgoJcW2ZlJnXyvIao8=";
     };
     postConfigure = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
@@ -21901,11 +21901,11 @@ with self;
     };
   };
 
-  ModuleBuildDeprecated = buildPerlModule {
+  ModuleBuildDeprecated = buildPerlModule rec {
     pname = "Module-Build-Deprecated";
     version = "0.4210";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/L/LE/LEONT/Module-Build-Deprecated-0.4210.tar.gz";
+      url = "mirror://cpan/authors/id/L/LE/LEONT/Module-Build-Deprecated-${version}.tar.gz";
       hash = "sha256-vgiTE/wjjuIYNHOsqMhrVfs89EeXMSy+m4ktY2JiFwM=";
     };
     doCheck = false;
@@ -21918,11 +21918,11 @@ with self;
     };
   };
 
-  ModuleBuildPluggable = buildPerlModule {
+  ModuleBuildPluggable = buildPerlModule rec {
     pname = "Module-Build-Pluggable";
     version = "0.10";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TO/TOKUHIROM/Module-Build-Pluggable-0.10.tar.gz";
+      url = "mirror://cpan/authors/id/T/TO/TOKUHIROM/Module-Build-Pluggable-${version}.tar.gz";
       hash = "sha256-5bsqyxF3ksmEYogSrLD+w3bLlwyu6O3ldTXgTXYrDkA=";
     };
     propagatedBuildInputs = [
@@ -21941,11 +21941,11 @@ with self;
     };
   };
 
-  ModuleBuildPluggableCPANfile = buildPerlModule {
+  ModuleBuildPluggableCPANfile = buildPerlModule rec {
     pname = "Module-Build-Pluggable-CPANfile";
     version = "0.05";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/K/KA/KAZEBURO/Module-Build-Pluggable-CPANfile-0.05.tar.gz";
+      url = "mirror://cpan/authors/id/K/KA/KAZEBURO/Module-Build-Pluggable-CPANfile-${version}.tar.gz";
       hash = "sha256-SuxsuiQMtueAFkBrajqHVjTMKuwI/8XxVy2hzcQOHnw=";
     };
     buildInputs = [
@@ -21967,11 +21967,11 @@ with self;
     };
   };
 
-  ModuleBuildPluggablePPPort = buildPerlModule {
+  ModuleBuildPluggablePPPort = buildPerlModule rec {
     pname = "Module-Build-Pluggable-PPPort";
     version = "0.04";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TO/TOKUHIROM/Module-Build-Pluggable-PPPort-0.04.tar.gz";
+      url = "mirror://cpan/authors/id/T/TO/TOKUHIROM/Module-Build-Pluggable-PPPort-${version}.tar.gz";
       hash = "sha256-RAhLo9iBXzQ705FYWsXYM5pIB85cDdhMmNuPMQtkwOo=";
     };
     buildInputs = [
@@ -21988,11 +21988,11 @@ with self;
     };
   };
 
-  ModuleBuildTiny = buildPerlModule {
+  ModuleBuildTiny = buildPerlModule rec {
     pname = "Module-Build-Tiny";
     version = "0.047";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/L/LE/LEONT/Module-Build-Tiny-0.047.tar.gz";
+      url = "mirror://cpan/authors/id/L/LE/LEONT/Module-Build-Tiny-${version}.tar.gz";
       hash = "sha256-cSYOlCG5PDPdGz59DPFfdZwMp8dT+oQCeew75w+PjJ0=";
     };
     buildInputs = [ FileShareDir ];
@@ -22009,11 +22009,11 @@ with self;
     };
   };
 
-  ModuleBuildWithXSpp = buildPerlModule {
+  ModuleBuildWithXSpp = buildPerlModule rec {
     pname = "Module-Build-WithXSpp";
     version = "0.14";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SM/SMUELLER/Module-Build-WithXSpp-0.14.tar.gz";
+      url = "mirror://cpan/authors/id/S/SM/SMUELLER/Module-Build-WithXSpp-${version}.tar.gz";
       hash = "sha256-U7PIyP29UPw9rT0Z2iDxtkFO9wZluTEXEMgClp50aTQ=";
     };
     propagatedBuildInputs = [
@@ -22029,11 +22029,11 @@ with self;
     };
   };
 
-  ModuleBuildXSUtil = buildPerlModule {
+  ModuleBuildXSUtil = buildPerlModule rec {
     pname = "Module-Build-XSUtil";
     version = "0.19";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/H/HI/HIDEAKIO/Module-Build-XSUtil-0.19.tar.gz";
+      url = "mirror://cpan/authors/id/H/HI/HIDEAKIO/Module-Build-XSUtil-${version}.tar.gz";
       hash = "sha256-kGOzw0bt60IoB//kn/sjA4xPkA1Kd7hFzktT2XvylAA=";
     };
     buildInputs = [
@@ -22052,11 +22052,11 @@ with self;
     };
   };
 
-  ModuleCompile = buildPerlPackage {
+  ModuleCompile = buildPerlPackage rec {
     pname = "Module-Compile";
     version = "0.38";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/I/IN/INGY/Module-Compile-0.38.tar.gz";
+      url = "mirror://cpan/authors/id/I/IN/INGY/Module-Compile-${version}.tar.gz";
       hash = "sha256-gJDPu2ESNDfu/sPjvthgBdH3xaUp+2/aLr68ZWS5qhA=";
     };
     propagatedBuildInputs = [
@@ -22073,11 +22073,11 @@ with self;
     };
   };
 
-  ModuleCPANTSAnalyse = buildPerlPackage {
+  ModuleCPANTSAnalyse = buildPerlPackage rec {
     pname = "Module-CPANTS-Analyse";
     version = "1.02";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/I/IS/ISHIGAKI/Module-CPANTS-Analyse-1.02.tar.gz";
+      url = "mirror://cpan/authors/id/I/IS/ISHIGAKI/Module-CPANTS-Analyse-${version}.tar.gz";
       hash = "sha256-nhFzm5zQi6LXWllzfx+yl/RYA/KJBjxcdZv8eP1Rbns=";
     };
     propagatedBuildInputs = [
@@ -22105,11 +22105,11 @@ with self;
     };
   };
 
-  ModuleCPANfile = buildPerlPackage {
+  ModuleCPANfile = buildPerlPackage rec {
     pname = "Module-CPANfile";
     version = "1.1004";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MI/MIYAGAWA/Module-CPANfile-1.1004.tar.gz";
+      url = "mirror://cpan/authors/id/M/MI/MIYAGAWA/Module-CPANfile-${version}.tar.gz";
       hash = "sha256-iO++LppkLc6qGGQw/t/PmZqvDgb2zO0opxS45WtRSSE=";
     };
     buildInputs = [ Filepushd ];
@@ -22123,11 +22123,11 @@ with self;
     };
   };
 
-  ModuleExtractUse = buildPerlModule {
+  ModuleExtractUse = buildPerlModule rec {
     pname = "Module-ExtractUse";
     version = "0.345";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DO/DOMM/Module-ExtractUse-0.345.tar.gz";
+      url = "mirror://cpan/authors/id/D/DO/DOMM/Module-ExtractUse-${version}.tar.gz";
       hash = "sha256-juJOh0KrnaeSKL4Yfdoxm01fUKkaHs+H1JQhO1uzDdE=";
     };
     propagatedBuildInputs = [
@@ -22151,11 +22151,11 @@ with self;
     };
   };
 
-  ModuleExtractVERSION = buildPerlPackage {
+  ModuleExtractVERSION = buildPerlPackage rec {
     pname = "Module-Extract-VERSION";
     version = "1.116";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BD/BDFOY/Module-Extract-VERSION-1.116.tar.gz";
+      url = "mirror://cpan/authors/id/B/BD/BDFOY/Module-Extract-VERSION-${version}.tar.gz";
       hash = "sha256-QZA6BoUXgoU0X12oVdkluUVO5xCpeV48TDJ7ri9Vdpg=";
     };
     meta = {
@@ -22165,11 +22165,11 @@ with self;
     };
   };
 
-  ModuleFind = buildPerlPackage {
+  ModuleFind = buildPerlPackage rec {
     pname = "Module-Find";
     version = "0.16";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CR/CRENZ/Module-Find-0.16.tar.gz";
+      url = "mirror://cpan/authors/id/C/CR/CRENZ/Module-Find-${version}.tar.gz";
       hash = "sha256-S8qqN2kVAUco1PUzqYxbWdZlBRzTzbr8lg5aZv0TEJI=";
     };
     meta = {
@@ -22181,11 +22181,11 @@ with self;
     };
   };
 
-  ModuleImplementation = buildPerlPackage {
+  ModuleImplementation = buildPerlPackage rec {
     pname = "Module-Implementation";
     version = "0.09";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DR/DROLSKY/Module-Implementation-0.09.tar.gz";
+      url = "mirror://cpan/authors/id/D/DR/DROLSKY/Module-Implementation-${version}.tar.gz";
       hash = "sha256-wV8aEvDCEwye//PC4a/liHsIzNAzvRMhhtHn1Qh/1m0=";
     };
     buildInputs = [
@@ -22203,11 +22203,11 @@ with self;
     };
   };
 
-  ModuleInfo = buildPerlPackage {
+  ModuleInfo = buildPerlPackage rec {
     pname = "Module-Info";
     version = "0.37";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/N/NE/NEILB/Module-Info-0.37.tar.gz";
+      url = "mirror://cpan/authors/id/N/NE/NEILB/Module-Info-${version}.tar.gz";
       hash = "sha256-jqgCUpeQsZwfNzoeR9g4FmT5xMH3ao2LvG221zEcJEg=";
     };
     buildInputs = [
@@ -22225,11 +22225,11 @@ with self;
     };
   };
 
-  ModuleInstall = buildPerlPackage {
+  ModuleInstall = buildPerlPackage rec {
     pname = "Module-Install";
     version = "1.21";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/Module-Install-1.21.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/Module-Install-${version}.tar.gz";
       hash = "sha256-+/kQB/MFZfOSDhBgVf0NQoeYHV59rYs1MjzktzPxWns=";
     };
     propagatedBuildInputs = [
@@ -22247,11 +22247,11 @@ with self;
     };
   };
 
-  ModuleInstallAuthorRequires = buildPerlPackage {
+  ModuleInstallAuthorRequires = buildPerlPackage rec {
     pname = "Module-Install-AuthorRequires";
     version = "0.02";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/F/FL/FLORA/Module-Install-AuthorRequires-0.02.tar.gz";
+      url = "mirror://cpan/authors/id/F/FL/FLORA/Module-Install-AuthorRequires-${version}.tar.gz";
       hash = "sha256-zGMhU310XSqDqChvhe8zRnRZOcw7NBAgRb7IVg6PTOw=";
     };
     propagatedBuildInputs = [ ModuleInstall ];
@@ -22264,11 +22264,11 @@ with self;
     };
   };
 
-  ModuleInstallAuthorTests = buildPerlPackage {
+  ModuleInstallAuthorTests = buildPerlPackage rec {
     pname = "Module-Install-AuthorTests";
     version = "0.002";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RJ/RJBS/Module-Install-AuthorTests-0.002.tar.gz";
+      url = "mirror://cpan/authors/id/R/RJ/RJBS/Module-Install-AuthorTests-${version}.tar.gz";
       hash = "sha256-QCVyLeY1ft9TwoUBsA59qSzS+fxhG6B1N2Gg4d/zLYg=";
     };
     propagatedBuildInputs = [ ModuleInstall ];
@@ -22281,11 +22281,11 @@ with self;
     };
   };
 
-  ModuleInstallGithubMeta = buildPerlPackage {
+  ModuleInstallGithubMeta = buildPerlPackage rec {
     pname = "Module-Install-GithubMeta";
     version = "0.30";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BI/BINGOS/Module-Install-GithubMeta-0.30.tar.gz";
+      url = "mirror://cpan/authors/id/B/BI/BINGOS/Module-Install-GithubMeta-${version}.tar.gz";
       hash = "sha256-Lq1EyXPHSNctnxmeQcRNwYAf6a4GsPrcWUR2k6PJgoE=";
     };
     buildInputs = [ CaptureTiny ];
@@ -22301,11 +22301,11 @@ with self;
     };
   };
 
-  ModuleInstallReadmeFromPod = buildPerlPackage {
+  ModuleInstallReadmeFromPod = buildPerlPackage rec {
     pname = "Module-Install-ReadmeFromPod";
     version = "0.30";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BI/BINGOS/Module-Install-ReadmeFromPod-0.30.tar.gz";
+      url = "mirror://cpan/authors/id/B/BI/BINGOS/Module-Install-ReadmeFromPod-${version}.tar.gz";
       hash = "sha256-efbfVTZhn6/72mlr3SXMrRfEab8y5RzT5hM2bUlAAWk=";
     };
     buildInputs = [ TestInDistDir ];
@@ -22326,11 +22326,11 @@ with self;
     };
   };
 
-  ModuleInstallReadmeMarkdownFromPod = buildPerlPackage {
+  ModuleInstallReadmeMarkdownFromPod = buildPerlPackage rec {
     pname = "Module-Install-ReadmeMarkdownFromPod";
     version = "0.04";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MATTN/Module-Install-ReadmeMarkdownFromPod-0.04.tar.gz";
+      url = "mirror://cpan/authors/id/M/MA/MATTN/Module-Install-ReadmeMarkdownFromPod-${version}.tar.gz";
       hash = "sha256-MAsuJE+DuaVKlfhATBzTrwY1tPrpdMplOQ7kKOxmhZE=";
     };
     buildInputs = [ URI ];
@@ -22349,11 +22349,11 @@ with self;
     };
   };
 
-  ModuleInstallRepository = buildPerlPackage {
+  ModuleInstallRepository = buildPerlPackage rec {
     pname = "Module-Install-Repository";
     version = "0.06";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MI/MIYAGAWA/Module-Install-Repository-0.06.tar.gz";
+      url = "mirror://cpan/authors/id/M/MI/MIYAGAWA/Module-Install-Repository-${version}.tar.gz";
       hash = "sha256-AOJZDQkznMzL2qMo0SrY7HfoMaOMmtZjcF5Z7LsYcis=";
     };
     buildInputs = [ PathClass ];
@@ -22367,11 +22367,11 @@ with self;
     };
   };
 
-  ModuleInstallXSUtil = buildPerlPackage {
+  ModuleInstallXSUtil = buildPerlPackage rec {
     pname = "Module-Install-XSUtil";
     version = "0.45";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GF/GFUJI/Module-Install-XSUtil-0.45.tar.gz";
+      url = "mirror://cpan/authors/id/G/GF/GFUJI/Module-Install-XSUtil-${version}.tar.gz";
       hash = "sha256-/nHlMyC+4TGXdJoLF2CaomP3H/RuXiwTDpR0Lqar31Y=";
     };
     buildInputs = [ BHooksOPAnnotation ];
@@ -22385,11 +22385,11 @@ with self;
     };
   };
 
-  ModuleManifest = buildPerlPackage {
+  ModuleManifest = buildPerlPackage rec {
     pname = "Module-Manifest";
     version = "1.09";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/Module-Manifest-1.09.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/Module-Manifest-${version}.tar.gz";
       hash = "sha256-o5X4D/FeoOZv1sRThEtnh+1Kh1o82N+ffikoAlC9U5s=";
     };
     buildInputs = [
@@ -22407,11 +22407,11 @@ with self;
     };
   };
 
-  ModulePath = buildPerlPackage {
+  ModulePath = buildPerlPackage rec {
     pname = "Module-Path";
     version = "0.19";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/N/NE/NEILB/Module-Path-0.19.tar.gz";
+      url = "mirror://cpan/authors/id/N/NE/NEILB/Module-Path-${version}.tar.gz";
       hash = "sha256-szF5zk3XPfzefUaAiAS5/7sR2wJF/kVafQAXR1Yv6so=";
     };
     buildInputs = [ DevelFindPerl ];
@@ -22426,11 +22426,11 @@ with self;
     };
   };
 
-  ModulePluggable = buildPerlPackage {
+  ModulePluggable = buildPerlPackage rec {
     pname = "Module-Pluggable";
     version = "5.2";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SI/SIMONW/Module-Pluggable-5.2.tar.gz";
+      url = "mirror://cpan/authors/id/S/SI/SIMONW/Module-Pluggable-${version}.tar.gz";
       hash = "sha256-s/KtReT9ELP7kNkS142LeVqylUgNtW3GToa5+nXFpt8=";
     };
     patches = [
@@ -22447,11 +22447,11 @@ with self;
     };
   };
 
-  ModulePluggableFast = buildPerlPackage {
+  ModulePluggableFast = buildPerlPackage rec {
     pname = "Module-Pluggable-Fast";
     version = "0.19";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MR/MRAMBERG/Module-Pluggable-Fast-0.19.tar.gz";
+      url = "mirror://cpan/authors/id/M/MR/MRAMBERG/Module-Pluggable-Fast-${version}.tar.gz";
       hash = "sha256-CMhXcFjxmTLKG2Zre5EmoYtVajmwi+b7ObBqRTkqB18=";
     };
     propagatedBuildInputs = [ UNIVERSALrequire ];
@@ -22464,11 +22464,11 @@ with self;
     };
   };
 
-  ModuleRefresh = buildPerlPackage {
+  ModuleRefresh = buildPerlPackage rec {
     pname = "Module-Refresh";
     version = "0.18";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BP/BPS/Module-Refresh-0.18.tar.gz";
+      url = "mirror://cpan/authors/id/B/BP/BPS/Module-Refresh-${version}.tar.gz";
       hash = "sha256-4JTaqQmv32SJqeKzJzP2haLBy1zIh2BhB1SGEJsN71k=";
     };
     buildInputs = [ PathClass ];
@@ -22481,11 +22481,11 @@ with self;
     };
   };
 
-  ModuleRuntime = buildPerlModule {
+  ModuleRuntime = buildPerlModule rec {
     pname = "Module-Runtime";
     version = "0.016";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/Z/ZE/ZEFRAM/Module-Runtime-0.016.tar.gz";
+      url = "mirror://cpan/authors/id/Z/ZE/ZEFRAM/Module-Runtime-${version}.tar.gz";
       hash = "sha256-aDAuxkaDNUfUEL4o4JZ223UAb0qlihHzvbRP/pnw8CQ=";
     };
     meta = {
@@ -22497,11 +22497,11 @@ with self;
     };
   };
 
-  ModuleRuntimeConflicts = buildPerlPackage {
+  ModuleRuntimeConflicts = buildPerlPackage rec {
     pname = "Module-Runtime-Conflicts";
     version = "0.003";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/Module-Runtime-Conflicts-0.003.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/Module-Runtime-Conflicts-${version}.tar.gz";
       hash = "sha256-cHzcdQOMcP6Rd5uIisBQ8ShWXTlnupZoDhscfMlzOHU=";
     };
     propagatedBuildInputs = [ DistCheckConflicts ];
@@ -22515,11 +22515,11 @@ with self;
     };
   };
 
-  ModuleScanDeps = buildPerlPackage {
+  ModuleScanDeps = buildPerlPackage rec {
     pname = "Module-ScanDeps";
     version = "1.37";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RS/RSCHUPP/Module-ScanDeps-1.37.tar.gz";
+      url = "mirror://cpan/authors/id/R/RS/RSCHUPP/Module-ScanDeps-${version}.tar.gz";
       hash = "sha256-H14RnK3hRmw5xx5bw1qNT05nJjXbA9eaWg3PCMTitaM=";
     };
     buildInputs = [
@@ -22537,11 +22537,11 @@ with self;
     };
   };
 
-  ModuleSignature = buildPerlPackage {
+  ModuleSignature = buildPerlPackage rec {
     pname = "Module-Signature";
     version = "0.87";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/A/AU/AUDREYT/Module-Signature-0.87.tar.gz";
+      url = "mirror://cpan/authors/id/A/AU/AUDREYT/Module-Signature-${version}.tar.gz";
       hash = "sha256-IU6AVcUP7DcalXQ1IP4mlAAE52FpBjsrROyQoNRdaYI=";
     };
     buildInputs = [ IPCRun ];
@@ -22552,11 +22552,11 @@ with self;
     };
   };
 
-  ModuleUtil = buildPerlModule {
+  ModuleUtil = buildPerlModule rec {
     pname = "Module-Util";
     version = "1.09";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MATTLAW/Module-Util-1.09.tar.gz";
+      url = "mirror://cpan/authors/id/M/MA/MATTLAW/Module-Util-${version}.tar.gz";
       hash = "sha256-bPvLakUGREbsiqDuGn3dxCC1RGkwM0QYeu+E0sfz4sY=";
     };
     meta = {
@@ -22569,11 +22569,11 @@ with self;
     };
   };
 
-  ModuleVersions = buildPerlPackage {
+  ModuleVersions = buildPerlPackage rec {
     pname = "Module-Versions";
     version = "0.02";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TH/THW/Module-Versions-0.02.zip";
+      url = "mirror://cpan/authors/id/T/TH/THW/Module-Versions-${version}.zip";
       hash = "sha256-DTimWxenrFGI1zh8/+f6oSY4Rw3JNxYevz2kh7fR+Dw=";
     };
     buildInputs = [ pkgs.unzip ];
@@ -22586,11 +22586,11 @@ with self;
     };
   };
 
-  ModuleVersionsReport = buildPerlPackage {
+  ModuleVersionsReport = buildPerlPackage rec {
     pname = "Module-Versions-Report";
     version = "1.06";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JE/JESSE/Module-Versions-Report-1.06.tar.gz";
+      url = "mirror://cpan/authors/id/J/JE/JESSE/Module-Versions-Report-${version}.tar.gz";
       hash = "sha256-oyYdDYSxdnjYxP1V6w+JL1FE2BylPqmjjXXRoArZeWo=";
     };
     meta = {
@@ -22602,11 +22602,11 @@ with self;
     };
   };
 
-  MojoDOM58 = buildPerlPackage {
+  MojoDOM58 = buildPerlPackage rec {
     pname = "Mojo-DOM58";
     version = "3.001";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DB/DBOOK/Mojo-DOM58-3.001.tar.gz";
+      url = "mirror://cpan/authors/id/D/DB/DBOOK/Mojo-DOM58-${version}.tar.gz";
       hash = "sha256-GLJtVB5TFEFa3d8xQ2nZQMi6BrESNMpQb9vmzyJPV5Y=";
     };
     meta = {
@@ -22616,11 +22616,11 @@ with self;
     };
   };
 
-  mod_perl2 = buildPerlPackage {
+  mod_perl2 = buildPerlPackage rec {
     pname = "mod_perl";
     version = "2.0.13";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SH/SHAY/mod_perl-2.0.13.tar.gz";
+      url = "mirror://cpan/authors/id/S/SH/SHAY/mod_perl-${version}.tar.gz";
       hash = "sha256-reO+McRHuESIaf7N/KziWNbVh7jGx3PF8ic19w2C1to=";
     };
 
@@ -22635,11 +22635,11 @@ with self;
     };
   };
 
-  Mojolicious = buildPerlPackage {
+  Mojolicious = buildPerlPackage rec {
     pname = "Mojolicious";
     version = "9.39";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SR/SRI/Mojolicious-9.39.tar.gz";
+      url = "mirror://cpan/authors/id/S/SR/SRI/Mojolicious-${version}.tar.gz";
       hash = "sha256-EwpJDXfXYTn3NM4biU1Fm64DgF+x89/dWPxE/oKvPP0=";
     };
     meta = {
@@ -22655,11 +22655,11 @@ with self;
     };
   };
 
-  MojoliciousPluginAssetPack = buildPerlPackage {
+  MojoliciousPluginAssetPack = buildPerlPackage rec {
     pname = "Mojolicious-Plugin-AssetPack";
     version = "2.14";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SR/SRI/Mojolicious-Plugin-AssetPack-2.14.tar.gz";
+      url = "mirror://cpan/authors/id/S/SR/SRI/Mojolicious-Plugin-AssetPack-${version}.tar.gz";
       hash = "sha256-jwWMyIw1mb6/ZjeK7GS91uvNkMljGL3m1ov6551j6qM=";
     };
     propagatedBuildInputs = [
@@ -22675,11 +22675,11 @@ with self;
     };
   };
 
-  MojoliciousPluginGravatar = buildPerlPackage {
+  MojoliciousPluginGravatar = buildPerlPackage rec {
     pname = "Mojolicious-Plugin-Gravatar";
     version = "0.04";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/K/KO/KOORCHIK/Mojolicious-Plugin-Gravatar-0.04.tar.gz";
+      url = "mirror://cpan/authors/id/K/KO/KOORCHIK/Mojolicious-Plugin-Gravatar-${version}.tar.gz";
       hash = "sha256-pJ+XDGxw+ZMLMEp1IWPLlfHZmHEvecsTZAgy5Le2dd0=";
     };
     propagatedBuildInputs = [ Mojolicious ];
@@ -22693,11 +22693,11 @@ with self;
     };
   };
 
-  MojoliciousPluginI18N = buildPerlModule {
+  MojoliciousPluginI18N = buildPerlModule rec {
     pname = "Mojolicious-Plugin-I18N";
     version = "1.6";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SH/SHARIFULN/Mojolicious-Plugin-I18N-1.6.tar.gz";
+      url = "mirror://cpan/authors/id/S/SH/SHARIFULN/Mojolicious-Plugin-I18N-${version}.tar.gz";
       hash = "sha256-Mvte+AN9lUt+zr71wbKyS0IKvYKXAjEvStQnlPUrUU0=";
     };
     propagatedBuildInputs = [ Mojolicious ];
@@ -22711,11 +22711,11 @@ with self;
     };
   };
 
-  MojoliciousPluginMail = buildPerlModule {
+  MojoliciousPluginMail = buildPerlModule rec {
     pname = "Mojolicious-Plugin-Mail";
     version = "1.5";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SH/SHARIFULN/Mojolicious-Plugin-Mail-1.5.tar.gz";
+      url = "mirror://cpan/authors/id/S/SH/SHARIFULN/Mojolicious-Plugin-Mail-${version}.tar.gz";
       hash = "sha256-VvDTQevDp6zzkZ9a3UPpghbqEoWqDYfn+wDAK7Dv8UY=";
     };
     propagatedBuildInputs = [
@@ -22734,11 +22734,11 @@ with self;
     };
   };
 
-  MojoliciousPluginOpenAPI = buildPerlPackage {
+  MojoliciousPluginOpenAPI = buildPerlPackage rec {
     pname = "Mojolicious-Plugin-OpenAPI";
     version = "5.09";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JH/JHTHORSEN/Mojolicious-Plugin-OpenAPI-5.09.tar.gz";
+      url = "mirror://cpan/authors/id/J/JH/JHTHORSEN/Mojolicious-Plugin-OpenAPI-${version}.tar.gz";
       hash = "sha256-BIJdfOIe20G80Ujrz6Gu+Ek258QOhKOdvyeGcdSaMQY=";
     };
     propagatedBuildInputs = [
@@ -22753,11 +22753,11 @@ with self;
     };
   };
 
-  MojoliciousPluginRenderFile = buildPerlPackage {
+  MojoliciousPluginRenderFile = buildPerlPackage rec {
     pname = "Mojolicious-Plugin-RenderFile";
     version = "0.12";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/K/KO/KOORCHIK/Mojolicious-Plugin-RenderFile-0.12.tar.gz";
+      url = "mirror://cpan/authors/id/K/KO/KOORCHIK/Mojolicious-Plugin-RenderFile-${version}.tar.gz";
       hash = "sha256-AT5CoswGvHBBuxPJ3ziK8kAQ5peTqN8PCrHSQKphFz8=";
     };
     propagatedBuildInputs = [ Mojolicious ];
@@ -22772,11 +22772,11 @@ with self;
     };
   };
 
-  MojoliciousPluginStatus = buildPerlPackage {
+  MojoliciousPluginStatus = buildPerlPackage rec {
     pname = "Mojolicious-Plugin-Status";
     version = "1.17";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SR/SRI/Mojolicious-Plugin-Status-1.17.tar.gz";
+      url = "mirror://cpan/authors/id/S/SR/SRI/Mojolicious-Plugin-Status-${version}.tar.gz";
       hash = "sha256-TCsfr+PhkSYby0TiDo75rz+YjR25akrgsG7tQSArh7Q=";
     };
     propagatedBuildInputs = [
@@ -22794,11 +22794,11 @@ with self;
     };
   };
 
-  MojoliciousPluginSyslog = buildPerlPackage {
+  MojoliciousPluginSyslog = buildPerlPackage rec {
     pname = "Mojolicious-Plugin-Syslog";
     version = "0.06";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JH/JHTHORSEN/Mojolicious-Plugin-Syslog-0.06.tar.gz";
+      url = "mirror://cpan/authors/id/J/JH/JHTHORSEN/Mojolicious-Plugin-Syslog-${version}.tar.gz";
       hash = "sha256-IuxL9TYwDseyAYuoV3C9g2ZFDBAwVDZ9srFp9Mh3QRM=";
     };
     propagatedBuildInputs = [ Mojolicious ];
@@ -22810,11 +22810,11 @@ with self;
     };
   };
 
-  MojoliciousPluginTemplateToolkit = buildPerlModule {
+  MojoliciousPluginTemplateToolkit = buildPerlModule rec {
     pname = "Mojolicious-Plugin-TemplateToolkit";
     version = "0.006";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DB/DBOOK/Mojolicious-Plugin-TemplateToolkit-0.006.tar.gz";
+      url = "mirror://cpan/authors/id/D/DB/DBOOK/Mojolicious-Plugin-TemplateToolkit-${version}.tar.gz";
       hash = "sha256-dBoFAmtTArtrKc+I3KICC3rv0iNHgWELpZNaqPCXNKY=";
     };
     buildInputs = [ ModuleBuildTiny ];
@@ -22831,11 +22831,11 @@ with self;
     };
   };
 
-  MojoliciousPluginTextExceptions = buildPerlPackage {
+  MojoliciousPluginTextExceptions = buildPerlPackage rec {
     pname = "Mojolicious-Plugin-TextExceptions";
     version = "0.02";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MR/MRAMBERG/Mojolicious-Plugin-TextExceptions-0.02.tar.gz";
+      url = "mirror://cpan/authors/id/M/MR/MRAMBERG/Mojolicious-Plugin-TextExceptions-${version}.tar.gz";
       hash = "sha256-Oht0BcV4TO5mHP8bARpzlRBN1IS7kbnnWT+ralOb+HQ=";
     };
     propagatedBuildInputs = [ Mojolicious ];
@@ -22847,11 +22847,11 @@ with self;
     };
   };
 
-  MojoliciousPluginWebpack = buildPerlPackage {
+  MojoliciousPluginWebpack = buildPerlPackage rec {
     pname = "Mojolicious-Plugin-Webpack";
     version = "1.02";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JH/JHTHORSEN/Mojolicious-Plugin-Webpack-1.02.tar.gz";
+      url = "mirror://cpan/authors/id/J/JH/JHTHORSEN/Mojolicious-Plugin-Webpack-${version}.tar.gz";
       hash = "sha256-REzqioOZquelrWt8iQ/yFgk8WM6uaxyKBl77cBC3zn0=";
     };
     propagatedBuildInputs = [
@@ -22866,11 +22866,11 @@ with self;
     };
   };
 
-  MojoRedis = buildPerlPackage {
+  MojoRedis = buildPerlPackage rec {
     pname = "Mojo-Redis";
     version = "3.29";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JH/JHTHORSEN/Mojo-Redis-3.29.tar.gz";
+      url = "mirror://cpan/authors/id/J/JH/JHTHORSEN/Mojo-Redis-${version}.tar.gz";
       hash = "sha256-oDMZpF0uYTpsfS1ZrAD9SwtHiGVi5ish3pG0r4llgII=";
     };
     propagatedBuildInputs = [
@@ -22885,11 +22885,11 @@ with self;
     };
   };
 
-  MojoSAML = buildPerlModule {
+  MojoSAML = buildPerlModule rec {
     pname = "Mojo-SAML";
     version = "0.07";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JB/JBERGER/Mojo-SAML-0.07.tar.gz";
+      url = "mirror://cpan/authors/id/J/JB/JBERGER/Mojo-SAML-${version}.tar.gz";
       hash = "sha256-csJMrNtvHXp14uqgBDfHFKv1eafSENSqTT8g8e/0cQ0=";
     };
     buildInputs = [ ModuleBuildTiny ];
@@ -22910,11 +22910,11 @@ with self;
     };
   };
 
-  MojoSQLite = buildPerlModule {
+  MojoSQLite = buildPerlModule rec {
     pname = "Mojo-SQLite";
     version = "3.009";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DB/DBOOK/Mojo-SQLite-3.009.tar.gz";
+      url = "mirror://cpan/authors/id/D/DB/DBOOK/Mojo-SQLite-${version}.tar.gz";
       hash = "sha256-Vzmprz/A/BYrOAMt9hCgcANSY7++C+wWrsUvDd3Xtkc=";
     };
     buildInputs = [ ModuleBuildTiny ];
@@ -22933,11 +22933,11 @@ with self;
     };
   };
 
-  Mojomysql = buildPerlPackage {
+  Mojomysql = buildPerlPackage rec {
     pname = "Mojo-mysql";
     version = "1.26";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JH/JHTHORSEN/Mojo-mysql-1.26.tar.gz";
+      url = "mirror://cpan/authors/id/J/JH/JHTHORSEN/Mojo-mysql-${version}.tar.gz";
       hash = "sha256-H9LjBlr4Je9N2x2W9g9MVc9NCCD77L0wrHGdTeJx5rw=";
     };
     propagatedBuildInputs = [
@@ -22954,11 +22954,11 @@ with self;
     };
   };
 
-  MojoIOLoopDelay = buildPerlModule {
+  MojoIOLoopDelay = buildPerlModule rec {
     pname = "Mojo-IOLoop-Delay";
     version = "8.76";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JB/JBERGER/Mojo-IOLoop-Delay-8.76.tar.gz";
+      url = "mirror://cpan/authors/id/J/JB/JBERGER/Mojo-IOLoop-Delay-${version}.tar.gz";
       hash = "sha256-jsvAYUg3IdkgRZQya+zpXM2/vbbRihc8gt1xgXLQqe0=";
     };
     buildInputs = [ ModuleBuildTiny ];
@@ -22970,11 +22970,11 @@ with self;
     };
   };
 
-  MojoIOLoopForkCall = buildPerlModule {
+  MojoIOLoopForkCall = buildPerlModule rec {
     pname = "Mojo-IOLoop-ForkCall";
     version = "0.21";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JB/JBERGER/Mojo-IOLoop-ForkCall-0.21.tar.gz";
+      url = "mirror://cpan/authors/id/J/JB/JBERGER/Mojo-IOLoop-ForkCall-${version}.tar.gz";
       hash = "sha256-8dpdh4RxvdhvAcQjhQgAgE9ttCtUU8IW8Jslt5RYS3g=";
     };
     propagatedBuildInputs = [
@@ -22997,11 +22997,11 @@ with self;
     };
   };
 
-  MojoJWT = buildPerlModule {
+  MojoJWT = buildPerlModule rec {
     pname = "Mojo-JWT";
     version = "0.09";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JB/JBERGER/Mojo-JWT-0.09.tar.gz";
+      url = "mirror://cpan/authors/id/J/JB/JBERGER/Mojo-JWT-${version}.tar.gz";
       hash = "sha256-wE4DmD4MbyvORdCOoucph5yWee+mNLDmjLa4t7SoWIY=";
     };
     buildInputs = [ ModuleBuildTiny ];
@@ -23017,11 +23017,11 @@ with self;
     };
   };
 
-  MojoPg = buildPerlPackage {
+  MojoPg = buildPerlPackage rec {
     pname = "Mojo-Pg";
     version = "4.27";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SR/SRI/Mojo-Pg-4.27.tar.gz";
+      url = "mirror://cpan/authors/id/S/SR/SRI/Mojo-Pg-${version}.tar.gz";
       hash = "sha256-oyLI3wDj5WVf300LernXmSiTIOKfZP6ZrHrxJEhO+dg=";
     };
     propagatedBuildInputs = [
@@ -23038,11 +23038,11 @@ with self;
     };
   };
 
-  MojoUserAgentCached = buildPerlPackage {
+  MojoUserAgentCached = buildPerlPackage rec {
     pname = "Mojo-UserAgent-Cached";
     version = "1.25";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/N/NI/NICOMEN/Mojo-UserAgent-Cached-1.25.tar.gz";
+      url = "mirror://cpan/authors/id/N/NI/NICOMEN/Mojo-UserAgent-Cached-${version}.tar.gz";
       hash = "sha256-lZmikTjq/ZKPWF7jDvFm0j/x3FKkBn50hyxR4W3shko=";
     };
     buildInputs = [ ModuleInstall ];
@@ -23067,11 +23067,11 @@ with self;
     };
   };
 
-  MonitoringPlugin = buildPerlPackage {
+  MonitoringPlugin = buildPerlPackage rec {
     pname = "Monitoring-Plugin";
     version = "0.40";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/N/NI/NIERLEIN/Monitoring-Plugin-0.40.tar.gz";
+      url = "mirror://cpan/authors/id/N/NI/NIERLEIN/Monitoring-Plugin-${version}.tar.gz";
       hash = "sha256-+LprfifSuwpPmjKVWiRC1OQo0cSLgMixIUL/YRvnI28=";
     };
     propagatedBuildInputs = [
@@ -23092,11 +23092,11 @@ with self;
     };
   };
 
-  IOPipely = buildPerlPackage {
+  IOPipely = buildPerlPackage rec {
     pname = "IO-Pipely";
     version = "0.006";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RC/RCAPUTO/IO-Pipely-0.006.tar.gz";
+      url = "mirror://cpan/authors/id/R/RC/RCAPUTO/IO-Pipely-${version}.tar.gz";
       hash = "sha256-Dj/NhBoyfvtUn6AbIIPcNpXnLqDGMwPlbtUWG/gQQTs=";
     };
     meta = {
@@ -23109,11 +23109,11 @@ with self;
     };
   };
 
-  Moo = buildPerlPackage {
+  Moo = buildPerlPackage rec {
     pname = "Moo";
     version = "2.005005";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/H/HA/HAARG/Moo-2.005005.tar.gz";
+      url = "mirror://cpan/authors/id/H/HA/HAARG/Moo-${version}.tar.gz";
       hash = "sha256-+1opUmSfrtBzc/Igt4AEqcaro4dzkTN0DBdw6bH0sQg=";
     };
     buildInputs = [ TestFatal ];
@@ -23132,11 +23132,11 @@ with self;
     };
   };
 
-  Moose = buildPerlPackage {
+  Moose = buildPerlPackage rec {
     pname = "Moose";
     version = "2.2206";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/Moose-2.2206.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/Moose-${version}.tar.gz";
       hash = "sha256-Z5csTivDn72jhRgXevDme7vrVIVi5OxLdZoaelg+UFs=";
     };
     buildInputs = [
@@ -23174,11 +23174,11 @@ with self;
     };
   };
 
-  MooXHandlesVia = buildPerlPackage {
+  MooXHandlesVia = buildPerlPackage rec {
     pname = "MooX-HandlesVia";
     version = "0.001009";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TO/TOBYINK/MooX-HandlesVia-0.001009.tar.gz";
+      url = "mirror://cpan/authors/id/T/TO/TOBYINK/MooX-HandlesVia-${version}.tar.gz";
       hash = "sha256-cWNT44iU7Lfo5MF7yVSD219ZACsDVBtUpywn8qjzbBI=";
     };
     buildInputs = [
@@ -23199,11 +23199,11 @@ with self;
     };
   };
 
-  MooXLocalePassthrough = buildPerlPackage {
+  MooXLocalePassthrough = buildPerlPackage rec {
     pname = "MooX-Locale-Passthrough";
     version = "0.001";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RE/REHSACK/MooX-Locale-Passthrough-0.001.tar.gz";
+      url = "mirror://cpan/authors/id/R/RE/REHSACK/MooX-Locale-Passthrough-${version}.tar.gz";
       hash = "sha256-egWCflKrWh3eLqXHEpJ7HljI0lFmTZZmJ6353TDsBRI=";
     };
     propagatedBuildInputs = [ Moo ];
@@ -23217,11 +23217,11 @@ with self;
     };
   };
 
-  MooXLocaleTextDomainOO = buildPerlPackage {
+  MooXLocaleTextDomainOO = buildPerlPackage rec {
     pname = "MooX-Locale-TextDomain-OO";
     version = "0.001";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RE/REHSACK/MooX-Locale-TextDomain-OO-0.001.tar.gz";
+      url = "mirror://cpan/authors/id/R/RE/REHSACK/MooX-Locale-TextDomain-OO-${version}.tar.gz";
       hash = "sha256-W45Sz/3YSpXTaMoQuUNUG5lqk+DQY5b0/hkzVojkFz0=";
     };
     propagatedBuildInputs = [
@@ -23238,11 +23238,11 @@ with self;
     };
   };
 
-  MooXOptions = buildPerlPackage {
+  MooXOptions = buildPerlPackage rec {
     pname = "MooX-Options";
     version = "4.103";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RE/REHSACK/MooX-Options-4.103.tar.gz";
+      url = "mirror://cpan/authors/id/R/RE/REHSACK/MooX-Options-${version}.tar.gz";
       hash = "sha256-TfnVdPjybbAivwbBvaRwgolFEJjC4VYzNd840jsHMm0=";
     };
     propagatedBuildInputs = [
@@ -23271,11 +23271,11 @@ with self;
     };
   };
 
-  MooXSingleton = buildPerlModule {
+  MooXSingleton = buildPerlModule rec {
     pname = "MooX-Singleton";
     version = "1.20";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/A/AJ/AJGB/MooX-Singleton-1.20.tar.gz";
+      url = "mirror://cpan/authors/id/A/AJ/AJGB/MooX-Singleton-${version}.tar.gz";
       hash = "sha256-99dib//emPhewSwe4msB8Tmk3d0vRT6lbDQd8ZTjIQ4=";
     };
     propagatedBuildInputs = [ RoleTiny ];
@@ -23290,11 +23290,11 @@ with self;
     };
   };
 
-  MooXStrictConstructor = buildPerlPackage {
+  MooXStrictConstructor = buildPerlPackage rec {
     pname = "MooX-StrictConstructor";
     version = "0.011";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/H/HA/HARTZELL/MooX-StrictConstructor-0.011.tar.gz";
+      url = "mirror://cpan/authors/id/H/HA/HARTZELL/MooX-StrictConstructor-${version}.tar.gz";
       hash = "sha256-2jgvgi/8TiKgOqQZpCVydJmdNtiaThI27PT892vGU+I=";
     };
     propagatedBuildInputs = [
@@ -23312,11 +23312,11 @@ with self;
     };
   };
 
-  MooXTypesMooseLike = buildPerlPackage {
+  MooXTypesMooseLike = buildPerlPackage rec {
     pname = "MooX-Types-MooseLike";
     version = "0.29";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MATEU/MooX-Types-MooseLike-0.29.tar.gz";
+      url = "mirror://cpan/authors/id/M/MA/MATEU/MooX-Types-MooseLike-${version}.tar.gz";
       hash = "sha256-HTeAqpvqQwr75lqox25xjxBFzniKrdpBFvWdO3p60rQ=";
     };
     propagatedBuildInputs = [ ModuleRuntime ];
@@ -23333,11 +23333,11 @@ with self;
     };
   };
 
-  MooXTypesMooseLikeNumeric = buildPerlPackage {
+  MooXTypesMooseLikeNumeric = buildPerlPackage rec {
     pname = "MooX-Types-MooseLike-Numeric";
     version = "1.03";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MATEU/MooX-Types-MooseLike-Numeric-1.03.tar.gz";
+      url = "mirror://cpan/authors/id/M/MA/MATEU/MooX-Types-MooseLike-Numeric-${version}.tar.gz";
       hash = "sha256-Fq3rYXuWPQEBeZIsLk6HYt93x1Iy4XMgtFmGjElwxEs=";
     };
     buildInputs = [
@@ -23354,11 +23354,11 @@ with self;
     };
   };
 
-  MooXTypeTiny = buildPerlPackage {
+  MooXTypeTiny = buildPerlPackage rec {
     pname = "MooX-TypeTiny";
     version = "0.002003";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/H/HA/HAARG/MooX-TypeTiny-0.002003.tar.gz";
+      url = "mirror://cpan/authors/id/H/HA/HAARG/MooX-TypeTiny-${version}.tar.gz";
       hash = "sha256-2B4m/2+NsQJh8Ah/ltxUNn3LSanz3o1TI4+DTs4ZYks=";
     };
     buildInputs = [ TestFatal ];
@@ -23376,11 +23376,11 @@ with self;
     };
   };
 
-  MooseAutobox = buildPerlModule {
+  MooseAutobox = buildPerlModule rec {
     pname = "Moose-Autobox";
     version = "0.16";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/Moose-Autobox-0.16.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/Moose-Autobox-${version}.tar.gz";
       hash = "sha256-kkAdpM9ITrcYjsGWtoGG76eCoQK0UeoVbNi4dy5ocFU=";
     };
     buildInputs = [
@@ -23404,11 +23404,11 @@ with self;
     };
   };
 
-  MooseXABC = buildPerlPackage {
+  MooseXABC = buildPerlPackage rec {
     pname = "MooseX-ABC";
     version = "0.06";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DO/DOY/MooseX-ABC-0.06.tar.gz";
+      url = "mirror://cpan/authors/id/D/DO/DOY/MooseX-ABC-${version}.tar.gz";
       hash = "sha256-Tr7suUbkVSssRyH1u/I+9huTJlELVzlr9ZkLEW8Dfuo=";
     };
     buildInputs = [ TestFatal ];
@@ -23423,11 +23423,11 @@ with self;
     };
   };
 
-  MooseXAliases = buildPerlPackage {
+  MooseXAliases = buildPerlPackage rec {
     pname = "MooseX-Aliases";
     version = "0.11";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DO/DOY/MooseX-Aliases-0.11.tar.gz";
+      url = "mirror://cpan/authors/id/D/DO/DOY/MooseX-Aliases-${version}.tar.gz";
       hash = "sha256-xIUPlyQmw0R6ru2Ny0Az6ERgylFwWtPqeLY6+Rn+B0g=";
     };
     buildInputs = [ TestFatal ];
@@ -23441,11 +23441,11 @@ with self;
     };
   };
 
-  MooseXAppCmd = buildPerlModule {
+  MooseXAppCmd = buildPerlModule rec {
     pname = "MooseX-App-Cmd";
     version = "0.34";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-App-Cmd-0.34.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-App-Cmd-${version}.tar.gz";
       hash = "sha256-9eLy7xKcOI8qPjb1PeWYBErxtyLofXEFKdBcwl0jesI=";
     };
     buildInputs = [
@@ -23469,11 +23469,11 @@ with self;
     };
   };
 
-  MooseXStorageFormatJSONpm = buildPerlPackage {
+  MooseXStorageFormatJSONpm = buildPerlPackage rec {
     pname = "MooseX-Storage-Format-JSONpm";
     version = "0.093094";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RJ/RJBS/MooseX-Storage-Format-JSONpm-0.093094.tar.gz";
+      url = "mirror://cpan/authors/id/R/RJ/RJBS/MooseX-Storage-Format-JSONpm-${version}.tar.gz";
       hash = "sha256-9sgItyC99HI4VaZ4sblQLHSSABXFq8YL2uasYNFGxYQ=";
     };
     buildInputs = [
@@ -23499,11 +23499,11 @@ with self;
     };
   };
 
-  MooX = buildPerlPackage {
+  MooX = buildPerlPackage rec {
     pname = "MooX";
     version = "0.101";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GE/GETTY/MooX-0.101.tar.gz";
+      url = "mirror://cpan/authors/id/G/GE/GETTY/MooX-${version}.tar.gz";
       hash = "sha256-L/kaZW54quCspCKTgp16flrLm/IrBAFjWyq2yHDeMtU=";
     };
     propagatedBuildInputs = [
@@ -23521,11 +23521,11 @@ with self;
     };
   };
 
-  MooXAliases = buildPerlPackage {
+  MooXAliases = buildPerlPackage rec {
     pname = "MooX-Aliases";
     version = "0.001006";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/H/HA/HAARG/MooX-Aliases-0.001006.tar.gz";
+      url = "mirror://cpan/authors/id/H/HA/HAARG/MooX-Aliases-${version}.tar.gz";
       hash = "sha256-AWAxJ4ysYSY9AZUt/lv7XztGtLhCsv/6nyybiKrGOGc=";
     };
     propagatedBuildInputs = [
@@ -23542,11 +23542,11 @@ with self;
     };
   };
 
-  MooXCmd = buildPerlPackage {
+  MooXCmd = buildPerlPackage rec {
     pname = "MooX-Cmd";
     version = "0.017";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RE/REHSACK/MooX-Cmd-0.017.tar.gz";
+      url = "mirror://cpan/authors/id/R/RE/REHSACK/MooX-Cmd-${version}.tar.gz";
       hash = "sha256-lD/yjaqAiXMnx8X+xacQDPqsktrw+fl8OOOnfQCucPU=";
     };
     propagatedBuildInputs = [
@@ -23568,11 +23568,11 @@ with self;
     };
   };
 
-  MooXlate = buildPerlPackage {
+  MooXlate = buildPerlPackage rec {
     pname = "MooX-late";
     version = "0.100";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TO/TOBYINK/MooX-late-0.100.tar.gz";
+      url = "mirror://cpan/authors/id/T/TO/TOBYINK/MooX-late-${version}.tar.gz";
       hash = "sha256-KuWx49pavA5ABieOy8+o+nwiTqVSmmpoisuyKcCeal8=";
     };
     buildInputs = [
@@ -23593,11 +23593,11 @@ with self;
     };
   };
 
-  MouseXSimpleConfig = buildPerlPackage {
+  MouseXSimpleConfig = buildPerlPackage rec {
     pname = "MouseX-SimpleConfig";
     version = "0.11";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MJ/MJGARDNER/MouseX-SimpleConfig-0.11.tar.gz";
+      url = "mirror://cpan/authors/id/M/MJ/MJGARDNER/MouseX-SimpleConfig-${version}.tar.gz";
       hash = "sha256-JX84QJHTPTQDc6YVOUcDnGmNxEnR75iTNWRPw9LaAGk=";
     };
     propagatedBuildInputs = [
@@ -23613,11 +23613,11 @@ with self;
     };
   };
 
-  TestArchiveLibarchive = buildPerlPackage {
+  TestArchiveLibarchive = buildPerlPackage rec {
     pname = "Test-Archive-Libarchive";
     version = "0.02";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PL/PLICEASE/Test-Archive-Libarchive-0.02.tar.gz";
+      url = "mirror://cpan/authors/id/P/PL/PLICEASE/Test-Archive-Libarchive-${version}.tar.gz";
       hash = "sha256-KxkYZx4F2i2dIiwQx9kXWFpiQYb+r7j4SQhZnDRwJ1E=";
     };
     propagatedBuildInputs = [
@@ -23635,11 +23635,11 @@ with self;
     };
   };
 
-  TestPostgreSQL = buildPerlModule {
+  TestPostgreSQL = buildPerlModule rec {
     pname = "Test-PostgreSQL";
     version = "1.29";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TJ/TJC/Test-PostgreSQL-1.29.tar.gz";
+      url = "mirror://cpan/authors/id/T/TJ/TJC/Test-PostgreSQL-${version}.tar.gz";
       hash = "sha256-GKz35YnKTMqc3kdgm1NsnYI8hWLRqlIQwWjl6xuOT54=";
     };
     buildInputs = [
@@ -23667,11 +23667,11 @@ with self;
     };
   };
 
-  TestUseAllModules = buildPerlPackage {
+  TestUseAllModules = buildPerlPackage rec {
     pname = "Test-UseAllModules";
     version = "0.17";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/I/IS/ISHIGAKI/Test-UseAllModules-0.17.tar.gz";
+      url = "mirror://cpan/authors/id/I/IS/ISHIGAKI/Test-UseAllModules-${version}.tar.gz";
       hash = "sha256-px8v6LlquL/Cdgqh0xNeoEmlsg3LEFRXt2mhGVx6JQk=";
     };
     meta = {
@@ -23683,11 +23683,11 @@ with self;
     };
   };
 
-  TestValgrind = buildPerlPackage {
+  TestValgrind = buildPerlPackage rec {
     pname = "Test-Valgrind";
     version = "1.19";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/V/VP/VPIT/Test-Valgrind-1.19.tar.gz";
+      url = "mirror://cpan/authors/id/V/VP/VPIT/Test-Valgrind-${version}.tar.gz";
       hash = "sha256-GDinoV/ueo8Gnk5rRhxeFpBYthW437Q3hLPV2hpggRs=";
     };
     propagatedBuildInputs = [
@@ -23706,11 +23706,11 @@ with self;
     };
   };
 
-  MouseXTypesPathClass = buildPerlPackage {
+  MouseXTypesPathClass = buildPerlPackage rec {
     pname = "MouseX-Types-Path-Class";
     version = "0.07";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MASAKI/MouseX-Types-Path-Class-0.07.tar.gz";
+      url = "mirror://cpan/authors/id/M/MA/MASAKI/MouseX-Types-Path-Class-${version}.tar.gz";
       hash = "sha256-Io1LTz8O2VRyeGkdC3xf5T2Qh0pp33CaSXA8avh8Cd4=";
     };
     buildInputs = [ TestUseAllModules ];
@@ -23727,11 +23727,11 @@ with self;
     };
   };
 
-  MouseXTypes = buildPerlPackage {
+  MouseXTypes = buildPerlPackage rec {
     pname = "MouseX-Types";
     version = "0.06";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GF/GFUJI/MouseX-Types-0.06.tar.gz";
+      url = "mirror://cpan/authors/id/G/GF/GFUJI/MouseX-Types-${version}.tar.gz";
       hash = "sha256-dyiEQf2t0Vvu7JoIE+zorsFULx2M6q7BR1Wz8xb7z4s=";
     };
     buildInputs = [ TestException ];
@@ -23745,11 +23745,11 @@ with self;
     };
   };
 
-  MouseXConfigFromFile = buildPerlPackage {
+  MouseXConfigFromFile = buildPerlPackage rec {
     pname = "MouseX-ConfigFromFile";
     version = "0.05";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MASAKI/MouseX-ConfigFromFile-0.05.tar.gz";
+      url = "mirror://cpan/authors/id/M/MA/MASAKI/MouseX-ConfigFromFile-${version}.tar.gz";
       hash = "sha256-khsxyxP8H5gqYC+OI4Fbet0joiQlfkN5Dih1BM6HlTQ=";
     };
     buildInputs = [ TestUseAllModules ];
@@ -23763,11 +23763,11 @@ with self;
     };
   };
 
-  MouseXGetopt = buildPerlModule {
+  MouseXGetopt = buildPerlModule rec {
     pname = "MouseX-Getopt";
     version = "0.38";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GF/GFUJI/MouseX-Getopt-0.38.tar.gz";
+      url = "mirror://cpan/authors/id/G/GF/GFUJI/MouseX-Getopt-${version}.tar.gz";
       hash = "sha256-3j6o70Ut2VAeqMTtqHRLciRgJgKwRpJgft19YrefA48=";
     };
     buildInputs = [
@@ -23795,11 +23795,11 @@ with self;
     };
   };
 
-  MooseXAttributeChained = buildPerlModule {
+  MooseXAttributeChained = buildPerlModule rec {
     pname = "MooseX-Attribute-Chained";
     version = "1.0.3";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TO/TOMHUKINS/MooseX-Attribute-Chained-1.0.3.tar.gz";
+      url = "mirror://cpan/authors/id/T/TO/TOMHUKINS/MooseX-Attribute-Chained-${version}.tar.gz";
       hash = "sha256-5+OKp8O3i1c06dQ892gy/OAHZ+alPV3Xmhci2GdtXk4=";
     };
     propagatedBuildInputs = [ Moose ];
@@ -23812,11 +23812,11 @@ with self;
     };
   };
 
-  MooseXAttributeHelpers = buildPerlModule {
+  MooseXAttributeHelpers = buildPerlModule rec {
     pname = "MooseX-AttributeHelpers";
     version = "0.25";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-AttributeHelpers-0.25.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-AttributeHelpers-${version}.tar.gz";
       hash = "sha256-sMgZ7IOZmyWLJI+CBZ+ll1oM7jZUI6u+4O+spUAcXsY=";
     };
     buildInputs = [
@@ -23834,11 +23834,11 @@ with self;
     };
   };
 
-  MooseXClone = buildPerlModule {
+  MooseXClone = buildPerlModule rec {
     pname = "MooseX-Clone";
     version = "0.06";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Clone-0.06.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Clone-${version}.tar.gz";
       hash = "sha256-y9eCXbnnSwU/UkVEoBTwZv3OKQMW67Vo+HZ5GBs5jac=";
     };
     propagatedBuildInputs = [
@@ -23856,11 +23856,11 @@ with self;
     };
   };
 
-  MooseXConfigFromFile = buildPerlModule {
+  MooseXConfigFromFile = buildPerlModule rec {
     pname = "MooseX-ConfigFromFile";
     version = "0.14";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-ConfigFromFile-0.14.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-ConfigFromFile-${version}.tar.gz";
       hash = "sha256-mtNDzZ+G1xS+m1S5xopEPYrMZQG2rWsV6coBMLLpbwg=";
     };
     buildInputs = [
@@ -23881,11 +23881,11 @@ with self;
     };
   };
 
-  MooseXDaemonize = buildPerlModule {
+  MooseXDaemonize = buildPerlModule rec {
     pname = "MooseX-Daemonize";
     version = "0.22";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Daemonize-0.22.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Daemonize-${version}.tar.gz";
       hash = "sha256-in+5mdypuAKoUTahAUGy0zeKPs3gUnwd9z1V7bKOWbM=";
     };
     buildInputs = [
@@ -23907,11 +23907,11 @@ with self;
     };
   };
 
-  MooseXEmulateClassAccessorFast = buildPerlPackage {
+  MooseXEmulateClassAccessorFast = buildPerlPackage rec {
     pname = "MooseX-Emulate-Class-Accessor-Fast";
     version = "0.009032";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/H/HA/HAARG/MooseX-Emulate-Class-Accessor-Fast-0.009032.tar.gz";
+      url = "mirror://cpan/authors/id/H/HA/HAARG/MooseX-Emulate-Class-Accessor-Fast-${version}.tar.gz";
       hash = "sha256-gu637x8NJUGK5AbqJpErJBQo1LKrlRDV6d6z9ywYeZQ=";
     };
     buildInputs = [ TestException ];
@@ -23928,11 +23928,11 @@ with self;
     };
   };
 
-  MooseXGetopt = buildPerlModule {
+  MooseXGetopt = buildPerlModule rec {
     pname = "MooseX-Getopt";
     version = "0.76";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Getopt-0.76.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Getopt-${version}.tar.gz";
       hash = "sha256-/4cxvSsd+DNH37av6coVwE0uzYsojleT0JXq+Va2sCg=";
     };
     buildInputs = [
@@ -23959,11 +23959,11 @@ with self;
     };
   };
 
-  MooseXHasOptions = buildPerlPackage {
+  MooseXHasOptions = buildPerlPackage rec {
     pname = "MooseX-Has-Options";
     version = "0.003";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PS/PSHANGOV/MooseX-Has-Options-0.003.tar.gz";
+      url = "mirror://cpan/authors/id/P/PS/PSHANGOV/MooseX-Has-Options-${version}.tar.gz";
       hash = "sha256-B8Ic+O1QCycgIP+NoZ8ZRyi7QU4AEqLwzFTvLvYiKmg=";
     };
     buildInputs = [
@@ -23990,11 +23990,11 @@ with self;
     };
   };
 
-  MooseXHasSugar = buildPerlPackage {
+  MooseXHasSugar = buildPerlPackage rec {
     pname = "MooseX-Has-Sugar";
     version = "1.000006";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/K/KE/KENTNL/MooseX-Has-Sugar-1.000006.tar.gz";
+      url = "mirror://cpan/authors/id/K/KE/KENTNL/MooseX-Has-Sugar-${version}.tar.gz";
       hash = "sha256-7+7T3bOo6hj0FtSF88KwQnFF0mfmM2jGUdSI6qjCjQk=";
     };
     buildInputs = [
@@ -24012,11 +24012,11 @@ with self;
     };
   };
 
-  MooseXLazyRequire = buildPerlModule {
+  MooseXLazyRequire = buildPerlModule rec {
     pname = "MooseX-LazyRequire";
     version = "0.11";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-LazyRequire-0.11.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-LazyRequire-${version}.tar.gz";
       hash = "sha256-72IMHgGdr5zz8jqUPSWpTJHpOrMSvNY74ul0DsC5Qog=";
     };
     buildInputs = [
@@ -24038,11 +24038,11 @@ with self;
     };
   };
 
-  MooseXMarkAsMethods = buildPerlPackage {
+  MooseXMarkAsMethods = buildPerlPackage rec {
     pname = "MooseX-MarkAsMethods";
     version = "0.15";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RS/RSRCHBOY/MooseX-MarkAsMethods-0.15.tar.gz";
+      url = "mirror://cpan/authors/id/R/RS/RSRCHBOY/MooseX-MarkAsMethods-${version}.tar.gz";
       hash = "sha256-yezBM3bQ/326SBl3M3wz6nTl0makKLavMVUqKRnvfvg=";
     };
     propagatedBuildInputs = [
@@ -24056,11 +24056,11 @@ with self;
     };
   };
 
-  MooseXMethodAttributes = buildPerlPackage {
+  MooseXMethodAttributes = buildPerlPackage rec {
     pname = "MooseX-MethodAttributes";
     version = "0.32";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-MethodAttributes-0.32.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-MethodAttributes-${version}.tar.gz";
       hash = "sha256-yzOIZXS30t05xCwNzccHrNsK7H273pohwEImYDaMGXs=";
     };
     buildInputs = [
@@ -24082,11 +24082,11 @@ with self;
     };
   };
 
-  MooseXNonMoose = buildPerlPackage {
+  MooseXNonMoose = buildPerlPackage rec {
     pname = "MooseX-NonMoose";
     version = "0.26";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DO/DOY/MooseX-NonMoose-0.26.tar.gz";
+      url = "mirror://cpan/authors/id/D/DO/DOY/MooseX-NonMoose-${version}.tar.gz";
       hash = "sha256-y75S7PFgOCMfvX8sxrzhZqNWnIyzlq6A7EUXwuCNqn0=";
     };
     buildInputs = [ TestFatal ];
@@ -24104,11 +24104,11 @@ with self;
     };
   };
 
-  MooseXOneArgNew = buildPerlPackage {
+  MooseXOneArgNew = buildPerlPackage rec {
     pname = "MooseX-OneArgNew";
     version = "0.007";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RJ/RJBS/MooseX-OneArgNew-0.007.tar.gz";
+      url = "mirror://cpan/authors/id/R/RJ/RJBS/MooseX-OneArgNew-${version}.tar.gz";
       hash = "sha256-hCgkNfEWnPCddRP6k4fiCReRY1zzWgeLUAuCmu6gYTg=";
     };
     propagatedBuildInputs = [ MooseXRoleParameterized ];
@@ -24122,11 +24122,11 @@ with self;
     };
   };
 
-  MooseXRelatedClassRoles = buildPerlPackage {
+  MooseXRelatedClassRoles = buildPerlPackage rec {
     pname = "MooseX-RelatedClassRoles";
     version = "0.004";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/H/HD/HDP/MooseX-RelatedClassRoles-0.004.tar.gz";
+      url = "mirror://cpan/authors/id/H/HD/HDP/MooseX-RelatedClassRoles-${version}.tar.gz";
       hash = "sha256-MNt6I33SYCIhb/+5cLmFKFNHEws2kjxxGqCVaty0fp8=";
     };
     propagatedBuildInputs = [ MooseXRoleParameterized ];
@@ -24139,11 +24139,11 @@ with self;
     };
   };
 
-  MooseXParamsValidate = buildPerlPackage {
+  MooseXParamsValidate = buildPerlPackage rec {
     pname = "MooseX-Params-Validate";
     version = "0.21";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DR/DROLSKY/MooseX-Params-Validate-0.21.tar.gz";
+      url = "mirror://cpan/authors/id/D/DR/DROLSKY/MooseX-Params-Validate-${version}.tar.gz";
       hash = "sha256-iClURqupmcu4+ZjX+5onAdZhc5SlHW1yTHdObZ/xOdk=";
     };
     buildInputs = [ TestFatal ];
@@ -24161,11 +24161,11 @@ with self;
     };
   };
 
-  MooseXRoleParameterized = buildPerlModule {
+  MooseXRoleParameterized = buildPerlModule rec {
     pname = "MooseX-Role-Parameterized";
     version = "1.11";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Role-Parameterized-1.11.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Role-Parameterized-${version}.tar.gz";
       hash = "sha256-HP52bF1/Dsq1f3M9zKQwoqKs1rmVdXFBuUCt42kr7J4=";
     };
     buildInputs = [
@@ -24188,11 +24188,11 @@ with self;
     };
   };
 
-  MooseXRoleWithOverloading = buildPerlPackage {
+  MooseXRoleWithOverloading = buildPerlPackage rec {
     pname = "MooseX-Role-WithOverloading";
     version = "0.17";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Role-WithOverloading-0.17.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Role-WithOverloading-${version}.tar.gz";
       hash = "sha256-krCV1z8SIPnC7S06qlugcutaot4gm3xFXaWocBuYaGU=";
     };
     propagatedBuildInputs = [
@@ -24210,11 +24210,11 @@ with self;
     };
   };
 
-  MooseXRunnable = buildPerlModule {
+  MooseXRunnable = buildPerlModule rec {
     pname = "MooseX-Runnable";
     version = "0.10";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Runnable-0.10.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Runnable-${version}.tar.gz";
       hash = "sha256-QNj9G1UkrpZZZaHxRNegoMhQWUxSRAKyMZsk1cSvEZk=";
     };
     buildInputs = [
@@ -24237,11 +24237,11 @@ with self;
     };
   };
 
-  MooseXSemiAffordanceAccessor = buildPerlPackage {
+  MooseXSemiAffordanceAccessor = buildPerlPackage rec {
     pname = "MooseX-SemiAffordanceAccessor";
     version = "0.10";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DR/DROLSKY/MooseX-SemiAffordanceAccessor-0.10.tar.gz";
+      url = "mirror://cpan/authors/id/D/DR/DROLSKY/MooseX-SemiAffordanceAccessor-${version}.tar.gz";
       hash = "sha256-pbhXdrzd7RaAJ6H/ZktBxfZYhnIc3VQ+OvnVN1misdU=";
     };
     propagatedBuildInputs = [ Moose ];
@@ -24251,11 +24251,11 @@ with self;
     };
   };
 
-  MooseXSetOnce = buildPerlPackage {
+  MooseXSetOnce = buildPerlPackage rec {
     pname = "MooseX-SetOnce";
     version = "0.200002";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RJ/RJBS/MooseX-SetOnce-0.200002.tar.gz";
+      url = "mirror://cpan/authors/id/R/RJ/RJBS/MooseX-SetOnce-${version}.tar.gz";
       hash = "sha256-y+0Gt/zTU/DZm/gKh8HAtYEWBpcjGzrZpgjaIxuitlk=";
     };
     buildInputs = [ TestFatal ];
@@ -24269,11 +24269,11 @@ with self;
     };
   };
 
-  MooseXSingleton = buildPerlModule {
+  MooseXSingleton = buildPerlModule rec {
     pname = "MooseX-Singleton";
     version = "0.30";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Singleton-0.30.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Singleton-${version}.tar.gz";
       hash = "sha256-ZYSy8xsdPrbdfiMShzjnP2wBWxUhOLCoFX09DVnQZUE=";
     };
     buildInputs = [
@@ -24292,11 +24292,11 @@ with self;
     };
   };
 
-  MooseXStorage = buildPerlPackage {
+  MooseXStorage = buildPerlPackage rec {
     pname = "MooseX-Storage";
     version = "0.53";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Storage-0.53.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Storage-${version}.tar.gz";
       hash = "sha256-hwS/5QX2azQPYuhcn/MZwZ6WcLJtSwEskfThA7HarOA=";
     };
     buildInputs = [
@@ -24337,11 +24337,11 @@ with self;
     };
   };
 
-  MooseXStrictConstructor = buildPerlPackage {
+  MooseXStrictConstructor = buildPerlPackage rec {
     pname = "MooseX-StrictConstructor";
     version = "0.21";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DR/DROLSKY/MooseX-StrictConstructor-0.21.tar.gz";
+      url = "mirror://cpan/authors/id/D/DR/DROLSKY/MooseX-StrictConstructor-${version}.tar.gz";
       hash = "sha256-xypa6Vg3Bszexx1AHcswVAE6dTa3UN8UNmE9hY6ikg0=";
     };
     buildInputs = [
@@ -24360,11 +24360,11 @@ with self;
     };
   };
 
-  MooseXTraits = buildPerlModule {
+  MooseXTraits = buildPerlModule rec {
     pname = "MooseX-Traits";
     version = "0.13";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Traits-0.13.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Traits-${version}.tar.gz";
       hash = "sha256-dK/gxPr047l8V/KJQ3yqYL7Mo0zVgh9IndTMnaT74po=";
     };
     buildInputs = [
@@ -24387,11 +24387,11 @@ with self;
     };
   };
 
-  MooseXTraitsPluggable = buildPerlPackage {
+  MooseXTraitsPluggable = buildPerlPackage rec {
     pname = "MooseX-Traits-Pluggable";
     version = "0.12";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RK/RKITOVER/MooseX-Traits-Pluggable-0.12.tar.gz";
+      url = "mirror://cpan/authors/id/R/RK/RKITOVER/MooseX-Traits-Pluggable-${version}.tar.gz";
       hash = "sha256-q5a3lQ7L8puDb9/uu+Cqwiylc+cYO+fLfW0S3yKrWMo=";
     };
     buildInputs = [ TestException ];
@@ -24409,11 +24409,11 @@ with self;
     };
   };
 
-  MooseXTypes = buildPerlModule {
+  MooseXTypes = buildPerlModule rec {
     pname = "MooseX-Types";
     version = "0.50";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Types-0.50.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Types-${version}.tar.gz";
       hash = "sha256-nNh7NJLL8L6dLfkxeyrfn8MGY3cOaZBmVL6j9BsXywg=";
     };
     buildInputs = [
@@ -24437,11 +24437,11 @@ with self;
     };
   };
 
-  MooseXTypesCommon = buildPerlModule {
+  MooseXTypesCommon = buildPerlModule rec {
     pname = "MooseX-Types-Common";
     version = "0.001014";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Types-Common-0.001014.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Types-Common-${version}.tar.gz";
       hash = "sha256-75Nxi20vJA1QtcOssadLTCoZGGllFHAAGoK+HzXQ7w8=";
     };
     buildInputs = [
@@ -24460,11 +24460,11 @@ with self;
     };
   };
 
-  MooseXTypesDateTime = buildPerlModule {
+  MooseXTypesDateTime = buildPerlModule rec {
     pname = "MooseX-Types-DateTime";
     version = "0.13";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Types-DateTime-0.13.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Types-DateTime-${version}.tar.gz";
       hash = "sha256-uJ+iZjb2oX6qOGi0UUNARytou9whYaHXmiKhv1sdOcY=";
     };
     buildInputs = [
@@ -24485,11 +24485,11 @@ with self;
     };
   };
 
-  MooseXTypesDateTimeMoreCoercions = buildPerlModule {
+  MooseXTypesDateTimeMoreCoercions = buildPerlModule rec {
     pname = "MooseX-Types-DateTime-MoreCoercions";
     version = "0.15";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Types-DateTime-MoreCoercions-0.15.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Types-DateTime-MoreCoercions-${version}.tar.gz";
       hash = "sha256-Ibs6WXcZiI7bbOqhMkGNXPkuy5KlDM43uUJZpV4ON5Y=";
     };
     buildInputs = [
@@ -24511,11 +24511,11 @@ with self;
     };
   };
 
-  MooseXTypesLoadableClass = buildPerlModule {
+  MooseXTypesLoadableClass = buildPerlModule rec {
     pname = "MooseX-Types-LoadableClass";
     version = "0.015";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Types-LoadableClass-0.015.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Types-LoadableClass-${version}.tar.gz";
       hash = "sha256-4DfTd4JT3PkpRkNXFbraDmRJwKKAj6P/MqllBk1aO/Q=";
     };
     buildInputs = [
@@ -24533,11 +24533,11 @@ with self;
     };
   };
 
-  MooseXTypesPathClass = buildPerlModule {
+  MooseXTypesPathClass = buildPerlModule rec {
     pname = "MooseX-Types-Path-Class";
     version = "0.09";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Types-Path-Class-0.09.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Types-Path-Class-${version}.tar.gz";
       hash = "sha256-54S6tTaYrpWnCahmMwYUX/7FVmjfbPMWFTM1I/vn734=";
     };
     propagatedBuildInputs = [
@@ -24557,11 +24557,11 @@ with self;
     };
   };
 
-  MooseXTypesPathTiny = buildPerlModule {
+  MooseXTypesPathTiny = buildPerlModule rec {
     pname = "MooseX-Types-Path-Tiny";
     version = "0.012";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Types-Path-Tiny-0.012.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Types-Path-Tiny-${version}.tar.gz";
       hash = "sha256-Ge7eAt1lTnD3PjTNevAGN2UXO8rv7v8b2+ITGOz9kVg=";
     };
     buildInputs = [
@@ -24581,11 +24581,11 @@ with self;
     };
   };
 
-  MooseXTypesPerl = buildPerlPackage {
+  MooseXTypesPerl = buildPerlPackage rec {
     pname = "MooseX-Types-Perl";
     version = "0.101344";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RJ/RJBS/MooseX-Types-Perl-0.101344.tar.gz";
+      url = "mirror://cpan/authors/id/R/RJ/RJBS/MooseX-Types-Perl-${version}.tar.gz";
       hash = "sha256-h2RDVPdPplI1yyv8pEJ3kwp+q+UazF+B+2MVMKg1XiQ=";
     };
     propagatedBuildInputs = [ MooseXTypes ];
@@ -24599,11 +24599,11 @@ with self;
     };
   };
 
-  MooseXTypesStringlike = buildPerlPackage {
+  MooseXTypesStringlike = buildPerlPackage rec {
     pname = "MooseX-Types-Stringlike";
     version = "0.003";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DA/DAGOLDEN/MooseX-Types-Stringlike-0.003.tar.gz";
+      url = "mirror://cpan/authors/id/D/DA/DAGOLDEN/MooseX-Types-Stringlike-${version}.tar.gz";
       hash = "sha256-LuNJ7FxSmm80f0L/ZA5HskVWS5PMowXfY8eCH1tVzxk=";
     };
     propagatedBuildInputs = [ MooseXTypes ];
@@ -24614,11 +24614,11 @@ with self;
     };
   };
 
-  MooseXTypesStructured = buildPerlModule {
+  MooseXTypesStructured = buildPerlModule rec {
     pname = "MooseX-Types-Structured";
     version = "0.36";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Types-Structured-0.36.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Types-Structured-${version}.tar.gz";
       hash = "sha256-Q822UvljhyPjV3yw+LVGhiAkTJY252WYEeW0qAFgPVc=";
     };
     buildInputs = [
@@ -24642,11 +24642,11 @@ with self;
     };
   };
 
-  MooseXTypesURI = buildPerlModule {
+  MooseXTypesURI = buildPerlModule rec {
     pname = "MooseX-Types-URI";
     version = "0.09";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Types-URI-0.09.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/MooseX-Types-URI-${version}.tar.gz";
       hash = "sha256-Jxd1Ta25EIbhHSH+oGy6qaEuYBtB0VRDFQ7dfZUI7+g=";
     };
     buildInputs = [
@@ -24670,11 +24670,11 @@ with self;
     };
   };
 
-  MP3CutGapless = buildPerlPackage {
+  MP3CutGapless = buildPerlPackage rec {
     pname = "MP3-Cut-Gapless";
     version = "0.03";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/A/AG/AGRUNDMA/MP3-Cut-Gapless-0.03.tar.gz";
+      url = "mirror://cpan/authors/id/A/AG/AGRUNDMA/MP3-Cut-Gapless-${version}.tar.gz";
       hash = "sha256-PoS3OdHx4902FvhR3GV14WXTKEZ/AySGB5UOWVH+pPM=";
     };
     propagatedBuildInputs = [ AudioCuefileParser ];
@@ -24684,11 +24684,11 @@ with self;
     };
   };
 
-  MP3Info = buildPerlPackage {
+  MP3Info = buildPerlPackage rec {
     pname = "MP3-Info";
     version = "1.26";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JM/JMERELO/MP3-Info-1.26.tar.gz";
+      url = "mirror://cpan/authors/id/J/JM/JMERELO/MP3-Info-${version}.tar.gz";
       hash = "sha256-V2I0BzJCHyUCp3DWoSblhPLNljNR0rwle9J4w5vOi+c=";
     };
     meta = {
@@ -24700,11 +24700,11 @@ with self;
     };
   };
 
-  MP3Tag = buildPerlPackage {
+  MP3Tag = buildPerlPackage rec {
     pname = "MP3-Tag";
     version = "1.16";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/I/IL/ILYAZ/modules/MP3-Tag-1.16.zip";
+      url = "mirror://cpan/authors/id/I/IL/ILYAZ/modules/MP3-Tag-${version}.zip";
       hash = "sha256-UDhQk6owAFa8Jiu2pACpbiGVl3wcXh6/FaXgdak3e4Y=";
     };
     buildInputs = [ pkgs.unzip ];
@@ -24722,11 +24722,11 @@ with self;
     };
   };
 
-  MockMonkeyPatch = buildPerlModule {
+  MockMonkeyPatch = buildPerlModule rec {
     pname = "Mock-MonkeyPatch";
     version = "1.02";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JB/JBERGER/Mock-MonkeyPatch-1.02.tar.gz";
+      url = "mirror://cpan/authors/id/J/JB/JBERGER/Mock-MonkeyPatch-${version}.tar.gz";
       hash = "sha256-xbaUTKVP6DVXN2cwYO1OnvhyNyZXfXluHK5eVr8bAYE=";
     };
     buildInputs = [ ModuleBuildTiny ];
@@ -24739,11 +24739,11 @@ with self;
     };
   };
 
-  Mouse = buildPerlModule {
+  Mouse = buildPerlModule rec {
     pname = "Mouse";
     version = "2.5.11";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SK/SKAJI/Mouse-v2.5.11.tar.gz";
+      url = "mirror://cpan/authors/id/S/SK/SKAJI/Mouse-v${version}.tar.gz";
       hash = "sha256-4qDQkwGQwhpES5YHk6ouNp7yih3QuPNIKXlfhqGRWVY=";
     };
     buildInputs = [
@@ -24766,11 +24766,11 @@ with self;
     };
   };
 
-  MouseXNativeTraits = buildPerlPackage {
+  MouseXNativeTraits = buildPerlPackage rec {
     pname = "MouseX-NativeTraits";
     version = "1.09";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GF/GFUJI/MouseX-NativeTraits-1.09.tar.gz";
+      url = "mirror://cpan/authors/id/G/GF/GFUJI/MouseX-NativeTraits-${version}.tar.gz";
       hash = "sha256-+KW/WihwLfsTyAk75cQcq5xfwcXSR6uR4i591ydky14=";
     };
     buildInputs = [
@@ -24787,11 +24787,11 @@ with self;
     };
   };
 
-  MozillaCA = buildPerlPackage {
+  MozillaCA = buildPerlPackage rec {
     pname = "Mozilla-CA";
     version = "20230821";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/L/LW/LWP/Mozilla-CA-20230821.tar.gz";
+      url = "mirror://cpan/authors/id/L/LW/LWP/Mozilla-CA-${version}.tar.gz";
       hash = "sha256-MuHQBFKZAEBFucTRbC2q5FOiFiCIc97qJED3EmCnzaE=";
     };
 
@@ -24808,11 +24808,11 @@ with self;
 
   MozillaLdap = callPackage ../development/perl-modules/Mozilla-LDAP { };
 
-  MROCompat = buildPerlPackage {
+  MROCompat = buildPerlPackage rec {
     pname = "MRO-Compat";
     version = "0.15";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/H/HA/HAARG/MRO-Compat-0.15.tar.gz";
+      url = "mirror://cpan/authors/id/H/HA/HAARG/MRO-Compat-${version}.tar.gz";
       hash = "sha256-DUU1+I5Dur2Eq2BIZiFfxNBDmL1Nt7IYUtSjGxwV72E=";
     };
     meta = {
@@ -24847,11 +24847,11 @@ with self;
     };
   };
 
-  MusicBrainzDiscID = buildPerlPackage {
+  MusicBrainzDiscID = buildPerlPackage rec {
     pname = "MusicBrainz-DiscID";
     version = "0.06";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/N/NJ/NJH/MusicBrainz-DiscID-0.06.tar.gz";
+      url = "mirror://cpan/authors/id/N/NJ/NJH/MusicBrainz-DiscID-${version}.tar.gz";
       hash = "sha256-ugtu0JiX/1Y7pZhy7pNxW+83FXUVsZt8bW8obmVI7Ks=";
     };
     # Makefile.PL in this package uses which to find pkg-config -- make it use envvar instead
@@ -24871,11 +24871,11 @@ with self;
     };
   };
 
-  MusicBrainz = buildPerlModule {
+  MusicBrainz = buildPerlModule rec {
     pname = "WebService-MusicBrainz";
     version = "1.0.6";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BF/BFAIST/WebService-MusicBrainz-1.0.6.tar.gz";
+      url = "mirror://cpan/authors/id/B/BF/BFAIST/WebService-MusicBrainz-${version}.tar.gz";
       hash = "sha256-XpH1ZZZ3w5CJv28lO0Eoe7zTVh9qJaB5Zc6DsmKIUuE=";
     };
     propagatedBuildInputs = [ Mojolicious ];
@@ -24889,11 +24889,11 @@ with self;
     };
   };
 
-  MustacheSimple = buildPerlPackage {
+  MustacheSimple = buildPerlPackage rec {
     pname = "Mustache-Simple";
     version = "1.3.6";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CM/CMS/Mustache-Simple-v1.3.6.tar.gz";
+      url = "mirror://cpan/authors/id/C/CM/CMS/Mustache-Simple-v${version}.tar.gz";
       hash = "sha256-UdtdUf9LJaZw2L+r45ArbUVDTs94spvB//Ga9uc4MAM=";
     };
     propagatedBuildInputs = [ YAMLLibYAML ];
@@ -24906,11 +24906,11 @@ with self;
     };
   };
 
-  MySQLDiff = buildPerlPackage {
+  MySQLDiff = buildPerlPackage rec {
     pname = "MySQL-Diff";
     version = "0.60";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ES/ESTRABD/MySQL-Diff-0.60.tar.gz";
+      url = "mirror://cpan/authors/id/E/ES/ESTRABD/MySQL-Diff-${version}.tar.gz";
       hash = "sha256-XXCApL1XFP+e9Taqd0p62zxvDnYCFcpsOdijVFNE+VY=";
     };
     propagatedBuildInputs = [

From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/4]_various:_Normalize_${version}_for_Perl_packages_U?= =?utf-8?q?=E2=80=93Z?=
Date: Sat, 16 May 2026 22:14:16 +0000
Message-ID: <521110.patch.95d83d92357a@nixpkgs.nixlore.dev>
In-Reply-To: <521110@nixpkgs.nixlore.dev>
References: <521110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521110/commits/95d83d92357aaaa91751fded9ed1a753c0f6d755
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 404 +++++++++++++++----------------
 1 file changed, 202 insertions(+), 202 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index ff26fad7ebb1..cc07fb2ad856 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -37471,11 +37471,11 @@ with self;
     };
   };
 
-  UNIVERSALcan = buildPerlPackage {
+  UNIVERSALcan = buildPerlPackage rec {
     pname = "UNIVERSAL-can";
     version = "1.20140328";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CH/CHROMATIC/UNIVERSAL-can-1.20140328.tar.gz";
+      url = "mirror://cpan/authors/id/C/CH/CHROMATIC/UNIVERSAL-can-${version}.tar.gz";
       hash = "sha256-Ui2p8nR4b+LLqZvHfMHIHSFhlHkD1/rRC9Yt+38RmQ8=";
     };
     meta = {
@@ -37488,11 +37488,11 @@ with self;
     };
   };
 
-  UNIVERSALisa = buildPerlPackage {
+  UNIVERSALisa = buildPerlPackage rec {
     pname = "UNIVERSAL-isa";
     version = "1.20171012";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/UNIVERSAL-isa-1.20171012.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/UNIVERSAL-isa-${version}.tar.gz";
       hash = "sha256-0WlWA2ywHIGd7H0pT274kb4Ltkh2mJYBNUspMWTafys=";
     };
     meta = {
@@ -37505,11 +37505,11 @@ with self;
     };
   };
 
-  UNIVERSALrequire = buildPerlPackage {
+  UNIVERSALrequire = buildPerlPackage rec {
     pname = "UNIVERSAL-require";
     version = "0.19";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/N/NE/NEILB/UNIVERSAL-require-0.19.tar.gz";
+      url = "mirror://cpan/authors/id/N/NE/NEILB/UNIVERSAL-require-${version}.tar.gz";
       hash = "sha256-1GfNJuBsjDsgP9O8B5aubIN6xeMQCTyCJn/134UPGgM=";
     };
     meta = {
@@ -37521,11 +37521,11 @@ with self;
     };
   };
 
-  UnicodeCaseFold = buildPerlModule {
+  UnicodeCaseFold = buildPerlModule rec {
     pname = "Unicode-CaseFold";
     version = "1.01";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/A/AR/ARODLAND/Unicode-CaseFold-1.01.tar.gz";
+      url = "mirror://cpan/authors/id/A/AR/ARODLAND/Unicode-CaseFold-${version}.tar.gz";
       hash = "sha256-QYohKAj50Li7MwrJBQltLdNkl2dT1McVNNq5g2pjGU0=";
     };
     meta = {
@@ -37538,11 +37538,11 @@ with self;
     };
   };
 
-  UnicodeCheckUTF8 = buildPerlPackage {
+  UnicodeCheckUTF8 = buildPerlPackage rec {
     pname = "Unicode-CheckUTF8";
     version = "1.03";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BR/BRADFITZ/Unicode-CheckUTF8-1.03.tar.gz";
+      url = "mirror://cpan/authors/id/B/BR/BRADFITZ/Unicode-CheckUTF8-${version}.tar.gz";
       hash = "sha256-l/hNrwM+ubSc2P4x2yIf7wNaXC7h11fzEiyIz5diQUw=";
     };
     meta = {
@@ -37555,11 +37555,11 @@ with self;
     };
   };
 
-  UnicodeLineBreak = buildPerlPackage {
+  UnicodeLineBreak = buildPerlPackage rec {
     pname = "Unicode-LineBreak";
     version = "2019.001";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/N/NE/NEZUMI/Unicode-LineBreak-2019.001.tar.gz";
+      url = "mirror://cpan/authors/id/N/NE/NEZUMI/Unicode-LineBreak-${version}.tar.gz";
       hash = "sha256-SGdi5MrN3Md7E5ifl5oCn4RjC4F15/7xeYnhV9S2MYo=";
     };
     propagatedBuildInputs = [ MIMECharset ];
@@ -37572,11 +37572,11 @@ with self;
     };
   };
 
-  UnicodeString = buildPerlPackage {
+  UnicodeString = buildPerlPackage rec {
     pname = "Unicode-String";
     version = "2.10";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GA/GAAS/GAAS/Unicode-String-2.10.tar.gz";
+      url = "mirror://cpan/authors/id/G/GA/GAAS/GAAS/Unicode-String-${version}.tar.gz";
       hash = "sha256-iUoRDs5HlUaviv7Aly7scyDIbE3qTms1Tf88dSa6m2g=";
     };
     meta = {
@@ -37588,11 +37588,11 @@ with self;
     };
   };
 
-  UnicodeStringprep = buildPerlModule {
+  UnicodeStringprep = buildPerlModule rec {
     pname = "Unicode-Stringprep";
     version = "1.105";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CF/CFAERBER/Unicode-Stringprep-1.105.tar.gz";
+      url = "mirror://cpan/authors/id/C/CF/CFAERBER/Unicode-Stringprep-${version}.tar.gz";
       hash = "sha256-5r67xYQIIx/RMX25ECRJs+faT6Q3559jc4LTYxPv0BE=";
     };
     buildInputs = [ TestNoWarnings ];
@@ -37606,11 +37606,11 @@ with self;
     };
   };
 
-  UnicodeUTF8 = buildPerlPackage {
+  UnicodeUTF8 = buildPerlPackage rec {
     pname = "Unicode-UTF8";
     version = "0.62";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CH/CHANSEN/Unicode-UTF8-0.62.tar.gz";
+      url = "mirror://cpan/authors/id/C/CH/CHANSEN/Unicode-UTF8-${version}.tar.gz";
       hash = "sha256-+oci0LdGluMy/d1EKZRDbqk9O/x5gtS6vc7f3dZX0PY=";
     };
     buildInputs = [ TestFatal ];
@@ -37625,11 +37625,11 @@ with self;
     };
   };
 
-  UnixGetrusage = buildPerlPackage {
+  UnixGetrusage = buildPerlPackage rec {
     pname = "Unix-Getrusage";
     version = "0.03";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TA/TAFFY/Unix-Getrusage-0.03.tar.gz";
+      url = "mirror://cpan/authors/id/T/TA/TAFFY/Unix-Getrusage-${version}.tar.gz";
       hash = "sha256-ds3hzuJFMmC4WrvdwnzcmHXwHSRX4XbgPcq/BftETRI=";
     };
     meta = {
@@ -37641,11 +37641,11 @@ with self;
     };
   };
 
-  URI = buildPerlPackage {
+  URI = buildPerlPackage rec {
     pname = "URI";
     version = "5.21";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/O/OA/OALDERS/URI-5.21.tar.gz";
+      url = "mirror://cpan/authors/id/O/OA/OALDERS/URI-${version}.tar.gz";
       hash = "sha256-liZYYM1hveFuhBXc+/EIBW3hYsqgrDf4HraVydLgq3c=";
     };
     buildInputs = [
@@ -37663,11 +37663,11 @@ with self;
     };
   };
 
-  URIdb = buildPerlModule {
+  URIdb = buildPerlModule rec {
     pname = "URI-db";
     version = "0.21";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DW/DWHEELER/URI-db-0.21.tar.gz";
+      url = "mirror://cpan/authors/id/D/DW/DWHEELER/URI-db-${version}.tar.gz";
       hash = "sha256-pkM9wVF6kH4YmRKkx2td/HYzLj/X/Is4oTfkAZx4CzQ=";
     };
     propagatedBuildInputs = [ URINested ];
@@ -37681,11 +37681,11 @@ with self;
     };
   };
 
-  URIFind = buildPerlModule {
+  URIFind = buildPerlModule rec {
     pname = "URI-Find";
     version = "20160806";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MS/MSCHWERN/URI-Find-20160806.tar.gz";
+      url = "mirror://cpan/authors/id/M/MS/MSCHWERN/URI-Find-${version}.tar.gz";
       hash = "sha256-4hOkJaUbX1UyQhHzeQnXh0nQus3qJZulGphV0NGWY9Y=";
     };
     propagatedBuildInputs = [ URI ];
@@ -37700,11 +37700,11 @@ with self;
     };
   };
 
-  URIFromHash = buildPerlPackage {
+  URIFromHash = buildPerlPackage rec {
     pname = "URI-FromHash";
     version = "0.05";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DR/DROLSKY/URI-FromHash-0.05.tar.gz";
+      url = "mirror://cpan/authors/id/D/DR/DROLSKY/URI-FromHash-${version}.tar.gz";
       hash = "sha256-p8rFvM7p8uLYrQ9gVAAWNxLNCsZN8vuDT3YPtJ8vb9A=";
     };
     propagatedBuildInputs = [
@@ -37719,11 +37719,11 @@ with self;
     };
   };
 
-  UriGoogleChart = buildPerlPackage {
+  UriGoogleChart = buildPerlPackage rec {
     pname = "URI-GoogleChart";
     version = "1.02";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GA/GAAS/URI-GoogleChart-1.02.tar.gz";
+      url = "mirror://cpan/authors/id/G/GA/GAAS/URI-GoogleChart-${version}.tar.gz";
       hash = "sha256-WoLCLsYBejXQ/IJv7xNBIiaHL8SiPA4sAUqfqS8rGAI=";
     };
     propagatedBuildInputs = [ URI ];
@@ -37736,11 +37736,11 @@ with self;
     };
   };
 
-  UserIdentity = buildPerlPackage {
+  UserIdentity = buildPerlPackage rec {
     pname = "User-Identity";
     version = "1.02";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MARKOV/User-Identity-1.02.tar.gz";
+      url = "mirror://cpan/authors/id/M/MA/MARKOV/User-Identity-${version}.tar.gz";
       hash = "sha256-OySu5/UnjGXD8EEVsHyG5kaTTpnqQJJANj8wiZE+uJk=";
     };
     propagatedBuildInputs = [ HashOrdered ];
@@ -37754,11 +37754,11 @@ with self;
     };
   };
 
-  URIIMAP = buildPerlPackage {
+  URIIMAP = buildPerlPackage rec {
     pname = "URI-imap";
     version = "1.01";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CW/CWEST/URI-imap-1.01.tar.gz";
+      url = "mirror://cpan/authors/id/C/CW/CWEST/URI-imap-${version}.tar.gz";
       hash = "sha256-uxSZiW7ONKe08JFinC5yw2imcwDoVzqyIZjJ2HI1uy0=";
     };
     propagatedBuildInputs = [ URI ];
@@ -37771,11 +37771,11 @@ with self;
     };
   };
 
-  URINested = buildPerlModule {
+  URINested = buildPerlModule rec {
     pname = "URI-Nested";
     version = "0.10";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DW/DWHEELER/URI-Nested-0.10.tar.gz";
+      url = "mirror://cpan/authors/id/D/DW/DWHEELER/URI-Nested-${version}.tar.gz";
       hash = "sha256-4ZcTOaZfusY6uHFC1LWdPSWdUUF3U8d8tY6jGoIz768=";
     };
     propagatedBuildInputs = [ URI ];
@@ -37789,11 +37789,11 @@ with self;
     };
   };
 
-  URISmartURI = buildPerlPackage {
+  URISmartURI = buildPerlPackage rec {
     pname = "URI-SmartURI";
     version = "0.032";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RK/RKITOVER/URI-SmartURI-0.032.tar.gz";
+      url = "mirror://cpan/authors/id/R/RK/RKITOVER/URI-SmartURI-${version}.tar.gz";
       hash = "sha256-6xdLeUYi4UK30JT2p+Nqe6T8i7zySF4QPuPaNevMTyw=";
     };
     propagatedBuildInputs = [
@@ -37817,11 +37817,11 @@ with self;
     };
   };
 
-  URITemplate = buildPerlPackage {
+  URITemplate = buildPerlPackage rec {
     pname = "URI-Template";
     version = "0.24";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BR/BRICAS/URI-Template-0.24.tar.gz";
+      url = "mirror://cpan/authors/id/B/BR/BRICAS/URI-Template-${version}.tar.gz";
       hash = "sha256-aK4tYbV+FNytD4Kvr/3F7AW1B6HpyN9aphOKqipbEd4=";
     };
     propagatedBuildInputs = [ URI ];
@@ -37834,11 +37834,11 @@ with self;
     };
   };
 
-  URIcpan = buildPerlPackage {
+  URIcpan = buildPerlPackage rec {
     pname = "URI-cpan";
     version = "1.009";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RJ/RJBS/URI-cpan-1.009.tar.gz";
+      url = "mirror://cpan/authors/id/R/RJ/RJBS/URI-cpan-${version}.tar.gz";
       hash = "sha256-JFV5sCW2P1d8cndDARmEcjhxykDcNezsjq05riSkjhI=";
     };
     propagatedBuildInputs = [
@@ -37855,11 +37855,11 @@ with self;
     };
   };
 
-  URIws = buildPerlPackage {
+  URIws = buildPerlPackage rec {
     pname = "URI-ws";
     version = "0.03";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PL/PLICEASE/URI-ws-0.03.tar.gz";
+      url = "mirror://cpan/authors/id/P/PL/PLICEASE/URI-ws-${version}.tar.gz";
       hash = "sha256-bmsOQXKstqU8IiY5wABgjC3WHVCEhkdIKshgDVDlQe8=";
     };
     propagatedBuildInputs = [ URI ];
@@ -37873,11 +37873,11 @@ with self;
     };
   };
 
-  UUID4Tiny = buildPerlPackage {
+  UUID4Tiny = buildPerlPackage rec {
     pname = "UUID4-Tiny";
     version = "0.003";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CV/CVLIBRARY/UUID4-Tiny-0.003.tar.gz";
+      url = "mirror://cpan/authors/id/C/CV/CVLIBRARY/UUID4-Tiny-${version}.tar.gz";
       hash = "sha256-4S9sgrg1dcORd3O0HA+1HPeDx8bPcuDJkWks4u8Hg2I=";
     };
     postPatch =
@@ -37901,11 +37901,11 @@ with self;
     };
   };
 
-  UUIDTiny = buildPerlPackage {
+  UUIDTiny = buildPerlPackage rec {
     pname = "UUID-Tiny";
     version = "1.04";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CA/CAUGUSTIN/UUID-Tiny-1.04.tar.gz";
+      url = "mirror://cpan/authors/id/C/CA/CAUGUSTIN/UUID-Tiny-${version}.tar.gz";
       hash = "sha256-bc2SYE1k6WzGwYgZSuFqnTpGVWIk93tvPR0TEraPmj0=";
     };
     meta = {
@@ -37917,11 +37917,11 @@ with self;
     };
   };
 
-  UUIDURandom = buildPerlPackage {
+  UUIDURandom = buildPerlPackage rec {
     pname = "UUID-URandom";
     version = "0.001";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DA/DAGOLDEN/UUID-URandom-0.001.tar.gz";
+      url = "mirror://cpan/authors/id/D/DA/DAGOLDEN/UUID-URandom-${version}.tar.gz";
       hash = "sha256-PxNjGxO5YE+0ieKYlJDJnxA3Q6g3I5va+unWuvVfj0Y=";
     };
     propagatedBuildInputs = [ CryptURandom ];
@@ -37932,11 +37932,11 @@ with self;
     };
   };
 
-  VariableMagic = buildPerlPackage {
+  VariableMagic = buildPerlPackage rec {
     pname = "Variable-Magic";
     version = "0.64";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/V/VP/VPIT/Variable-Magic-0.64.tar.gz";
+      url = "mirror://cpan/authors/id/V/VP/VPIT/Variable-Magic-${version}.tar.gz";
       hash = "sha256-n3hTJJyeo7TfkvtreQwDpgaA/AKfRMi/mJTczwGVFr0=";
     };
     meta = {
@@ -37949,11 +37949,11 @@ with self;
     };
   };
 
-  Version = buildPerlPackage {
+  Version = buildPerlPackage rec {
     pname = "version";
     version = "0.9930";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/L/LE/LEONT/version-0.9930.tar.gz";
+      url = "mirror://cpan/authors/id/L/LE/LEONT/version-${version}.tar.gz";
       hash = "sha256-YduVX7yzn1kC+myLlXrrJ0HiPUhA+Eq/hGrx9nCu7jA=";
     };
     meta = {
@@ -37965,11 +37965,11 @@ with self;
     };
   };
 
-  vidir = buildPerlPackage {
+  vidir = buildPerlPackage rec {
     pname = "App-vidir";
     version = "0.052";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/W/WO/WOLDRICH/App-vidir-0.052.tar.gz";
+      url = "mirror://cpan/authors/id/W/WO/WOLDRICH/App-vidir-${version}.tar.gz";
       hash = "sha256-GSKQdqXxPvGe1sEbu5Bcrc4iYH+pDoXJrxqqKbWsFQo=";
     };
     outputs = [ "out" ];
@@ -37984,11 +37984,11 @@ with self;
     };
   };
 
-  VMEC2 = buildPerlModule {
+  VMEC2 = buildPerlModule rec {
     pname = "VM-EC2";
     version = "1.28";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/L/LD/LDS/VM-EC2-1.28.tar.gz";
+      url = "mirror://cpan/authors/id/L/LD/LDS/VM-EC2-${version}.tar.gz";
       hash = "sha256-srazF0XFdDH8oO+5udC48WjWCBdV4Ej9nWxEab0Qis0=";
     };
     propagatedBuildInputs = [
@@ -38007,11 +38007,11 @@ with self;
     };
   };
 
-  VMEC2SecurityCredentialCache = buildPerlPackage {
+  VMEC2SecurityCredentialCache = buildPerlPackage rec {
     pname = "VM-EC2-Security-CredentialCache";
     version = "0.25";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RC/RCONOVER/VM-EC2-Security-CredentialCache-0.25.tar.gz";
+      url = "mirror://cpan/authors/id/R/RC/RCONOVER/VM-EC2-Security-CredentialCache-${version}.tar.gz";
       hash = "sha256-/H6cFS/ytyHMsiGsQAiZNHdc9YNmrttcwWk2CfhAk3s=";
     };
     propagatedBuildInputs = [
@@ -38028,11 +38028,11 @@ with self;
     };
   };
 
-  W3CLinkChecker = buildPerlPackage {
+  W3CLinkChecker = buildPerlPackage rec {
     pname = "W3C-LinkChecker";
     version = "5.0.0";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DH/DHM/W3C-LinkChecker-5.0.0.tar.gz";
+      url = "mirror://cpan/authors/id/D/DH/DHM/W3C-LinkChecker-${version}.tar.gz";
       hash = "sha256-CvdY0ZUMswTdqvqnoDmHaHTYjC/teL2KYx6zkG5U+6Y=";
     };
     outputs = [ "out" ];
@@ -38107,11 +38107,11 @@ with self;
     };
   };
 
-  WWWFormUrlEncoded = buildPerlModule {
+  WWWFormUrlEncoded = buildPerlModule rec {
     pname = "WWW-Form-UrlEncoded";
     version = "0.26";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/K/KA/KAZEBURO/WWW-Form-UrlEncoded-0.26.tar.gz";
+      url = "mirror://cpan/authors/id/K/KA/KAZEBURO/WWW-Form-UrlEncoded-${version}.tar.gz";
       hash = "sha256-wEgLXx8VtxFj7DJ7jnhCKY8Ms6zpfmPXA0rx6UotkPQ=";
     };
     meta = {
@@ -38124,11 +38124,11 @@ with self;
     };
   };
 
-  WWWMechanize = buildPerlPackage {
+  WWWMechanize = buildPerlPackage rec {
     pname = "WWW-Mechanize";
     version = "2.17";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SI/SIMBABQUE/WWW-Mechanize-2.17.tar.gz";
+      url = "mirror://cpan/authors/id/S/SI/SIMBABQUE/WWW-Mechanize-${version}.tar.gz";
       hash = "sha256-nAIAPoRiHeoSyYDEEB555PjK5OOCzT2iOfqovRmPBjo=";
     };
     propagatedBuildInputs = [
@@ -38157,11 +38157,11 @@ with self;
     };
   };
 
-  WWWMechanizeCGI = buildPerlPackage {
+  WWWMechanizeCGI = buildPerlPackage rec {
     pname = "WWW-Mechanize-CGI";
     version = "0.3";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MR/MRAMBERG/WWW-Mechanize-CGI-0.3.tar.gz";
+      url = "mirror://cpan/authors/id/M/MR/MRAMBERG/WWW-Mechanize-CGI-${version}.tar.gz";
       hash = "sha256-weBNi/Hh8NfP9Rl7I2Z2kyrLgCgJNq7a5PngSFGo0hA=";
     };
     propagatedBuildInputs = [
@@ -38182,11 +38182,11 @@ with self;
     };
   };
 
-  WWWRobotRules = buildPerlPackage {
+  WWWRobotRules = buildPerlPackage rec {
     pname = "WWW-RobotRules";
     version = "6.02";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GA/GAAS/WWW-RobotRules-6.02.tar.gz";
+      url = "mirror://cpan/authors/id/G/GA/GAAS/WWW-RobotRules-${version}.tar.gz";
       hash = "sha256-RrUC56KI1VlCmJHutdl5Rh3T7MalxJHq2F0WW24DpR4=";
     };
     propagatedBuildInputs = [ URI ];
@@ -38199,11 +38199,11 @@ with self;
     };
   };
 
-  WWWTwilioAPI = buildPerlPackage {
+  WWWTwilioAPI = buildPerlPackage rec {
     pname = "WWW-Twilio-API";
     version = "0.21";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SC/SCOTTW/WWW-Twilio-API-0.21.tar.gz";
+      url = "mirror://cpan/authors/id/S/SC/SCOTTW/WWW-Twilio-API-${version}.tar.gz";
       hash = "sha256-WC21OgkfjaNnDAN3MzFPJRCvXo7gukKg45Hi8uPKdzQ=";
     };
     prePatch = "rm examples.pl";
@@ -38219,11 +38219,11 @@ with self;
 
   WWWYoutubeViewer = callPackage ../development/perl-modules/WWW-YoutubeViewer { };
 
-  Want = buildPerlPackage {
+  Want = buildPerlPackage rec {
     pname = "Want";
     version = "0.29";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RO/ROBIN/Want-0.29.tar.gz";
+      url = "mirror://cpan/authors/id/R/RO/ROBIN/Want-${version}.tar.gz";
       hash = "sha256-tOR0C41Mt4NZEnPGNr1oMEiS4o2J6Iq/knOx3hf1Uvc=";
     };
     meta = {
@@ -38235,11 +38235,11 @@ with self;
     };
   };
 
-  Win32ShellQuote = buildPerlPackage {
+  Win32ShellQuote = buildPerlPackage rec {
     pname = "Win32-ShellQuote";
     version = "0.003001";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/H/HA/HAARG/Win32-ShellQuote-0.003001.tar.gz";
+      url = "mirror://cpan/authors/id/H/HA/HAARG/Win32-ShellQuote-${version}.tar.gz";
       hash = "sha256-qnSw49wtQc1j9i+FPlIf/Xa42CNHmiYZ4i7bQEm0wNw=";
     };
     meta = {
@@ -38251,11 +38251,11 @@ with self;
     };
   };
 
-  Workflow = buildPerlPackage {
+  Workflow = buildPerlPackage rec {
     pname = "Workflow";
     version = "1.62";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JO/JONASBN/Workflow-1.62.tar.gz";
+      url = "mirror://cpan/authors/id/J/JO/JONASBN/Workflow-${version}.tar.gz";
       hash = "sha256-WNNokAm4j+Gp2DcWfTKaoe4xTzFZeeVik2OGVFs80pU=";
     };
     buildInputs = [
@@ -38291,24 +38291,24 @@ with self;
     };
   };
 
-  Wx = buildPerlPackage {
+  Wx = buildPerlPackage rec {
     pname = "Wx";
     version = "0.9932";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MD/MDOOTSON/Wx-0.9932.tar.gz";
+      url = "mirror://cpan/authors/id/M/MD/MDOOTSON/Wx-${version}.tar.gz";
       hash = "sha256-HP22U1oPRnbm8aqyydjhbVd74+s7fMBMgHTWheZlG3A=";
     };
     patches = [
       (fetchpatch {
-        url = "https://sources.debian.org/data/main/libw/libwx-perl/1%3A0.9932-8/debian/patches/gtk3.patch";
+        url = "https://sources.debian.org/data/main/libw/libwx-perl/1%3A${version}-8/debian/patches/gtk3.patch";
         hash = "sha256-CokmRzDTFmEMN/jTKw9ECCPvi0mHt5+h8Ojg4Jgd7D4=";
       })
       (fetchpatch {
-        url = "https://sources.debian.org/data/main/libw/libwx-perl/1%3A0.9932-8/debian/patches/wxWidgets_3.2_MakeMaker.patch";
+        url = "https://sources.debian.org/data/main/libw/libwx-perl/1%3A${version}-8/debian/patches/wxWidgets_3.2_MakeMaker.patch";
         hash = "sha256-kTJiCGv8yxQbgMych9yT2cOt+2bL1G4oJ0gehNcu0Rc=";
       })
       (fetchpatch {
-        url = "https://sources.debian.org/data/main/libw/libwx-perl/1%3A0.9932-8/debian/patches/wxWidgets_3.2_port.patch";
+        url = "https://sources.debian.org/data/main/libw/libwx-perl/1%3A${version}-8/debian/patches/wxWidgets_3.2_port.patch";
         hash = "sha256-y9LMpcbm7p8+LZ2Hw3PA2jc7bHAFEu0QRa170XuseKw=";
       })
     ];
@@ -38335,11 +38335,11 @@ with self;
     };
   };
 
-  WxGLCanvas = buildPerlPackage {
+  WxGLCanvas = buildPerlPackage rec {
     pname = "Wx-GLCanvas";
     version = "0.09";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MB/MBARBON/Wx-GLCanvas-0.09.tar.gz";
+      url = "mirror://cpan/authors/id/M/MB/MBARBON/Wx-GLCanvas-${version}.tar.gz";
       hash = "sha256-atLCn/Bv+Apci0udHWvwrtV0iegxvlnJRJT09ojcj+A=";
     };
     propagatedBuildInputs = [
@@ -38360,11 +38360,11 @@ with self;
     };
   };
 
-  X11IdleTime = buildPerlPackage {
+  X11IdleTime = buildPerlPackage rec {
     pname = "X11-IdleTime";
     version = "0.09";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/A/AW/AWENDT/X11-IdleTime-0.09.tar.gz";
+      url = "mirror://cpan/authors/id/A/AW/AWENDT/X11-IdleTime-${version}.tar.gz";
       hash = "sha256-2P3cB455ge4xt2CMZTZFyyDwFr3dx8VQtNUn79NiR0g=";
     };
     buildInputs = [
@@ -38383,11 +38383,11 @@ with self;
     };
   };
 
-  X11Protocol = buildPerlPackage {
+  X11Protocol = buildPerlPackage rec {
     pname = "X11-Protocol";
     version = "0.56";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SM/SMCCAM/X11-Protocol-0.56.tar.gz";
+      url = "mirror://cpan/authors/id/S/SM/SMCCAM/X11-Protocol-${version}.tar.gz";
       hash = "sha256-3pbdbHwfJfMoeqevZJAr+ErKqo4MO7dqoWdjZ+BKCLc=";
     };
     doCheck = false; # requires an X server
@@ -38400,11 +38400,11 @@ with self;
     };
   };
 
-  X11ProtocolOther = buildPerlPackage {
+  X11ProtocolOther = buildPerlPackage rec {
     pname = "X11-Protocol-Other";
     version = "31";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/K/KR/KRYDE/X11-Protocol-Other-31.tar.gz";
+      url = "mirror://cpan/authors/id/K/KR/KRYDE/X11-Protocol-Other-${version}.tar.gz";
       hash = "sha256-PGJZk9x6jrHQLgcQimZjAkWcb8b589J2FfdJUVjcc/Q=";
     };
     propagatedBuildInputs = [ X11Protocol ];
@@ -38422,11 +38422,11 @@ with self;
     };
   };
 
-  X11GUITest = buildPerlPackage {
+  X11GUITest = buildPerlPackage rec {
     pname = "X11-GUITest";
     version = "0.28";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CT/CTRONDLP/X11-GUITest-0.28.tar.gz";
+      url = "mirror://cpan/authors/id/C/CT/CTRONDLP/X11-GUITest-${version}.tar.gz";
       hash = "sha256-3O7eU3AGEP/xQtydXE5M0DcMiKTysTcfnL9NjYzm9ks=";
     };
     buildInputs = [
@@ -38443,11 +38443,11 @@ with self;
     };
   };
 
-  X11XCB = buildPerlPackage {
+  X11XCB = buildPerlPackage rec {
     pname = "X11-XCB";
     version = "0.24";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/Z/ZH/ZHMYLOVE/X11-XCB-0.24.tar.gz";
+      url = "mirror://cpan/authors/id/Z/ZH/ZHMYLOVE/X11-XCB-${version}.tar.gz";
       hash = "sha256-eIUZZzpDxHUecwYaiCG2WPyV8G1cGcnx3rtgX7ILoEU=";
     };
     patches = [
@@ -38489,11 +38489,11 @@ with self;
     };
   };
 
-  XMLCanonicalizeXML = buildPerlPackage {
+  XMLCanonicalizeXML = buildPerlPackage rec {
     pname = "XML-CanonicalizeXML";
     version = "0.10";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SJ/SJZASADA/XML-CanonicalizeXML-0.10.tar.gz";
+      url = "mirror://cpan/authors/id/S/SJ/SJZASADA/XML-CanonicalizeXML-${version}.tar.gz";
       hash = "sha256-5yhGSIDLtMHz/XceCQOoUmzWV7OUuzchYDUkXPHihu4=";
     };
     buildInputs = [ pkgs.libxml2 ];
@@ -38536,11 +38536,11 @@ with self;
     };
   };
 
-  XMLDescent = buildPerlModule {
+  XMLDescent = buildPerlModule rec {
     pname = "XML-Descent";
     version = "1.04";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/A/AN/ANDYA/XML-Descent-1.04.tar.gz";
+      url = "mirror://cpan/authors/id/A/AN/ANDYA/XML-Descent-${version}.tar.gz";
       hash = "sha256-pxG4VvjN9eZHpExx+WfUjAlgNbnb0/Hvvb6kBgWvvVA=";
     };
     buildInputs = [ TestDifferences ];
@@ -38554,11 +38554,11 @@ with self;
     };
   };
 
-  XMLEncoding = buildPerlPackage {
+  XMLEncoding = buildPerlPackage rec {
     pname = "XML-Encoding";
     version = "2.11";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SH/SHAY/XML-Encoding-2.11.tar.gz";
+      url = "mirror://cpan/authors/id/S/SH/SHAY/XML-Encoding-${version}.tar.gz";
       hash = "sha256-pQ5Brwp5uILUiBa5VoHzilWvHmqIgo3NljdKi94jBaE=";
     };
     propagatedBuildInputs = [ XMLParser ];
@@ -38571,11 +38571,11 @@ with self;
     };
   };
 
-  XMLEntities = buildPerlPackage {
+  XMLEntities = buildPerlPackage rec {
     pname = "XML-Entities";
     version = "1.0002";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SI/SIXTEASE/XML-Entities-1.0002.tar.gz";
+      url = "mirror://cpan/authors/id/S/SI/SIXTEASE/XML-Entities-${version}.tar.gz";
       hash = "sha256-wyqk8wlXPXZIqy5Bb2K2sgZS8q2c/T7sgv1REB/nMQ0=";
     };
     propagatedBuildInputs = [ LWP ];
@@ -38588,11 +38588,11 @@ with self;
     };
   };
 
-  XMLDOM = buildPerlPackage {
+  XMLDOM = buildPerlPackage rec {
     pname = "XML-DOM";
     version = "1.46";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TJ/TJMATHER/XML-DOM-1.46.tar.gz";
+      url = "mirror://cpan/authors/id/T/TJ/TJMATHER/XML-DOM-${version}.tar.gz";
       hash = "sha256-i6JLC0WbAdbF5bBAiCnH1d/kf/ebNUjIE3WQSAmbF14=";
     };
     propagatedBuildInputs = [
@@ -38605,11 +38605,11 @@ with self;
     };
   };
 
-  XMLFeedPP = buildPerlPackage {
+  XMLFeedPP = buildPerlPackage rec {
     pname = "XML-FeedPP";
     version = "0.95";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MARKOV/XML-FeedPP-0.95.tar.gz";
+      url = "mirror://cpan/authors/id/M/MA/MARKOV/XML-FeedPP-${version}.tar.gz";
       hash = "sha256-kMOVm/GmC3aimnSac5QfOgx7mllUwTZbyB2vyrsBqPQ=";
     };
     propagatedBuildInputs = [ XMLTreePP ];
@@ -38623,11 +38623,11 @@ with self;
     };
   };
 
-  XMLFilterBufferText = buildPerlPackage {
+  XMLFilterBufferText = buildPerlPackage rec {
     pname = "XML-Filter-BufferText";
     version = "1.01";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RB/RBERJON/XML-Filter-BufferText-1.01.tar.gz";
+      url = "mirror://cpan/authors/id/R/RB/RBERJON/XML-Filter-BufferText-${version}.tar.gz";
       hash = "sha256-j9ISbTvuxVTfhSkZ9HOeaJICy7pqF1Bum2bqFlhBp1w=";
     };
     doCheck = false;
@@ -38640,11 +38640,11 @@ with self;
     };
   };
 
-  XMLFilterXInclude = buildPerlPackage {
+  XMLFilterXInclude = buildPerlPackage rec {
     pname = "XML-Filter-XInclude";
     version = "1.0";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MS/MSERGEANT/XML-Filter-XInclude-1.0.tar.gz";
+      url = "mirror://cpan/authors/id/M/MS/MSERGEANT/XML-Filter-XInclude-${version}.tar.gz";
       hash = "sha256-mHRvPB9vBJSR/sID1FW7j4ycbiUPBBkE3aXXjiEYf5M=";
     };
     doCheck = false;
@@ -38657,11 +38657,11 @@ with self;
     };
   };
 
-  XMLFilterSort = buildPerlPackage {
+  XMLFilterSort = buildPerlPackage rec {
     pname = "XML-Filter-Sort";
     version = "1.01";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GR/GRANTM/XML-Filter-Sort-1.01.tar.gz";
+      url = "mirror://cpan/authors/id/G/GR/GRANTM/XML-Filter-Sort-${version}.tar.gz";
       hash = "sha256-UQWF85pJFszV+o1UXpYXnJHq9vx8l6QBp1aOhBFi+l8=";
     };
     propagatedBuildInputs = [
@@ -38678,11 +38678,11 @@ with self;
     };
   };
 
-  XMLGrove = buildPerlPackage {
+  XMLGrove = buildPerlPackage rec {
     pname = "XML-Grove";
     version = "0.46alpha";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/K/KM/KMACLEOD/XML-Grove-0.46alpha.tar.gz";
+      url = "mirror://cpan/authors/id/K/KM/KMACLEOD/XML-Grove-${version}.tar.gz";
       hash = "sha256-/LZtffSsKcsO3B6mLBdQcCyqaob8lHkKlPyxo2vQ0Rc=";
     };
     buildInputs = [ pkgs.libxml2 ];
@@ -38699,11 +38699,11 @@ with self;
     };
   };
 
-  XMLHandlerYAWriter = buildPerlPackage {
+  XMLHandlerYAWriter = buildPerlPackage rec {
     pname = "XML-Handler-YAWriter";
     version = "0.23";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/K/KR/KRAEHE/XML-Handler-YAWriter-0.23.tar.gz";
+      url = "mirror://cpan/authors/id/K/KR/KRAEHE/XML-Handler-YAWriter-${version}.tar.gz";
       hash = "sha256-50y7vl41wapyYZC/re8cePN7ThV3+JyT2sKgr4MqpIU=";
     };
     propagatedBuildInputs = [ libxml_perl ];
@@ -38714,11 +38714,11 @@ with self;
     };
   };
 
-  XMLLibXML = buildPerlPackage {
+  XMLLibXML = buildPerlPackage rec {
     pname = "XML-LibXML";
     version = "2.0210";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SH/SHLOMIF/XML-LibXML-2.0210.tar.gz";
+      url = "mirror://cpan/authors/id/S/SH/SHLOMIF/XML-LibXML-${version}.tar.gz";
       hash = "sha256-opvz8Aq5ye4EIYFU4K/I95m/I2dOuZwantTeH0BZpI0=";
     };
     env.SKIP_SAX_INSTALL = 1;
@@ -38747,11 +38747,11 @@ with self;
     };
   };
 
-  XMLLibXMLSimple = buildPerlPackage {
+  XMLLibXMLSimple = buildPerlPackage rec {
     pname = "XML-LibXML-Simple";
     version = "1.01";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MARKOV/XML-LibXML-Simple-1.01.tar.gz";
+      url = "mirror://cpan/authors/id/M/MA/MARKOV/XML-LibXML-Simple-${version}.tar.gz";
       hash = "sha256-zZjIEEtw12cr+ia0UTt4rfK0uSIOWGqovrGlCFADZaY=";
     };
     propagatedBuildInputs = [ XMLLibXML ];
@@ -38764,11 +38764,11 @@ with self;
     };
   };
 
-  XMLLibXSLT = buildPerlPackage {
+  XMLLibXSLT = buildPerlPackage rec {
     pname = "XML-LibXSLT";
     version = "2.002001";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SH/SHLOMIF/XML-LibXSLT-2.002001.tar.gz";
+      url = "mirror://cpan/authors/id/S/SH/SHLOMIF/XML-LibXSLT-${version}.tar.gz";
       hash = "sha256-34knxP8ZSfYlgNHB5vAPDNVrU9OpV+5LFxtZv/pjssA=";
     };
     nativeBuildInputs = [ pkgs.pkg-config ];
@@ -38787,11 +38787,11 @@ with self;
     };
   };
 
-  XMLMini = buildPerlPackage {
+  XMLMini = buildPerlPackage rec {
     pname = "XML-Mini";
     version = "1.38";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PD/PDEEGAN/XML-Mini-1.38.tar.gz";
+      url = "mirror://cpan/authors/id/P/PD/PDEEGAN/XML-Mini-${version}.tar.gz";
       hash = "sha256-r4A9OANqMYThJKaC5UZvG8EH9IqJ7zWwx2R+EaBz/i0=";
     };
     meta = {
@@ -38800,11 +38800,11 @@ with self;
     };
   };
 
-  XMLNamespaceSupport = buildPerlPackage {
+  XMLNamespaceSupport = buildPerlPackage rec {
     pname = "XML-NamespaceSupport";
     version = "1.12";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PE/PERIGRIN/XML-NamespaceSupport-1.12.tar.gz";
+      url = "mirror://cpan/authors/id/P/PE/PERIGRIN/XML-NamespaceSupport-${version}.tar.gz";
       hash = "sha256-R+mVhZ+N0EE6o/ItNQxKYtplLoVCZ6oFhq5USuK65e8=";
     };
     meta = {
@@ -38816,11 +38816,11 @@ with self;
     };
   };
 
-  XMLParser = buildPerlPackage {
+  XMLParser = buildPerlPackage rec {
     pname = "XML-Parser";
     version = "2.46";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TO/TODDR/XML-Parser-2.46.tar.gz";
+      url = "mirror://cpan/authors/id/T/TO/TODDR/XML-Parser-${version}.tar.gz";
       hash = "sha256-0zEzJJHFHMz7TLlP/ET5zXM3jmGEmNSjffngQ2YcUV0=";
     };
     patches = [ ../development/perl-modules/xml-parser-0001-HACK-Assumes-Expat-paths-are-good.patch ];
@@ -38845,11 +38845,11 @@ with self;
     };
   };
 
-  XMLParserLite = buildPerlPackage {
+  XMLParserLite = buildPerlPackage rec {
     pname = "XML-Parser-Lite";
     version = "0.722";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PH/PHRED/XML-Parser-Lite-0.722.tar.gz";
+      url = "mirror://cpan/authors/id/P/PH/PHRED/XML-Parser-Lite-${version}.tar.gz";
       hash = "sha256-b5CgJ+FTGg5UBs8d4Txwm1IWlm349z0Lq5q5GSCXY+4=";
     };
     buildInputs = [ TestRequires ];
@@ -38862,11 +38862,11 @@ with self;
     };
   };
 
-  XMLXPath = buildPerlPackage {
+  XMLXPath = buildPerlPackage rec {
     pname = "XML-XPath";
     version = "1.48";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MANWAR/XML-XPath-1.48.tar.gz";
+      url = "mirror://cpan/authors/id/M/MA/MANWAR/XML-XPath-${version}.tar.gz";
       hash = "sha256-e8db42sjnlsucAqVcNK1O0MJPUZ/Kr5qdD+f+Qk3kM0=";
     };
     buildInputs = [ PathTiny ];
@@ -38878,11 +38878,11 @@ with self;
     };
   };
 
-  XMLXPathEngine = buildPerlPackage {
+  XMLXPathEngine = buildPerlPackage rec {
     pname = "XML-XPathEngine";
     version = "0.14";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MI/MIROD/XML-XPathEngine-0.14.tar.gz";
+      url = "mirror://cpan/authors/id/M/MI/MIROD/XML-XPathEngine-${version}.tar.gz";
       hash = "sha256-0v57y70L66FET0pzNAHnuKpSgvrUJm1Cc13XRYKy4mQ=";
     };
     meta = {
@@ -38894,11 +38894,11 @@ with self;
     };
   };
 
-  XMLRegExp = buildPerlPackage {
+  XMLRegExp = buildPerlPackage rec {
     pname = "XML-RegExp";
     version = "0.04";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TJ/TJMATHER/XML-RegExp-0.04.tar.gz";
+      url = "mirror://cpan/authors/id/T/TJ/TJMATHER/XML-RegExp-${version}.tar.gz";
       hash = "sha256-3xmQCWA2CFyOLUWQT+GA+Cv+1A8afgUkPzNOoQCQ/FQ=";
     };
     meta = {
@@ -38907,11 +38907,11 @@ with self;
     };
   };
 
-  XMLRPCLite = buildPerlPackage {
+  XMLRPCLite = buildPerlPackage rec {
     pname = "XMLRPC-Lite";
     version = "0.717";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PH/PHRED/XMLRPC-Lite-0.717.tar.gz";
+      url = "mirror://cpan/authors/id/P/PH/PHRED/XMLRPC-Lite-${version}.tar.gz";
       hash = "sha256-Op+l8ssfr4t8ZrTDhuqzXKxgiK/E28dX1Pd9KE2rRSQ=";
     };
     propagatedBuildInputs = [ SOAPLite ];
@@ -38926,11 +38926,11 @@ with self;
     };
   };
 
-  XMLRSS = buildPerlModule {
+  XMLRSS = buildPerlModule rec {
     pname = "XML-RSS";
     version = "1.62";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SH/SHLOMIF/XML-RSS-1.62.tar.gz";
+      url = "mirror://cpan/authors/id/S/SH/SHLOMIF/XML-RSS-${version}.tar.gz";
       hash = "sha256-0ycGNELH/3FDmTqgwtFv3lEhSRyXFmHrbLcA0uBDi04=";
     };
     propagatedBuildInputs = [
@@ -38948,11 +38948,11 @@ with self;
     };
   };
 
-  XMLRules = buildPerlModule {
+  XMLRules = buildPerlModule rec {
     pname = "XML-Rules";
     version = "1.16";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JE/JENDA/XML-Rules-1.16.tar.gz";
+      url = "mirror://cpan/authors/id/J/JE/JENDA/XML-Rules-${version}.tar.gz";
       hash = "sha256-N4glXAev5BlaDecs4FBlIyDYF1KP8tEMYR9uOSBDhos=";
     };
     propagatedBuildInputs = [ XMLParser ];
@@ -38965,11 +38965,11 @@ with self;
     };
   };
 
-  XMLSAX = buildPerlPackage {
+  XMLSAX = buildPerlPackage rec {
     pname = "XML-SAX";
     version = "1.02";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GR/GRANTM/XML-SAX-1.02.tar.gz";
+      url = "mirror://cpan/authors/id/G/GR/GRANTM/XML-SAX-${version}.tar.gz";
       hash = "sha256-RQbDhwQ6pqd7RV8A9XQJ83IKp+VTSVqyU1JjtO0eoSo=";
     };
     propagatedBuildInputs = [
@@ -38989,11 +38989,11 @@ with self;
     };
   };
 
-  XMLSAXBase = buildPerlPackage {
+  XMLSAXBase = buildPerlPackage rec {
     pname = "XML-SAX-Base";
     version = "1.09";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GR/GRANTM/XML-SAX-Base-1.09.tar.gz";
+      url = "mirror://cpan/authors/id/G/GR/GRANTM/XML-SAX-Base-${version}.tar.gz";
       hash = "sha256-Zss1W6TvR8EMpzi9NZmXI2RDhqyFOrvrUTKEH16KKtA=";
     };
     meta = {
@@ -39006,11 +39006,11 @@ with self;
     };
   };
 
-  XMLSAXExpat = buildPerlPackage {
+  XMLSAXExpat = buildPerlPackage rec {
     pname = "XML-SAX-Expat";
     version = "0.51";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BJ/BJOERN/XML-SAX-Expat-0.51.tar.gz";
+      url = "mirror://cpan/authors/id/B/BJ/BJOERN/XML-SAX-Expat-${version}.tar.gz";
       hash = "sha256-TAFiE9DOfbLElOMAhrWZF7MC24wpLc0h853uvZeAyD8=";
     };
     propagatedBuildInputs = [
@@ -39028,11 +39028,11 @@ with self;
     };
   };
 
-  XMLSAXWriter = buildPerlPackage {
+  XMLSAXWriter = buildPerlPackage rec {
     pname = "XML-SAX-Writer";
     version = "0.57";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PE/PERIGRIN/XML-SAX-Writer-0.57.tar.gz";
+      url = "mirror://cpan/authors/id/P/PE/PERIGRIN/XML-SAX-Writer-${version}.tar.gz";
       hash = "sha256-PWHQfvQ7ASb1tN5PQVolb6hZ+ojcT9q6rXC3vnxoLPA=";
     };
     propagatedBuildInputs = [
@@ -39050,11 +39050,11 @@ with self;
     };
   };
 
-  XMLSemanticDiff = buildPerlModule {
+  XMLSemanticDiff = buildPerlModule rec {
     pname = "XML-SemanticDiff";
     version = "1.0007";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PE/PERIGRIN/XML-SemanticDiff-1.0007.tar.gz";
+      url = "mirror://cpan/authors/id/P/PE/PERIGRIN/XML-SemanticDiff-${version}.tar.gz";
       hash = "sha256-Bf3v77vD9rYvx8m1+rr7a2le1o8KPZWFdyUdHwQCoPU=";
     };
     propagatedBuildInputs = [ XMLParser ];
@@ -39067,11 +39067,11 @@ with self;
     };
   };
 
-  XMLSimple = buildPerlPackage {
+  XMLSimple = buildPerlPackage rec {
     pname = "XML-Simple";
     version = "2.25";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GR/GRANTM/XML-Simple-2.25.tar.gz";
+      url = "mirror://cpan/authors/id/G/GR/GRANTM/XML-Simple-${version}.tar.gz";
       hash = "sha256-Ux/drr6iQWdD61xP36sCj1AhI9miIEBaQQDmj8SA2/g=";
     };
     propagatedBuildInputs = [ XMLSAXExpat ];
@@ -39084,11 +39084,11 @@ with self;
     };
   };
 
-  XMLTokeParser = buildPerlPackage {
+  XMLTokeParser = buildPerlPackage rec {
     pname = "XML-TokeParser";
     version = "0.05";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PO/PODMASTER/XML-TokeParser-0.05.tar.gz";
+      url = "mirror://cpan/authors/id/P/PO/PODMASTER/XML-TokeParser-${version}.tar.gz";
       hash = "sha256-hTm0+YQ2sabQiDQai0Uwt5IqzWUfPyk3f4sZSMfi18I=";
     };
     propagatedBuildInputs = [ XMLParser ];
@@ -39101,11 +39101,11 @@ with self;
     };
   };
 
-  XMLTreePP = buildPerlPackage {
+  XMLTreePP = buildPerlPackage rec {
     pname = "XML-TreePP";
     version = "0.43";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/K/KA/KAWASAKI/XML-TreePP-0.43.tar.gz";
+      url = "mirror://cpan/authors/id/K/KA/KAWASAKI/XML-TreePP-${version}.tar.gz";
       hash = "sha256-f74tZDCGAFmJSu7r911MrPG/jXt1KU64fY4VAvgb12A=";
     };
     propagatedBuildInputs = [ LWP ];
@@ -39118,11 +39118,11 @@ with self;
     };
   };
 
-  XMLTwig = buildPerlPackage {
+  XMLTwig = buildPerlPackage rec {
     pname = "XML-Twig";
     version = "3.52";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MI/MIROD/XML-Twig-3.52.tar.gz";
+      url = "mirror://cpan/authors/id/M/MI/MIROD/XML-Twig-${version}.tar.gz";
       hash = "sha256-/vdYJsJPK4d9Cg0mRSEvxPuXVu1NJxFhSsFcSX6GgK0=";
     };
     postInstall = ''
@@ -39141,11 +39141,11 @@ with self;
     };
   };
 
-  XMLValidatorSchema = buildPerlPackage {
+  XMLValidatorSchema = buildPerlPackage rec {
     pname = "XML-Validator-Schema";
     version = "1.10";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SA/SAMTREGAR/XML-Validator-Schema-1.10.tar.gz";
+      url = "mirror://cpan/authors/id/S/SA/SAMTREGAR/XML-Validator-Schema-${version}.tar.gz";
       hash = "sha256-YUJnlYAVCokffTIjK14x4rTl5T6Kb6nL7stcI4FPFCI=";
     };
     propagatedBuildInputs = [
@@ -39162,11 +39162,11 @@ with self;
     };
   };
 
-  XMLWriter = buildPerlPackage {
+  XMLWriter = buildPerlPackage rec {
     pname = "XML-Writer";
     version = "0.900";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JO/JOSEPHW/XML-Writer-0.900.tar.gz";
+      url = "mirror://cpan/authors/id/J/JO/JOSEPHW/XML-Writer-${version}.tar.gz";
       hash = "sha256-c8j1vT7PKzUPStrm1mdtUuCOzC199KnwifpoNg1ADR8=";
     };
     meta = {
@@ -39175,11 +39175,11 @@ with self;
     };
   };
 
-  XSObjectMagic = buildPerlPackage {
+  XSObjectMagic = buildPerlPackage rec {
     pname = "XS-Object-Magic";
     version = "0.05";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/XS-Object-Magic-0.05.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/XS-Object-Magic-${version}.tar.gz";
       hash = "sha256-PcnkYM7pLhF0QGJ1RkOjN3jKUqVNIF/K/6SrDzzxXlo=";
     };
     buildInputs = [
@@ -39196,11 +39196,11 @@ with self;
     };
   };
 
-  XSParseKeyword = buildPerlModule {
+  XSParseKeyword = buildPerlModule rec {
     pname = "XS-Parse-Keyword";
     version = "0.48";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PE/PEVANS/XS-Parse-Keyword-0.48.tar.gz";
+      url = "mirror://cpan/authors/id/P/PE/PEVANS/XS-Parse-Keyword-${version}.tar.gz";
       hash = "sha256-hXoHC6Rlq1uJ1NjTbZI1jt1m5ee0qRWEYR2FElrJqcc=";
     };
     buildInputs = [
@@ -39217,11 +39217,11 @@ with self;
     };
   };
 
-  XSParseSublike = buildPerlModule {
+  XSParseSublike = buildPerlModule rec {
     pname = "XS-Parse-Sublike";
     version = "0.37";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PE/PEVANS/XS-Parse-Sublike-0.37.tar.gz";
+      url = "mirror://cpan/authors/id/P/PE/PEVANS/XS-Parse-Sublike-${version}.tar.gz";
       hash = "sha256-c2UoyIjqe2phkQEeXVp4JOw4pWIFB95u9F5LxuHPDak=";
     };
     buildInputs = [ Test2Suite ];
@@ -39235,11 +39235,11 @@ with self;
     };
   };
 
-  XXX = buildPerlPackage {
+  XXX = buildPerlPackage rec {
     pname = "XXX";
     version = "0.38";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/I/IN/INGY/XXX-0.38.tar.gz";
+      url = "mirror://cpan/authors/id/I/IN/INGY/XXX-${version}.tar.gz";
       hash = "sha256-0QUQ6gD2Gav0erKZ8Ui9WzYM+gfcDtUYE4t87HJpLSo=";
     };
     propagatedBuildInputs = [ YAMLPP ];
@@ -39253,11 +39253,11 @@ with self;
     };
   };
 
-  YAML = buildPerlPackage {
+  YAML = buildPerlPackage rec {
     pname = "YAML";
     version = "1.30";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TI/TINITA/YAML-1.30.tar.gz";
+      url = "mirror://cpan/authors/id/T/TI/TINITA/YAML-${version}.tar.gz";
       hash = "sha256-UDCm1sv/rxJYMFC/VSqoANRkbKlnjBh63WSSJ/V0ec0=";
     };
 
@@ -39277,11 +39277,11 @@ with self;
     };
   };
 
-  YAMLOld = buildPerlPackage {
+  YAMLOld = buildPerlPackage rec {
     pname = "YAML-Old";
     version = "1.23";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/I/IN/INGY/YAML-Old-1.23.tar.gz";
+      url = "mirror://cpan/authors/id/I/IN/INGY/YAML-Old-${version}.tar.gz";
       hash = "sha256-+lRvzZrMWjm8iHGQL3/B66UOfceBxc1cCr8a7ObRfs0=";
     };
     buildInputs = [
@@ -39298,11 +39298,11 @@ with self;
     };
   };
 
-  YAMLSyck = buildPerlPackage {
+  YAMLSyck = buildPerlPackage rec {
     pname = "YAML-Syck";
     version = "1.45";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TO/TODDR/YAML-Syck-1.45.tar.gz";
+      url = "mirror://cpan/authors/id/T/TO/TODDR/YAML-Syck-${version}.tar.gz";
       hash = "sha256-8t4a+08MVsNubVJgqgvSyPGOTYUAnc9YQiBOoqf7w98=";
     };
     env.NIX_CFLAGS_COMPILE = "-std=gnu11";
@@ -39313,11 +39313,11 @@ with self;
     };
   };
 
-  YAMLTiny = buildPerlPackage {
+  YAMLTiny = buildPerlPackage rec {
     pname = "YAML-Tiny";
     version = "1.74";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/YAML-Tiny-1.74.tar.gz";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/YAML-Tiny-${version}.tar.gz";
       hash = "sha256-ezjKn1084kIwpri9wfR/Wy2zSOf3+WZsJvWVVjbjPWw=";
     };
     meta = {
@@ -39329,11 +39329,11 @@ with self;
     };
   };
 
-  YAMLLibYAML = buildPerlPackage {
+  YAMLLibYAML = buildPerlPackage rec {
     pname = "YAML-LibYAML";
     version = "0.89";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TI/TINITA/YAML-LibYAML-0.89.tar.gz";
+      url = "mirror://cpan/authors/id/T/TI/TINITA/YAML-LibYAML-${version}.tar.gz";
       hash = "sha256-FVq4NnU0XFCt0DMRrPndkVlVcH+Qmiq9ixfXeShZsuw=";
     };
     meta = {
@@ -39345,11 +39345,11 @@ with self;
     };
   };
 
-  YAMLPP = buildPerlPackage {
+  YAMLPP = buildPerlPackage rec {
     pname = "YAML-PP";
     version = "0.38.0";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TI/TINITA/YAML-PP-v0.38.0.tar.gz";
+      url = "mirror://cpan/authors/id/T/TI/TINITA/YAML-PP-v${version}.tar.gz";
       hash = "sha256-qBlGXFL2o0EEmjlCdCwI4E8olLKmZILkOn9AfOELTqA=";
     };
     buildInputs = [
@@ -39365,11 +39365,11 @@ with self;
     };
   };
 
-  Yancy = buildPerlPackage {
+  Yancy = buildPerlPackage rec {
     pname = "Yancy";
     version = "1.088";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PR/PREACTION/Yancy-1.088.tar.gz";
+      url = "mirror://cpan/authors/id/P/PR/PREACTION/Yancy-${version}.tar.gz";
       hash = "sha256-addqs5ilrGiQc0Paisybr9UZ+0x4WrAU7CagUhA2vSo=";
     };
     buildInputs = [ FileShareDirInstall ];
@@ -39391,11 +39391,11 @@ with self;
     };
   };
 
-  WebMachine = buildPerlPackage {
+  WebMachine = buildPerlPackage rec {
     pname = "Web-Machine";
     version = "0.17";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DR/DROLSKY/Web-Machine-0.17.tar.gz";
+      url = "mirror://cpan/authors/id/D/DR/DROLSKY/Web-Machine-${version}.tar.gz";
       hash = "sha256-8TnSsxFMVJ6RhH2qq4t1y2meV9r1u/Db0TKT8z/l4io=";
     };
     buildInputs = [
@@ -39423,11 +39423,11 @@ with self;
     };
   };
 
-  WebScraper = buildPerlModule {
+  WebScraper = buildPerlModule rec {
     pname = "Web-Scraper";
     version = "0.38";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MI/MIYAGAWA/Web-Scraper-0.38.tar.gz";
+      url = "mirror://cpan/authors/id/M/MI/MIYAGAWA/Web-Scraper-${version}.tar.gz";
       hash = "sha256-+VtuX41/7r4RbQW/WaK3zxpR7Z0wvKgBI0MOxFZ1Q78=";
     };
     buildInputs = [
@@ -39457,11 +39457,11 @@ with self;
     };
   };
 
-  WebServiceLinode = buildPerlModule {
+  WebServiceLinode = buildPerlModule rec {
     pname = "WebService-Linode";
     version = "0.29";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MI/MIKEGRB/WebService-Linode-0.29.tar.gz";
+      url = "mirror://cpan/authors/id/M/MI/MIKEGRB/WebService-Linode-${version}.tar.gz";
       hash = "sha256-EDqrJFME8I6eh6x7yITdtEpjDea6wHfckh9xbXEVSSI=";
     };
     buildInputs = [ ModuleBuildTiny ];
@@ -39479,11 +39479,11 @@ with self;
     };
   };
 
-  WebServiceValidatorHTMLW3C = buildPerlModule {
+  WebServiceValidatorHTMLW3C = buildPerlModule rec {
     pname = "WebService-Validator-HTML-W3C";
     version = "0.28";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/ST/STRUAN/WebService-Validator-HTML-W3C-0.28.tar.gz";
+      url = "mirror://cpan/authors/id/S/ST/STRUAN/WebService-Validator-HTML-W3C-${version}.tar.gz";
       hash = "sha256-zLB60zegOuyBob6gqJzSlUaR/1uzZ9+aMrnZEw8XURA=";
     };
     buildInputs = [
@@ -39499,11 +39499,11 @@ with self;
     };
   };
 
-  ZonemasterCLI = buildPerlPackage {
+  ZonemasterCLI = buildPerlPackage rec {
     pname = "Zonemaster-CLI";
-    version = "6.000003";
+    version = "6.0.3";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/Z/ZN/ZNMSTR/Zonemaster-CLI-v6.0.3.tar.gz";
+      url = "mirror://cpan/authors/id/Z/ZN/ZNMSTR/Zonemaster-CLI-v${version}.tar.gz";
       hash = "sha256-oYDBYVygvPUZ9vrGX/y5A0MAQ6zgSsrf6AtUdFcZG4Q=";
     };
     propagatedBuildInputs = [
@@ -39526,11 +39526,11 @@ with self;
     };
   };
 
-  ZonemasterEngine = buildPerlPackage {
+  ZonemasterEngine = buildPerlPackage rec {
     pname = "Zonemaster-Engine";
     version = "4.6.1";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/Z/ZN/ZNMSTR/Zonemaster-Engine-v4.6.1.tar.gz";
+      url = "mirror://cpan/authors/id/Z/ZN/ZNMSTR/Zonemaster-Engine-v${version}.tar.gz";
       hash = "sha256-4AXo3bZTOLnnPjjX5KNb/2O7MRqcAtlqpz5sPwNN9b0=";
     };
     buildInputs = [
@@ -39566,11 +39566,11 @@ with self;
     };
   };
 
-  ZonemasterLDNS = buildPerlPackage {
+  ZonemasterLDNS = buildPerlPackage rec {
     pname = "Zonemaster-LDNS";
     version = "3.2.0";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/Z/ZN/ZNMSTR/Zonemaster-LDNS-3.2.0.tar.gz";
+      url = "mirror://cpan/authors/id/Z/ZN/ZNMSTR/Zonemaster-LDNS-${version}.tar.gz";
       hash = "sha256-BpsWQRcpX6gtJSlAocqLMIrYsfPocjvk6CaqqX9wbWw=";
     };
     env.NIX_CFLAGS_COMPILE = "-I${pkgs.openssl.dev}/include -I${pkgs.libidn2}.dev}/include";

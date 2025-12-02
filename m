From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] maintainers: drop bhipple
Date: Tue, 02 Dec 2025 20:48:25 +0000
Message-ID: <467259.patch.de7ce5a92522@nixpkgs.nixlore.dev>
In-Reply-To: <467259@nixpkgs.nixlore.dev>
References: <467259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467259/commits/de7ce5a9252264f890cc50c5d9a234218593fa37
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reacted to 1 out of 57 maintainer pings in the least 180 days.
---
 maintainers/maintainer-list.nix                            | 6 ------
 pkgs/by-name/ab/abi-compliance-checker/package.nix         | 1 -
 pkgs/by-name/ab/abi-dumper/package.nix                     | 1 -
 pkgs/by-name/ap/apache-airflow/python-package.nix          | 1 -
 pkgs/by-name/aw/awscli2/package.nix                        | 1 -
 pkgs/by-name/ca/capnproto-java/package.nix                 | 1 -
 pkgs/by-name/cl/cloud-custodian/package.nix                | 1 -
 pkgs/by-name/co/colormake/package.nix                      | 1 -
 pkgs/by-name/cp/cpplint/package.nix                        | 1 -
 pkgs/by-name/cr/cryptop/package.nix                        | 1 -
 pkgs/by-name/ec/ecos/package.nix                           | 1 -
 pkgs/by-name/fa/fast-cpp-csv-parser/package.nix            | 1 -
 pkgs/by-name/fi/findnewest/package.nix                     | 1 -
 pkgs/by-name/hd/hdf5-blosc/package.nix                     | 1 -
 pkgs/by-name/lu/luigi/package.nix                          | 1 -
 pkgs/by-name/mk/mkl/package.nix                            | 1 -
 pkgs/by-name/ne/networking-ts-cxx/package.nix              | 1 -
 pkgs/by-name/on/oneDNN/package.nix                         | 1 -
 pkgs/by-name/qm/qmk/package.nix                            | 1 -
 pkgs/by-name/qu/quickfix/package.nix                       | 1 -
 pkgs/by-name/s4/s4cmd/package.nix                          | 1 -
 pkgs/by-name/sc/scs/package.nix                            | 1 -
 pkgs/by-name/vt/vtable-dumper/package.nix                  | 1 -
 pkgs/development/python-modules/atom/default.nix           | 1 -
 pkgs/development/python-modules/aws-adfs/default.nix       | 1 -
 pkgs/development/python-modules/bitarray/default.nix       | 1 -
 pkgs/development/python-modules/fastcache/default.nix      | 1 -
 pkgs/development/python-modules/fava/default.nix           | 1 -
 pkgs/development/python-modules/hjson/default.nix          | 1 -
 pkgs/development/python-modules/markdown-it-py/default.nix | 1 -
 pkgs/development/python-modules/measurement/default.nix    | 1 -
 pkgs/development/python-modules/milc/default.nix           | 1 -
 pkgs/development/python-modules/mkl-service/default.nix    | 1 -
 pkgs/development/python-modules/myfitnesspal/default.nix   | 1 -
 pkgs/development/python-modules/plaid-python/default.nix   | 1 -
 pkgs/development/python-modules/pyslurm/default.nix        | 1 -
 pkgs/development/python-modules/python-binance/default.nix | 1 -
 pkgs/development/python-modules/wtforms/default.nix        | 1 -
 38 files changed, 43 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 16a94fc4e170..c873665af2d4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3409,12 +3409,6 @@
     githubId = 45831883;
     name = "Brieuc Dubois";
   };
-  bhipple = {
-    email = "bhipple@protonmail.com";
-    github = "bhipple";
-    githubId = 2071583;
-    name = "Benjamin Hipple";
-  };
   bhougland = {
     email = "benjamin.hougland@gmail.com";
     github = "bhougland18";
diff --git a/pkgs/by-name/ab/abi-compliance-checker/package.nix b/pkgs/by-name/ab/abi-compliance-checker/package.nix
index 08b0161b220f..c08d64e5d26c 100644
--- a/pkgs/by-name/ab/abi-compliance-checker/package.nix
+++ b/pkgs/by-name/ab/abi-compliance-checker/package.nix
@@ -33,7 +33,6 @@ stdenv.mkDerivation rec {
     description = "Tool for checking backward API/ABI compatibility of a C/C++ library";
     mainProgram = "abi-compliance-checker";
     license = lib.licenses.lgpl21;
-    maintainers = with lib.maintainers; [ bhipple ];
     platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/ab/abi-dumper/package.nix b/pkgs/by-name/ab/abi-dumper/package.nix
index fc0eaffc4e55..aedefd7b022c 100644
--- a/pkgs/by-name/ab/abi-dumper/package.nix
+++ b/pkgs/by-name/ab/abi-dumper/package.nix
@@ -41,7 +41,6 @@ stdenv.mkDerivation rec {
     description = "Dump ABI of an ELF object containing DWARF debug info";
     mainProgram = "abi-dumper";
     license = lib.licenses.lgpl21;
-    maintainers = with lib.maintainers; [ bhipple ];
     platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/ap/apache-airflow/python-package.nix b/pkgs/by-name/ap/apache-airflow/python-package.nix
index 93f1369d6b71..f50d76e6161a 100644
--- a/pkgs/by-name/ap/apache-airflow/python-package.nix
+++ b/pkgs/by-name/ap/apache-airflow/python-package.nix
@@ -336,7 +336,6 @@ buildPythonPackage rec {
     homepage = "https://airflow.apache.org/";
     license = licenses.asl20;
     maintainers = with maintainers; [
-      bhipple
       gbpdt
       ingenieroariel
     ];
diff --git a/pkgs/by-name/aw/awscli2/package.nix b/pkgs/by-name/aw/awscli2/package.nix
index 2e25db120539..18ecc92b4754 100644
--- a/pkgs/by-name/aw/awscli2/package.nix
+++ b/pkgs/by-name/aw/awscli2/package.nix
@@ -208,7 +208,6 @@ py.pkgs.buildPythonApplication rec {
     changelog = "https://github.com/aws/aws-cli/blob/${version}/CHANGELOG.rst";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      bhipple
       davegallant
       devusb
       anthonyroussel
diff --git a/pkgs/by-name/ca/capnproto-java/package.nix b/pkgs/by-name/ca/capnproto-java/package.nix
index e960dc968bda..5540b1eeff75 100644
--- a/pkgs/by-name/ca/capnproto-java/package.nix
+++ b/pkgs/by-name/ca/capnproto-java/package.nix
@@ -30,7 +30,6 @@ stdenv.mkDerivation rec {
     homepage = "https://dwrensha.github.io/capnproto-java/index.html";
     license = licenses.mit;
     maintainers = with maintainers; [
-      bhipple
       solson
     ];
   };
diff --git a/pkgs/by-name/cl/cloud-custodian/package.nix b/pkgs/by-name/cl/cloud-custodian/package.nix
index bfd0f20b40ec..b10ce037d19f 100644
--- a/pkgs/by-name/cl/cloud-custodian/package.nix
+++ b/pkgs/by-name/cl/cloud-custodian/package.nix
@@ -50,7 +50,6 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://cloudcustodian.io";
     changelog = "https://github.com/cloud-custodian/cloud-custodian/releases/tag/${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ bhipple ];
     mainProgram = "custodian";
   };
 }
diff --git a/pkgs/by-name/co/colormake/package.nix b/pkgs/by-name/co/colormake/package.nix
index df7d76447ad8..31dbe4b14863 100644
--- a/pkgs/by-name/co/colormake/package.nix
+++ b/pkgs/by-name/co/colormake/package.nix
@@ -28,6 +28,5 @@ stdenv.mkDerivation {
     homepage = "https://bre.klaki.net/programs/colormake/";
     license = licenses.gpl2;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ bhipple ];
   };
 }
diff --git a/pkgs/by-name/cp/cpplint/package.nix b/pkgs/by-name/cp/cpplint/package.nix
index 20fc80c99e5f..196fe69cc674 100644
--- a/pkgs/by-name/cp/cpplint/package.nix
+++ b/pkgs/by-name/cp/cpplint/package.nix
@@ -42,7 +42,6 @@ python3Packages.buildPythonApplication rec {
     description = "Static code checker for C++";
     changelog = "https://github.com/cpplint/cpplint/releases/tag/${version}";
     mainProgram = "cpplint";
-    maintainers = [ lib.maintainers.bhipple ];
     license = [ lib.licenses.bsd3 ];
   };
 }
diff --git a/pkgs/by-name/cr/cryptop/package.nix b/pkgs/by-name/cr/cryptop/package.nix
index 07430c794792..b573d021f386 100644
--- a/pkgs/by-name/cr/cryptop/package.nix
+++ b/pkgs/by-name/cr/cryptop/package.nix
@@ -26,7 +26,6 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://github.com/huwwp/cryptop";
     description = "Command line Cryptocurrency Portfolio";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ bhipple ];
     mainProgram = "cryptop";
   };
 }
diff --git a/pkgs/by-name/ec/ecos/package.nix b/pkgs/by-name/ec/ecos/package.nix
index 736eece3f483..9c35f428677a 100644
--- a/pkgs/by-name/ec/ecos/package.nix
+++ b/pkgs/by-name/ec/ecos/package.nix
@@ -50,6 +50,5 @@ stdenv.mkDerivation (finalAttrs: {
     downloadPage = "https://github.com/embotech/ecos/releases";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ bhipple ];
   };
 })
diff --git a/pkgs/by-name/fa/fast-cpp-csv-parser/package.nix b/pkgs/by-name/fa/fast-cpp-csv-parser/package.nix
index 123974150d0e..7959c39ed95e 100644
--- a/pkgs/by-name/fa/fast-cpp-csv-parser/package.nix
+++ b/pkgs/by-name/fa/fast-cpp-csv-parser/package.nix
@@ -25,6 +25,5 @@ stdenv.mkDerivation {
     description = "Small, easy-to-use and fast header-only library for reading comma separated value (CSV) files";
     homepage = "https://github.com/ben-strasser/fast-cpp-csv-parser";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ bhipple ];
   };
 }
diff --git a/pkgs/by-name/fi/findnewest/package.nix b/pkgs/by-name/fi/findnewest/package.nix
index 78a46d1bde26..bffe16b4c7c8 100644
--- a/pkgs/by-name/fi/findnewest/package.nix
+++ b/pkgs/by-name/fi/findnewest/package.nix
@@ -23,6 +23,5 @@ stdenv.mkDerivation rec {
     description = "Recursively find newest file in a hierarchy and print its timestamp";
     mainProgram = "fn";
     license = licenses.bsd2;
-    maintainers = with maintainers; [ bhipple ];
   };
 }
diff --git a/pkgs/by-name/hd/hdf5-blosc/package.nix b/pkgs/by-name/hd/hdf5-blosc/package.nix
index 323a57698210..c792bff5464e 100644
--- a/pkgs/by-name/hd/hdf5-blosc/package.nix
+++ b/pkgs/by-name/hd/hdf5-blosc/package.nix
@@ -61,6 +61,5 @@ stdenv.mkDerivation rec {
     description = "Filter for HDF5 that uses the Blosc compressor";
     homepage = "https://github.com/Blosc/hdf5-blosc";
     license = licenses.mit;
-    maintainers = with maintainers; [ bhipple ];
   };
 }
diff --git a/pkgs/by-name/lu/luigi/package.nix b/pkgs/by-name/lu/luigi/package.nix
index 8e6aebdf037e..5c9535441b5f 100644
--- a/pkgs/by-name/lu/luigi/package.nix
+++ b/pkgs/by-name/lu/luigi/package.nix
@@ -42,6 +42,5 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/spotify/luigi";
     changelog = "https://github.com/spotify/luigi/releases/tag/${version}";
     license = [ lib.licenses.asl20 ];
-    maintainers = [ lib.maintainers.bhipple ];
   };
 }
diff --git a/pkgs/by-name/mk/mkl/package.nix b/pkgs/by-name/mk/mkl/package.nix
index bdac3135da31..5b80e16e634f 100644
--- a/pkgs/by-name/mk/mkl/package.nix
+++ b/pkgs/by-name/mk/mkl/package.nix
@@ -212,7 +212,6 @@ stdenvNoCC.mkDerivation (
         "x86_64-linux"
         "x86_64-darwin"
       ];
-      maintainers = with maintainers; [ bhipple ];
     };
   }
   // lib.optionalAttrs stdenvNoCC.hostPlatform.isDarwin {
diff --git a/pkgs/by-name/ne/networking-ts-cxx/package.nix b/pkgs/by-name/ne/networking-ts-cxx/package.nix
index 2abc08f86762..c020bdc77071 100644
--- a/pkgs/by-name/ne/networking-ts-cxx/package.nix
+++ b/pkgs/by-name/ne/networking-ts-cxx/package.nix
@@ -27,6 +27,5 @@ stdenv.mkDerivation {
     description = "Experimental implementation of the C++ Networking Technical Specification";
     homepage = "https://github.com/chriskohlhoff/networking-ts-impl";
     license = licenses.boost;
-    maintainers = with maintainers; [ bhipple ];
   };
 }
diff --git a/pkgs/by-name/on/oneDNN/package.nix b/pkgs/by-name/on/oneDNN/package.nix
index 9962d89ca48d..cc67121c100b 100644
--- a/pkgs/by-name/on/oneDNN/package.nix
+++ b/pkgs/by-name/on/oneDNN/package.nix
@@ -47,7 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "oneAPI Deep Neural Network Library (oneDNN)";
     homepage = "https://01.org/oneDNN";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ bhipple ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/qm/qmk/package.nix b/pkgs/by-name/qm/qmk/package.nix
index 39c130310768..f327ef2d4931 100644
--- a/pkgs/by-name/qm/qmk/package.nix
+++ b/pkgs/by-name/qm/qmk/package.nix
@@ -78,7 +78,6 @@ python3.pkgs.buildPythonApplication rec {
     '';
     license = licenses.mit;
     maintainers = with maintainers; [
-      bhipple
       ekleog
     ];
     mainProgram = "qmk";
diff --git a/pkgs/by-name/qu/quickfix/package.nix b/pkgs/by-name/qu/quickfix/package.nix
index 3dad4044a99c..6cb9c1b0c3ff 100644
--- a/pkgs/by-name/qu/quickfix/package.nix
+++ b/pkgs/by-name/qu/quickfix/package.nix
@@ -54,7 +54,6 @@ stdenv.mkDerivation rec {
     description = "C++ Fix Engine Library";
     homepage = "http://www.quickfixengine.org";
     license = licenses.free; # similar to BSD 4-clause
-    maintainers = with maintainers; [ bhipple ];
     broken = stdenv.hostPlatform.isAarch64;
   };
 }
diff --git a/pkgs/by-name/s4/s4cmd/package.nix b/pkgs/by-name/s4/s4cmd/package.nix
index ef5ff67afc13..89f3f479ec32 100644
--- a/pkgs/by-name/s4/s4cmd/package.nix
+++ b/pkgs/by-name/s4/s4cmd/package.nix
@@ -42,6 +42,5 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://github.com/bloomreach/s4cmd";
     description = "Super S3 command line tool";
     license = licenses.asl20;
-    maintainers = [ maintainers.bhipple ];
   };
 }
diff --git a/pkgs/by-name/sc/scs/package.nix b/pkgs/by-name/sc/scs/package.nix
index 907dc200d2ae..0d50df41fc38 100644
--- a/pkgs/by-name/sc/scs/package.nix
+++ b/pkgs/by-name/sc/scs/package.nix
@@ -67,6 +67,5 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/cvxgrp/scs/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ bhipple ];
   };
 })
diff --git a/pkgs/by-name/vt/vtable-dumper/package.nix b/pkgs/by-name/vt/vtable-dumper/package.nix
index ba63b8d51be2..dfa523430ddf 100644
--- a/pkgs/by-name/vt/vtable-dumper/package.nix
+++ b/pkgs/by-name/vt/vtable-dumper/package.nix
@@ -24,7 +24,6 @@ stdenv.mkDerivation rec {
     description = "Tool to list content of virtual tables in a C++ shared library";
     mainProgram = "vtable-dumper";
     license = licenses.lgpl21;
-    maintainers = [ maintainers.bhipple ];
     platforms = platforms.all;
   };
 }
diff --git a/pkgs/development/python-modules/atom/default.nix b/pkgs/development/python-modules/atom/default.nix
index 55aefcb1db0c..8e943f23357f 100644
--- a/pkgs/development/python-modules/atom/default.nix
+++ b/pkgs/development/python-modules/atom/default.nix
@@ -39,6 +39,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/nucleic/atom";
     changelog = "https://github.com/nucleic/atom/releases/tag/${version}";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ bhipple ];
   };
 }
diff --git a/pkgs/development/python-modules/aws-adfs/default.nix b/pkgs/development/python-modules/aws-adfs/default.nix
index dcb2884f4844..d5460d814e8d 100644
--- a/pkgs/development/python-modules/aws-adfs/default.nix
+++ b/pkgs/development/python-modules/aws-adfs/default.nix
@@ -70,7 +70,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/venth/aws-adfs";
     changelog = "https://github.com/venth/aws-adfs/releases/tag/${src.tag}";
     license = licenses.psfl;
-    maintainers = with maintainers; [ bhipple ];
     mainProgram = "aws-adfs";
   };
 }
diff --git a/pkgs/development/python-modules/bitarray/default.nix b/pkgs/development/python-modules/bitarray/default.nix
index ba990aceb186..d685d1563756 100644
--- a/pkgs/development/python-modules/bitarray/default.nix
+++ b/pkgs/development/python-modules/bitarray/default.nix
@@ -33,6 +33,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/ilanschnell/bitarray";
     changelog = "https://github.com/ilanschnell/bitarray/raw/${version}/CHANGE_LOG";
     license = licenses.psfl;
-    maintainers = with maintainers; [ bhipple ];
   };
 }
diff --git a/pkgs/development/python-modules/fastcache/default.nix b/pkgs/development/python-modules/fastcache/default.nix
index 2607c8bc70f7..7ed356dcaae4 100644
--- a/pkgs/development/python-modules/fastcache/default.nix
+++ b/pkgs/development/python-modules/fastcache/default.nix
@@ -27,6 +27,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/pbrady/fastcache";
     changelog = "https://github.com/pbrady/fastcache/blob/v${version}/CHANGELOG";
     license = licenses.mit;
-    maintainers = with maintainers; [ bhipple ];
   };
 }
diff --git a/pkgs/development/python-modules/fava/default.nix b/pkgs/development/python-modules/fava/default.nix
index ef71e0884464..c8c5f7c2461b 100644
--- a/pkgs/development/python-modules/fava/default.nix
+++ b/pkgs/development/python-modules/fava/default.nix
@@ -103,7 +103,6 @@ buildPythonPackage {
     changelog = "https://beancount.github.io/fava/changelog.html";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      bhipple
       prince213
       sigmanificient
     ];
diff --git a/pkgs/development/python-modules/hjson/default.nix b/pkgs/development/python-modules/hjson/default.nix
index c997be940b04..fd7f8c813e00 100644
--- a/pkgs/development/python-modules/hjson/default.nix
+++ b/pkgs/development/python-modules/hjson/default.nix
@@ -48,7 +48,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/hjson/hjson-py";
     changelog = "https://github.com/hjson/hjson-py/releases/tag/v${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [ bhipple ];
     mainProgram = "hjson";
   };
 }
diff --git a/pkgs/development/python-modules/markdown-it-py/default.nix b/pkgs/development/python-modules/markdown-it-py/default.nix
index 828da8ce056e..5aec1a636887 100644
--- a/pkgs/development/python-modules/markdown-it-py/default.nix
+++ b/pkgs/development/python-modules/markdown-it-py/default.nix
@@ -87,7 +87,6 @@ buildPythonPackage rec {
     homepage = "https://markdown-it-py.readthedocs.io/";
     changelog = "https://github.com/executablebooks/markdown-it-py/blob/${src.rev}/CHANGELOG.md";
     license = licenses.mit;
-    maintainers = with maintainers; [ bhipple ];
     mainProgram = "markdown-it";
   };
 }
diff --git a/pkgs/development/python-modules/measurement/default.nix b/pkgs/development/python-modules/measurement/default.nix
index cbbea4d9189a..2793cb1de855 100644
--- a/pkgs/development/python-modules/measurement/default.nix
+++ b/pkgs/development/python-modules/measurement/default.nix
@@ -43,6 +43,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/coddingtonbear/python-measurement";
     changelog = "https://github.com/coddingtonbear/python-measurement/releases/tag/${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ bhipple ];
   };
 }
diff --git a/pkgs/development/python-modules/milc/default.nix b/pkgs/development/python-modules/milc/default.nix
index f6d9e319827f..bfd09db372c0 100644
--- a/pkgs/development/python-modules/milc/default.nix
+++ b/pkgs/development/python-modules/milc/default.nix
@@ -65,6 +65,5 @@ buildPythonPackage rec {
     mainProgram = "milc-color";
     homepage = "https://milc.clueboard.co";
     license = licenses.mit;
-    maintainers = with maintainers; [ bhipple ];
   };
 }
diff --git a/pkgs/development/python-modules/mkl-service/default.nix b/pkgs/development/python-modules/mkl-service/default.nix
index 07e7a870b38d..acada1f651ae 100644
--- a/pkgs/development/python-modules/mkl-service/default.nix
+++ b/pkgs/development/python-modules/mkl-service/default.nix
@@ -47,6 +47,5 @@ buildPythonPackage rec {
     description = "Python hooks for Intel(R) Math Kernel Library runtime control settings";
     homepage = "https://github.com/IntelPython/mkl-service";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ bhipple ];
   };
 }
diff --git a/pkgs/development/python-modules/myfitnesspal/default.nix b/pkgs/development/python-modules/myfitnesspal/default.nix
index 79ff95e4a560..1c4cae411c2f 100644
--- a/pkgs/development/python-modules/myfitnesspal/default.nix
+++ b/pkgs/development/python-modules/myfitnesspal/default.nix
@@ -76,6 +76,5 @@ buildPythonPackage rec {
     mainProgram = "myfitnesspal";
     homepage = "https://github.com/coddingtonbear/python-myfitnesspal";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ bhipple ];
   };
 }
diff --git a/pkgs/development/python-modules/plaid-python/default.nix b/pkgs/development/python-modules/plaid-python/default.nix
index 10f113d5c3f5..716159f034f0 100644
--- a/pkgs/development/python-modules/plaid-python/default.nix
+++ b/pkgs/development/python-modules/plaid-python/default.nix
@@ -40,6 +40,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/plaid/plaid-python";
     changelog = "https://github.com/plaid/plaid-python/blob/master/CHANGELOG.md";
     license = licenses.mit;
-    maintainers = with maintainers; [ bhipple ];
   };
 }
diff --git a/pkgs/development/python-modules/pyslurm/default.nix b/pkgs/development/python-modules/pyslurm/default.nix
index 552548c0840c..a0f7dec14e75 100644
--- a/pkgs/development/python-modules/pyslurm/default.nix
+++ b/pkgs/development/python-modules/pyslurm/default.nix
@@ -41,7 +41,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/PySlurm/pyslurm";
     description = "Python bindings to Slurm";
     license = licenses.gpl2;
-    maintainers = with maintainers; [ bhipple ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/development/python-modules/python-binance/default.nix b/pkgs/development/python-modules/python-binance/default.nix
index 5f7c7d37e4c0..35790013e98c 100644
--- a/pkgs/development/python-modules/python-binance/default.nix
+++ b/pkgs/development/python-modules/python-binance/default.nix
@@ -85,6 +85,5 @@ buildPythonPackage rec {
     description = "Binance Exchange API python implementation for automated trading";
     homepage = "https://github.com/sammchardy/python-binance";
     license = licenses.mit;
-    maintainers = with maintainers; [ bhipple ];
   };
 }
diff --git a/pkgs/development/python-modules/wtforms/default.nix b/pkgs/development/python-modules/wtforms/default.nix
index 897ee3662898..9a62a785e7df 100644
--- a/pkgs/development/python-modules/wtforms/default.nix
+++ b/pkgs/development/python-modules/wtforms/default.nix
@@ -57,6 +57,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/wtforms/wtforms";
     changelog = "https://github.com/wtforms/wtforms/blob/${version}/CHANGES.rst";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ bhipple ];
   };
 }

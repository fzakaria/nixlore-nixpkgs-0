From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] treewide: remove `disabled = pythonOlder "3.5"`
Date: Sat, 19 Jul 2025 09:22:42 +0000
Message-ID: <426616.patch.62bf2030cc3c@nixpkgs.nixlore.dev>
In-Reply-To: <426616@nixpkgs.nixlore.dev>
References: <426616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426616/commits/62bf2030cc3c4bdedb332ba98d83bd0e634a0355
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/protonvpn-cli/2.nix                | 2 --
 pkgs/applications/networking/protonvpn-cli/default.nix          | 2 --
 pkgs/by-name/pe/peru/package.nix                                | 2 --
 .../python-modules/adafruit-board-toolkit/default.nix           | 2 --
 pkgs/development/python-modules/aioprocessing/default.nix       | 2 --
 pkgs/development/python-modules/aioresponses/default.nix        | 2 --
 pkgs/development/python-modules/async-generator/default.nix     | 2 --
 pkgs/development/python-modules/bech32/default.nix              | 2 --
 pkgs/development/python-modules/boltztrap2/default.nix          | 2 --
 pkgs/development/python-modules/charset-normalizer/default.nix  | 2 --
 pkgs/development/python-modules/clifford/default.nix            | 2 --
 pkgs/development/python-modules/crc32c/default.nix              | 2 --
 pkgs/development/python-modules/distorm3/default.nix            | 2 --
 pkgs/development/python-modules/dllogger/default.nix            | 2 --
 pkgs/development/python-modules/dpcontracts/default.nix         | 1 -
 pkgs/development/python-modules/ezdxf/default.nix               | 2 --
 pkgs/development/python-modules/falcon/default.nix              | 2 --
 pkgs/development/python-modules/fastimport/default.nix          | 2 --
 pkgs/development/python-modules/finvizfinance/default.nix       | 2 --
 pkgs/development/python-modules/hjson/default.nix               | 2 --
 pkgs/development/python-modules/ipympl/default.nix              | 2 --
 pkgs/development/python-modules/keyrings-cryptfile/default.nix  | 2 --
 pkgs/development/python-modules/liblarch/default.nix            | 2 --
 pkgs/development/python-modules/lime/default.nix                | 2 --
 pkgs/development/python-modules/logfury/default.nix             | 2 --
 pkgs/development/python-modules/lz4/default.nix                 | 2 --
 pkgs/development/python-modules/mattermostdriver/default.nix    | 2 --
 pkgs/development/python-modules/meeko/default.nix               | 2 --
 pkgs/development/python-modules/mmcif-pdbx/default.nix          | 2 --
 pkgs/development/python-modules/nixpkgs/default.nix             | 1 -
 pkgs/development/python-modules/od/default.nix                  | 2 --
 pkgs/development/python-modules/periodiq/default.nix            | 2 --
 pkgs/development/python-modules/pvextractor/default.nix         | 2 --
 pkgs/development/python-modules/py-cid/default.nix              | 1 -
 pkgs/development/python-modules/py-multiaddr/default.nix        | 1 -
 pkgs/development/python-modules/pycarwings2/default.nix         | 2 --
 pkgs/development/python-modules/pyfakefs/default.nix            | 2 --
 pkgs/development/python-modules/pymediaroom/default.nix         | 1 -
 pkgs/development/python-modules/pymitv/default.nix              | 1 -
 pkgs/development/python-modules/pypca/default.nix               | 1 -
 pkgs/development/python-modules/pyrender/default.nix            | 2 --
 pkgs/development/python-modules/pysbd/default.nix               | 1 -
 pkgs/development/python-modules/pyserial-asyncio/default.nix    | 2 --
 pkgs/development/python-modules/pysunspec2/default.nix          | 2 --
 pkgs/development/python-modules/pytest-cid/default.nix          | 1 -
 pkgs/development/python-modules/pytest-click/default.nix        | 1 -
 pkgs/development/python-modules/pytest-flakes/default.nix       | 1 -
 pkgs/development/python-modules/pytest-random-order/default.nix | 2 --
 .../development/python-modules/pytest-resource-path/default.nix | 1 -
 pkgs/development/python-modules/pytest-snapshot/default.nix     | 2 --
 pkgs/development/python-modules/python-gammu/default.nix        | 2 --
 pkgs/development/python-modules/pytikz-allefeld/default.nix     | 2 --
 pkgs/development/python-modules/pywebview/default.nix           | 2 --
 pkgs/development/python-modules/qudida/default.nix              | 2 --
 pkgs/development/python-modules/relatorio/default.nix           | 2 --
 pkgs/development/python-modules/repeated-test/default.nix       | 2 --
 pkgs/development/python-modules/sdkmanager/default.nix          | 2 --
 pkgs/development/python-modules/sentence-splitter/default.nix   | 2 --
 pkgs/development/python-modules/sentinels/default.nix           | 2 --
 .../development/python-modules/somfy-mylink-synergy/default.nix | 2 --
 pkgs/development/python-modules/starline/default.nix            | 2 --
 pkgs/development/python-modules/synergy/default.nix             | 2 --
 pkgs/development/python-modules/telethon/default.nix            | 2 --
 pkgs/development/python-modules/tessie-api/default.nix          | 2 --
 pkgs/development/python-modules/ufonormalizer/default.nix       | 2 --
 pkgs/development/python-modules/uharfbuzz/default.nix           | 2 --
 pkgs/development/python-modules/wrapio/default.nix              | 2 --
 pkgs/development/python-modules/xpath-expressions/default.nix   | 1 -
 pkgs/development/tools/bashate/default.nix                      | 2 --
 69 files changed, 125 deletions(-)

diff --git a/pkgs/applications/networking/protonvpn-cli/2.nix b/pkgs/applications/networking/protonvpn-cli/2.nix
index a707832771a6..4552ff6f4acd 100644
--- a/pkgs/applications/networking/protonvpn-cli/2.nix
+++ b/pkgs/applications/networking/protonvpn-cli/2.nix
@@ -18,8 +18,6 @@ buildPythonApplication rec {
   version = "2.2.12";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "Rafficer";
     repo = "linux-cli-community";
diff --git a/pkgs/applications/networking/protonvpn-cli/default.nix b/pkgs/applications/networking/protonvpn-cli/default.nix
index 1d77b76825ea..a3ddbdc3c0a3 100644
--- a/pkgs/applications/networking/protonvpn-cli/default.nix
+++ b/pkgs/applications/networking/protonvpn-cli/default.nix
@@ -16,8 +16,6 @@ buildPythonApplication rec {
   version = "3.13.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "protonvpn";
     repo = "linux-cli";
diff --git a/pkgs/by-name/pe/peru/package.nix b/pkgs/by-name/pe/peru/package.nix
index 32da97a9c703..730b66fc77c9 100644
--- a/pkgs/by-name/pe/peru/package.nix
+++ b/pkgs/by-name/pe/peru/package.nix
@@ -9,8 +9,6 @@ python3Packages.buildPythonApplication rec {
   version = "1.3.3";
   pyproject = true;
 
-  disabled = python3Packages.pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "buildinspace";
     repo = "peru";
diff --git a/pkgs/development/python-modules/adafruit-board-toolkit/default.nix b/pkgs/development/python-modules/adafruit-board-toolkit/default.nix
index 05d37cadf7d2..66dd45c1bb88 100644
--- a/pkgs/development/python-modules/adafruit-board-toolkit/default.nix
+++ b/pkgs/development/python-modules/adafruit-board-toolkit/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "1.1.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "adafruit";
     repo = "Adafruit_Board_Toolkit";
diff --git a/pkgs/development/python-modules/aioprocessing/default.nix b/pkgs/development/python-modules/aioprocessing/default.nix
index b54e16612f87..a1775591d70b 100644
--- a/pkgs/development/python-modules/aioprocessing/default.nix
+++ b/pkgs/development/python-modules/aioprocessing/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "2.0.1";
   format = "pyproject";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-/gHHsaOMeBaGEdMEDnPZMDbDt8imSdY23J7Xo7ybG6I=";
diff --git a/pkgs/development/python-modules/aioresponses/default.nix b/pkgs/development/python-modules/aioresponses/default.nix
index 8ea485bfbce0..52ed5d6fcb2c 100644
--- a/pkgs/development/python-modules/aioresponses/default.nix
+++ b/pkgs/development/python-modules/aioresponses/default.nix
@@ -21,8 +21,6 @@ buildPythonPackage rec {
   version = "0.7.8";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-uGHN/l3FjzuK+sewppc9XXsstgjdD2JT0WuO6Or23xE=";
diff --git a/pkgs/development/python-modules/async-generator/default.nix b/pkgs/development/python-modules/async-generator/default.nix
index 81efcc00d9ce..6556d0399be8 100644
--- a/pkgs/development/python-modules/async-generator/default.nix
+++ b/pkgs/development/python-modules/async-generator/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "1.10";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     pname = "async_generator";
     inherit version;
diff --git a/pkgs/development/python-modules/bech32/default.nix b/pkgs/development/python-modules/bech32/default.nix
index faed8e5615ff..b4d1b2c72a8f 100644
--- a/pkgs/development/python-modules/bech32/default.nix
+++ b/pkgs/development/python-modules/bech32/default.nix
@@ -9,8 +9,6 @@ buildPythonPackage rec {
   version = "1.2.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-fW24IUYDvXhx/PpsCCbvaLhbCr2Q+iHChanF4h0r2Jk=";
diff --git a/pkgs/development/python-modules/boltztrap2/default.nix b/pkgs/development/python-modules/boltztrap2/default.nix
index 6ce0e46680ee..ef6ee0753d22 100644
--- a/pkgs/development/python-modules/boltztrap2/default.nix
+++ b/pkgs/development/python-modules/boltztrap2/default.nix
@@ -26,8 +26,6 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     pname = "boltztrap2";
     inherit version;
diff --git a/pkgs/development/python-modules/charset-normalizer/default.nix b/pkgs/development/python-modules/charset-normalizer/default.nix
index 284d86db8a04..16039c5ed824 100644
--- a/pkgs/development/python-modules/charset-normalizer/default.nix
+++ b/pkgs/development/python-modules/charset-normalizer/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "3.4.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "Ousret";
     repo = "charset_normalizer";
diff --git a/pkgs/development/python-modules/clifford/default.nix b/pkgs/development/python-modules/clifford/default.nix
index 3b6e68710b4b..b1419aba43b9 100644
--- a/pkgs/development/python-modules/clifford/default.nix
+++ b/pkgs/development/python-modules/clifford/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage rec {
   version = "1.4.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-eVE8FrD0YHoRreY9CrNb8v4v4KrG83ZU0oFz+V+p+Q0=";
diff --git a/pkgs/development/python-modules/crc32c/default.nix b/pkgs/development/python-modules/crc32c/default.nix
index 7b454bb8e040..651442388d6e 100644
--- a/pkgs/development/python-modules/crc32c/default.nix
+++ b/pkgs/development/python-modules/crc32c/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "2.7.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "ICRAR";
     repo = "crc32c";
diff --git a/pkgs/development/python-modules/distorm3/default.nix b/pkgs/development/python-modules/distorm3/default.nix
index c170a1c8e2b7..3fc9b4fd0afa 100644
--- a/pkgs/development/python-modules/distorm3/default.nix
+++ b/pkgs/development/python-modules/distorm3/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "3.5.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "gdabah";
     repo = "distorm";
diff --git a/pkgs/development/python-modules/dllogger/default.nix b/pkgs/development/python-modules/dllogger/default.nix
index b1a4bbfc4fe4..4fce3a4962ea 100644
--- a/pkgs/development/python-modules/dllogger/default.nix
+++ b/pkgs/development/python-modules/dllogger/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "1.1.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "dllogger";
diff --git a/pkgs/development/python-modules/dpcontracts/default.nix b/pkgs/development/python-modules/dpcontracts/default.nix
index eb687800b3a9..596d64a55b08 100644
--- a/pkgs/development/python-modules/dpcontracts/default.nix
+++ b/pkgs/development/python-modules/dpcontracts/default.nix
@@ -9,7 +9,6 @@ buildPythonPackage {
   pname = "dpcontracts";
   version = "unstable-2018-11-20";
   format = "setuptools";
-  disabled = pythonOlder "3.5";
 
   src = fetchFromGitHub {
     owner = "deadpixi";
diff --git a/pkgs/development/python-modules/ezdxf/default.nix b/pkgs/development/python-modules/ezdxf/default.nix
index 5f69dcdb4723..aee61efa2cf1 100644
--- a/pkgs/development/python-modules/ezdxf/default.nix
+++ b/pkgs/development/python-modules/ezdxf/default.nix
@@ -23,8 +23,6 @@ buildPythonPackage rec {
 
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "mozman";
     repo = "ezdxf";
diff --git a/pkgs/development/python-modules/falcon/default.nix b/pkgs/development/python-modules/falcon/default.nix
index 2e6e367fb1a3..993e1cfe803d 100644
--- a/pkgs/development/python-modules/falcon/default.nix
+++ b/pkgs/development/python-modules/falcon/default.nix
@@ -32,8 +32,6 @@ buildPythonPackage rec {
   version = "4.0.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "falconry";
     repo = "falcon";
diff --git a/pkgs/development/python-modules/fastimport/default.nix b/pkgs/development/python-modules/fastimport/default.nix
index 93ce891c7d95..26de291b1a00 100644
--- a/pkgs/development/python-modules/fastimport/default.nix
+++ b/pkgs/development/python-modules/fastimport/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "0.9.14";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "6ac99dda4e7b0b3ae831507b6d0094802e6dd95891feafde8cc5c405b6c149ca";
diff --git a/pkgs/development/python-modules/finvizfinance/default.nix b/pkgs/development/python-modules/finvizfinance/default.nix
index 7cff22f05680..80f13b543895 100644
--- a/pkgs/development/python-modules/finvizfinance/default.nix
+++ b/pkgs/development/python-modules/finvizfinance/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage rec {
   version = "1.1.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "lit26";
     repo = "finvizfinance";
diff --git a/pkgs/development/python-modules/hjson/default.nix b/pkgs/development/python-modules/hjson/default.nix
index c997be940b04..f36235556787 100644
--- a/pkgs/development/python-modules/hjson/default.nix
+++ b/pkgs/development/python-modules/hjson/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "3.0.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "hjson";
     repo = "hjson-py";
diff --git a/pkgs/development/python-modules/ipympl/default.nix b/pkgs/development/python-modules/ipympl/default.nix
index fb40d729a7b9..37a4515a67a0 100644
--- a/pkgs/development/python-modules/ipympl/default.nix
+++ b/pkgs/development/python-modules/ipympl/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage rec {
   version = "0.9.7";
   format = "wheel";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version format;
     hash = "sha256-NpjufqoLBHp2A1F9eqG3GzIRil9RdUyrRexdmU9nII8=";
diff --git a/pkgs/development/python-modules/keyrings-cryptfile/default.nix b/pkgs/development/python-modules/keyrings-cryptfile/default.nix
index a6631f6d963f..f3288124759f 100644
--- a/pkgs/development/python-modules/keyrings-cryptfile/default.nix
+++ b/pkgs/development/python-modules/keyrings-cryptfile/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "1.4.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "frispete";
     repo = "keyrings.cryptfile";
diff --git a/pkgs/development/python-modules/liblarch/default.nix b/pkgs/development/python-modules/liblarch/default.nix
index 65e4c578dff9..807544dccac4 100644
--- a/pkgs/development/python-modules/liblarch/default.nix
+++ b/pkgs/development/python-modules/liblarch/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "3.2.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "getting-things-gnome";
     repo = "liblarch";
diff --git a/pkgs/development/python-modules/lime/default.nix b/pkgs/development/python-modules/lime/default.nix
index d60ce35878e1..369f5cf11df7 100644
--- a/pkgs/development/python-modules/lime/default.nix
+++ b/pkgs/development/python-modules/lime/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage rec {
   version = "0.2.0.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-dpYOTwVf61Pom1AiODuvyHtj8lusYmWYSwozPRpX94E=";
diff --git a/pkgs/development/python-modules/logfury/default.nix b/pkgs/development/python-modules/logfury/default.nix
index fcd3fd9baa83..55be2326eb55 100644
--- a/pkgs/development/python-modules/logfury/default.nix
+++ b/pkgs/development/python-modules/logfury/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "1.0.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-EwpdrOq5rVNJJCUt33BIKqLJZmKzo4JafTCYHQO3aiY=";
diff --git a/pkgs/development/python-modules/lz4/default.nix b/pkgs/development/python-modules/lz4/default.nix
index a1f123b8ea2d..c7bfa8408c0d 100644
--- a/pkgs/development/python-modules/lz4/default.nix
+++ b/pkgs/development/python-modules/lz4/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "4.4.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   # get full repository in order to run tests
   src = fetchFromGitHub {
     owner = "python-lz4";
diff --git a/pkgs/development/python-modules/mattermostdriver/default.nix b/pkgs/development/python-modules/mattermostdriver/default.nix
index fdf9e52963f4..904ef2552f2e 100644
--- a/pkgs/development/python-modules/mattermostdriver/default.nix
+++ b/pkgs/development/python-modules/mattermostdriver/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "7.3.2";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "2e4d7b4a17d3013e279c6f993746ea18cd60b45d8fa3be24f47bc2de22b9b3b4";
diff --git a/pkgs/development/python-modules/meeko/default.nix b/pkgs/development/python-modules/meeko/default.nix
index f9f7c60f045a..5783bef1dd80 100644
--- a/pkgs/development/python-modules/meeko/default.nix
+++ b/pkgs/development/python-modules/meeko/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "0.6.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "forlilab";
     repo = "Meeko";
diff --git a/pkgs/development/python-modules/mmcif-pdbx/default.nix b/pkgs/development/python-modules/mmcif-pdbx/default.nix
index e343faaa20dc..07741f64c899 100644
--- a/pkgs/development/python-modules/mmcif-pdbx/default.nix
+++ b/pkgs/development/python-modules/mmcif-pdbx/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "2.0.1";
   format = "pyproject";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "Electrostatics";
     repo = "mmcif_pdbx";
diff --git a/pkgs/development/python-modules/nixpkgs/default.nix b/pkgs/development/python-modules/nixpkgs/default.nix
index b939bfa320c0..69274abc6b78 100644
--- a/pkgs/development/python-modules/nixpkgs/default.nix
+++ b/pkgs/development/python-modules/nixpkgs/default.nix
@@ -11,7 +11,6 @@ buildPythonPackage rec {
   pname = "nixpkgs";
   version = "0.2.4";
   format = "setuptools";
-  disabled = pythonOlder "3.5";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/od/default.nix b/pkgs/development/python-modules/od/default.nix
index 1c3c8bf8ff4b..b38d561c4d09 100644
--- a/pkgs/development/python-modules/od/default.nix
+++ b/pkgs/development/python-modules/od/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "2.0.2";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-uGkj2Z8mLg51IV+FOqwZl1hT7zVyjmD1CcY/VbH4tKk=";
diff --git a/pkgs/development/python-modules/periodiq/default.nix b/pkgs/development/python-modules/periodiq/default.nix
index 39ce3b00fca8..5af36655e92d 100644
--- a/pkgs/development/python-modules/periodiq/default.nix
+++ b/pkgs/development/python-modules/periodiq/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage rec {
   version = "0.13.0";
   format = "pyproject";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitLab {
     owner = "bersace";
     repo = "periodiq";
diff --git a/pkgs/development/python-modules/pvextractor/default.nix b/pkgs/development/python-modules/pvextractor/default.nix
index 08bdbc505452..e0cff7600f1b 100644
--- a/pkgs/development/python-modules/pvextractor/default.nix
+++ b/pkgs/development/python-modules/pvextractor/default.nix
@@ -21,8 +21,6 @@ buildPythonPackage rec {
   version = "0.4";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "radio-astro-tools";
     repo = "pvextractor";
diff --git a/pkgs/development/python-modules/py-cid/default.nix b/pkgs/development/python-modules/py-cid/default.nix
index 19966c227f02..b4fc24c800bd 100644
--- a/pkgs/development/python-modules/py-cid/default.nix
+++ b/pkgs/development/python-modules/py-cid/default.nix
@@ -16,7 +16,6 @@ buildPythonPackage rec {
   pname = "py-cid";
   version = "0.3.0";
   format = "setuptools";
-  disabled = pythonOlder "3.5";
 
   src = fetchFromGitHub {
     owner = "ipld";
diff --git a/pkgs/development/python-modules/py-multiaddr/default.nix b/pkgs/development/python-modules/py-multiaddr/default.nix
index 49ba5ea55091..984c7cdabad0 100644
--- a/pkgs/development/python-modules/py-multiaddr/default.nix
+++ b/pkgs/development/python-modules/py-multiaddr/default.nix
@@ -16,7 +16,6 @@ buildPythonPackage rec {
   pname = "py-multiaddr";
   version = "0.0.9";
   format = "setuptools";
-  disabled = pythonOlder "3.5";
 
   src = fetchFromGitHub {
     owner = "multiformats";
diff --git a/pkgs/development/python-modules/pycarwings2/default.nix b/pkgs/development/python-modules/pycarwings2/default.nix
index 8778ec180fbf..b636e6c0ab79 100644
--- a/pkgs/development/python-modules/pycarwings2/default.nix
+++ b/pkgs/development/python-modules/pycarwings2/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "2.14";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "filcole";
     repo = "pycarwings2";
diff --git a/pkgs/development/python-modules/pyfakefs/default.nix b/pkgs/development/python-modules/pyfakefs/default.nix
index 99379e07d034..752c2b9eb0aa 100644
--- a/pkgs/development/python-modules/pyfakefs/default.nix
+++ b/pkgs/development/python-modules/pyfakefs/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage rec {
   version = "5.8.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-flRX7jzGcGnTzvbieCJ+z8gL+2HpJbwKTTsK8y0cmc4=";
diff --git a/pkgs/development/python-modules/pymediaroom/default.nix b/pkgs/development/python-modules/pymediaroom/default.nix
index 8702da9fb97b..a3e88f5a775d 100644
--- a/pkgs/development/python-modules/pymediaroom/default.nix
+++ b/pkgs/development/python-modules/pymediaroom/default.nix
@@ -11,7 +11,6 @@ buildPythonPackage rec {
   pname = "pymediaroom";
   version = "0.6.5.4";
   format = "setuptools";
-  disabled = pythonOlder "3.5";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/pymitv/default.nix b/pkgs/development/python-modules/pymitv/default.nix
index e68fc984383f..88ba7552808b 100644
--- a/pkgs/development/python-modules/pymitv/default.nix
+++ b/pkgs/development/python-modules/pymitv/default.nix
@@ -10,7 +10,6 @@ buildPythonPackage rec {
   pname = "pymitv";
   version = "1.5.0";
   format = "setuptools";
-  disabled = pythonOlder "3.5";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/pypca/default.nix b/pkgs/development/python-modules/pypca/default.nix
index 60203cd00fdc..50f7ed848d38 100644
--- a/pkgs/development/python-modules/pypca/default.nix
+++ b/pkgs/development/python-modules/pypca/default.nix
@@ -11,7 +11,6 @@ buildPythonPackage rec {
   pname = "pypca";
   version = "0.0.13";
   format = "setuptools";
-  disabled = pythonOlder "3.5";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/pyrender/default.nix b/pkgs/development/python-modules/pyrender/default.nix
index d52a0d949ecf..9bc753067e4d 100644
--- a/pkgs/development/python-modules/pyrender/default.nix
+++ b/pkgs/development/python-modules/pyrender/default.nix
@@ -25,8 +25,6 @@ buildPythonPackage rec {
   version = "0.1.45";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "mmatl";
     repo = "pyrender";
diff --git a/pkgs/development/python-modules/pysbd/default.nix b/pkgs/development/python-modules/pysbd/default.nix
index 2a915521243b..9a9d37d6ffa1 100644
--- a/pkgs/development/python-modules/pysbd/default.nix
+++ b/pkgs/development/python-modules/pysbd/default.nix
@@ -11,7 +11,6 @@ buildPythonPackage rec {
   pname = "pysbd";
   version = "0.3.4";
   format = "setuptools";
-  disabled = pythonOlder "3.5";
 
   # provides no sdist on pypi
   src = fetchFromGitHub {
diff --git a/pkgs/development/python-modules/pyserial-asyncio/default.nix b/pkgs/development/python-modules/pyserial-asyncio/default.nix
index bd48ff1b4527..49afd58c500c 100644
--- a/pkgs/development/python-modules/pyserial-asyncio/default.nix
+++ b/pkgs/development/python-modules/pyserial-asyncio/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "0.6";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-tgMpI+BenXXsF6WvmphCnEbSg5rfr4BgTVLg+qzXoy8=";
diff --git a/pkgs/development/python-modules/pysunspec2/default.nix b/pkgs/development/python-modules/pysunspec2/default.nix
index e3d321895db6..473979cf5a98 100644
--- a/pkgs/development/python-modules/pysunspec2/default.nix
+++ b/pkgs/development/python-modules/pysunspec2/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "1.2.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "sunspec";
     repo = "pysunspec2";
diff --git a/pkgs/development/python-modules/pytest-cid/default.nix b/pkgs/development/python-modules/pytest-cid/default.nix
index 068882b2f99d..e7f79e829152 100644
--- a/pkgs/development/python-modules/pytest-cid/default.nix
+++ b/pkgs/development/python-modules/pytest-cid/default.nix
@@ -13,7 +13,6 @@ buildPythonPackage rec {
   pname = "pytest-cid";
   version = "1.1.2";
   format = "pyproject";
-  disabled = pythonOlder "3.5";
 
   src = fetchFromGitHub {
     owner = "ntninja";
diff --git a/pkgs/development/python-modules/pytest-click/default.nix b/pkgs/development/python-modules/pytest-click/default.nix
index 7cbcaea84813..0b08d01f608a 100644
--- a/pkgs/development/python-modules/pytest-click/default.nix
+++ b/pkgs/development/python-modules/pytest-click/default.nix
@@ -12,7 +12,6 @@ buildPythonPackage rec {
   pname = "pytest-click";
   version = "1.1.0";
   format = "setuptools";
-  disabled = pythonOlder "3.5";
 
   src = fetchFromGitHub {
     owner = "Stranger6667";
diff --git a/pkgs/development/python-modules/pytest-flakes/default.nix b/pkgs/development/python-modules/pytest-flakes/default.nix
index ebf5342bfac4..ed445db61a30 100644
--- a/pkgs/development/python-modules/pytest-flakes/default.nix
+++ b/pkgs/development/python-modules/pytest-flakes/default.nix
@@ -13,7 +13,6 @@ buildPythonPackage rec {
   pname = "pytest-flakes";
   version = "4.0.5";
   format = "setuptools";
-  disabled = pythonOlder "3.5";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/pytest-random-order/default.nix b/pkgs/development/python-modules/pytest-random-order/default.nix
index 9886bcf7f869..4e450fdf3be1 100644
--- a/pkgs/development/python-modules/pytest-random-order/default.nix
+++ b/pkgs/development/python-modules/pytest-random-order/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "1.1.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-RHLX008fHF86NZxP/FwT7QZSMvMeyhnIhEwatAbnkIA=";
diff --git a/pkgs/development/python-modules/pytest-resource-path/default.nix b/pkgs/development/python-modules/pytest-resource-path/default.nix
index 557a9e9995a7..ca04acf8fe2c 100644
--- a/pkgs/development/python-modules/pytest-resource-path/default.nix
+++ b/pkgs/development/python-modules/pytest-resource-path/default.nix
@@ -12,7 +12,6 @@ buildPythonPackage rec {
   pname = "pytest-resource-path";
   version = "1.3.0";
   format = "setuptools";
-  disabled = pythonOlder "3.5";
 
   src = fetchFromGitHub {
     owner = "yukihiko-shinoda";
diff --git a/pkgs/development/python-modules/pytest-snapshot/default.nix b/pkgs/development/python-modules/pytest-snapshot/default.nix
index b4fe9844778a..44330280f54a 100644
--- a/pkgs/development/python-modules/pytest-snapshot/default.nix
+++ b/pkgs/development/python-modules/pytest-snapshot/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "0.9.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "joseph-roitman";
     repo = "pytest-snapshot";
diff --git a/pkgs/development/python-modules/python-gammu/default.nix b/pkgs/development/python-modules/python-gammu/default.nix
index 2e36ccee20ae..23a9454ac558 100644
--- a/pkgs/development/python-modules/python-gammu/default.nix
+++ b/pkgs/development/python-modules/python-gammu/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "3.2.4";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "gammu";
     repo = "python-gammu";
diff --git a/pkgs/development/python-modules/pytikz-allefeld/default.nix b/pkgs/development/python-modules/pytikz-allefeld/default.nix
index 9f78f9d2f9fa..649378c0f65d 100644
--- a/pkgs/development/python-modules/pytikz-allefeld/default.nix
+++ b/pkgs/development/python-modules/pytikz-allefeld/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage {
   version = "unstable-2022-11-01";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "allefeld";
     repo = "pytikz";
diff --git a/pkgs/development/python-modules/pywebview/default.nix b/pkgs/development/python-modules/pywebview/default.nix
index ca01c3e7ca9f..dcd30739b3e0 100644
--- a/pkgs/development/python-modules/pywebview/default.nix
+++ b/pkgs/development/python-modules/pywebview/default.nix
@@ -21,8 +21,6 @@ buildPythonPackage rec {
   version = "5.3.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "r0x0r";
     repo = "pywebview";
diff --git a/pkgs/development/python-modules/qudida/default.nix b/pkgs/development/python-modules/qudida/default.nix
index 6900eef961c7..b9ec5bfbaf24 100644
--- a/pkgs/development/python-modules/qudida/default.nix
+++ b/pkgs/development/python-modules/qudida/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "0.0.4";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-2xmOKIerDJqgAj5WWvv/Qd+3azYfhf1eE/eA11uhjMg=";
diff --git a/pkgs/development/python-modules/relatorio/default.nix b/pkgs/development/python-modules/relatorio/default.nix
index 325644a026e1..114d3b09beac 100644
--- a/pkgs/development/python-modules/relatorio/default.nix
+++ b/pkgs/development/python-modules/relatorio/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   pname = "relatorio";
   version = "0.11.1";
 
-  disabled = pythonOlder "3.5";
-
   format = "setuptools";
 
   src = fetchPypi {
diff --git a/pkgs/development/python-modules/repeated-test/default.nix b/pkgs/development/python-modules/repeated-test/default.nix
index 3a3531458eed..070da5846d65 100644
--- a/pkgs/development/python-modules/repeated-test/default.nix
+++ b/pkgs/development/python-modules/repeated-test/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "2.3.3";
   format = "pyproject";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     pname = "repeated_test";
     inherit version;
diff --git a/pkgs/development/python-modules/sdkmanager/default.nix b/pkgs/development/python-modules/sdkmanager/default.nix
index 48a1a3b72376..9f66f967cc10 100644
--- a/pkgs/development/python-modules/sdkmanager/default.nix
+++ b/pkgs/development/python-modules/sdkmanager/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "0.6.11";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitLab {
     owner = "fdroid";
     repo = "sdkmanager";
diff --git a/pkgs/development/python-modules/sentence-splitter/default.nix b/pkgs/development/python-modules/sentence-splitter/default.nix
index 1b88987698ce..6c53832dd01a 100644
--- a/pkgs/development/python-modules/sentence-splitter/default.nix
+++ b/pkgs/development/python-modules/sentence-splitter/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "1.4";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "mediacloud";
     repo = "sentence-splitter";
diff --git a/pkgs/development/python-modules/sentinels/default.nix b/pkgs/development/python-modules/sentinels/default.nix
index 8a7a2328f9b4..7e1a6c6deb1f 100644
--- a/pkgs/development/python-modules/sentinels/default.nix
+++ b/pkgs/development/python-modules/sentinels/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "1.0.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "1cglkxph47pki4db4kjx5g4ikxp2milqdlcjgqwmx4p1gx6p1q3v";
diff --git a/pkgs/development/python-modules/somfy-mylink-synergy/default.nix b/pkgs/development/python-modules/somfy-mylink-synergy/default.nix
index 1bb28e17cd1f..a6a0098823bb 100644
--- a/pkgs/development/python-modules/somfy-mylink-synergy/default.nix
+++ b/pkgs/development/python-modules/somfy-mylink-synergy/default.nix
@@ -10,8 +10,6 @@ buildPythonPackage rec {
   version = "1.0.6";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "bendews";
     repo = "somfy-mylink-synergy";
diff --git a/pkgs/development/python-modules/starline/default.nix b/pkgs/development/python-modules/starline/default.nix
index 4fbccc73f76a..0cf1eb658c81 100644
--- a/pkgs/development/python-modules/starline/default.nix
+++ b/pkgs/development/python-modules/starline/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   pname = "starline";
   version = "0.1.5";
 
-  disabled = pythonOlder "3.5";
-
   pyproject = true;
 
   src = fetchPypi {
diff --git a/pkgs/development/python-modules/synergy/default.nix b/pkgs/development/python-modules/synergy/default.nix
index ddd32baf85f3..b82a1ae1fd1c 100644
--- a/pkgs/development/python-modules/synergy/default.nix
+++ b/pkgs/development/python-modules/synergy/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage rec {
   version = "1.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "djwooten";
     repo = "synergy";
diff --git a/pkgs/development/python-modules/telethon/default.nix b/pkgs/development/python-modules/telethon/default.nix
index 71cabb331870..6743a78ee9f7 100644
--- a/pkgs/development/python-modules/telethon/default.nix
+++ b/pkgs/development/python-modules/telethon/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage rec {
   version = "1.37.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "LonamiWebs";
     repo = "Telethon";
diff --git a/pkgs/development/python-modules/tessie-api/default.nix b/pkgs/development/python-modules/tessie-api/default.nix
index 36ab73a4abcb..3de0ef62f762 100644
--- a/pkgs/development/python-modules/tessie-api/default.nix
+++ b/pkgs/development/python-modules/tessie-api/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "0.1.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "andrewgierens";
     repo = "tessie_python_api";
diff --git a/pkgs/development/python-modules/ufonormalizer/default.nix b/pkgs/development/python-modules/ufonormalizer/default.nix
index 48637f4088a0..4512c42bc3bf 100644
--- a/pkgs/development/python-modules/ufonormalizer/default.nix
+++ b/pkgs/development/python-modules/ufonormalizer/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "0.6.2";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "sha256-TFcVu5SDgfLGQa+CuUk4rSQtm1Nl3RxbfOPXVVaibDo=";
diff --git a/pkgs/development/python-modules/uharfbuzz/default.nix b/pkgs/development/python-modules/uharfbuzz/default.nix
index b04167f1e6db..4584c70c80bf 100644
--- a/pkgs/development/python-modules/uharfbuzz/default.nix
+++ b/pkgs/development/python-modules/uharfbuzz/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "0.45.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "harfbuzz";
     repo = "uharfbuzz";
diff --git a/pkgs/development/python-modules/wrapio/default.nix b/pkgs/development/python-modules/wrapio/default.nix
index e31055b4da41..8c1c90574d0e 100644
--- a/pkgs/development/python-modules/wrapio/default.nix
+++ b/pkgs/development/python-modules/wrapio/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "2.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-CUocIbdZ/tJQCxAHzhFpB267ynlXf8Mu+thcRRc0yeg=";
diff --git a/pkgs/development/python-modules/xpath-expressions/default.nix b/pkgs/development/python-modules/xpath-expressions/default.nix
index a2eabdc401c0..612162340174 100644
--- a/pkgs/development/python-modules/xpath-expressions/default.nix
+++ b/pkgs/development/python-modules/xpath-expressions/default.nix
@@ -13,7 +13,6 @@ buildPythonPackage rec {
   pname = "xpath-expressions";
   version = "1.1.0";
   format = "pyproject";
-  disabled = pythonOlder "3.5";
 
   src = fetchFromGitHub {
     owner = "orf";
diff --git a/pkgs/development/tools/bashate/default.nix b/pkgs/development/tools/bashate/default.nix
index 975e34e30d63..307a5f17891e 100644
--- a/pkgs/development/tools/bashate/default.nix
+++ b/pkgs/development/tools/bashate/default.nix
@@ -9,8 +9,6 @@ python3Packages.buildPythonApplication rec {
   version = "2.1.1";
   pyproject = true;
 
-  disabled = python3Packages.pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-S6tul3+DBacgU1+Pk/H7QsUh/LxKbCs9PXZx9C8iH0w=";

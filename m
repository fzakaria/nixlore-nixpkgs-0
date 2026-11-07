From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: follow some GitHub redirects for fetchFromGitHub
Date: Sat, 07 Nov 2026 23:14:53 +0000
Message-ID: <584737.patch.c23258707c61@nixpkgs.nixlore.dev>
In-Reply-To: <584737@nixpkgs.nixlore.dev>
References: <584737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584737/commits/c23258707c61dffe34111caffc3159dadeeee334
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generated using https://git.kybe.xyz/2kybe3/nixpkgs-github-redirect
continuation of: #584695
---
 pkgs/by-name/fe/fet-sh/package.nix                     |  4 ++--
 pkgs/by-name/ha/ha-mqtt-discoverable-cli/package.nix   |  6 +++---
 pkgs/by-name/ni/nix-index-unwrapped/package.nix        |  6 +++---
 pkgs/by-name/un/unftp/package.nix                      |  2 +-
 pkgs/by-name/wi/windowchef/package.nix                 |  4 ++--
 pkgs/by-name/zs/zstd/package.nix                       |  6 +++---
 pkgs/development/python-modules/pylance/default.nix    |  6 +++---
 .../python-modules/pylint-celery/default.nix           |  4 ++--
 .../python-modules/pylint-django/default.nix           |  4 ++--
 .../python-modules/pylint-plugin-utils/default.nix     |  4 ++--
 pkgs/development/python-modules/pymarshal/default.nix  |  4 ++--
 .../development/python-modules/pymonoprice/default.nix |  6 +++---
 pkgs/development/python-modules/pymoo/default.nix      |  8 ++++----
 .../development/python-modules/pymupdf4llm/default.nix |  6 +++---
 .../development/python-modules/pypaperless/default.nix |  6 +++---
 pkgs/development/python-modules/pysc2/default.nix      |  4 ++--
 .../python-modules/pyserial-asyncio-fast/default.nix   |  4 ++--
 .../python-modules/pysmartthings/default.nix           |  6 +++---
 pkgs/development/python-modules/pyspcwebgw/default.nix |  4 ++--
 .../development/python-modules/pyswitchbot/default.nix |  6 +++---
 .../python-modules/pytest-markdown-docs/default.nix    |  4 ++--
 .../python-modules/pytest-random-order/default.nix     |  6 +++---
 .../python-modules/pytest-voluptuous/default.nix       |  6 +++---
 .../python-homewizard-energy/default.nix               |  2 +-
 .../python-modules/python-kadmin-rs/default.nix        |  6 +++---
 .../python-modules/python-linkplay/default.nix         |  6 +++---
 .../python-modules/python-pkcs11/default.nix           |  4 ++--
 .../development/python-modules/python-xapp/default.nix |  4 ++--
 .../python-modules/python3-saml/default.nix            |  4 ++--
 pkgs/development/python-modules/pyvera/default.nix     |  4 ++--
 .../python-modules/pyweatherflowudp/default.nix        |  6 +++---
 pkgs/development/python-modules/pyxbe/default.nix      |  4 ++--
 pkgs/development/python-modules/pyyardian/default.nix  |  4 ++--
 .../python-modules/qiskit-finance/default.nix          |  2 +-
 .../python-modules/qiskit-machine-learning/default.nix |  4 ++--
 .../python-modules/qiskit-nature/default.nix           |  4 ++--
 .../python-modules/qiskit-optimization/default.nix     |  4 ++--
 pkgs/development/python-modules/qtconsole/default.nix  |  2 +-
 .../python-modules/rapidfuzz-capi/default.nix          |  4 ++--
 pkgs/development/python-modules/rapidfuzz/default.nix  |  6 +++---
 .../python-modules/recommonmark/default.nix            |  4 ++--
 pkgs/development/python-modules/reedsolo/default.nix   |  4 ++--
 .../python-modules/reorder-python-imports/default.nix  |  4 ++--
 .../python-modules/requirements-detector/default.nix   |  6 +++---
 pkgs/development/python-modules/restfly/default.nix    |  4 ++--
 pkgs/development/python-modules/rioxarray/default.nix  |  4 ++--
 pkgs/development/python-modules/riscv-isac/default.nix |  4 ++--
 pkgs/development/python-modules/rlp/default.nix        |  4 ++--
 pkgs/development/python-modules/rpyc/default.nix       |  2 +-
 .../python-modules/rtf-tokenize/default.nix            |  6 +++---
 .../development/python-modules/safetensors/default.nix |  6 +++---
 .../python-modules/samplerate-ledfx/default.nix        |  4 ++--
 pkgs/development/python-modules/scmrepo/default.nix    |  6 +++---
 pkgs/development/python-modules/secure/default.nix     |  4 ++--
 pkgs/development/python-modules/send2trash/default.nix |  4 ++--
 pkgs/development/python-modules/sendspin/default.nix   |  6 +++---
 .../python-modules/sensai-utils/default.nix            |  6 +++---
 .../python-modules/serializable/default.nix            |  6 +++---
 pkgs/development/python-modules/shap/default.nix       |  6 +++---
 pkgs/development/python-modules/sharkiq/default.nix    |  6 +++---
 pkgs/development/python-modules/shazamio/default.nix   | 10 +++++-----
 pkgs/development/python-modules/sigparse/default.nix   |  6 +++---
 .../python-modules/sigstore-rekor-types/default.nix    |  6 +++---
 pkgs/development/python-modules/simsimd/default.nix    |  6 +++---
 pkgs/development/python-modules/smart-open/default.nix |  4 ++--
 .../development/python-modules/smartypants/default.nix |  6 +++---
 .../development/python-modules/solo-python/default.nix |  2 +-
 .../python-modules/sphinx-pytest/default.nix           |  4 ++--
 .../python-modules/sphinx-rtd-dark-mode/default.nix    |  6 +++---
 .../sphinxcontrib-programoutput/default.nix            |  6 +++---
 .../python-modules/sphinxext-opengraph/default.nix     |  6 +++---
 .../python-modules/sphinxext-rediraffe/default.nix     |  6 +++---
 .../python-modules/sqlalchemy-adapter/default.nix      |  6 +++---
 pkgs/development/python-modules/sqlitedict/default.nix |  4 ++--
 pkgs/development/python-modules/sqlmodel/default.nix   |  2 +-
 pkgs/development/python-modules/sqlparams/default.nix  |  6 +++---
 pkgs/development/python-modules/sqltrie/default.nix    |  6 +++---
 .../python-modules/starlette-wtf/default.nix           |  4 ++--
 pkgs/development/python-modules/stumpy/default.nix     |  6 +++---
 pkgs/development/python-modules/sumo/default.nix       |  4 ++--
 .../python-modules/syncedlyrics/default.nix            |  6 +++---
 .../python-modules/torch-audiomentations/default.nix   |  6 +++---
 .../python-modules/torchsnapshot/default.nix           |  6 +++---
 .../tree-sitter-language-pack/default.nix              |  8 ++++----
 pkgs/development/python-modules/trie/default.nix       |  6 +++---
 .../python-modules/trio-websocket/default.nix          |  6 +++---
 .../python-modules/uart-devices/default.nix            |  6 +++---
 .../python-modules/ulid-transform/default.nix          |  6 +++---
 .../python-modules/unifi-discovery/default.nix         |  6 +++---
 .../python-modules/uri-template/default.nix            |  4 ++--
 pkgs/development/python-modules/urlpy/default.nix      |  4 ++--
 pkgs/development/python-modules/uvcclient/default.nix  |  4 ++--
 pkgs/development/python-modules/uvicorn/default.nix    |  2 +-
 pkgs/development/python-modules/vegafusion/default.nix |  4 ++--
 pkgs/development/python-modules/warrant/default.nix    |  8 ++++----
 .../development/python-modules/wasserstein/default.nix |  4 ++--
 pkgs/development/python-modules/web3/default.nix       |  6 +++---
 .../python-modules/webexteamssdk/default.nix           |  6 +++---
 .../python-modules/webrtc-noise-gain/default.nix       |  6 +++---
 pkgs/development/python-modules/websockets/default.nix |  4 ++--
 .../python-modules/wheel-filename/default.nix          |  4 ++--
 .../python-modules/wheel-inspect/default.nix           |  4 ++--
 .../python-modules/wtforms-sqlalchemy/default.nix      |  6 +++---
 pkgs/development/python-modules/wtforms/default.nix    |  6 +++---
 .../python-modules/x-wr-timezone/default.nix           |  6 +++---
 pkgs/development/python-modules/yalexs/default.nix     |  6 +++---
 .../python-modules/ydata-profiling/default.nix         |  6 +++---
 pkgs/development/python-modules/yte/default.nix        |  4 ++--
 pkgs/development/python-modules/zeroconf/default.nix   |  2 +-
 pkgs/development/python-modules/zipfile2/default.nix   |  4 ++--
 110 files changed, 272 insertions(+), 272 deletions(-)

diff --git a/pkgs/by-name/fe/fet-sh/package.nix b/pkgs/by-name/fe/fet-sh/package.nix
index 91c7dcd1e1e9..13f33877530f 100644
--- a/pkgs/by-name/fe/fet-sh/package.nix
+++ b/pkgs/by-name/fe/fet-sh/package.nix
@@ -9,7 +9,7 @@ stdenvNoCC.mkDerivation rec {
   version = "1.9";
 
   src = fetchFromGitHub {
-    owner = "eepykate";
+    owner = "sashadelioncourt";
     repo = "fet.sh";
     rev = "v${version}";
     sha256 = "sha256-xhX2nVteC3T3IjQh++mYlm0btDJQbyQa6b8sGualV0E=";
@@ -25,7 +25,7 @@ stdenvNoCC.mkDerivation rec {
 
   meta = {
     description = "Fetch written in posix shell without any external commands";
-    homepage = "https://github.com/eepykate/fet.sh";
+    homepage = "https://github.com/sashadelioncourt/fet.sh";
     license = lib.licenses.isc;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ elkowar ];
diff --git a/pkgs/by-name/ha/ha-mqtt-discoverable-cli/package.nix b/pkgs/by-name/ha/ha-mqtt-discoverable-cli/package.nix
index 1d1f1d929679..07510ba970a2 100644
--- a/pkgs/by-name/ha/ha-mqtt-discoverable-cli/package.nix
+++ b/pkgs/by-name/ha/ha-mqtt-discoverable-cli/package.nix
@@ -10,7 +10,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "unixorn";
+    owner = "Home-Assistant-Tooling";
     repo = "ha-mqtt-discoverable-cli";
     tag = "v${finalAttrs.version}";
     hash = "sha256-NCCpx5+EL2JEWzN6M+a9c643PObQzfEuTHKvkljBmjU=";
@@ -32,8 +32,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   meta = {
     description = "CLI for creating Home Assistant compatible MQTT entities that will be automatically discovered";
-    homepage = "https://github.com/unixorn/ha-mqtt-discoverable-cli";
-    changelog = "https://github.com/unixorn/ha-mqtt-discoverable-cli/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/Home-Assistant-Tooling/ha-mqtt-discoverable-cli";
+    changelog = "https://github.com/Home-Assistant-Tooling/ha-mqtt-discoverable-cli/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "hmd";
diff --git a/pkgs/by-name/ni/nix-index-unwrapped/package.nix b/pkgs/by-name/ni/nix-index-unwrapped/package.nix
index 347e5703ba98..d17784ddf517 100644
--- a/pkgs/by-name/ni/nix-index-unwrapped/package.nix
+++ b/pkgs/by-name/ni/nix-index-unwrapped/package.nix
@@ -16,7 +16,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
-    owner = "nix-community";
+    owner = "NixOS";
     repo = "nix-index";
     tag = "v${finalAttrs.version}";
     hash = "sha256-yl/acohrgP0C5w4eozNcWcpCGhmMMjFbzgHsKwXKw00=";
@@ -45,8 +45,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Files database for nixpkgs";
-    homepage = "https://github.com/nix-community/nix-index";
-    changelog = "https://github.com/nix-community/nix-index/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    homepage = "https://github.com/NixOS/nix-index";
+    changelog = "https://github.com/NixOS/nix-index/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       bennofs
diff --git a/pkgs/by-name/un/unftp/package.nix b/pkgs/by-name/un/unftp/package.nix
index 61a5dfd75eb7..1e4d58b24747 100644
--- a/pkgs/by-name/un/unftp/package.nix
+++ b/pkgs/by-name/un/unftp/package.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.16.0";
 
   src = fetchFromGitHub {
-    owner = "bolcom";
+    owner = "Cloudinvoke";
     repo = "unftp";
     tag = "v${finalAttrs.version}";
     hash = "sha256-Z9Cse4/QO7uH46foL7lagtffZGhfZ24rS/yP3A9s9zU=";
diff --git a/pkgs/by-name/wi/windowchef/package.nix b/pkgs/by-name/wi/windowchef/package.nix
index 0fa99d80fa09..a8346ab6744a 100644
--- a/pkgs/by-name/wi/windowchef/package.nix
+++ b/pkgs/by-name/wi/windowchef/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.5.2";
 
   src = fetchFromGitHub {
-    owner = "tudurom";
+    owner = "tudxor";
     repo = "windowchef";
     rev = "v${finalAttrs.version}";
     sha256 = "1m4vly7w2f28lrj26rhh3x9xsp3d97m5cxj91fafgh5rds4ygyhp";
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Stacking window manager that cooks windows with orders from the Waitron";
-    homepage = "https://github.com/tudurom/windowchef";
+    homepage = "https://github.com/tudxor/windowchef";
     maintainers = with lib.maintainers; [ bhougland ];
     license = lib.licenses.isc;
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/zs/zstd/package.nix b/pkgs/by-name/zs/zstd/package.nix
index f6632070d12f..308379f87a53 100644
--- a/pkgs/by-name/zs/zstd/package.nix
+++ b/pkgs/by-name/zs/zstd/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.5.7";
 
   src = fetchFromGitHub {
-    owner = "facebook";
+    owner = "meta";
     repo = "zstd";
     tag = "v${finalAttrs.version}";
     hash = "sha256-tNFWIT9ydfozB8dWcmTMuZLCQmQudTFJIkSr0aG7S44=";
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     ./playtests-darwin.patch
 
     # Pull missing manpages update:
-    #   https://github.com/facebook/zstd/pull/4302
+    #   https://github.com/meta/zstd/pull/4302
     # TODO: remove with 1.5.8 release
     ./man-fix.patch
   ];
@@ -163,7 +163,7 @@ stdenv.mkDerivation (finalAttrs: {
       property shared by most LZ compression algorithms, such as zlib.
     '';
     homepage = "https://facebook.github.io/zstd/";
-    changelog = "https://github.com/facebook/zstd/blob/v${finalAttrs.version}/CHANGELOG";
+    changelog = "https://github.com/meta/zstd/blob/v${finalAttrs.version}/CHANGELOG";
     license = lib.licenses.bsd3; # Or, at your opinion, GPL-2.0-only.
     mainProgram = "zstd";
     platforms = lib.platforms.all;
diff --git a/pkgs/development/python-modules/pylance/default.nix b/pkgs/development/python-modules/pylance/default.nix
index 024aff60e927..bb66b04d0176 100644
--- a/pkgs/development/python-modules/pylance/default.nix
+++ b/pkgs/development/python-modules/pylance/default.nix
@@ -44,7 +44,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "lancedb";
+    owner = "lance-format";
     repo = "lance";
     tag = "v${finalAttrs.version}";
     hash = "sha256-EGj0kF4x3+Oor1mD/E+QxgViCU7X8okX3cSOUNy7KD4=";
@@ -207,8 +207,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Python wrapper for Lance columnar format";
-    homepage = "https://github.com/lancedb/lance";
-    changelog = "https://github.com/lancedb/lance/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/lance-format/lance";
+    changelog = "https://github.com/lance-format/lance/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ natsukium ];
   };
diff --git a/pkgs/development/python-modules/pylint-celery/default.nix b/pkgs/development/python-modules/pylint-celery/default.nix
index cab3d8d170c6..a5e23f278c45 100644
--- a/pkgs/development/python-modules/pylint-celery/default.nix
+++ b/pkgs/development/python-modules/pylint-celery/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "PyCQA";
+    owner = "pylint-dev";
     repo = "pylint-celery";
     tag = finalAttrs.version;
     hash = "sha256-V3mjFovlUjvOZB+ZHlbWNRf/5Qr+EnuJOIKJgFXm0BU=";
@@ -32,7 +32,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Pylint plugin to analyze Celery applications";
-    homepage = "https://github.com/PyCQA/pylint-celery";
+    homepage = "https://github.com/pylint-dev/pylint-celery";
     license = lib.licenses.gpl2Only;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/pylint-django/default.nix b/pkgs/development/python-modules/pylint-django/default.nix
index b07d78c617aa..7bbbf16f5dad 100644
--- a/pkgs/development/python-modules/pylint-django/default.nix
+++ b/pkgs/development/python-modules/pylint-django/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "PyCQA";
+    owner = "pylint-dev";
     repo = "pylint-django";
     tag = "v${finalAttrs.version}";
     hash = "sha256-W3BPCK6fj4poZ1EaBUGyVyfRo/0sZa+2ktk96Ic6+q0=";
@@ -46,7 +46,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Pylint plugin to analyze Django applications";
-    homepage = "https://github.com/PyCQA/pylint-django";
+    homepage = "https://github.com/pylint-dev/pylint-django";
     changelog = "https://github.com/pylint-dev/pylint-django/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Plus;
     maintainers = [ ];
diff --git a/pkgs/development/python-modules/pylint-plugin-utils/default.nix b/pkgs/development/python-modules/pylint-plugin-utils/default.nix
index f73c83c6bf76..8b52e8e5e268 100644
--- a/pkgs/development/python-modules/pylint-plugin-utils/default.nix
+++ b/pkgs/development/python-modules/pylint-plugin-utils/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "PyCQA";
+    owner = "pylint-dev";
     repo = "pylint-plugin-utils";
     tag = finalAttrs.version;
     hash = "sha256-8C6vJDu60uSb6G0kvwiO0RAY9dU0yf955mAJAKhIkaQ=";
@@ -32,7 +32,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Utilities and helpers for writing Pylint plugins";
-    homepage = "https://github.com/PyCQA/pylint-plugin-utils";
+    homepage = "https://github.com/pylint-dev/pylint-plugin-utils";
     changelog = "https://github.com/pylint-dev/pylint-plugin-utils/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Only;
     maintainers = [ ];
diff --git a/pkgs/development/python-modules/pymarshal/default.nix b/pkgs/development/python-modules/pymarshal/default.nix
index 955ba3ab056d..0611e72acce3 100644
--- a/pkgs/development/python-modules/pymarshal/default.nix
+++ b/pkgs/development/python-modules/pymarshal/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "stargateaudio";
+    owner = "d3v-t00Lz";
     repo = "pymarshal";
     rev = version;
     hash = "sha256-o+eWa3XFDFn+fyVxWOI9LbKqBUVsYR8O7J4sFbSGvEg=";
@@ -41,7 +41,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python data serialization library";
-    homepage = "https://github.com/stargateaudio/pymarshal";
+    homepage = "https://github.com/d3v-t00Lz/pymarshal";
     maintainers = [ ];
     license = lib.licenses.bsd2;
   };
diff --git a/pkgs/development/python-modules/pymonoprice/default.nix b/pkgs/development/python-modules/pymonoprice/default.nix
index a34b455c0fd0..1aa6889f3e99 100644
--- a/pkgs/development/python-modules/pymonoprice/default.nix
+++ b/pkgs/development/python-modules/pymonoprice/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "etsinko";
+    owner = "OnFreund";
     repo = "pymonoprice";
     tag = "v${version}";
     hash = "sha256-UwP2R3gpu2gNgIEzyA9QSvPx40HfPALXFwHy4aJS6XA=";
@@ -35,8 +35,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python 3 interface implementation for Monoprice 6 zone amplifier";
-    homepage = "https://github.com/etsinko/pymonoprice";
-    changelog = "https://github.com/etsinko/pymonoprice/releases/tag/${version}";
+    homepage = "https://github.com/OnFreund/pymonoprice";
+    changelog = "https://github.com/OnFreund/pymonoprice/releases/tag/${version}";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.jamiemagee ];
   };
diff --git a/pkgs/development/python-modules/pymoo/default.nix b/pkgs/development/python-modules/pymoo/default.nix
index b49d92bd2119..cdcc181a7862 100644
--- a/pkgs/development/python-modules/pymoo/default.nix
+++ b/pkgs/development/python-modules/pymoo/default.nix
@@ -32,7 +32,7 @@
 
 let
   pymoo_data = fetchFromGitHub {
-    owner = "anyoptimization";
+    owner = "the-dual-space";
     repo = "pymoo-data";
     rev = "8dae7d02078def161ee109184399adc3db25265b";
     hash = "sha256-dpuRIMqDQ+oKrvK1VAQxPG6vijZMxT6MB8xOswPwv5o=";
@@ -44,7 +44,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "anyoptimization";
+    owner = "the-dual-space";
     repo = "pymoo";
     tag = version;
     hash = "sha256-tLkXH0Ig/yWZbaFwzsdIdmbnlNd9UAruVSziaL3iW4U=";
@@ -134,8 +134,8 @@ buildPythonPackage rec {
   meta = {
     description = "Multi-objective Optimization in Python";
     homepage = "https://pymoo.org/";
-    downloadPage = "https://github.com/anyoptimization/pymoo";
-    changelog = "https://github.com/anyoptimization/pymoo/releases/tag/${src.tag}";
+    downloadPage = "https://github.com/the-dual-space/pymoo";
+    changelog = "https://github.com/the-dual-space/pymoo/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ veprbl ];
   };
diff --git a/pkgs/development/python-modules/pymupdf4llm/default.nix b/pkgs/development/python-modules/pymupdf4llm/default.nix
index b93929758c47..ef337093b5fd 100644
--- a/pkgs/development/python-modules/pymupdf4llm/default.nix
+++ b/pkgs/development/python-modules/pymupdf4llm/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "pymupdf";
-    repo = "RAG";
+    repo = "pymupdf4llm";
     tag = "v${finalAttrs.version}";
     hash = "sha256-SgJ47jkE6GcSXVsOMOx8Hm+Ce6pCAjLEhdxGeJEu6DQ=";
   };
@@ -52,8 +52,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "PyMuPDF Utilities for LLM/RAG - converts PDF pages to Markdown format for Retrieval-Augmented Generation";
-    homepage = "https://github.com/pymupdf/RAG";
-    changelog = "https://github.com/pymupdf/RAG/blob/${finalAttrs.src.tag}/CHANGES.md";
+    homepage = "https://github.com/pymupdf/pymupdf4llm";
+    changelog = "https://github.com/pymupdf/pymupdf4llm/blob/${finalAttrs.src.tag}/CHANGES.md";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ ryota2357 ];
   };
diff --git a/pkgs/development/python-modules/pypaperless/default.nix b/pkgs/development/python-modules/pypaperless/default.nix
index 40fa1cc01c05..ed5f8ae130a5 100644
--- a/pkgs/development/python-modules/pypaperless/default.nix
+++ b/pkgs/development/python-modules/pypaperless/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "tb1337";
-    repo = "paperless-api";
+    repo = "pypaperless";
     tag = "v${finalAttrs.version}";
     hash = "sha256-G40x/3bb3h49eynwYCoJPeBLmX1Ty+mq3AGQoBAiZOA=";
   };
@@ -45,9 +45,9 @@ buildPythonPackage (finalAttrs: {
   ];
 
   meta = {
-    changelog = "https://github.com/tb1337/paperless-api/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/tb1337/pypaperless/releases/tag/${finalAttrs.src.tag}";
     description = "Little api client for paperless(-ngx)";
-    homepage = "https://github.com/tb1337/paperless-api";
+    homepage = "https://github.com/tb1337/pypaperless";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
diff --git a/pkgs/development/python-modules/pysc2/default.nix b/pkgs/development/python-modules/pysc2/default.nix
index 3e3fda3bde9c..0fc531dbb05a 100644
--- a/pkgs/development/python-modules/pysc2/default.nix
+++ b/pkgs/development/python-modules/pysc2/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   format = "setuptools";
 
   src = fetchFromGitHub {
-    owner = "deepmind";
+    owner = "google-deepmind";
     repo = "pysc2";
     tag = "v${version}";
     hash = "sha256-70Uqs30Dyq1u+e1CTR8mO/rzZangBvgY0ah2l7VJLhQ=";
@@ -56,7 +56,7 @@ buildPythonPackage rec {
   meta = {
     changelog = "https://github.com/google-deepmind/pysc2/releases/tag/${src.tag}";
     description = "Starcraft II environment and library for training agents";
-    homepage = "https://github.com/deepmind/pysc2";
+    homepage = "https://github.com/google-deepmind/pysc2";
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux;
     maintainers = [ ];
diff --git a/pkgs/development/python-modules/pyserial-asyncio-fast/default.nix b/pkgs/development/python-modules/pyserial-asyncio-fast/default.nix
index 962cc7a478a8..f946bc2fd484 100644
--- a/pkgs/development/python-modules/pyserial-asyncio-fast/default.nix
+++ b/pkgs/development/python-modules/pyserial-asyncio-fast/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "bdraco";
+    owner = "home-assistant-libs";
     repo = "pyserial-asyncio-fast";
     rev = version;
     hash = "sha256-bEJySiVVy77vSF/M5f3WGxjeay/36vU8oBbmkpDCFrI=";
@@ -42,7 +42,7 @@ buildPythonPackage rec {
   meta = {
     changelog = "https://github.com/home-assistant-libs/pyserial-asyncio-fast/releases/tag/${version}";
     description = "Fast asyncio extension package for pyserial that implements eager writes";
-    homepage = "https://github.com/bdraco/pyserial-asyncio-fast";
+    homepage = "https://github.com/home-assistant-libs/pyserial-asyncio-fast";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ hexa ];
   };
diff --git a/pkgs/development/python-modules/pysmartthings/default.nix b/pkgs/development/python-modules/pysmartthings/default.nix
index 4d62a0acb710..1b26f3557462 100644
--- a/pkgs/development/python-modules/pysmartthings/default.nix
+++ b/pkgs/development/python-modules/pysmartthings/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage (finalAttrs: {
   disabled = pythonOlder "3.13";
 
   src = fetchFromGitHub {
-    owner = "andrewsayre";
+    owner = "pySmartThings";
     repo = "pysmartthings";
     tag = "v${finalAttrs.version}";
     hash = "sha256-CltBrBmyNfCz0Ogpu2/NAZzH6zEk69mhBbanB4h0Abg=";
@@ -55,8 +55,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Python library for interacting with the SmartThings cloud API";
-    homepage = "https://github.com/andrewsayre/pysmartthings";
-    changelog = "https://github.com/andrewsayre/pysmartthings/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/pySmartThings/pysmartthings";
+    changelog = "https://github.com/pySmartThings/pysmartthings/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/pyspcwebgw/default.nix b/pkgs/development/python-modules/pyspcwebgw/default.nix
index e617b4e3b2c1..cf64322bee3e 100644
--- a/pkgs/development/python-modules/pyspcwebgw/default.nix
+++ b/pkgs/development/python-modules/pyspcwebgw/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "mbrrg";
+    owner = "pyspcwebgw";
     repo = "pyspcwebgw";
     tag = "v${version}";
     hash = "sha256-gdIrbr25GXaX26B1f7u0NKbqqnAC2tmMFZspzW6I4HI=";
@@ -49,7 +49,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python module for the SPC Web Gateway REST API";
-    homepage = "https://github.com/mbrrg/pyspcwebgw";
+    homepage = "https://github.com/pyspcwebgw/pyspcwebgw";
     changelog = "https://github.com/pyspcwebgw/pyspcwebgw/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
diff --git a/pkgs/development/python-modules/pyswitchbot/default.nix b/pkgs/development/python-modules/pyswitchbot/default.nix
index 6331ec72a8bf..e13ecce961fc 100644
--- a/pkgs/development/python-modules/pyswitchbot/default.nix
+++ b/pkgs/development/python-modules/pyswitchbot/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "Danielhiversen";
+    owner = "sblibs";
     repo = "pySwitchbot";
     tag = finalAttrs.version;
     hash = "sha256-CpSdniWAtyXO03Ti7/Z3cwA1XVN1lfk4mbmjlAvzeMQ=";
@@ -45,8 +45,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Python library to control Switchbot IoT devices";
-    homepage = "https://github.com/Danielhiversen/pySwitchbot";
-    changelog = "https://github.com/Danielhiversen/pySwitchbot/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/sblibs/pySwitchbot";
+    changelog = "https://github.com/sblibs/pySwitchbot/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/development/python-modules/pytest-markdown-docs/default.nix b/pkgs/development/python-modules/pytest-markdown-docs/default.nix
index e74797fe7a2c..7cbfdcc6cd46 100644
--- a/pkgs/development/python-modules/pytest-markdown-docs/default.nix
+++ b/pkgs/development/python-modules/pytest-markdown-docs/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "modal-com";
+    owner = "modal-labs";
     repo = "pytest-markdown-docs";
     tag = "v${finalAttrs.version}";
     hash = "sha256-V1volx1BckCmYwnM9Q43gRECYdccwaPWX7zUsk/+BoI=";
@@ -53,7 +53,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Run pytest on markdown code fence blocks";
-    homepage = "https://github.com/modal-com/pytest-markdown-docs";
+    homepage = "https://github.com/modal-labs/pytest-markdown-docs";
     changelog = "https://github.com/modal-labs/pytest-markdown-docs/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
diff --git a/pkgs/development/python-modules/pytest-random-order/default.nix b/pkgs/development/python-modules/pytest-random-order/default.nix
index 90fea3781213..c465206642fe 100644
--- a/pkgs/development/python-modules/pytest-random-order/default.nix
+++ b/pkgs/development/python-modules/pytest-random-order/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jbasko";
+    owner = "pytest-dev";
     repo = "pytest-random-order";
     tag = "v${version}";
     hash = "sha256-c282PrdXxG7WChnkpLWe059OmtTOl1Mn6yWgMRfCjBA=";
@@ -38,9 +38,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "random_order" ];
 
   meta = {
-    homepage = "https://github.com/jbasko/pytest-random-order";
+    homepage = "https://github.com/pytest-dev/pytest-random-order";
     description = "Randomise the order of tests with some control over the randomness";
-    changelog = "https://github.com/jbasko/pytest-random-order/releases/tag/v${version}";
+    changelog = "https://github.com/pytest-dev/pytest-random-order/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ prusnak ];
   };
diff --git a/pkgs/development/python-modules/pytest-voluptuous/default.nix b/pkgs/development/python-modules/pytest-voluptuous/default.nix
index 150530dbf48f..7dc2eecc9508 100644
--- a/pkgs/development/python-modules/pytest-voluptuous/default.nix
+++ b/pkgs/development/python-modules/pytest-voluptuous/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "F-Secure";
+    owner = "WithSecureOpenSource";
     repo = "pytest-voluptuous";
     tag = version;
     hash = "sha256-xdj4qCSSJQI9Rb1WyUYrAg1I5wQ5o6IJyIjJAafP/LY=";
@@ -42,8 +42,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Pytest plugin for asserting data against voluptuous schema";
-    homepage = "https://github.com/F-Secure/pytest-voluptuous";
-    changelog = "https://github.com/F-Secure/pytest-voluptuous/blob/${version}/CHANGELOG.rst";
+    homepage = "https://github.com/WithSecureOpenSource/pytest-voluptuous";
+    changelog = "https://github.com/WithSecureOpenSource/pytest-voluptuous/blob/${version}/CHANGELOG.rst";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/python-homewizard-energy/default.nix b/pkgs/development/python-modules/python-homewizard-energy/default.nix
index 3c710f1c8848..245f590044e8 100644
--- a/pkgs/development/python-modules/python-homewizard-energy/default.nix
+++ b/pkgs/development/python-modules/python-homewizard-energy/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "DCSBL";
+    owner = "homewizard";
     repo = "python-homewizard-energy";
     tag = "v${finalAttrs.version}";
     hash = "sha256-d81Jjm/ykmqzFR67xaiwFAWuixrNIwm7jNMpA2rg90s=";
diff --git a/pkgs/development/python-modules/python-kadmin-rs/default.nix b/pkgs/development/python-modules/python-kadmin-rs/default.nix
index 06231ff2af78..03551712656b 100644
--- a/pkgs/development/python-modules/python-kadmin-rs/default.nix
+++ b/pkgs/development/python-modules/python-kadmin-rs/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "authentik-community";
+    owner = "authentik-labs";
     repo = "kadmin-rs";
     tag = "kadmin/version/${finalAttrs.version}";
     hash = "sha256-+PHTtVWN7tU1VnInXl7sMEy/Bpd+pTZU+rIKZssxiPk=";
@@ -70,8 +70,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Rust and Python interfaces to the Kerberos administration interface (kadm5)";
-    homepage = "https://github.com/authentik-community/kadmin-rs";
-    changelog = "https://github.com/authentik-community/kadmin-rs/releases/tag/kadmin%2Fversion%2F${finalAttrs.version}";
+    homepage = "https://github.com/authentik-labs/kadmin-rs";
+    changelog = "https://github.com/authentik-labs/kadmin-rs/releases/tag/kadmin%2Fversion%2F${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       jvanbruegge
diff --git a/pkgs/development/python-modules/python-linkplay/default.nix b/pkgs/development/python-modules/python-linkplay/default.nix
index c96258aa49cd..e20d82d7b2ed 100644
--- a/pkgs/development/python-modules/python-linkplay/default.nix
+++ b/pkgs/development/python-modules/python-linkplay/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "Velleman";
+    owner = "velbus";
     repo = "python-linkplay";
     tag = "v${version}";
     hash = "sha256-UGYvaprqwEDxLQZUqyl0NXaDvwx1pDRoTjpRRS1KJPc=";
@@ -44,9 +44,9 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/Velleman/python-linkplay/releases/tag/${src.tag}";
+    changelog = "https://github.com/velbus/python-linkplay/releases/tag/${src.tag}";
     description = "Python Library for Seamless LinkPlay Device Control";
-    homepage = "https://github.com/Velleman/python-linkplay";
+    homepage = "https://github.com/velbus/python-linkplay";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
diff --git a/pkgs/development/python-modules/python-pkcs11/default.nix b/pkgs/development/python-modules/python-pkcs11/default.nix
index bca6d487117f..53ee5b1cf1a7 100644
--- a/pkgs/development/python-modules/python-pkcs11/default.nix
+++ b/pkgs/development/python-modules/python-pkcs11/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "danni";
+    owner = "pyauth";
     repo = "python-pkcs11";
     tag = "v${version}";
     hash = "sha256-9RVUtUe+Af5nTDaMeipdijLK4Un/SGRAQIztVKQZZzQ=";
@@ -36,7 +36,7 @@ buildPythonPackage rec {
   meta = {
     changelog = "https://github.com/pyauth/python-pkcs11/releases/tag/${src.tag}";
     description = "PKCS#11/Cryptoki support for Python";
-    homepage = "https://github.com/danni/python-pkcs11";
+    homepage = "https://github.com/pyauth/python-pkcs11";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/python-xapp/default.nix b/pkgs/development/python-modules/python-xapp/default.nix
index fdd0418f8c58..dc49aeb92ac5 100644
--- a/pkgs/development/python-modules/python-xapp/default.nix
+++ b/pkgs/development/python-modules/python-xapp/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "linuxmint";
-    repo = "python-xapp";
+    repo = "python3-xapp";
     rev = version;
     hash = "sha256-KJ5mzilUg//FvwyhTHjzaUI3661RhN74r5qDIzdDOl8=";
   };
@@ -58,7 +58,7 @@ buildPythonPackage rec {
   };
 
   meta = {
-    homepage = "https://github.com/linuxmint/python-xapp";
+    homepage = "https://github.com/linuxmint/python3-xapp";
     description = "Cross-desktop libraries and common resources for python";
     license = lib.licenses.lgpl2Plus;
     platforms = lib.platforms.linux;
diff --git a/pkgs/development/python-modules/python3-saml/default.nix b/pkgs/development/python-modules/python3-saml/default.nix
index da83c7856060..4e53f6e850ad 100644
--- a/pkgs/development/python-modules/python3-saml/default.nix
+++ b/pkgs/development/python-modules/python3-saml/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "onelogin";
+    owner = "SAML-Toolkits";
     repo = "python3-saml";
     tag = "v${finalAttrs.version}";
     hash = "sha256-KyDGmqhg/c29FaXPKK8rWKSBP6BOCpKKpOujCavXUcc=";
@@ -61,7 +61,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "OneLogin's SAML Python Toolkit";
-    homepage = "https://github.com/onelogin/python3-saml";
+    homepage = "https://github.com/SAML-Toolkits/python3-saml";
     changelog = "https://github.com/SAML-Toolkits/python3-saml/blob/v${finalAttrs.version}/changelog.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ zhaofengli ];
diff --git a/pkgs/development/python-modules/pyvera/default.nix b/pkgs/development/python-modules/pyvera/default.nix
index 4ff15a35dedc..694ced4142b7 100644
--- a/pkgs/development/python-modules/pyvera/default.nix
+++ b/pkgs/development/python-modules/pyvera/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "pavoni";
+    owner = "maximvelichko";
     repo = "pyvera";
     tag = version;
     hash = "sha256-WLzVOQEykST2BsVRHmcBhrsd/am0jI/f7D0PmpCTbdQ=";
@@ -39,7 +39,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python library to control devices via the Vera hub";
-    homepage = "https://github.com/pavoni/pyvera";
+    homepage = "https://github.com/maximvelichko/pyvera";
     changelog = "https://github.com/maximvelichko/pyvera/releases/tag/${version}";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ fab ];
diff --git a/pkgs/development/python-modules/pyweatherflowudp/default.nix b/pkgs/development/python-modules/pyweatherflowudp/default.nix
index 82dbffb7c5e7..26770e7c4cba 100644
--- a/pkgs/development/python-modules/pyweatherflowudp/default.nix
+++ b/pkgs/development/python-modules/pyweatherflowudp/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "briis";
+    owner = "natekspencer";
     repo = "pyweatherflowudp";
     tag = finalAttrs.version;
     hash = "sha256-YkFrbzpeQkN6bIPiff8wBFtWvyfQpJuV3sCRWw/jYAs=";
@@ -53,8 +53,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Library to receive UDP Packets from Weatherflow Weatherstations";
-    homepage = "https://github.com/briis/pyweatherflowudp";
-    changelog = "https://github.com/briis/pyweatherflowudp/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/natekspencer/pyweatherflowudp";
+    changelog = "https://github.com/natekspencer/pyweatherflowudp/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/pyxbe/default.nix b/pkgs/development/python-modules/pyxbe/default.nix
index 950a4386fe52..58f0663ad83b 100644
--- a/pkgs/development/python-modules/pyxbe/default.nix
+++ b/pkgs/development/python-modules/pyxbe/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "mborgerson";
+    owner = "XboxDev";
     repo = "pyxbe";
     tag = "v${finalAttrs.version}";
     hash = "sha256-MtkY4vwPvlYoS4ws8MzIFR8D6ORVqFXA0JvOEspzmtQ=";
@@ -30,7 +30,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Library to work with XBE files";
-    homepage = "https://github.com/mborgerson/pyxbe";
+    homepage = "https://github.com/XboxDev/pyxbe";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/pyyardian/default.nix b/pkgs/development/python-modules/pyyardian/default.nix
index 49e1ab2d9b16..d5e6b1399aae 100644
--- a/pkgs/development/python-modules/pyyardian/default.nix
+++ b/pkgs/development/python-modules/pyyardian/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "h3l1o5";
+    owner = "aeon-matrix";
     repo = "pyyardian";
     tag = finalAttrs.version;
     hash = "sha256-CL+FbgJqWmxNTPp7methLFMgLXkH2S9hkS2mru55cEI=";
@@ -30,7 +30,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Module for interacting with the Yardian irrigation controller";
-    homepage = "https://github.com/h3l1o5/pyyardian";
+    homepage = "https://github.com/aeon-matrix/pyyardian";
     changelog = "https://github.com/aeon-matrix/pyyardian/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
diff --git a/pkgs/development/python-modules/qiskit-finance/default.nix b/pkgs/development/python-modules/qiskit-finance/default.nix
index db1d2f8fc2a1..3eda5e9111e8 100644
--- a/pkgs/development/python-modules/qiskit-finance/default.nix
+++ b/pkgs/development/python-modules/qiskit-finance/default.nix
@@ -33,7 +33,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "qiskit";
+    owner = "qiskit-community";
     repo = "qiskit-finance";
     tag = finalAttrs.version;
     hash = "sha256-zYhYhojCzlENzgYSenwewjeVHUBX2X6eQbbzc9znBsk=";
diff --git a/pkgs/development/python-modules/qiskit-machine-learning/default.nix b/pkgs/development/python-modules/qiskit-machine-learning/default.nix
index 06ccbc340445..1d269f8a10f6 100644
--- a/pkgs/development/python-modules/qiskit-machine-learning/default.nix
+++ b/pkgs/development/python-modules/qiskit-machine-learning/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "qiskit";
+    owner = "stfc";
     repo = "qiskit-machine-learning";
     tag = version;
     hash = "sha256-l7lzdGSarj1DiC0igeyr6kP+GYYE+eGKdW9+IN+2uh8=";
@@ -81,7 +81,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    broken = true; # incompatible with qiskit >= 2.0 (see https://github.com/Qiskit/qiskit-machine-learning/issues/934)
+    broken = true; # incompatible with qiskit >= 2.0 (see https://github.com/stfc/qiskit-machine-learning/issues/934)
     description = "Software for developing quantum computing programs";
     homepage = "https://qiskit.org";
     downloadPage = "https://github.com/QISKit/qiskit-optimization/releases";
diff --git a/pkgs/development/python-modules/qiskit-nature/default.nix b/pkgs/development/python-modules/qiskit-nature/default.nix
index 80899a5b620e..ee4b389dca24 100644
--- a/pkgs/development/python-modules/qiskit-nature/default.nix
+++ b/pkgs/development/python-modules/qiskit-nature/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "Qiskit";
+    owner = "qiskit-community";
     repo = "qiskit-nature";
     tag = finalAttrs.version;
     hash = "sha256-ONSeZx83y2FCikPKxcITdGvSrJf5XhmcrrcejZPJ9u0=";
@@ -61,7 +61,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Software for developing quantum computing programs";
     homepage = "https://qiskit.org";
-    downloadPage = "https://github.com/QISKit/qiskit-nature/releases";
+    downloadPage = "https://github.com/qiskit-community/qiskit-nature/releases";
     changelog = "https://qiskit.org/documentation/release_notes.html";
     sourceProvenance = with lib.sourceTypes; [
       fromSource
diff --git a/pkgs/development/python-modules/qiskit-optimization/default.nix b/pkgs/development/python-modules/qiskit-optimization/default.nix
index a49b655f0921..b658f22736d4 100644
--- a/pkgs/development/python-modules/qiskit-optimization/default.nix
+++ b/pkgs/development/python-modules/qiskit-optimization/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "qiskit";
+    owner = "qiskit-community";
     repo = "qiskit-optimization";
     tag = finalAttrs.version;
     hash = "sha256-aonL08avVZlpGQ/FCZnrsPMvu1lbhRiadzKf/oPndZk=";
@@ -54,7 +54,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Software for developing quantum computing programs";
     homepage = "https://qiskit.org";
-    downloadPage = "https://github.com/QISKit/qiskit-optimization/releases";
+    downloadPage = "https://github.com/qiskit-community/qiskit-optimization/releases";
     changelog = "https://qiskit.org/documentation/release_notes.html";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ chemonke ];
diff --git a/pkgs/development/python-modules/qtconsole/default.nix b/pkgs/development/python-modules/qtconsole/default.nix
index 0882f7c9a2b5..ecb094f54b13 100644
--- a/pkgs/development/python-modules/qtconsole/default.nix
+++ b/pkgs/development/python-modules/qtconsole/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jupyter";
+    owner = "spyder-ide";
     repo = "qtconsole";
     tag = finalAttrs.version;
     hash = "sha256-GL6CAXijlgc/3nj9KaJJgK+AIq6wHdEf0kpgryJ3KuQ=";
diff --git a/pkgs/development/python-modules/rapidfuzz-capi/default.nix b/pkgs/development/python-modules/rapidfuzz-capi/default.nix
index 22102e4695d5..c75baca10ab6 100644
--- a/pkgs/development/python-modules/rapidfuzz-capi/default.nix
+++ b/pkgs/development/python-modules/rapidfuzz-capi/default.nix
@@ -10,7 +10,7 @@ buildPythonPackage rec {
   format = "setuptools";
 
   src = fetchFromGitHub {
-    owner = "maxbachmann";
+    owner = "rapidfuzz";
     repo = "rapidfuzz_capi";
     rev = "v${version}";
     hash = "sha256-0IvJl2JU/k1WbGPWRoucVGbVsEFNPHZT1ozEQAKQnPk=";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "C-API of RapidFuzz, which can be used to extend RapidFuzz from separate packages";
-    homepage = "https://github.com/maxbachmann/rapidfuzz_capi";
+    homepage = "https://github.com/rapidfuzz/rapidfuzz_capi";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
diff --git a/pkgs/development/python-modules/rapidfuzz/default.nix b/pkgs/development/python-modules/rapidfuzz/default.nix
index cb2775dc6395..e4a589f5f15b 100644
--- a/pkgs/development/python-modules/rapidfuzz/default.nix
+++ b/pkgs/development/python-modules/rapidfuzz/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "maxbachmann";
+    owner = "rapidfuzz";
     repo = "RapidFuzz";
     tag = "v${finalAttrs.version}";
     hash = "sha256-yE0YH7WVjULPoxAp5keYIy5/kzdDxpWyHFSMObtCiXA=";
@@ -79,8 +79,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Rapid fuzzy string matching";
-    homepage = "https://github.com/maxbachmann/RapidFuzz";
-    changelog = "https://github.com/maxbachmann/RapidFuzz/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
+    homepage = "https://github.com/rapidfuzz/RapidFuzz";
+    changelog = "https://github.com/rapidfuzz/RapidFuzz/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
diff --git a/pkgs/development/python-modules/recommonmark/default.nix b/pkgs/development/python-modules/recommonmark/default.nix
index ba0fef924fcd..78a113a47f16 100644
--- a/pkgs/development/python-modules/recommonmark/default.nix
+++ b/pkgs/development/python-modules/recommonmark/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   format = "setuptools";
 
   src = fetchFromGitHub {
-    owner = "rtfd";
+    owner = "readthedocs";
     repo = "recommonmark";
     rev = version;
     hash = "sha256-6Qw0fq1pTu9lIIEk3qpK+I3l8qPb9bk8YAC/1asmlU8=";
@@ -39,7 +39,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Docutils-compatibility bridge to CommonMark";
-    homepage = "https://github.com/rtfd/recommonmark";
+    homepage = "https://github.com/readthedocs/recommonmark";
     license = lib.licenses.mit;
   };
 }
diff --git a/pkgs/development/python-modules/reedsolo/default.nix b/pkgs/development/python-modules/reedsolo/default.nix
index ab6dde6c5ef4..c61ca481e327 100644
--- a/pkgs/development/python-modules/reedsolo/default.nix
+++ b/pkgs/development/python-modules/reedsolo/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
 
   # Pypi does not have the tests
   src = fetchFromGitHub {
-    owner = "tomerfiliba";
+    owner = "tomerfiliba-org";
     repo = "reedsolomon";
     tag = "v${finalAttrs.version}";
     hash = "sha256-nzdD1oGXHSeGDD/3PpQQEZYGAwn9ahD2KNYGqpgADh0=";
@@ -37,7 +37,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Pure-python universal errors-and-erasures Reed-Solomon Codec";
-    homepage = "https://github.com/tomerfiliba/reedsolomon";
+    homepage = "https://github.com/tomerfiliba-org/reedsolomon";
     license = lib.licenses.publicDomain;
     maintainers = with lib.maintainers; [ yorickvp ];
   };
diff --git a/pkgs/development/python-modules/reorder-python-imports/default.nix b/pkgs/development/python-modules/reorder-python-imports/default.nix
index c625e85b47c7..cf4aab312ae6 100644
--- a/pkgs/development/python-modules/reorder-python-imports/default.nix
+++ b/pkgs/development/python-modules/reorder-python-imports/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "asottile";
-    repo = "reorder_python_imports";
+    repo = "reorder-python-imports";
     tag = "v${version}";
     hash = "sha256-LH4h9c9rF8zShgOJYnWJu4n8Uj70oUDHHtFv9FzV82o=";
   };
@@ -33,7 +33,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Tool for automatically reordering python imports";
-    homepage = "https://github.com/asottile/reorder_python_imports";
+    homepage = "https://github.com/asottile/reorder-python-imports";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ gador ];
     mainProgram = "reorder-python-imports";
diff --git a/pkgs/development/python-modules/requirements-detector/default.nix b/pkgs/development/python-modules/requirements-detector/default.nix
index f4262f88c160..8ea0c8393e76 100644
--- a/pkgs/development/python-modules/requirements-detector/default.nix
+++ b/pkgs/development/python-modules/requirements-detector/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "landscapeio";
+    owner = "prospector-dev";
     repo = "requirements-detector";
     tag = finalAttrs.version;
     hash = "sha256-AdKVZUb3MTxh6mRJly0xcCm6ogu83m0IsKcamSUup7M=";
@@ -40,8 +40,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Python tool to find and list requirements of a Python project";
-    homepage = "https://github.com/landscapeio/requirements-detector";
-    changelog = "https://github.com/landscapeio/requirements-detector/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/prospector-dev/requirements-detector";
+    changelog = "https://github.com/prospector-dev/requirements-detector/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = [ ];
     mainProgram = "detect-requirements";
diff --git a/pkgs/development/python-modules/restfly/default.nix b/pkgs/development/python-modules/restfly/default.nix
index 4c9430819838..39a1b7aa091f 100644
--- a/pkgs/development/python-modules/restfly/default.nix
+++ b/pkgs/development/python-modules/restfly/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "stevemcgrath";
+    owner = "librestfly";
     repo = "restfly";
     tag = "v${finalAttrs.version}";
     hash = "sha256-gAHWVkURgdi4mfHJnr/qq7dlNXMt6+2WjbK73Kaag0c=";
@@ -54,7 +54,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Python RESTfly API Library Framework";
-    homepage = "https://github.com/stevemcgrath/restfly";
+    homepage = "https://github.com/librestfly/restfly";
     changelog = "https://github.com/librestfly/restfly/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
diff --git a/pkgs/development/python-modules/rioxarray/default.nix b/pkgs/development/python-modules/rioxarray/default.nix
index 15b5db9d5900..52f4aa167fae 100644
--- a/pkgs/development/python-modules/rioxarray/default.nix
+++ b/pkgs/development/python-modules/rioxarray/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "corteva";
+    owner = "vylor";
     repo = "rioxarray";
     tag = finalAttrs.version;
     hash = "sha256-3zRfoCHINLZt88tIu9wSOyZGzQEryxMSWhfEBcviKSQ=";
@@ -78,7 +78,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Geospatial xarray extension powered by rasterio";
     homepage = "https://corteva.github.io/rioxarray/";
-    changelog = "https://github.com/corteva/rioxarray/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/vylor/rioxarray/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
     teams = [ lib.teams.geospatial ];
   };
diff --git a/pkgs/development/python-modules/riscv-isac/default.nix b/pkgs/development/python-modules/riscv-isac/default.nix
index ec092f7214ae..d47080b7d4d9 100644
--- a/pkgs/development/python-modules/riscv-isac/default.nix
+++ b/pkgs/development/python-modules/riscv-isac/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   format = "setuptools";
 
   src = fetchFromGitHub {
-    owner = "riscv-software-src";
+    owner = "riscvarchive";
     repo = "riscv-isac";
     tag = version;
     hash = "sha256-7CWUyYwzynFq/Qk5SzQB+ljsVVI98kPPDT63Emhqihw=";
@@ -50,7 +50,7 @@ buildPythonPackage rec {
     description = "ISA coverage extraction tool";
     mainProgram = "riscv_isac";
     homepage = "https://github.com/riscv/riscv-isac";
-    changelog = "https://github.com/riscv-software-src/riscv-isac/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/riscvarchive/riscv-isac/blob/${version}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/rlp/default.nix b/pkgs/development/python-modules/rlp/default.nix
index d26675bad741..62675020d2cb 100644
--- a/pkgs/development/python-modules/rlp/default.nix
+++ b/pkgs/development/python-modules/rlp/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "ethereum";
+    owner = "ApeWorX";
     repo = "pyrlp";
     rev = "v${version}";
     hash = "sha256-moerdcAJXqhlzDnTlvxL3Nzz485tOzJVCPlGrof80eQ=";
@@ -37,7 +37,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "RLP serialization library";
-    homepage = "https://github.com/ethereum/pyrlp";
+    homepage = "https://github.com/ApeWorX/pyrlp";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/rpyc/default.nix b/pkgs/development/python-modules/rpyc/default.nix
index ee7abae0daa8..4535c9224477 100644
--- a/pkgs/development/python-modules/rpyc/default.nix
+++ b/pkgs/development/python-modules/rpyc/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "tomerfiliba";
+    owner = "tomerfiliba-org";
     repo = "rpyc";
     tag = version;
     hash = "sha256-KLAOt0FStHV0senU/I4chxgn3PPM59CGhjTr/5U0sa8=";
diff --git a/pkgs/development/python-modules/rtf-tokenize/default.nix b/pkgs/development/python-modules/rtf-tokenize/default.nix
index 3f39d339b159..1b19d1856b43 100644
--- a/pkgs/development/python-modules/rtf-tokenize/default.nix
+++ b/pkgs/development/python-modules/rtf-tokenize/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "openstenoproject";
+    owner = "opensteno";
     repo = "rtf_tokenize";
     tag = finalAttrs.version;
     hash = "sha256-bM/DFl1mpHgeBItdyA5Tt+Eo9u82Gz+6qwft2h0bM94=";
@@ -43,8 +43,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Simple RTF tokenizer package for Python";
-    homepage = "https://github.com/openstenoproject/rtf_tokenize";
-    license = lib.licenses.gpl2Plus; # https://github.com/openstenoproject/rtf_tokenize/issues/1
+    homepage = "https://github.com/opensteno/rtf_tokenize";
+    license = lib.licenses.gpl2Plus; # https://github.com/opensteno/rtf_tokenize/issues/1
     maintainers = with lib.maintainers; [
       pandapip1
       ShamrockLee
diff --git a/pkgs/development/python-modules/safetensors/default.nix b/pkgs/development/python-modules/safetensors/default.nix
index 25e18a6fca0f..8e88ba6a37c1 100644
--- a/pkgs/development/python-modules/safetensors/default.nix
+++ b/pkgs/development/python-modules/safetensors/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "huggingface";
+    owner = "safetensors";
     repo = "safetensors";
     tag = "v${finalAttrs.version}";
     hash = "sha256-jD12fRcQ9mPQVr3M1G5pP9rC3cPE5Eu9m9Ga5N9Tsqg=";
@@ -123,9 +123,9 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "safetensors" ];
 
   meta = {
-    homepage = "https://github.com/huggingface/safetensors";
+    homepage = "https://github.com/safetensors/safetensors";
     description = "Fast (zero-copy) and safe (unlike pickle) format for storing tensors";
-    changelog = "https://github.com/huggingface/safetensors/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/safetensors/safetensors/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ bcdarwin ];
   };
diff --git a/pkgs/development/python-modules/samplerate-ledfx/default.nix b/pkgs/development/python-modules/samplerate-ledfx/default.nix
index 13f342d05c5f..b2107e9e055b 100644
--- a/pkgs/development/python-modules/samplerate-ledfx/default.nix
+++ b/pkgs/development/python-modules/samplerate-ledfx/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "LedFx";
-    repo = "python-samplerate-ledfx";
+    repo = "samplerate-ledfx";
     tag = "v${finalAttrs.version}";
     hash = "sha256-SLmaWSq/Ou23BfdWKlzE9gIfORgF9skUVEw1Tzpd5b4=";
   };
@@ -65,7 +65,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Bindings for libsamplerate based on CFFI and NumPy";
-    homepage = "https://github.com/LedFx/python-samplerate-ledfx";
+    homepage = "https://github.com/LedFx/samplerate-ledfx";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ SuperSandro2000 ];
   };
diff --git a/pkgs/development/python-modules/scmrepo/default.nix b/pkgs/development/python-modules/scmrepo/default.nix
index 6ac08d809916..7e8fc7353c20 100644
--- a/pkgs/development/python-modules/scmrepo/default.nix
+++ b/pkgs/development/python-modules/scmrepo/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "iterative";
+    owner = "treeverse";
     repo = "scmrepo";
     tag = finalAttrs.version;
     hash = "sha256-E7BHdLDS57r/UbSA62lfr3z+5sqFTPRzwfFLIITeSs0=";
@@ -53,8 +53,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "SCM wrapper and fsspec filesystem";
-    homepage = "https://github.com/iterative/scmrepo";
-    changelog = "https://github.com/iterative/scmrepo/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/treeverse/scmrepo";
+    changelog = "https://github.com/treeverse/scmrepo/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/secure/default.nix b/pkgs/development/python-modules/secure/default.nix
index 132d5e1fb6b2..a0ac2c3a64b6 100644
--- a/pkgs/development/python-modules/secure/default.nix
+++ b/pkgs/development/python-modules/secure/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "typeerror";
-    repo = "secure.py";
+    repo = "secure";
     tag = "v${version}";
     hash = "sha256-lyosOejztFEINGKO0wAYv3PWBL7vpmAq+eQunwP9h5I=";
   };
@@ -33,7 +33,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Adds optional security headers and cookie attributes for Python web frameworks";
-    homepage = "https://github.com/TypeError/secure.py";
+    homepage = "https://github.com/TypeError/secure";
     changelog = "https://github.com/TypeError/secure/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = [ ];
diff --git a/pkgs/development/python-modules/send2trash/default.nix b/pkgs/development/python-modules/send2trash/default.nix
index 87c31c4469f9..ce9b3d900ad3 100644
--- a/pkgs/development/python-modules/send2trash/default.nix
+++ b/pkgs/development/python-modules/send2trash/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "hsoft";
+    owner = "arsenetar";
     repo = "send2trash";
     tag = version;
     hash = "sha256-dBILb1tz3/X3/MnhSKujVX9pMFrTAyntQ+GQsscklQU=";
@@ -32,7 +32,7 @@ buildPythonPackage rec {
   meta = {
     description = "Send file to trash natively under macOS, Windows and Linux";
     mainProgram = "send2trash";
-    homepage = "https://github.com/hsoft/send2trash";
+    homepage = "https://github.com/arsenetar/send2trash";
     changelog = "https://github.com/arsenetar/send2trash/blob/${src.tag}/CHANGES.rst";
     license = lib.licenses.bsd3;
     maintainers = [ ];
diff --git a/pkgs/development/python-modules/sendspin/default.nix b/pkgs/development/python-modules/sendspin/default.nix
index d6fafda0eff9..ba1030a90d4f 100644
--- a/pkgs/development/python-modules/sendspin/default.nix
+++ b/pkgs/development/python-modules/sendspin/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "Sendspin";
-    repo = "sendspin-cli";
+    repo = "sendspin-python-cli";
     tag = finalAttrs.version;
     hash = "sha256-cEISCLSmu5IgvlJ6Dsuc2rk04OL5+Ic0pErApnoT93c=";
   };
@@ -71,8 +71,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Synchronized audio player for Sendspin servers";
-    homepage = "https://github.com/Sendspin/sendspin-cli";
-    changelog = "https://github.com/Sendspin/sendspin-cli/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/Sendspin/sendspin-python-cli";
+    changelog = "https://github.com/Sendspin/sendspin-python-cli/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/sensai-utils/default.nix b/pkgs/development/python-modules/sensai-utils/default.nix
index ddf21ca0a25c..10e941d7b5f3 100644
--- a/pkgs/development/python-modules/sensai-utils/default.nix
+++ b/pkgs/development/python-modules/sensai-utils/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "opcode81";
+    owner = "oraios";
     repo = "sensAI-utils";
     tag = "v${version}";
     hash = "sha256-E/9pCkSvKeGW1wlO6+YD0glbPrt4aJ7NZ0Kss2VbGdE=";
@@ -29,8 +29,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Utilities from sensAI, the Python library for sensible AI";
-    homepage = "https://github.com/opcode81/sensAI-utils";
-    changelog = "https://github.com/opcode81/sensAI-utils/releases/tag/${src.tag}";
+    homepage = "https://github.com/oraios/sensAI-utils";
+    changelog = "https://github.com/oraios/sensAI-utils/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ derdennisop ];
   };
diff --git a/pkgs/development/python-modules/serializable/default.nix b/pkgs/development/python-modules/serializable/default.nix
index 723a6de8628b..9adab536c52c 100644
--- a/pkgs/development/python-modules/serializable/default.nix
+++ b/pkgs/development/python-modules/serializable/default.nix
@@ -13,9 +13,9 @@ buildPythonPackage {
   format = "setuptools";
 
   src = fetchFromGitHub {
-    owner = "iskandr";
+    owner = "openvax";
     repo = "serializable";
-    # See https://github.com/iskandr/serializable/issues/7. As of 2023-07-13,
+    # See https://github.com/openvax/serializable/issues/7. As of 2023-07-13,
     # they do no have version tags.
     rev = "ed309a6f8f2590b525fc0f93c00549223c8c944f";
     hash = "sha256-AXlgIc1B7bkR+joXn6ZSxk/t848CWlgVZp8WIsSZFKQ=";
@@ -31,7 +31,7 @@ buildPythonPackage {
 
   meta = {
     description = "Base class with serialization methods for user-defined Python objects";
-    homepage = "https://github.com/iskandr/serializable";
+    homepage = "https://github.com/openvax/serializable";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ samuela ];
   };
diff --git a/pkgs/development/python-modules/shap/default.nix b/pkgs/development/python-modules/shap/default.nix
index adbb2c5233e5..2a2f21341537 100644
--- a/pkgs/development/python-modules/shap/default.nix
+++ b/pkgs/development/python-modules/shap/default.nix
@@ -44,7 +44,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "slundberg";
+    owner = "shap";
     repo = "shap";
     tag = "v${finalAttrs.version}";
     hash = "sha256-/U/FdJlsLcu4m1X4R5rr4S7Q79L57Q6MKIVQppW/LR0=";
@@ -158,8 +158,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Unified approach to explain the output of any machine learning model";
-    homepage = "https://github.com/slundberg/shap";
-    changelog = "https://github.com/slundberg/shap/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/shap/shap";
+    changelog = "https://github.com/shap/shap/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       evax
diff --git a/pkgs/development/python-modules/sharkiq/default.nix b/pkgs/development/python-modules/sharkiq/default.nix
index 105e3b90424f..1a3e84433c41 100644
--- a/pkgs/development/python-modules/sharkiq/default.nix
+++ b/pkgs/development/python-modules/sharkiq/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "JeffResc";
+    owner = "sharkiqlibs";
     repo = "sharkiq";
     tag = "v${finalAttrs.version}";
     hash = "sha256-24/cJJ4RaM6twVorJ0pQ/LDHZBTP/rxCiwNozNLS82M=";
@@ -44,8 +44,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Python API for Shark IQ robots";
-    homepage = "https://github.com/JeffResc/sharkiq";
-    changelog = "https://github.com/JeffResc/sharkiq/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/sharkiqlibs/sharkiq";
+    changelog = "https://github.com/sharkiqlibs/sharkiq/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/shazamio/default.nix b/pkgs/development/python-modules/shazamio/default.nix
index 2853b3410dc8..4ee61cd891c5 100644
--- a/pkgs/development/python-modules/shazamio/default.nix
+++ b/pkgs/development/python-modules/shazamio/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "dotX12";
+    owner = "shazamio";
     repo = "ShazamIO";
     tag = version;
     hash = "sha256-beEEr9Y8w0XlC/0+mNL/oWscmnfwt9KChlZ7Ullyk3E=";
@@ -30,10 +30,10 @@ buildPythonPackage rec {
 
   patches = [
     # remove poetry and virtualenv from build dependencies as they are not used
-    # https://github.com/dotX12/ShazamIO/pull/71
+    # https://github.com/shazamio/ShazamIO/pull/71
     (fetchpatch {
       name = "remove-unused-build-dependencies.patch";
-      url = "https://github.com/dotX12/ShazamIO/commit/5c61e1efe51c2826852da5b6aa6ad8ce3d4012a9.patch";
+      url = "https://github.com/shazamio/ShazamIO/commit/5c61e1efe51c2826852da5b6aa6ad8ce3d4012a9.patch";
       hash = "sha256-KiU5RVBPnSs5qrReFeTe9ePg1fR7y0NchIIHcQwlPaI=";
     })
   ];
@@ -69,8 +69,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Free asynchronous library from reverse engineered Shazam API";
-    homepage = "https://github.com/dotX12/ShazamIO";
-    changelog = "https://github.com/dotX12/ShazamIO/releases/tag/${src.tag}";
+    homepage = "https://github.com/shazamio/ShazamIO";
+    changelog = "https://github.com/shazamio/ShazamIO/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = [ ];
     # https://github.com/shazamio/ShazamIO/issues/80
diff --git a/pkgs/development/python-modules/sigparse/default.nix b/pkgs/development/python-modules/sigparse/default.nix
index b28237b12fa1..3d85edba1184 100644
--- a/pkgs/development/python-modules/sigparse/default.nix
+++ b/pkgs/development/python-modules/sigparse/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "Lunarmagpie";
+    owner = "zunda-arrow";
     repo = "sigparse";
     tag = "v${finalAttrs.version}";
     hash = "sha256-VzWDqplYgwrJXXd5IUzEIp0YRuofybqmGrNKPaGqQFM=";
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
   patches = [
     # pyproject.toml version file is set as 1.0.0
     (fetchpatch {
-      url = "https://github.com/Lunarmagpie/sigparse/pull/14/commits/44780382410bc6913bdd8ff7e92948078adb736c.patch";
+      url = "https://github.com/zunda-arrow/sigparse/pull/14/commits/44780382410bc6913bdd8ff7e92948078adb736c.patch";
       hash = "sha256-3EOkdBQDBodMBp4ENdvquJlRvAAywQhdWAX4dWFmhL0=";
     })
   ];
@@ -35,7 +35,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Backports python 3.10 typing features into 3.7, 3.8, and 3.9";
     license = lib.licenses.mit;
-    homepage = "https://github.com/Lunarmagpie/sigparse";
+    homepage = "https://github.com/zunda-arrow/sigparse";
     maintainers = with lib.maintainers; [ sigmanificient ];
   };
 })
diff --git a/pkgs/development/python-modules/sigstore-rekor-types/default.nix b/pkgs/development/python-modules/sigstore-rekor-types/default.nix
index 952614f34409..5e8de5f238f8 100644
--- a/pkgs/development/python-modules/sigstore-rekor-types/default.nix
+++ b/pkgs/development/python-modules/sigstore-rekor-types/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "trailofbits";
+    owner = "sigstore";
     repo = "sigstore-rekor-types";
     tag = "v${version}";
     hash = "sha256-vOGKDWhOg8dsgxyxOtM+czR+NOM26v0T0ctkFPUAYEo=";
@@ -27,8 +27,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python models for Rekor's API types";
-    homepage = "https://github.com/trailofbits/sigstore-rekor-types";
-    changelog = "https://github.com/trailofbits/sigstore-rekor-types/releases/tag/v${version}";
+    homepage = "https://github.com/sigstore/sigstore-rekor-types";
+    changelog = "https://github.com/sigstore/sigstore-rekor-types/releases/tag/v${version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       fab
diff --git a/pkgs/development/python-modules/simsimd/default.nix b/pkgs/development/python-modules/simsimd/default.nix
index e92a23cf098c..dae581e4b77b 100644
--- a/pkgs/development/python-modules/simsimd/default.nix
+++ b/pkgs/development/python-modules/simsimd/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "ashvardanian";
-    repo = "SimSIMD";
+    repo = "NumKong";
     tag = "v${version}";
     hash = "sha256-J4lxmsIgzBhG2MSu2LPDY/5IKTNWEG0fDX1EI4NgLB0=";
   };
@@ -41,9 +41,9 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/ashvardanian/SimSIMD/releases/tag/${src.tag}";
+    changelog = "https://github.com/ashvardanian/NumKong/releases/tag/${src.tag}";
     description = "Portable mixed-precision BLAS-like vector math library for x86 and ARM";
-    homepage = "https://github.com/ashvardanian/SimSIMD";
+    homepage = "https://github.com/ashvardanian/NumKong";
     license =
       with lib.licenses;
       OR [
diff --git a/pkgs/development/python-modules/smart-open/default.nix b/pkgs/development/python-modules/smart-open/default.nix
index 3899aea4dbc8..9f48e401539e 100644
--- a/pkgs/development/python-modules/smart-open/default.nix
+++ b/pkgs/development/python-modules/smart-open/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "RaRe-Technologies";
+    owner = "piskvorky";
     repo = "smart_open";
     tag = "v${finalAttrs.version}";
     hash = "sha256-Qr2GzmRDCCvR6Q/msSC8F2i8EDYmCIuQP8f593aIisI=";
@@ -78,7 +78,7 @@ buildPythonPackage (finalAttrs: {
   enabledTestPaths = [ "tests" ];
 
   disabledTests = [
-    # https://github.com/RaRe-Technologies/smart_open/issues/784
+    # https://github.com/piskvorky/smart_open/issues/784
     "test_https_seek_forward"
     "test_seek_from_current"
     "test_seek_from_end"
diff --git a/pkgs/development/python-modules/smartypants/default.nix b/pkgs/development/python-modules/smartypants/default.nix
index a9cef0233048..151d049c89bf 100644
--- a/pkgs/development/python-modules/smartypants/default.nix
+++ b/pkgs/development/python-modules/smartypants/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   disabled = isPyPy;
 
   src = fetchFromGitHub {
-    owner = "leohemsted";
+    owner = "justinmayer";
     repo = "smartypants.py";
     tag = "v${version}";
     hash = "sha256-jSGiT36Rr0P6eEWZIHtMj4go3KGDRaF2spLxLNruDec=";
@@ -37,8 +37,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Translate plain ASCII quotation marks and other characters into “smart” typographic HTML entities";
-    homepage = "https://github.com/leohemsted/smartypants.py";
-    changelog = "https://github.com/leohemsted/smartypants.py/blob/v${version}/CHANGES.rst";
+    homepage = "https://github.com/justinmayer/smartypants.py";
+    changelog = "https://github.com/justinmayer/smartypants.py/blob/v${version}/CHANGES.rst";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ dotlambda ];
     mainProgram = "smartypants";
diff --git a/pkgs/development/python-modules/solo-python/default.nix b/pkgs/development/python-modules/solo-python/default.nix
index 2b9382f65109..68fce79b6184 100644
--- a/pkgs/development/python-modules/solo-python/default.nix
+++ b/pkgs/development/python-modules/solo-python/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "solokeys";
-    repo = "solo-python";
+    repo = "solo1-cli";
     tag = finalAttrs.version;
     hash = "sha256-XVPYr7JwxeZfZ68+vQ7a7MNiAfJ2bvMbM3R1ryVJ+OU=";
   };
diff --git a/pkgs/development/python-modules/sphinx-pytest/default.nix b/pkgs/development/python-modules/sphinx-pytest/default.nix
index 5742a61f6f22..a1c1a3a6c3d3 100644
--- a/pkgs/development/python-modules/sphinx-pytest/default.nix
+++ b/pkgs/development/python-modules/sphinx-pytest/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "chrisjsewell";
+    owner = "sphinx-extensions2";
     repo = "sphinx-pytest";
     tag = "v${version}";
     hash = "sha256-z71IrUr3e2oAPeZMjUBwMwy2SkoAA3oxtK4+iR9vLEc=";
@@ -42,7 +42,7 @@ buildPythonPackage rec {
   meta = {
     changelog = "https://github.com/sphinx-extensions2/sphinx-pytest/releases/tag/${src.tag}";
     description = "Helpful pytest fixtures for Sphinx extensions";
-    homepage = "https://github.com/chrisjsewell/sphinx-pytest";
+    homepage = "https://github.com/sphinx-extensions2/sphinx-pytest";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ loicreynier ];
   };
diff --git a/pkgs/development/python-modules/sphinx-rtd-dark-mode/default.nix b/pkgs/development/python-modules/sphinx-rtd-dark-mode/default.nix
index d643d6639532..f5c1b4401445 100644
--- a/pkgs/development/python-modules/sphinx-rtd-dark-mode/default.nix
+++ b/pkgs/development/python-modules/sphinx-rtd-dark-mode/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "MrDogeBro";
+    owner = "aedanbricker";
     repo = "sphinx_rtd_dark_mode";
     tag = "v${version}";
     hash = "sha256-N5KG2Wqn9wfGNY3VH4FnBce1aZUbnvVmwD10Loe0Qn4=";
@@ -35,8 +35,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Adds a toggleable dark mode to the Read the Docs theme for Sphinx";
-    homepage = "https://github.com/MrDogeBro/sphinx_rtd_dark_mode";
-    changelog = "https://github.com/MrDogeBro/sphinx_rtd_dark_mode/releases/tag/v${version}";
+    homepage = "https://github.com/aedanbricker/sphinx_rtd_dark_mode";
+    changelog = "https://github.com/aedanbricker/sphinx_rtd_dark_mode/releases/tag/v${version}";
     maintainers = with lib.maintainers; [ wolfgangwalther ];
     license = lib.licenses.mit;
   };
diff --git a/pkgs/development/python-modules/sphinxcontrib-programoutput/default.nix b/pkgs/development/python-modules/sphinxcontrib-programoutput/default.nix
index a62ef23773a5..1767a8ed6215 100644
--- a/pkgs/development/python-modules/sphinxcontrib-programoutput/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-programoutput/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "NextThought";
+    owner = "OpenNTI";
     repo = "sphinxcontrib-programoutput";
     tag = finalAttrs.version;
     hash = "sha256-1nWEVE4Ie6QRtm8IvSIrxYCjNtyp831teBskv63YETI=";
@@ -39,8 +39,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Sphinx extension to include program output";
-    homepage = "https://github.com/NextThought/sphinxcontrib-programoutput";
-    changelog = "https://github.com/NextThought/sphinxcontrib-programoutput/releases/tag/v${finalAttrs.src.tag}";
+    homepage = "https://github.com/OpenNTI/sphinxcontrib-programoutput";
+    changelog = "https://github.com/OpenNTI/sphinxcontrib-programoutput/releases/tag/v${finalAttrs.src.tag}";
     license = lib.licenses.bsd2;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/sphinxext-opengraph/default.nix b/pkgs/development/python-modules/sphinxext-opengraph/default.nix
index 1d617c345065..49468944f860 100644
--- a/pkgs/development/python-modules/sphinxext-opengraph/default.nix
+++ b/pkgs/development/python-modules/sphinxext-opengraph/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "wpilibsuite";
+    owner = "sphinx-doc";
     repo = "sphinxext-opengraph";
     tag = "v${version}";
     hash = "sha256-rdV6XWHfNj+TFgIfqFPWYxn6bGG5w/frUHl9+qMALi4=";
@@ -39,8 +39,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Sphinx extension to generate unique OpenGraph metadata";
-    homepage = "https://github.com/wpilibsuite/sphinxext-opengraph";
-    changelog = "https://github.com/wpilibsuite/sphinxext-opengraph/releases/tag/${src.tag}";
+    homepage = "https://github.com/sphinx-doc/sphinxext-opengraph";
+    changelog = "https://github.com/sphinx-doc/sphinxext-opengraph/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ Luflosi ];
   };
diff --git a/pkgs/development/python-modules/sphinxext-rediraffe/default.nix b/pkgs/development/python-modules/sphinxext-rediraffe/default.nix
index 0f7c48830a24..177d6a9dafaf 100644
--- a/pkgs/development/python-modules/sphinxext-rediraffe/default.nix
+++ b/pkgs/development/python-modules/sphinxext-rediraffe/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "wpilibsuite";
+    owner = "sphinx-doc";
     repo = "sphinxext-rediraffe";
     tag = "v${version}";
     hash = "sha256-OW+MNQbPfJa8+jcpWZxTKD+EAv1gyo5tmcYAGba4u3c=";
@@ -33,8 +33,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Sphinx extension to redirect files";
-    homepage = "https://github.com/wpilibsuite/sphinxext-rediraffe";
-    changelog = "https://github.com/wpilibsuite/sphinxext-rediraffe/releases/tag/${src.tag}";
+    homepage = "https://github.com/sphinx-doc/sphinxext-rediraffe";
+    changelog = "https://github.com/sphinx-doc/sphinxext-rediraffe/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.newam ];
   };
diff --git a/pkgs/development/python-modules/sqlalchemy-adapter/default.nix b/pkgs/development/python-modules/sqlalchemy-adapter/default.nix
index 5e0a11d874fb..d2426d747aa3 100644
--- a/pkgs/development/python-modules/sqlalchemy-adapter/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy-adapter/default.nix
@@ -15,8 +15,8 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "officialpycasbin";
-    repo = "sqlalchemy-adapter";
+    owner = "apache";
+    repo = "casbin-python-sqlalchemy-adapter";
     tag = "v${finalAttrs.version}";
     hash = "sha256-FjxRSJ+3IIdtKkpZvkL/KzH7gn4IJjCTchABglfcyQ4=";
   };
@@ -40,7 +40,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "SQLAlchemy Adapter for PyCasbin";
-    homepage = "https://github.com/officialpycasbin/sqlalchemy-adapter";
+    homepage = "https://github.com/apache/casbin-python-sqlalchemy-adapter";
     changelog = "https://github.com/apache/casbin-python-sqlalchemy-adapter/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ daspk04 ];
diff --git a/pkgs/development/python-modules/sqlitedict/default.nix b/pkgs/development/python-modules/sqlitedict/default.nix
index dce9e96ddc32..c7a353152341 100644
--- a/pkgs/development/python-modules/sqlitedict/default.nix
+++ b/pkgs/development/python-modules/sqlitedict/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "RaRe-Technologies";
+    owner = "piskvorky";
     repo = "sqlitedict";
     tag = "v${version}";
     hash = "sha256-GfvvkQ6a75UBPn70IFOvjvL1MedSc4siiIjA3IsQnic=";
@@ -38,7 +38,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Persistent, thread-safe dict";
-    homepage = "https://github.com/RaRe-Technologies/sqlitedict";
+    homepage = "https://github.com/piskvorky/sqlitedict";
     changelog = "https://github.com/piskvorky/sqlitedict/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = [ ];
diff --git a/pkgs/development/python-modules/sqlmodel/default.nix b/pkgs/development/python-modules/sqlmodel/default.nix
index 1defc002ef01..a04b86f20fe0 100644
--- a/pkgs/development/python-modules/sqlmodel/default.nix
+++ b/pkgs/development/python-modules/sqlmodel/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "tiangolo";
+    owner = "fastapi";
     repo = "sqlmodel";
     tag = finalAttrs.version;
     hash = "sha256-fhj3mWep7Wdw9AYu9ibIWY5plKe+w6F6PghiUsb6z5o=";
diff --git a/pkgs/development/python-modules/sqlparams/default.nix b/pkgs/development/python-modules/sqlparams/default.nix
index 3621b700b3c0..5d7c22935058 100644
--- a/pkgs/development/python-modules/sqlparams/default.nix
+++ b/pkgs/development/python-modules/sqlparams/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "cpburnz";
-    repo = "python-sql-parameters";
+    repo = "python-sqlparams";
     tag = "v${finalAttrs.version}";
     hash = "sha256-PcAv76ZtArJDbddziOMTiDmMXyDTieDpqMA92iG2vgA=";
   };
@@ -26,8 +26,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Convert DB API 2.0 named/numeric parameter styles to the style a driver supports";
-    homepage = "https://github.com/cpburnz/python-sql-parameters";
-    changelog = "https://github.com/cpburnz/python-sql-parameters/blob/${finalAttrs.src.tag}/CHANGES.rst";
+    homepage = "https://github.com/cpburnz/python-sqlparams";
+    changelog = "https://github.com/cpburnz/python-sqlparams/blob/${finalAttrs.src.tag}/CHANGES.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ davidlghellin ];
   };
diff --git a/pkgs/development/python-modules/sqltrie/default.nix b/pkgs/development/python-modules/sqltrie/default.nix
index b551a7ec09f8..2cf7eec53565 100644
--- a/pkgs/development/python-modules/sqltrie/default.nix
+++ b/pkgs/development/python-modules/sqltrie/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "iterative";
+    owner = "treeverse";
     repo = "sqltrie";
     tag = version;
     hash = "sha256-sBu82SDOBqlQLONYgQ4eCw6MVFsLIs5/LfevP4cUDTo=";
@@ -35,8 +35,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "DVC's data management subsystem";
-    homepage = "https://github.com/iterative/sqltrie";
-    changelog = "https://github.com/iterative/sqltrie/releases/tag/${version}";
+    homepage = "https://github.com/treeverse/sqltrie";
+    changelog = "https://github.com/treeverse/sqltrie/releases/tag/${version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/starlette-wtf/default.nix b/pkgs/development/python-modules/starlette-wtf/default.nix
index 52f07c7a667c..85a01b352738 100644
--- a/pkgs/development/python-modules/starlette-wtf/default.nix
+++ b/pkgs/development/python-modules/starlette-wtf/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "muicss";
+    owner = "amorey";
     repo = "starlette-wtf";
     tag = version;
     hash = "sha256-88zU2NAsdty2OhHauwQ5+6LazuRDYPoqN9IIipI1t2Q=";
@@ -41,7 +41,7 @@ buildPythonPackage rec {
   meta = {
     description = "Simple tool for integrating Starlette and WTForms";
     changelog = "https://github.com/amorey/starlette-wtf/releases/tag/${version}";
-    homepage = "https://github.com/muicss/starlette-wtf";
+    homepage = "https://github.com/amorey/starlette-wtf";
     license = lib.licenses.mit;
   };
 }
diff --git a/pkgs/development/python-modules/stumpy/default.nix b/pkgs/development/python-modules/stumpy/default.nix
index e3b6cca1a948..f6c457112180 100644
--- a/pkgs/development/python-modules/stumpy/default.nix
+++ b/pkgs/development/python-modules/stumpy/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "TDAmeritrade";
+    owner = "stumpy-dev";
     repo = "stumpy";
     tag = "v${version}";
     hash = "sha256-wBOOYN9UVjc+++lYzgL2+ZqyhLTZOpd5baxYRi2HFJA=";
@@ -59,8 +59,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Library that can be used for a variety of time series data mining tasks";
-    changelog = "https://github.com/TDAmeritrade/stumpy/blob/v${version}/CHANGELOG.md";
-    homepage = "https://github.com/TDAmeritrade/stumpy";
+    changelog = "https://github.com/stumpy-dev/stumpy/blob/v${version}/CHANGELOG.md";
+    homepage = "https://github.com/stumpy-dev/stumpy";
     license = lib.licenses.bsd3;
     maintainers = [ ];
     badPlatforms = [
diff --git a/pkgs/development/python-modules/sumo/default.nix b/pkgs/development/python-modules/sumo/default.nix
index 6eeb3dc2ae6f..47c9275fe664 100644
--- a/pkgs/development/python-modules/sumo/default.nix
+++ b/pkgs/development/python-modules/sumo/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "SMTG-UCL";
+    owner = "SMTG-Bham";
     repo = "sumo";
     tag = "v${version}";
     hash = "sha256-OdoXcdLT/mTkSw/JOrpYjgvUiNLOnBI4avrjrXhzF3U=";
@@ -55,7 +55,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Toolkit for plotting and analysis of ab initio solid-state calculation data";
-    homepage = "https://github.com/SMTG-UCL/sumo";
+    homepage = "https://github.com/SMTG-Bham/sumo";
     changelog = "https://github.com/SMTG-Bham/sumo/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ psyanticy ];
diff --git a/pkgs/development/python-modules/syncedlyrics/default.nix b/pkgs/development/python-modules/syncedlyrics/default.nix
index 95e52aab587c..fe14a2ed04bd 100644
--- a/pkgs/development/python-modules/syncedlyrics/default.nix
+++ b/pkgs/development/python-modules/syncedlyrics/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "rtcq";
+    owner = "moehmeni";
     repo = "syncedlyrics";
     tag = "v${version}";
     hash = "sha256-rKYze8Z7F6cEkpex6UCFUW9+mf2UWT+T86C5COhYQHY=";
@@ -39,8 +39,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Module to get LRC format (synchronized) lyrics";
-    homepage = "https://github.com/rtcq/syncedlyrics";
-    changelog = "https://github.com/rtcq/syncedlyrics/releases/tag/v${version}";
+    homepage = "https://github.com/moehmeni/syncedlyrics";
+    changelog = "https://github.com/moehmeni/syncedlyrics/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "syncedlyrics";
diff --git a/pkgs/development/python-modules/torch-audiomentations/default.nix b/pkgs/development/python-modules/torch-audiomentations/default.nix
index dbfa7cbbb5e2..3f9a20cb0d97 100644
--- a/pkgs/development/python-modules/torch-audiomentations/default.nix
+++ b/pkgs/development/python-modules/torch-audiomentations/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "asteroid-team";
+    owner = "iver56";
     repo = "torch-audiomentations";
     tag = "v${finalAttrs.version}";
     hash = "sha256-5ccVO1ECiIn0q7m8ZLHxqD2fhaXeMDKUEswa49dRTsY=";
@@ -75,8 +75,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Fast audio data augmentation in PyTorch";
-    homepage = "https://github.com/asteroid-team/torch-audiomentations";
-    changelog = "https://github.com/asteroid-team/torch-audiomentations/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/iver56/torch-audiomentations";
+    changelog = "https://github.com/iver56/torch-audiomentations/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ matthewcroughan ];
   };
diff --git a/pkgs/development/python-modules/torchsnapshot/default.nix b/pkgs/development/python-modules/torchsnapshot/default.nix
index a6f3ea38c6ab..db6a58b6a704 100644
--- a/pkgs/development/python-modules/torchsnapshot/default.nix
+++ b/pkgs/development/python-modules/torchsnapshot/default.nix
@@ -29,7 +29,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "pytorch";
+    owner = "meta-pytorch";
     repo = "torchsnapshot";
     tag = finalAttrs.version;
     hash = "sha256-F8OaxLH8BL6MPNLFv1hBuVmeEdnEQ5w2Qny6by1wP6k=";
@@ -81,8 +81,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Performant, memory-efficient checkpointing library for PyTorch applications, designed with large, complex distributed workloads in mind";
-    homepage = "https://github.com/pytorch/torchsnapshot/";
-    changelog = "https://github.com/pytorch/torchsnapshot/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/meta-pytorch/torchsnapshot/";
+    changelog = "https://github.com/meta-pytorch/torchsnapshot/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ GaetanLepage ];
     badPlatforms = [
diff --git a/pkgs/development/python-modules/tree-sitter-language-pack/default.nix b/pkgs/development/python-modules/tree-sitter-language-pack/default.nix
index bb87638eba9b..140d6fc72268 100644
--- a/pkgs/development/python-modules/tree-sitter-language-pack/default.nix
+++ b/pkgs/development/python-modules/tree-sitter-language-pack/default.nix
@@ -15,7 +15,7 @@
 
 let
   parserReleaseUrl =
-    version: "https://github.com/kreuzberg-dev/tree-sitter-language-pack/releases/download/v${version}";
+    version: "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v${version}";
 
   parserBundleSpecs = {
     aarch64-darwin = {
@@ -38,7 +38,7 @@ buildPythonPackage (finalAttrs: {
   version = "1.4.1";
 
   src = fetchFromGitHub {
-    owner = "kreuzberg-dev";
+    owner = "xberg-io";
     repo = "tree-sitter-language-pack";
     tag = "v${finalAttrs.version}";
     hash = "sha256-kN2htitEOo+JF6DCrC4RHmHkZXnUA0fUo2jSbMELQHI=";
@@ -155,8 +155,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Comprehensive collection of tree-sitter language parsers with polyglot bindings";
-    homepage = "https://github.com/kreuzberg-dev/tree-sitter-language-pack";
-    changelog = "https://github.com/kreuzberg-dev/tree-sitter-language-pack/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/xberg-io/tree-sitter-language-pack";
+    changelog = "https://github.com/xberg-io/tree-sitter-language-pack/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ yzx9 ];
     platforms = builtins.attrNames parserBundleSpecs;
diff --git a/pkgs/development/python-modules/trie/default.nix b/pkgs/development/python-modules/trie/default.nix
index 4a8baa0082d9..aea1b5133f2e 100644
--- a/pkgs/development/python-modules/trie/default.nix
+++ b/pkgs/development/python-modules/trie/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "ethereum";
+    owner = "ApeWorX";
     repo = "py-trie";
     tag = "v${version}";
     hash = "sha256-QDywlAyFbQGgkATVifdixlnob4Tmsvr/VZ1rafzWKrU=";
@@ -59,8 +59,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python library which implements the Ethereum Trie structure";
-    homepage = "https://github.com/ethereum/py-trie";
-    changelog = "https://github.com/ethereum/py-trie/blob/v${version}/CHANGELOG.rst";
+    homepage = "https://github.com/ApeWorX/py-trie";
+    changelog = "https://github.com/ApeWorX/py-trie/blob/v${version}/CHANGELOG.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hellwolf ];
   };
diff --git a/pkgs/development/python-modules/trio-websocket/default.nix b/pkgs/development/python-modules/trio-websocket/default.nix
index 876482b7f855..9d8e32b6844b 100644
--- a/pkgs/development/python-modules/trio-websocket/default.nix
+++ b/pkgs/development/python-modules/trio-websocket/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "HyperionGray";
+    owner = "python-trio";
     repo = "trio-websocket";
     rev = version;
     hash = "sha256-TGFf4WUeZDrjp/UiQ9O/GoaK5BRC2aaGZVPfqZ4Ip9I=";
@@ -65,9 +65,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "trio_websocket" ];
 
   meta = {
-    changelog = "https://github.com/HyperionGray/trio-websocket/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/python-trio/trio-websocket/blob/${version}/CHANGELOG.md";
     description = "WebSocket client and server implementation for Python Trio";
-    homepage = "https://github.com/HyperionGray/trio-websocket";
+    homepage = "https://github.com/python-trio/trio-websocket";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/uart-devices/default.nix b/pkgs/development/python-modules/uart-devices/default.nix
index b53c2662aa23..5441a723b1db 100644
--- a/pkgs/development/python-modules/uart-devices/default.nix
+++ b/pkgs/development/python-modules/uart-devices/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "bdraco";
+    owner = "Bluetooth-Devices";
     repo = "uart-devices";
     tag = "v${version}";
     hash = "sha256-vBwQXeXw9y7eETtlC4dcqGytIgrAm7iomnvoaxhl6JI=";
@@ -32,8 +32,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "UART Devices for Linux";
-    homepage = "https://github.com/bdraco/uart-devices";
-    changelog = "https://github.com/bdraco/uart-devices/blob/${src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/Bluetooth-Devices/uart-devices";
+    changelog = "https://github.com/Bluetooth-Devices/uart-devices/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/development/python-modules/ulid-transform/default.nix b/pkgs/development/python-modules/ulid-transform/default.nix
index 9e39b3357452..4854c4d84aed 100644
--- a/pkgs/development/python-modules/ulid-transform/default.nix
+++ b/pkgs/development/python-modules/ulid-transform/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "bdraco";
+    owner = "Bluetooth-Devices";
     repo = "ulid-transform";
     tag = "v${version}";
     hash = "sha256-S9+vP0frNvA4wWZMyLPYq6L/5PmLcyFNdN8NY+IrlzQ=";
@@ -42,8 +42,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Library to create and transform ULIDs";
-    homepage = "https://github.com/bdraco/ulid-transform";
-    changelog = "https://github.com/bdraco/ulid-transform/blob/${src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/Bluetooth-Devices/ulid-transform";
+    changelog = "https://github.com/Bluetooth-Devices/ulid-transform/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/unifi-discovery/default.nix b/pkgs/development/python-modules/unifi-discovery/default.nix
index 03e4520637b8..1cd3cccfc8ae 100644
--- a/pkgs/development/python-modules/unifi-discovery/default.nix
+++ b/pkgs/development/python-modules/unifi-discovery/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "bdraco";
+    owner = "uilibs";
     repo = "unifi-discovery";
     tag = "v${finalAttrs.version}";
     hash = "sha256-nL1liMg7qImY4AXdhvLbLXgZs/S3eypQCSJF5yZldmU=";
@@ -43,8 +43,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Module to discover Unifi devices";
-    homepage = "https://github.com/bdraco/unifi-discovery";
-    changelog = "https://github.com/bdraco/unifi-discovery/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/uilibs/unifi-discovery";
+    changelog = "https://github.com/uilibs/unifi-discovery/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/development/python-modules/uri-template/default.nix b/pkgs/development/python-modules/uri-template/default.nix
index ef5af5271c17..fe3320e76938 100644
--- a/pkgs/development/python-modules/uri-template/default.nix
+++ b/pkgs/development/python-modules/uri-template/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "plinss";
-    repo = "uri_template";
+    repo = "uri-template";
     tag = "v${version}";
     hash = "sha256-38HFFqM6yfpsPrhIpE639ePy/NbLqKw7gbnE3y8sL3w=";
   };
@@ -32,7 +32,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Implementation of RFC 6570 URI Templates";
-    homepage = "https://github.com/plinss/uri_template/";
+    homepage = "https://github.com/plinss/uri-template/";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/urlpy/default.nix b/pkgs/development/python-modules/urlpy/default.nix
index 3964cd352ef2..6ee4f65112f7 100644
--- a/pkgs/development/python-modules/urlpy/default.nix
+++ b/pkgs/development/python-modules/urlpy/default.nix
@@ -11,7 +11,7 @@ buildPythonPackage rec {
   format = "setuptools";
 
   src = fetchFromGitHub {
-    owner = "nexB";
+    owner = "aboutcode-org";
     repo = "urlpy";
     rev = "v${version}";
     hash = "sha256-962jLyx+/GS8wrDPzG2ONnHvtUG5Pqe6l1Z5ml63Cmg=";
@@ -32,7 +32,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Simple URL parsing, canonicalization and equivalence";
-    homepage = "https://github.com/nexB/urlpy";
+    homepage = "https://github.com/aboutcode-org/urlpy";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/uvcclient/default.nix b/pkgs/development/python-modules/uvcclient/default.nix
index 1585ee382b30..cbc096b6ab76 100644
--- a/pkgs/development/python-modules/uvcclient/default.nix
+++ b/pkgs/development/python-modules/uvcclient/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "kk7ds";
+    owner = "uilibs";
     repo = "uvcclient";
     tag = "v${version}";
     hash = "sha256-V7xIvZ9vIXHPpkEeJZ6QedWk+4ZVNwCzj5ffLyixFz4=";
@@ -34,7 +34,7 @@ buildPythonPackage rec {
     changelog = "https://github.com/uilibs/uvcclient/blob/${src.rev}/CHANGELOG.md";
     description = "Client for Ubiquiti's Unifi Camera NVR";
     mainProgram = "uvc";
-    homepage = "https://github.com/kk7ds/uvcclient";
+    homepage = "https://github.com/uilibs/uvcclient";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ hexa ];
   };
diff --git a/pkgs/development/python-modules/uvicorn/default.nix b/pkgs/development/python-modules/uvicorn/default.nix
index 295273d7c4aa..c12cc21886ab 100644
--- a/pkgs/development/python-modules/uvicorn/default.nix
+++ b/pkgs/development/python-modules/uvicorn/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "encode";
+    owner = "Kludex";
     repo = "uvicorn";
     tag = version;
     hash = "sha256-VX5X2BY8eZc93r3zfJFhtz1vuXHvaqWB5rTj7zddSzU=";
diff --git a/pkgs/development/python-modules/vegafusion/default.nix b/pkgs/development/python-modules/vegafusion/default.nix
index 55b9198b3a17..ba98283f30b7 100644
--- a/pkgs/development/python-modules/vegafusion/default.nix
+++ b/pkgs/development/python-modules/vegafusion/default.nix
@@ -34,7 +34,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "hex-inc";
+    owner = "vega";
     repo = "vegafusion";
     tag = "v${version}";
     hash = "sha256-yiECw9WGd+03KFOWa+bwR10gQFqzx4Riy6uw2zwdc3s=";
@@ -106,7 +106,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Core tools for using VegaFusion from Python";
-    homepage = "https://github.com/hex-inc/vegafusion";
+    homepage = "https://github.com/vega/vegafusion";
     license = lib.licenses.bsd3;
     maintainers = with maintainers; [ wariuccio ];
   };
diff --git a/pkgs/development/python-modules/warrant/default.nix b/pkgs/development/python-modules/warrant/default.nix
index 806ba536561c..0d3b6a2385e0 100644
--- a/pkgs/development/python-modules/warrant/default.nix
+++ b/pkgs/development/python-modules/warrant/default.nix
@@ -16,9 +16,9 @@ buildPythonPackage {
   version = "0.6.1";
   pyproject = true;
 
-  # move to fetchPyPi when https://github.com/capless/warrant/issues/97 is fixed
+  # move to fetchPyPi when https://github.com/qwigo/warrant/issues/97 is fixed
   src = fetchFromGitHub {
-    owner = "capless";
+    owner = "qwigo";
     repo = "warrant";
     rev = "ff2e4793d8479e770f2461ef7cbc0c15ee784395";
     hash = "sha256-EZIzAEZqrp4ahegRH/fRr9FVOoAcaFnm6D9cYl5mgz8=";
@@ -27,7 +27,7 @@ buildPythonPackage {
   patches = [
     (fetchpatch {
       name = "fix-pip10-compat.patch";
-      url = "https://github.com/capless/warrant/commit/ae17d17d9888b9218a8facf6f6ad0bf4adae9a12.patch";
+      url = "https://github.com/qwigo/warrant/commit/ae17d17d9888b9218a8facf6f6ad0bf4adae9a12.patch";
       hash = "sha256-7IRvDoqQXUKlUHSmb/f28Y5m+2FULFXAb30O5bCIeNM=";
     })
   ];
@@ -56,7 +56,7 @@ buildPythonPackage {
 
   meta = {
     description = "Python library for using AWS Cognito with support for SRP";
-    homepage = "https://github.com/capless/warrant";
+    homepage = "https://github.com/qwigo/warrant";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ peterhoeg ];
   };
diff --git a/pkgs/development/python-modules/wasserstein/default.nix b/pkgs/development/python-modules/wasserstein/default.nix
index 994b83421a7b..a8ff38ce3d96 100644
--- a/pkgs/development/python-modules/wasserstein/default.nix
+++ b/pkgs/development/python-modules/wasserstein/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   format = "setuptools";
 
   src = fetchFromGitHub {
-    owner = "pkomiske";
+    owner = "thaler-lab";
     repo = "Wasserstein";
     rev = "v${version}";
     hash = "sha256-s9en6XwvO/WPsF7/+SEmGePHZQgl7zLgu5sEn4nD9YE=";
@@ -47,7 +47,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python/C++ library for computing Wasserstein distances efficiently";
-    homepage = "https://github.com/pkomiske/Wasserstein";
+    homepage = "https://github.com/thaler-lab/Wasserstein";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ veprbl ];
   };
diff --git a/pkgs/development/python-modules/web3/default.nix b/pkgs/development/python-modules/web3/default.nix
index 5ce5cd84cc7e..08b0fa28a8d7 100644
--- a/pkgs/development/python-modules/web3/default.nix
+++ b/pkgs/development/python-modules/web3/default.nix
@@ -44,7 +44,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "ethereum";
+    owner = "ApeWorX";
     repo = "web3.py";
     tag = "v${version}";
     hash = "sha256-Dgkmmx4gmVJa4P26X1waaQaKc75COC17OSeJz43EZZ0=";
@@ -52,9 +52,9 @@ buildPythonPackage rec {
 
   patches = [
     # fix Python 3.14, avoid copying itertools.count, which is no longer supported
-    # https://github.com/ethereum/web3.py/pull/3779
+    # https://github.com/ApeWorX/web3.py/pull/3779
     (fetchpatch {
-      url = "https://github.com/ethereum/web3.py/commit/9923ee46cab6a49af4d7bdb3f922c4f8d9670633.patch";
+      url = "https://github.com/ApeWorX/web3.py/commit/9923ee46cab6a49af4d7bdb3f922c4f8d9670633.patch";
       includes = [ "web3/_utils/module_testing/utils.py" ];
       hash = "sha256-N6v3QVDN0fCEWqs34uZ+B18+WXOPoY+Lyk9rIM+btjk=";
     })
diff --git a/pkgs/development/python-modules/webexteamssdk/default.nix b/pkgs/development/python-modules/webexteamssdk/default.nix
index b5858e59eda0..8c44a710322e 100644
--- a/pkgs/development/python-modules/webexteamssdk/default.nix
+++ b/pkgs/development/python-modules/webexteamssdk/default.nix
@@ -16,8 +16,8 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "CiscoDevNet";
-    repo = "webexteamssdk";
+    owner = "WebexCommunity";
+    repo = "WebexPythonSDK";
     tag = "v${version}";
     hash = "sha256-xlkmXl4tVm48drXmkUijv9GNXzJcDnfSKbOMciPIRRo=";
   };
@@ -50,7 +50,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python module for Webex Teams APIs";
-    homepage = "https://github.com/CiscoDevNet/webexteamssdk";
+    homepage = "https://github.com/WebexCommunity/WebexPythonSDK";
     changelog = "https://github.com/WebexCommunity/WebexPythonSDK/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
diff --git a/pkgs/development/python-modules/webrtc-noise-gain/default.nix b/pkgs/development/python-modules/webrtc-noise-gain/default.nix
index 947f43ff1fcb..0113fb9cc736 100644
--- a/pkgs/development/python-modules/webrtc-noise-gain/default.nix
+++ b/pkgs/development/python-modules/webrtc-noise-gain/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "rhasspy";
+    owner = "OHF-Voice";
     repo = "webrtc-noise-gain";
     tag = "v${finalAttrs.version}";
     hash = "sha256-EfMqmtdW7k7DDPWxpOOsnpH9H4ifGQORnNlO+pnoLRk=";
@@ -55,8 +55,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Tiny wrapper around webrtc-audio-processing for noise suppression/auto gain only";
-    homepage = "https://github.com/rhasspy/webrtc-noise-gain";
-    changelog = "https://github.com/rhasspy/webrtc-noise-gain/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/OHF-Voice/webrtc-noise-gain";
+    changelog = "https://github.com/OHF-Voice/webrtc-noise-gain/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hexa ];
   };
diff --git a/pkgs/development/python-modules/websockets/default.nix b/pkgs/development/python-modules/websockets/default.nix
index 856aa1dc7eab..5561d54f1696 100644
--- a/pkgs/development/python-modules/websockets/default.nix
+++ b/pkgs/development/python-modules/websockets/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "aaugustin";
+    owner = "python-websockets";
     repo = "websockets";
     tag = version;
     hash = "sha256-7qY2u0rIHnwQNZtgZ59YOcO2EKCV++/lc9q1BHRdJr0=";
@@ -66,7 +66,7 @@ buildPythonPackage rec {
   meta = {
     description = "WebSocket implementation in Python";
     homepage = "https://websockets.readthedocs.io/";
-    changelog = "https://github.com/aaugustin/websockets/blob/${src.tag}/docs/project/changelog.rst";
+    changelog = "https://github.com/python-websockets/websockets/blob/${src.tag}/docs/project/changelog.rst";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/wheel-filename/default.nix b/pkgs/development/python-modules/wheel-filename/default.nix
index a1de0648a25a..35b2b89d9b26 100644
--- a/pkgs/development/python-modules/wheel-filename/default.nix
+++ b/pkgs/development/python-modules/wheel-filename/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jwodder";
+    owner = "wheelodex";
     repo = "wheel-filename";
     tag = "v${version}";
     hash = "sha256-YlJ3mQoaNY7wiLzADLZuTET5i37e/zn2S7n9dOdcE0E=";
@@ -30,7 +30,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Parse wheel filenames";
-    homepage = "https://github.com/jwodder/wheel-filename";
+    homepage = "https://github.com/wheelodex/wheel-filename";
     changelog = "https://github.com/wheelodex/wheel-filename/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ayazhafiz ];
diff --git a/pkgs/development/python-modules/wheel-inspect/default.nix b/pkgs/development/python-modules/wheel-inspect/default.nix
index f59d16e1709e..7cea898562f2 100644
--- a/pkgs/development/python-modules/wheel-inspect/default.nix
+++ b/pkgs/development/python-modules/wheel-inspect/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jwodder";
+    owner = "wheelodex";
     repo = "wheel-inspect";
     tag = "v${version}";
     hash = "sha256-yECgJLShCLiEyZmw9azNP5lwLeas10AfRu/RVMQGejg=";
@@ -58,7 +58,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Extract information from wheels";
-    homepage = "https://github.com/jwodder/wheel-inspect";
+    homepage = "https://github.com/wheelodex/wheel-inspect";
     changelog = "https://github.com/wheelodex/wheel-inspect/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ayazhafiz ];
diff --git a/pkgs/development/python-modules/wtforms-sqlalchemy/default.nix b/pkgs/development/python-modules/wtforms-sqlalchemy/default.nix
index d60a9aa186e2..fc5eb4e28362 100644
--- a/pkgs/development/python-modules/wtforms-sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/wtforms-sqlalchemy/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "wtforms";
+    owner = "pallets-eco";
     repo = "wtforms-sqlalchemy";
     tag = version;
     hash = "sha256-E2F8lOcgne2yGEyn6g8j3mHr045eOyKu77DFGwWTPkc=";
@@ -37,8 +37,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "WTForms integration for SQLAlchemy";
-    homepage = "https://github.com/wtforms/wtforms-sqlalchemy";
-    changelog = "https://github.com/wtforms/wtforms-sqlalchemy/blob/${src.tag}/CHANGES.rst";
+    homepage = "https://github.com/pallets-eco/wtforms-sqlalchemy";
+    changelog = "https://github.com/pallets-eco/wtforms-sqlalchemy/blob/${src.tag}/CHANGES.rst";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ SuperSandro2000 ];
   };
diff --git a/pkgs/development/python-modules/wtforms/default.nix b/pkgs/development/python-modules/wtforms/default.nix
index a61ddc582b48..5118bac76663 100644
--- a/pkgs/development/python-modules/wtforms/default.nix
+++ b/pkgs/development/python-modules/wtforms/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "wtforms";
+    owner = "pallets-eco";
     repo = "wtforms";
     tag = version;
     hash = "sha256-jwjP/wkk8MdNJbPE8MlkrH4DyR304Ju41nN4lMo3jFs=";
@@ -51,8 +51,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Flexible forms validation and rendering library for Python";
-    homepage = "https://github.com/wtforms/wtforms";
-    changelog = "https://github.com/wtforms/wtforms/blob/${version}/CHANGES.rst";
+    homepage = "https://github.com/pallets-eco/wtforms";
+    changelog = "https://github.com/pallets-eco/wtforms/blob/${version}/CHANGES.rst";
     license = lib.licenses.bsd3;
   };
 }
diff --git a/pkgs/development/python-modules/x-wr-timezone/default.nix b/pkgs/development/python-modules/x-wr-timezone/default.nix
index 32c7b83adef6..65a9d2b507e3 100644
--- a/pkgs/development/python-modules/x-wr-timezone/default.nix
+++ b/pkgs/development/python-modules/x-wr-timezone/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "niccokunzmann";
+    owner = "PyCalendar";
     repo = "x-wr-timezone";
     tag = "v${version}";
     hash = "sha256-Llpe3Z0Yfd0vRgx95D4YVrnNJk0g/VqPuNvtUrUpFk0=";
@@ -48,9 +48,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "x_wr_timezone" ];
 
   meta = {
-    changelog = "https://github.com/niccokunzmann/x-wr-timezone/blob/${src.tag}/README.rst#changelog";
+    changelog = "https://github.com/PyCalendar/x-wr-timezone/blob/${src.tag}/README.rst#changelog";
     description = "Convert calendars using X-WR-TIMEZONE to standard ones";
-    homepage = "https://github.com/niccokunzmann/x-wr-timezone";
+    homepage = "https://github.com/PyCalendar/x-wr-timezone";
     license = lib.licenses.lgpl3Plus;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
diff --git a/pkgs/development/python-modules/yalexs/default.nix b/pkgs/development/python-modules/yalexs/default.nix
index 17cb89ccfa0d..1070ed4277b8 100644
--- a/pkgs/development/python-modules/yalexs/default.nix
+++ b/pkgs/development/python-modules/yalexs/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "bdraco";
+    owner = "Yale-Libs";
     repo = "yalexs";
     tag = "v${finalAttrs.version}";
     hash = "sha256-KJgXxefAkFI6AmIkd6B2O7Iw017UPd/SV7AxV+JOkwM=";
@@ -75,8 +75,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Python API for Yale Access (formerly August) Smart Lock and Doorbell";
-    homepage = "https://github.com/bdraco/yalexs";
-    changelog = "https://github.com/bdraco/yalexs/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/Yale-Libs/yalexs";
+    changelog = "https://github.com/Yale-Libs/yalexs/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/ydata-profiling/default.nix b/pkgs/development/python-modules/ydata-profiling/default.nix
index c8e01825f4a2..450bd1f473b4 100644
--- a/pkgs/development/python-modules/ydata-profiling/default.nix
+++ b/pkgs/development/python-modules/ydata-profiling/default.nix
@@ -42,8 +42,8 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "ydataai";
-    repo = "ydata-profiling";
+    owner = "Data-Centric-AI-Community";
+    repo = "fg-data-profiling";
     tag = "v${finalAttrs.version}";
     hash = "sha256-CNeHsOpFkKvcCWGEholabcsqXJzINUUxFZ7I5bPBoYM=";
   };
@@ -129,7 +129,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Create HTML profiling reports from Pandas DataFrames";
     homepage = "https://ydata-profiling.ydata.ai";
-    changelog = "https://github.com/ydataai/ydata-profiling/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/Data-Centric-AI-Community/fg-data-profiling/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ bcdarwin ];
     mainProgram = "ydata_profiling";
diff --git a/pkgs/development/python-modules/yte/default.nix b/pkgs/development/python-modules/yte/default.nix
index f7965514f798..743a7c67396b 100644
--- a/pkgs/development/python-modules/yte/default.nix
+++ b/pkgs/development/python-modules/yte/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "koesterlab";
+    owner = "yte-template-engine";
     repo = "yte";
     tag = "v${version}";
     hash = "sha256-TpY13HYBZ4qL2W6sPdoM+bpHcEOi0rwubCbFa4zm2I0=";
@@ -44,7 +44,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "YAML template engine with Python expressions";
-    homepage = "https://github.com/koesterlab/yte";
+    homepage = "https://github.com/yte-template-engine/yte";
     changelog = "https://github.com/yte-template-engine/yte/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
diff --git a/pkgs/development/python-modules/zeroconf/default.nix b/pkgs/development/python-modules/zeroconf/default.nix
index f321b9d003cf..325306df8711 100644
--- a/pkgs/development/python-modules/zeroconf/default.nix
+++ b/pkgs/development/python-modules/zeroconf/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jstasiak";
+    owner = "python-zeroconf";
     repo = "python-zeroconf";
     tag = finalAttrs.version;
     hash = "sha256-KDHDVXg1s72iqgPYknp9dHB2oc5jNACdxplxWnPTh6w=";
diff --git a/pkgs/development/python-modules/zipfile2/default.nix b/pkgs/development/python-modules/zipfile2/default.nix
index 44dee171c95c..da90403949e4 100644
--- a/pkgs/development/python-modules/zipfile2/default.nix
+++ b/pkgs/development/python-modules/zipfile2/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "cournape";
+    owner = "itziakos";
     repo = "zipfile2";
     #tag = "v${version}";
     rev = "8823f7253772e5c5811343306a591c00c764c6d0";
@@ -32,7 +32,7 @@ buildPythonPackage {
 
   meta = {
     description = "Backwards-compatible improved zipfile class";
-    homepage = "https://github.com/cournape/zipfile2";
+    homepage = "https://github.com/itziakos/zipfile2";
     license = lib.licenses.psfl;
     maintainers = [ ];
   };

From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] treewide: follow some GitHub redirects for fetchFromGitHub
Date: Sat, 02 May 2026 12:16:12 +0000
Message-ID: <515858.patch.e2863f16b469@nixpkgs.nixlore.dev>
In-Reply-To: <515858@nixpkgs.nixlore.dev>
References: <515858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515858/commits/e2863f16b469b911de1f21a08d8de2e30ebffd91
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generated using https://git.kybe.xyz/2kybe3/nixpkgs-github-redirect

continuation of: #580644
---
 pkgs/development/python-modules/accupy/default.nix     |  4 ++--
 .../development/python-modules/affine-gaps/default.nix |  8 ++++----
 pkgs/development/python-modules/ahocorapy/default.nix  |  6 +++---
 .../python-modules/aiodhcpwatcher/default.nix          |  6 +++---
 .../development/python-modules/aiodiscover/default.nix |  6 +++---
 pkgs/development/python-modules/aiodns/default.nix     |  6 +++---
 .../python-modules/aiohappyeyeballs/default.nix        |  6 +++---
 .../python-modules/aiohttp-fast-zlib/default.nix       |  6 +++---
 pkgs/development/python-modules/aiomqtt/default.nix    |  6 +++---
 .../python-modules/aioslimproto/default.nix            |  6 +++---
 .../python-modules/aiosolaredge/default.nix            |  6 +++---
 .../development/python-modules/airgradient/default.nix |  8 ++++----
 .../python-modules/airthings-ble/default.nix           |  6 +++---
 .../python-modules/airtouch4pyapi/default.nix          |  4 ++--
 pkgs/development/python-modules/altair/default.nix     |  4 ++--
 pkgs/development/python-modules/arpy/default.nix       |  4 ++--
 pkgs/development/python-modules/arrow/default.nix      |  4 ++--
 pkgs/development/python-modules/astroid/default.nix    |  6 +++---
 .../python-modules/async-interrupt/default.nix         |  6 +++---
 .../python-modules/async-timeout/default.nix           |  2 +-
 .../python-modules/asyncinotify/default.nix            |  6 +++---
 pkgs/development/python-modules/audioread/default.nix  |  4 ++--
 .../python-modules/aws-lambda-builders/default.nix     |  4 ++--
 .../development/python-modules/ax-platform/default.nix |  4 ++--
 pkgs/development/python-modules/bdffont/default.nix    |  4 ++--
 .../python-modules/blackrenderer/default.nix           |  6 +++---
 pkgs/development/python-modules/blobfile/default.nix   |  6 +++---
 pkgs/development/python-modules/borb/default.nix       |  4 ++--
 .../python-modules/cachecontrol/default.nix            |  4 ++--
 .../python-modules/cached-ipaddress/default.nix        |  6 +++---
 pkgs/development/python-modules/cachelib/default.nix   |  4 ++--
 pkgs/development/python-modules/captum/default.nix     |  6 +++---
 pkgs/development/python-modules/coffea/default.nix     |  8 ++++----
 pkgs/development/python-modules/commoncode/default.nix |  6 +++---
 .../python-modules/container-inspector/default.nix     |  6 +++---
 .../python-modules/cut-cross-entropy/default.nix       |  4 ++--
 pkgs/development/python-modules/dasbus/default.nix     |  4 ++--
 .../python-modules/dataclass-factory/default.nix       |  6 +++---
 pkgs/development/python-modules/deprecated/default.nix |  4 ++--
 .../python-modules/dj-database-url/default.nix         |  6 +++---
 .../python-modules/django-async-backend/default.nix    |  6 +++---
 .../python-modules/django-auditlog/default.nix         | 10 +++++-----
 .../development/python-modules/django-axes/default.nix |  4 ++--
 .../python-modules/django-debug-toolbar/default.nix    |  4 ++--
 .../python-modules/django-formtools/default.nix        |  8 ++++----
 .../python-modules/django-js-asset/default.nix         |  6 +++---
 .../python-modules/django-mcp-server/default.nix       |  4 ++--
 .../python-modules/django-oauth-toolkit/2.nix          |  6 +++---
 .../python-modules/django-oauth-toolkit/default.nix    |  6 +++---
 .../python-modules/django-pghistory/default.nix        |  4 ++--
 .../python-modules/django-polymorphic/default.nix      |  4 ++--
 .../python-modules/django-rest-knox/default.nix        |  6 +++---
 .../python-modules/django-rest-polymorphic/default.nix |  4 ++--
 .../python-modules/django-simple-history/default.nix   |  6 +++---
 .../python-modules/django-widget-tweaks/default.nix    |  6 +++---
 pkgs/development/python-modules/dlms-cosem/default.nix |  6 +++---
 pkgs/development/python-modules/dlx/default.nix        |  4 ++--
 pkgs/development/python-modules/dm-haiku/default.nix   |  8 ++++----
 pkgs/development/python-modules/dm-sonnet/default.nix  |  4 ++--
 pkgs/development/python-modules/dm-tree/default.nix    |  4 ++--
 pkgs/development/python-modules/dparse2/default.nix    |  6 +++---
 .../python-modules/draftjs-exporter/default.nix        |  6 +++---
 pkgs/development/python-modules/ds-store/default.nix   |  4 ++--
 pkgs/development/python-modules/dvc-data/default.nix   |  6 +++---
 pkgs/development/python-modules/dvc-gdrive/default.nix |  6 +++---
 pkgs/development/python-modules/dvc-hdfs/default.nix   |  6 +++---
 pkgs/development/python-modules/dvc-http/default.nix   |  6 +++---
 .../development/python-modules/dvc-objects/default.nix |  6 +++---
 pkgs/development/python-modules/dvc-render/default.nix |  6 +++---
 .../python-modules/dvc-studio-client/default.nix       |  6 +++---
 pkgs/development/python-modules/dvc-task/default.nix   |  6 +++---
 pkgs/development/python-modules/dvclive/default.nix    |  6 +++---
 .../python-modules/emulated-roku/default.nix           |  4 ++--
 pkgs/development/python-modules/energyflow/default.nix |  2 +-
 .../python-modules/entry-points-txt/default.nix        |  4 ++--
 pkgs/development/python-modules/eradicate/default.nix  |  4 ++--
 pkgs/development/python-modules/eth-abi/default.nix    |  6 +++---
 .../development/python-modules/eth-account/default.nix |  6 +++---
 pkgs/development/python-modules/eth-bloom/default.nix  |  6 +++---
 .../development/python-modules/eth-keyfile/default.nix |  6 +++---
 pkgs/development/python-modules/eth-keys/default.nix   |  6 +++---
 pkgs/development/python-modules/eth-rlp/default.nix    |  4 ++--
 pkgs/development/python-modules/eth-tester/default.nix |  6 +++---
 pkgs/development/python-modules/fairseq/default.nix    |  4 ++--
 pkgs/development/python-modules/fastapi/default.nix    |  2 +-
 pkgs/development/python-modules/fastcore/default.nix   |  6 +++---
 .../python-modules/fastprogress/default.nix            |  4 ++--
 .../python-modules/fingerprints/default.nix            |  4 ++--
 .../python-modules/firecrawl-py/default.nix            |  4 ++--
 .../development/python-modules/flask-admin/default.nix |  6 +++---
 pkgs/development/python-modules/fleep/default.nix      |  4 ++--
 .../python-modules/flowlogs-reader/default.nix         |  6 +++---
 pkgs/development/python-modules/flux-led/default.nix   |  6 +++---
 .../python-modules/fnv-hash-fast/default.nix           |  4 ++--
 .../python-modules/fsspec-xrootd/default.nix           |  6 +++---
 pkgs/development/python-modules/ghapi/default.nix      |  6 +++---
 pkgs/development/python-modules/gmpy/default.nix       |  6 +++---
 pkgs/development/python-modules/gmpy2/default.nix      |  8 ++++----
 .../python-modules/google-generativeai/default.nix     |  8 ++++----
 pkgs/development/python-modules/pycasbin/default.nix   |  8 ++++----
 100 files changed, 269 insertions(+), 269 deletions(-)

diff --git a/pkgs/development/python-modules/accupy/default.nix b/pkgs/development/python-modules/accupy/default.nix
index 1e446f164f46..9d51709b8b1e 100644
--- a/pkgs/development/python-modules/accupy/default.nix
+++ b/pkgs/development/python-modules/accupy/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "nschloe";
+    owner = "sigma-py";
     repo = "accupy";
     rev = version;
     hash = "sha256-xxwLmL/rFgDFQNr8mRBFG1/NArQk9wanelL4Lu7ls2s=";
@@ -77,7 +77,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Accurate sums and dot products for Python";
-    homepage = "https://github.com/nschloe/accupy";
+    homepage = "https://github.com/sigma-py/accupy";
     license = lib.licenses.gpl3Plus;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/affine-gaps/default.nix b/pkgs/development/python-modules/affine-gaps/default.nix
index 1935c5d7f7fa..1e1a93ae4c5c 100644
--- a/pkgs/development/python-modules/affine-gaps/default.nix
+++ b/pkgs/development/python-modules/affine-gaps/default.nix
@@ -16,8 +16,8 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "gata-bio";
-    repo = "affine-gaps";
+    owner = "unum-science";
+    repo = "AffineGaps";
     tag = "v${finalAttrs.version}";
     hash = "sha256-Nbm79gKuCMqcCWQCjk8O2bbnzXBvby6FB/YhzqeDIJw=";
   };
@@ -40,8 +40,8 @@ buildPythonPackage (finalAttrs: {
   enabledTestPaths = [ "test.py" ];
 
   meta = {
-    changelog = "https://github.com/gata-bio/affine-gaps/releases/tag/${finalAttrs.src.tag}";
-    homepage = "https://github.com/gata-bio/affine-gaps";
+    changelog = "https://github.com/unum-science/AffineGaps/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/unum-science/AffineGaps";
     license = lib.licenses.asl20;
     mainProgram = "affine-gaps";
     maintainers = [ lib.maintainers.dotlambda ];
diff --git a/pkgs/development/python-modules/ahocorapy/default.nix b/pkgs/development/python-modules/ahocorapy/default.nix
index c8f1192cd685..02c6cdff3dc7 100644
--- a/pkgs/development/python-modules/ahocorapy/default.nix
+++ b/pkgs/development/python-modules/ahocorapy/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "abusix";
+    owner = "FrederikP";
     repo = "ahocorapy";
     tag = version;
     hash = "sha256-mRSWkWCHjdSq9Rxj+GuflTBHEDRQCBMnKsb6LcbJudo=";
@@ -33,9 +33,9 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/abusix/ahocorapy/blob/${src.tag}/CHANGELOG";
+    changelog = "https://github.com/FrederikP/ahocorapy/blob/${src.tag}/CHANGELOG";
     description = "Pure python Aho-Corasick library";
-    homepage = "https://github.com/abusix/ahocorapy";
+    homepage = "https://github.com/FrederikP/ahocorapy";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
diff --git a/pkgs/development/python-modules/aiodhcpwatcher/default.nix b/pkgs/development/python-modules/aiodhcpwatcher/default.nix
index eacd4d4e0713..16250a34a29e 100644
--- a/pkgs/development/python-modules/aiodhcpwatcher/default.nix
+++ b/pkgs/development/python-modules/aiodhcpwatcher/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "bdraco";
+    owner = "Bluetooth-Devices";
     repo = "aiodhcpwatcher";
     tag = "v${finalAttrs.version}";
     hash = "sha256-a6svFLu0nmVVVVCg/evdmygTPj8VP+mjKTaaZGA0TQk=";
@@ -45,8 +45,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Watch for DHCP packets with asyncio";
-    homepage = "https://github.com/bdraco/aiodhcpwatcher";
-    changelog = "https://github.com/bdraco/aiodhcpwatcher/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/Bluetooth-Devices/aiodhcpwatcher";
+    changelog = "https://github.com/Bluetooth-Devices/aiodhcpwatcher/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ hexa ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/development/python-modules/aiodiscover/default.nix b/pkgs/development/python-modules/aiodiscover/default.nix
index 661190f84bfa..d50d4cc6832b 100644
--- a/pkgs/development/python-modules/aiodiscover/default.nix
+++ b/pkgs/development/python-modules/aiodiscover/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "bdraco";
+    owner = "Bluetooth-Devices";
     repo = "aiodiscover";
     tag = "v${finalAttrs.version}";
     hash = "sha256-yrXy665O9VZ3aWn23QQCJm5USBV0P5aTSsQU5QGIcP8=";
@@ -56,8 +56,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Python module to discover hosts via ARP and PTR lookup";
-    homepage = "https://github.com/bdraco/aiodiscover";
-    changelog = "https://github.com/bdraco/aiodiscover/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/Bluetooth-Devices/aiodiscover";
+    changelog = "https://github.com/Bluetooth-Devices/aiodiscover/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/aiodns/default.nix b/pkgs/development/python-modules/aiodns/default.nix
index 21251500362e..68b9a97964d9 100644
--- a/pkgs/development/python-modules/aiodns/default.nix
+++ b/pkgs/development/python-modules/aiodns/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "saghul";
+    owner = "aio-libs";
     repo = "aiodns";
     tag = "v${finalAttrs.version}";
     hash = "sha256-TLiiSRhZaEbHeyrQPk8uvj10VEttRanYEgkBy7DxH4Y=";
@@ -29,8 +29,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Simple DNS resolver for asyncio";
-    homepage = "https://github.com/saghul/aiodns";
-    changelog = "https://github.com/saghul/aiodns/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/aio-libs/aiodns";
+    changelog = "https://github.com/aio-libs/aiodns/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/aiohappyeyeballs/default.nix b/pkgs/development/python-modules/aiohappyeyeballs/default.nix
index 789d9ae00e67..bc25ba204a70 100644
--- a/pkgs/development/python-modules/aiohappyeyeballs/default.nix
+++ b/pkgs/development/python-modules/aiohappyeyeballs/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "bdraco";
+    owner = "aio-libs";
     repo = "aiohappyeyeballs";
     tag = "v${version}";
     hash = "sha256-smpdmmut4wYekVew13KZXluI71lSUdZriPejUumkLNU=";
@@ -56,8 +56,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Happy Eyeballs for pre-resolved hosts";
-    homepage = "https://github.com/bdraco/aiohappyeyeballs";
-    changelog = "https://github.com/bdraco/aiohappyeyeballs/blob/v${version}/CHANGELOG.md";
+    homepage = "https://github.com/aio-libs/aiohappyeyeballs";
+    changelog = "https://github.com/aio-libs/aiohappyeyeballs/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.psfl;
     maintainers = with lib.maintainers; [
       fab
diff --git a/pkgs/development/python-modules/aiohttp-fast-zlib/default.nix b/pkgs/development/python-modules/aiohttp-fast-zlib/default.nix
index 017a8685c791..4dec5ccd1458 100644
--- a/pkgs/development/python-modules/aiohttp-fast-zlib/default.nix
+++ b/pkgs/development/python-modules/aiohttp-fast-zlib/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "bdraco";
+    owner = "Bluetooth-Devices";
     repo = "aiohttp-fast-zlib";
     tag = "v${version}";
     hash = "sha256-N38eMxxovpBM3n0cb7glKyBQ9GD79uyFxq5L4pKv248=";
@@ -40,8 +40,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Use the fastest installed zlib compatible library with aiohttp";
-    homepage = "https://github.com/bdraco/aiohttp-fast-zlib";
-    changelog = "https://github.com/bdraco/aiohttp-fast-zlib/blob/${src.rev}/CHANGELOG.md";
+    homepage = "https://github.com/Bluetooth-Devices/aiohttp-fast-zlib";
+    changelog = "https://github.com/Bluetooth-Devices/aiohttp-fast-zlib/blob/${src.rev}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/aiomqtt/default.nix b/pkgs/development/python-modules/aiomqtt/default.nix
index efd11cf90476..f206225e0358 100644
--- a/pkgs/development/python-modules/aiomqtt/default.nix
+++ b/pkgs/development/python-modules/aiomqtt/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "sbtinstruments";
+    owner = "empicano";
     repo = "aiomqtt";
     tag = "v${version}";
     hash = "sha256-f9m+mdlSADOixsKymxsKiVxgWF7JBc3kjVU+rOkC+yM=";
@@ -37,8 +37,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Idiomatic asyncio MQTT client, wrapped around paho-mqtt";
-    homepage = "https://github.com/sbtinstruments/aiomqtt";
-    changelog = "https://github.com/sbtinstruments/aiomqtt/blob/${src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/empicano/aiomqtt";
+    changelog = "https://github.com/empicano/aiomqtt/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/aioslimproto/default.nix b/pkgs/development/python-modules/aioslimproto/default.nix
index 5de3c3ac8548..838895d2b43e 100644
--- a/pkgs/development/python-modules/aioslimproto/default.nix
+++ b/pkgs/development/python-modules/aioslimproto/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "home-assistant-libs";
+    owner = "music-assistant";
     repo = "aioslimproto";
     tag = finalAttrs.version;
     hash = "sha256-TSoVQ1AwJSWAwMKfxZC/9lWyCiMo9Fvq9L0fuyUmAMY=";
@@ -40,8 +40,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Module to control Squeezebox players";
-    homepage = "https://github.com/home-assistant-libs/aioslimproto";
-    changelog = "https://github.com/home-assistant-libs/aioslimproto/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/music-assistant/aioslimproto";
+    changelog = "https://github.com/music-assistant/aioslimproto/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/aiosolaredge/default.nix b/pkgs/development/python-modules/aiosolaredge/default.nix
index 661a21d74495..06adef3720b3 100644
--- a/pkgs/development/python-modules/aiosolaredge/default.nix
+++ b/pkgs/development/python-modules/aiosolaredge/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "bdraco";
+    owner = "Solarlibs";
     repo = "aiosolaredge";
     tag = "v${version}";
     hash = "sha256-1RdkYcdhhU+MaP91iJ1tSrL0OlUi6Il1XBXnmRYhC7g=";
@@ -40,9 +40,9 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/bdraco/aiosolaredge/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/Solarlibs/aiosolaredge/blob/${src.tag}/CHANGELOG.md";
     description = "Asyncio SolarEdge API client";
-    homepage = "https://github.com/bdraco/aiosolaredge";
+    homepage = "https://github.com/Solarlibs/aiosolaredge";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
diff --git a/pkgs/development/python-modules/airgradient/default.nix b/pkgs/development/python-modules/airgradient/default.nix
index 4f347b81d2f5..d89ba84820a0 100644
--- a/pkgs/development/python-modules/airgradient/default.nix
+++ b/pkgs/development/python-modules/airgradient/default.nix
@@ -21,8 +21,8 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "airgradienthq";
-    repo = "python-airgradient";
+    owner = "Open-Air-Foundation";
+    repo = "integration-home-assistant-python";
     tag = "v${finalAttrs.version}";
     hash = "sha256-OlCCImVvoDqOA/LiSShCXwQACHw5Hmwc10BXaMz1DD8=";
   };
@@ -50,8 +50,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Module for AirGradient";
-    homepage = "https://github.com/airgradienthq/python-airgradient";
-    changelog = "https://github.com/airgradienthq/python-airgradient/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/Open-Air-Foundation/integration-home-assistant-python";
+    changelog = "https://github.com/Open-Air-Foundation/integration-home-assistant-python/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/airthings-ble/default.nix b/pkgs/development/python-modules/airthings-ble/default.nix
index 24a46372ab24..04773f16c460 100644
--- a/pkgs/development/python-modules/airthings-ble/default.nix
+++ b/pkgs/development/python-modules/airthings-ble/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "vincegio";
+    owner = "Airthings";
     repo = "airthings-ble";
     tag = version;
     hash = "sha256-W9Cy5iOwQKDeyr40w/U4V61YyW7LprS24rxkHZL0OCY=";
@@ -46,8 +46,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Library for Airthings BLE devices";
-    homepage = "https://github.com/vincegio/airthings-ble";
-    changelog = "https://github.com/vincegio/airthings-ble/releases/tag/${src.tag}";
+    homepage = "https://github.com/Airthings/airthings-ble";
+    changelog = "https://github.com/Airthings/airthings-ble/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/airtouch4pyapi/default.nix b/pkgs/development/python-modules/airtouch4pyapi/default.nix
index 44f65b2b9b92..24f9504919cc 100644
--- a/pkgs/development/python-modules/airtouch4pyapi/default.nix
+++ b/pkgs/development/python-modules/airtouch4pyapi/default.nix
@@ -11,7 +11,7 @@ buildPythonPackage rec {
   format = "setuptools";
 
   src = fetchFromGitHub {
-    owner = "LonePurpleWolf";
+    owner = "samsinnamon";
     repo = "airtouch4pyapi";
     tag = "v${version}";
     hash = "sha256-RiRwebumidn0nijL/e9J74ZYx0DASi1up5BTNxYoGEA=";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python API for Airtouch 4 controllers";
-    homepage = "https://github.com/LonePurpleWolf/airtouch4pyapi";
+    homepage = "https://github.com/samsinnamon/airtouch4pyapi";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/altair/default.nix b/pkgs/development/python-modules/altair/default.nix
index 233064e6cff0..328c8d6e41a4 100644
--- a/pkgs/development/python-modules/altair/default.nix
+++ b/pkgs/development/python-modules/altair/default.nix
@@ -36,7 +36,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "altair-viz";
+    owner = "vega";
     repo = "altair";
     tag = "v${finalAttrs.version}";
     hash = "sha256-6507I+4ItjZezbprKn4r/oeaS1U7CF8+JKkHRmDC8js=";
@@ -114,7 +114,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Declarative statistical visualization library for Python";
     homepage = "https://altair-viz.github.io";
-    downloadPage = "https://github.com/altair-viz/altair";
+    downloadPage = "https://github.com/vega/altair";
     changelog = "https://altair-viz.github.io/releases/changes.html";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
diff --git a/pkgs/development/python-modules/arpy/default.nix b/pkgs/development/python-modules/arpy/default.nix
index 00c2a71be2d8..f3d2c2f62acc 100644
--- a/pkgs/development/python-modules/arpy/default.nix
+++ b/pkgs/development/python-modules/arpy/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "viraptor";
+    owner = "onekey-sec";
     repo = "arpy";
     tag = finalAttrs.version;
     hash = "sha256-jD1XJJhcpJymn0CwZ65U06xLKm1JjHffmx/umEO7a5s=";
@@ -26,7 +26,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Library for accessing the archive files and reading the contents";
-    homepage = "https://github.com/viraptor/arpy";
+    homepage = "https://github.com/onekey-sec/arpy";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ thornycrackers ];
   };
diff --git a/pkgs/development/python-modules/arrow/default.nix b/pkgs/development/python-modules/arrow/default.nix
index f8238e5641ab..0a6ca3f70cfe 100644
--- a/pkgs/development/python-modules/arrow/default.nix
+++ b/pkgs/development/python-modules/arrow/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "crsmithdev";
+    owner = "arrow-py";
     repo = "arrow";
     tag = finalAttrs.version;
     hash = "sha256-nK78Lo+7eitB+RS7BZkM+BNudviirAowc4a1uQdLC0w=";
@@ -49,7 +49,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     changelog = "https://github.com/arrow-py/arrow/releases/tag/${finalAttrs.src.tag}";
     description = "Python library for date manipulation";
-    homepage = "https://github.com/crsmithdev/arrow";
+    homepage = "https://github.com/arrow-py/arrow";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ thoughtpolice ];
   };
diff --git a/pkgs/development/python-modules/astroid/default.nix b/pkgs/development/python-modules/astroid/default.nix
index 23957f31892e..cc0ac48b78a1 100644
--- a/pkgs/development/python-modules/astroid/default.nix
+++ b/pkgs/development/python-modules/astroid/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "PyCQA";
+    owner = "pylint-dev";
     repo = "astroid";
     tag = "v${finalAttrs.version}";
     hash = "sha256-PwKGAk9tiQzxWydEREg0l0cF4J56SNRwhGRCVjmRoCo=";
@@ -42,9 +42,9 @@ buildPythonPackage (finalAttrs: {
   };
 
   meta = {
-    changelog = "https://github.com/PyCQA/astroid/blob/${finalAttrs.src.tag}/ChangeLog";
+    changelog = "https://github.com/pylint-dev/astroid/blob/${finalAttrs.src.tag}/ChangeLog";
     description = "Abstract syntax tree for Python with inference support";
-    homepage = "https://github.com/PyCQA/astroid";
+    homepage = "https://github.com/pylint-dev/astroid";
     license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
diff --git a/pkgs/development/python-modules/async-interrupt/default.nix b/pkgs/development/python-modules/async-interrupt/default.nix
index bc6b2a8a8888..080909339409 100644
--- a/pkgs/development/python-modules/async-interrupt/default.nix
+++ b/pkgs/development/python-modules/async-interrupt/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "bdraco";
+    owner = "Bluetooth-Devices";
     repo = "async_interrupt";
     tag = "v${version}";
     hash = "sha256-M0ftyHstBP7+6M2b6yV33mSuO4B8QF3ixRvNJ/WeSEA=";
@@ -32,8 +32,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Context manager to raise an exception when a future is done";
-    homepage = "https://github.com/bdraco/async_interrupt";
-    changelog = "https://github.com/bdraco/async_interrupt/blob/${src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/Bluetooth-Devices/async_interrupt";
+    changelog = "https://github.com/Bluetooth-Devices/async_interrupt/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/async-timeout/default.nix b/pkgs/development/python-modules/async-timeout/default.nix
index f11b021587bd..35bbcb74ea6b 100644
--- a/pkgs/development/python-modules/async-timeout/default.nix
+++ b/pkgs/development/python-modules/async-timeout/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "aio-libs";
+    owner = "aio-libs-abandoned";
     repo = "async-timeout";
     tag = "v${version}";
     hash = "sha256-lsSoIv2SnAJbv7V1eRognjv0cCQONwJMlb6fum9wQ/s=";
diff --git a/pkgs/development/python-modules/asyncinotify/default.nix b/pkgs/development/python-modules/asyncinotify/default.nix
index 1161fee3e85c..dd5776e4efe1 100644
--- a/pkgs/development/python-modules/asyncinotify/default.nix
+++ b/pkgs/development/python-modules/asyncinotify/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "absperf";
+    owner = "ProCern";
     repo = "asyncinotify";
     tag = "v${version}";
     hash = "sha256-NncqHS6JK9OYv/155PXYi0Sg4oX7p0WAGZ9wnvoYlgE=";
@@ -32,8 +32,8 @@ buildPythonPackage rec {
       "aarch64-darwin"
     ];
     description = "Module for inotify";
-    homepage = "https://github.com/absperf/asyncinotify/";
-    changelog = "https://github.com/absperf/asyncinotify/releases/tag/${src.tag}";
+    homepage = "https://github.com/ProCern/asyncinotify/";
+    changelog = "https://github.com/ProCern/asyncinotify/releases/tag/${src.tag}";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ cynerd ];
   };
diff --git a/pkgs/development/python-modules/audioread/default.nix b/pkgs/development/python-modules/audioread/default.nix
index fffd8d21c87c..53828b405fba 100644
--- a/pkgs/development/python-modules/audioread/default.nix
+++ b/pkgs/development/python-modules/audioread/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "sampsyo";
+    owner = "beetbox";
     repo = "audioread";
     tag = "v${finalAttrs.version}";
     hash = "sha256-QvgwjUGuzeHH69YAdZdImjMT+9t4YxAukbuZKk0lBro=";
@@ -35,7 +35,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Cross-platform audio decoding";
-    homepage = "https://github.com/sampsyo/audioread";
+    homepage = "https://github.com/beetbox/audioread";
     license = lib.licenses.mit;
   };
 })
diff --git a/pkgs/development/python-modules/aws-lambda-builders/default.nix b/pkgs/development/python-modules/aws-lambda-builders/default.nix
index 21d108a035ab..db6cb7858732 100644
--- a/pkgs/development/python-modules/aws-lambda-builders/default.nix
+++ b/pkgs/development/python-modules/aws-lambda-builders/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "awslabs";
+    owner = "aws";
     repo = "aws-lambda-builders";
     tag = "v${version}";
     hash = "sha256-NdVZrc6996dlV0jSWuZH/dLQdJnXO+BQb8hk3G0oXmw=";
@@ -72,7 +72,7 @@ buildPythonPackage rec {
   meta = {
     description = "Tool to compile, build and package AWS Lambda functions";
     mainProgram = "lambda-builders";
-    homepage = "https://github.com/awslabs/aws-lambda-builders";
+    homepage = "https://github.com/aws/aws-lambda-builders";
     changelog = "https://github.com/aws/aws-lambda-builders/releases/tag/${src.tag}";
     longDescription = ''
       Lambda Builders is a Python library to compile, build and package
diff --git a/pkgs/development/python-modules/ax-platform/default.nix b/pkgs/development/python-modules/ax-platform/default.nix
index e5381b7a7ed8..eed0827319df 100644
--- a/pkgs/development/python-modules/ax-platform/default.nix
+++ b/pkgs/development/python-modules/ax-platform/default.nix
@@ -36,7 +36,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "facebook";
+    owner = "meta";
     repo = "ax";
     tag = finalAttrs.version;
     hash = "sha256-8Q/p74rzMAciNUjaTJtf6duslc3TXT7MIjcHt2sffqI=";
@@ -136,7 +136,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Platform for understanding, managing, deploying, and automating adaptive experiments";
     homepage = "https://ax.dev/";
-    changelog = "https://github.com/facebook/Ax/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/meta/Ax/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ veprbl ];
   };
diff --git a/pkgs/development/python-modules/bdffont/default.nix b/pkgs/development/python-modules/bdffont/default.nix
index 1e9bf986991f..de82cae40ead 100644
--- a/pkgs/development/python-modules/bdffont/default.nix
+++ b/pkgs/development/python-modules/bdffont/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "TakWolf";
-    repo = "bdffont";
+    repo = "bdffont-python";
     tag = finalAttrs.version;
     hash = "sha256-Dwma4KvHFJd1DsdB2fAbfRipZJWkY0tjlSzgaCVD58o=";
   };
@@ -25,7 +25,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "bdffont" ];
 
   meta = {
-    homepage = "https://github.com/TakWolf/bdffont";
+    homepage = "https://github.com/TakWolf/bdffont-python";
     description = "Library for manipulating Glyph Bitmap Distribution Format (BDF) Fonts";
     platforms = lib.platforms.all;
     license = lib.licenses.mit;
diff --git a/pkgs/development/python-modules/blackrenderer/default.nix b/pkgs/development/python-modules/blackrenderer/default.nix
index fadd6cc4134c..bbea03c3a01e 100644
--- a/pkgs/development/python-modules/blackrenderer/default.nix
+++ b/pkgs/development/python-modules/blackrenderer/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "BlackFoundryCom";
+    owner = "fontra";
     repo = "black-renderer";
     tag = "v${version}";
     hash = "sha256-6mC+JSg0u2hwi7SDFHBoUYCu8sYisWSCOuaTtc0FXi4=";
@@ -54,8 +54,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Renderer for OpenType COLR fonts, with multiple backends";
-    homepage = "https://github.com/BlackFoundryCom/black-renderer";
-    changelog = "https://github.com/BlackFoundryCom/black-renderer/releases/tag/v${version}";
+    homepage = "https://github.com/fontra/black-renderer";
+    changelog = "https://github.com/fontra/black-renderer/releases/tag/v${version}";
     license = lib.licenses.asl20;
     mainProgram = "blackrenderer";
     maintainers = with lib.maintainers; [ jopejoe1 ];
diff --git a/pkgs/development/python-modules/blobfile/default.nix b/pkgs/development/python-modules/blobfile/default.nix
index d13e57f46867..678b8e0c14cb 100644
--- a/pkgs/development/python-modules/blobfile/default.nix
+++ b/pkgs/development/python-modules/blobfile/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "christopher-hesse";
+    owner = "blobfile";
     repo = "blobfile";
     tag = "v${finalAttrs.version}";
     hash = "sha256-6WECMS05upC+M81EtOlEs1K3NKD/z073PqutA/OCMiE=";
@@ -37,8 +37,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Read Google Cloud Storage, Azure Blobs, and local paths with the same interface";
-    homepage = "https://github.com/christopher-hesse/blobfile";
-    changelog = "https://github.com/christopher-hesse/blobfile/blob/${finalAttrs.src.tag}/CHANGES.md";
+    homepage = "https://github.com/blobfile/blobfile";
+    changelog = "https://github.com/blobfile/blobfile/blob/${finalAttrs.src.tag}/CHANGES.md";
     license = lib.licenses.unlicense;
     maintainers = with lib.maintainers; [ happysalada ];
   };
diff --git a/pkgs/development/python-modules/borb/default.nix b/pkgs/development/python-modules/borb/default.nix
index 50763b2cf450..24f3fee31969 100644
--- a/pkgs/development/python-modules/borb/default.nix
+++ b/pkgs/development/python-modules/borb/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jorisschellekens";
+    owner = "borb-pdf";
     repo = "borb";
     tag = "v${version}";
     hash = "sha256-p9tVG2Pvqk5uDXdeB+7F71w3h4/zut+htlm4p+qqfWA=";
@@ -72,7 +72,7 @@ buildPythonPackage rec {
   meta = {
     description = "Library for reading, creating and manipulating PDF files in Python";
     homepage = "https://borbpdf.com/";
-    changelog = "https://github.com/jorisschellekens/borb/releases/tag/${src.tag}";
+    changelog = "https://github.com/borb-pdf/borb/releases/tag/${src.tag}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ getchoo ];
   };
diff --git a/pkgs/development/python-modules/cachecontrol/default.nix b/pkgs/development/python-modules/cachecontrol/default.nix
index d0dfe72e90c1..30a305ac2db9 100644
--- a/pkgs/development/python-modules/cachecontrol/default.nix
+++ b/pkgs/development/python-modules/cachecontrol/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitHub {
-    owner = "ionrock";
+    owner = "psf";
     repo = "cachecontrol";
     tag = "v${version}";
     hash = "sha256-627SqJocVOO0AfI8vswPqOr15MA/Lx7RLAdRAXzWu84=";
@@ -53,7 +53,7 @@ buildPythonPackage rec {
   meta = {
     description = "Httplib2 caching for requests";
     mainProgram = "doesitcache";
-    homepage = "https://github.com/ionrock/cachecontrol";
+    homepage = "https://github.com/psf/cachecontrol";
     changelog = "https://github.com/psf/cachecontrol/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ dotlambda ];
diff --git a/pkgs/development/python-modules/cached-ipaddress/default.nix b/pkgs/development/python-modules/cached-ipaddress/default.nix
index 9ceac5ab6c9d..5276632ea440 100644
--- a/pkgs/development/python-modules/cached-ipaddress/default.nix
+++ b/pkgs/development/python-modules/cached-ipaddress/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "bdraco";
+    owner = "Bluetooth-Devices";
     repo = "cached-ipaddress";
     tag = "v${finalAttrs.version}";
     hash = "sha256-+A1kMD1L2K+dAWrZJ96qJpx0udRGMWbWApyWtMrE7lk=";
@@ -41,8 +41,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Cache construction of ipaddress objects";
-    homepage = "https://github.com/bdraco/cached-ipaddress";
-    changelog = "https://github.com/bdraco/cached-ipaddress/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/Bluetooth-Devices/cached-ipaddress";
+    changelog = "https://github.com/Bluetooth-Devices/cached-ipaddress/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/cachelib/default.nix b/pkgs/development/python-modules/cachelib/default.nix
index 854a40d22ce1..015195b7bd86 100644
--- a/pkgs/development/python-modules/cachelib/default.nix
+++ b/pkgs/development/python-modules/cachelib/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "pallets";
+    owner = "pallets-eco";
     repo = "cachelib";
     tag = finalAttrs.version;
     hash = "sha256-egAg0X4xpbvtiAXU6Cu/IIs8/GJAy5i73gLIkdnvOmc=";
@@ -56,7 +56,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Collection of cache libraries in the same API interface";
-    homepage = "https://github.com/pallets/cachelib";
+    homepage = "https://github.com/pallets-eco/cachelib";
     changelog = "https://github.com/pallets-eco/cachelib/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = [ ];
diff --git a/pkgs/development/python-modules/captum/default.nix b/pkgs/development/python-modules/captum/default.nix
index 73ded35f5d8e..01d2df7ee2d6 100644
--- a/pkgs/development/python-modules/captum/default.nix
+++ b/pkgs/development/python-modules/captum/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   src = fetchFromGitHub {
-    owner = "pytorch";
+    owner = "meta-pytorch";
     repo = "captum";
     tag = "v${version}";
     hash = "sha256-WuKbMYZPHWaTYYhVseSSkwXQk9LBzGuWfmneDw9V2hg=";
@@ -59,7 +59,7 @@ buildPythonPackage rec {
       "tests/attr/test_data_parallel.py"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # Issue reported upstream at https://github.com/pytorch/captum/issues/1447
+      # Issue reported upstream at https://github.com/meta-pytorch/captum/issues/1447
       "tests/concept/test_tcav.py"
     ];
 
@@ -71,7 +71,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Model interpretability and understanding for PyTorch";
-    homepage = "https://github.com/pytorch/captum";
+    homepage = "https://github.com/meta-pytorch/captum";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/coffea/default.nix b/pkgs/development/python-modules/coffea/default.nix
index cb43e37c715d..2261c75d2c83 100644
--- a/pkgs/development/python-modules/coffea/default.nix
+++ b/pkgs/development/python-modules/coffea/default.nix
@@ -48,7 +48,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "CoffeaTeam";
+    owner = "scikit-hep";
     repo = "coffea";
     tag = "v${finalAttrs.version}";
     hash = "sha256-zVcTAlL4Wl6oUm2VOmX0zBgsHbEyI93RNQwf4NBhE9s=";
@@ -99,7 +99,7 @@ buildPythonPackage (finalAttrs: {
 
   disabledTests = [
     # Requires internet access
-    # https://github.com/CoffeaTeam/coffea/issues/1094
+    # https://github.com/scikit-hep/coffea/issues/1094
     "test_lumimask"
 
     # Flaky: FileNotFoundError: [Errno 2] No such file or directory
@@ -112,8 +112,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Basic tools and wrappers for enabling not-too-alien syntax when running columnar Collider HEP analysis";
-    homepage = "https://github.com/CoffeaTeam/coffea";
-    changelog = "https://github.com/CoffeaTeam/coffea/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/scikit-hep/coffea";
+    changelog = "https://github.com/scikit-hep/coffea/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ veprbl ];
   };
diff --git a/pkgs/development/python-modules/commoncode/default.nix b/pkgs/development/python-modules/commoncode/default.nix
index 7a8482db6ec4..f1ed3a8774b5 100644
--- a/pkgs/development/python-modules/commoncode/default.nix
+++ b/pkgs/development/python-modules/commoncode/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "nexB";
+    owner = "aboutcode-org";
     repo = "commoncode";
     tag = "v${finalAttrs.version}";
     hash = "sha256-A2FE+qhLQahuAtptP3hCnIUgh7j61Wf02avO6DM0b5E=";
@@ -65,8 +65,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Set of common utilities, originally split from ScanCode";
-    homepage = "https://github.com/nexB/commoncode";
-    changelog = "https://github.com/nexB/commoncode/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
+    homepage = "https://github.com/aboutcode-org/commoncode";
+    changelog = "https://github.com/aboutcode-org/commoncode/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/container-inspector/default.nix b/pkgs/development/python-modules/container-inspector/default.nix
index 900b61320bc5..85d2297688cd 100644
--- a/pkgs/development/python-modules/container-inspector/default.nix
+++ b/pkgs/development/python-modules/container-inspector/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "nexB";
+    owner = "aboutcode-org";
     repo = "container-inspector";
     tag = "v${finalAttrs.version}";
     hash = "sha256-uwfqPh4e5zNO0K5rKZ2pxgOkX/KF9pzCsKdYbQuw9MA=";
@@ -39,8 +39,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Suite of analysis utilities and command line tools for container images";
-    homepage = "https://github.com/nexB/container-inspector";
-    changelog = "https://github.com/nexB/container-inspector/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/aboutcode-org/container-inspector";
+    changelog = "https://github.com/aboutcode-org/container-inspector/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/cut-cross-entropy/default.nix b/pkgs/development/python-modules/cut-cross-entropy/default.nix
index 6b7ecf81b715..31604fb35e89 100644
--- a/pkgs/development/python-modules/cut-cross-entropy/default.nix
+++ b/pkgs/development/python-modules/cut-cross-entropy/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage {
   # The `ml-cross-entropy` Pypi comes from a third-party.
   # Apple recommends installing from the repo's main branch directly
   src = fetchFromGitHub {
-    owner = "apple";
+    owner = "apple-aiml-research";
     repo = "ml-cross-entropy";
     rev = "b19a424ed30a05b8261cfa84d83b2601a9454c67"; # no tags
     hash = "sha256-AwUqKiI7XjEOZ7ofjQCOsqvxHyTFD4RZ70odPyxxntc=";
@@ -75,7 +75,7 @@ buildPythonPackage {
 
   meta = {
     description = "Memory-efficient cross-entropy loss implementation using Cut Cross-Entropy (CCE)";
-    homepage = "https://github.com/apple/ml-cross-entropy";
+    homepage = "https://github.com/apple-aiml-research/ml-cross-entropy";
     license = lib.licenses.aml;
     maintainers = with lib.maintainers; [ hoh ];
   };
diff --git a/pkgs/development/python-modules/dasbus/default.nix b/pkgs/development/python-modules/dasbus/default.nix
index 09c5ec513268..271c8bb63de2 100644
--- a/pkgs/development/python-modules/dasbus/default.nix
+++ b/pkgs/development/python-modules/dasbus/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "rhinstaller";
+    owner = "dasbus-project";
     repo = "dasbus";
     rev = "64b6b4d9e37cd7e0cbf4a7bf75faa7cdbd01086d";
     hash = "sha256-TmhhDrfpP+nUErAd7dUb+RtGBRtWwn3bYOoIqa0VRoc=";
@@ -37,7 +37,7 @@ buildPythonPackage {
   ];
 
   meta = {
-    homepage = "https://github.com/rhinstaller/dasbus";
+    homepage = "https://github.com/dasbus-project/dasbus";
     description = "DBus library in Python3";
     license = lib.licenses.lgpl21Only;
     maintainers = with lib.maintainers; [ moni ];
diff --git a/pkgs/development/python-modules/dataclass-factory/default.nix b/pkgs/development/python-modules/dataclass-factory/default.nix
index 2a8b542ca99f..453d7ed0f43c 100644
--- a/pkgs/development/python-modules/dataclass-factory/default.nix
+++ b/pkgs/development/python-modules/dataclass-factory/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "reagento";
-    repo = "dataclass-factory";
+    repo = "adaptix";
     rev = version;
     hash = "sha256-0BIWgyAV1hJzFX4xYFqswvQi5F1Ce+V9FKSmNYuJfZM=";
   };
@@ -38,8 +38,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Modern way to convert python dataclasses or other objects to and from more common types like dicts or json-like structures";
-    homepage = "https://github.com/reagento/dataclass-factory";
-    changelog = "https://github.com/reagento/dataclass-factory/releases/tag/${src.rev}";
+    homepage = "https://github.com/reagento/adaptix";
+    changelog = "https://github.com/reagento/adaptix/releases/tag/${src.rev}";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/deprecated/default.nix b/pkgs/development/python-modules/deprecated/default.nix
index 4dce3b873c78..75cee0e68284 100644
--- a/pkgs/development/python-modules/deprecated/default.nix
+++ b/pkgs/development/python-modules/deprecated/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   src = fetchFromGitHub {
-    owner = "tantale";
+    owner = "laurent-laporte-pro";
     repo = "deprecated";
     tag = "v${finalAttrs.version}";
     hash = "sha256-1mB9aRZOsaW7Mqcu1SWIYTusQ7MlMvUucdTyfu++Nx8=";
@@ -44,7 +44,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     changelog = "https://github.com/laurent-laporte-pro/deprecated/releases/tag/${finalAttrs.src.tag}";
-    homepage = "https://github.com/tantale/deprecated";
+    homepage = "https://github.com/laurent-laporte-pro/deprecated";
     description = "Python @deprecated decorator to deprecate old python classes, functions or methods";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ tilpner ];
diff --git a/pkgs/development/python-modules/dj-database-url/default.nix b/pkgs/development/python-modules/dj-database-url/default.nix
index 4aeefadffb1b..4c3cf7b923ed 100644
--- a/pkgs/development/python-modules/dj-database-url/default.nix
+++ b/pkgs/development/python-modules/dj-database-url/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jazzband";
+    owner = "django-commons";
     repo = "dj-database-url";
     tag = "v${version}";
     hash = "sha256-d9wkxe7xJSTufc2La4W/etPAaW6YF47y0IqPa5YWknY=";
@@ -35,8 +35,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Use Database URLs in your Django Application";
-    homepage = "https://github.com/jazzband/dj-database-url";
-    changelog = "https://github.com/jazzband/dj-database-url/blob/${src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/django-commons/dj-database-url";
+    changelog = "https://github.com/django-commons/dj-database-url/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.bsd2;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/django-async-backend/default.nix b/pkgs/development/python-modules/django-async-backend/default.nix
index 88dde3cc1d6e..1b7255ab157b 100644
--- a/pkgs/development/python-modules/django-async-backend/default.nix
+++ b/pkgs/development/python-modules/django-async-backend/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "Arfey";
+    owner = "django-async";
     repo = "django-async-backend";
     tag = "v${version}";
     hash = "sha256-pfcqTtyV37bZFSZaRcFIt9cgR8XZ7PDijVC18lMziRU=";
@@ -66,8 +66,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "True async Django ORM and PostgreSQL backend with connection pooling and async transactions";
-    homepage = "https://github.com/Arfey/django-async-backend";
-    changelog = "https://github.com/Arfey/django-async-backend/releases/tag/${src.tag}";
+    homepage = "https://github.com/django-async/django-async-backend";
+    changelog = "https://github.com/django-async/django-async-backend/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ SuperSandro2000 ];
     broken = lib.versionOlder (lib.versions.major django.version) "6";
diff --git a/pkgs/development/python-modules/django-auditlog/default.nix b/pkgs/development/python-modules/django-auditlog/default.nix
index 4266d96ba71c..5a7881e0a02b 100644
--- a/pkgs/development/python-modules/django-auditlog/default.nix
+++ b/pkgs/development/python-modules/django-auditlog/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jazzband";
+    owner = "django-commons";
     repo = "django-auditlog";
     tag = "v${version}";
     hash = "sha256-/IOzMGRR8EP/AGP7fcqwP4GeSKXPwE6NF6AZmiF1+lA=";
@@ -52,7 +52,7 @@ buildPythonPackage rec {
 
     cd auditlog_tests
     # strip escape codes otherwise tests fail
-    # see https://github.com/jazzband/django-auditlog/issues/644
+    # see https://github.com/django-commons/django-auditlog/issues/644
     TEST_DB_USER=$PGUSER \
     TEST_DB_HOST=$PGHOST \
     ${python.interpreter} ./manage.py test | cat
@@ -64,10 +64,10 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "auditlog" ];
 
   meta = {
-    changelog = "https://github.com/jazzband/django-auditlog/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/django-commons/django-auditlog/blob/${src.tag}/CHANGELOG.md";
     description = "Django app that keeps a log of changes made to an object";
-    homepage = "https://github.com/jazzband/django-auditlog";
-    downloadPage = "https://github.com/jazzband/django-auditlog";
+    homepage = "https://github.com/django-commons/django-auditlog";
+    downloadPage = "https://github.com/django-commons/django-auditlog";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ leona ];
   };
diff --git a/pkgs/development/python-modules/django-axes/default.nix b/pkgs/development/python-modules/django-axes/default.nix
index 23a9f61ad356..4341ae6f1afb 100644
--- a/pkgs/development/python-modules/django-axes/default.nix
+++ b/pkgs/development/python-modules/django-axes/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jazzband";
+    owner = "django-commons";
     repo = "django-axes";
     tag = version;
     hash = "sha256-jH/A3ZuuBI/S9xZ1VmOoB/8NnxSa5NgnSzY9N02GmD0=";
@@ -39,7 +39,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Keep track of failed login attempts in Django-powered sites";
-    homepage = "https://github.com/jazzband/django-axes";
+    homepage = "https://github.com/django-commons/django-axes";
     maintainers = with lib.maintainers; [ sikmir ];
     license = lib.licenses.mit;
   };
diff --git a/pkgs/development/python-modules/django-debug-toolbar/default.nix b/pkgs/development/python-modules/django-debug-toolbar/default.nix
index b9e76e9d78d1..8f8bb77efe9b 100644
--- a/pkgs/development/python-modules/django-debug-toolbar/default.nix
+++ b/pkgs/development/python-modules/django-debug-toolbar/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jazzband";
+    owner = "django-commons";
     repo = "django-debug-toolbar";
     tag = version;
     hash = "sha256-OwMul+wGKLU9LwybsCtqV51lp/CQvexP0TWJSg8E3iQ=";
@@ -64,7 +64,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Configurable set of panels that display debug information about the current request/response";
-    homepage = "https://github.com/jazzband/django-debug-toolbar";
+    homepage = "https://github.com/django-commons/django-debug-toolbar";
     changelog = "https://django-debug-toolbar.readthedocs.io/en/latest/changes.html";
     license = lib.licenses.bsd3;
     maintainers = [ ];
diff --git a/pkgs/development/python-modules/django-formtools/default.nix b/pkgs/development/python-modules/django-formtools/default.nix
index 653ec7e7fc6e..da100fc543a3 100644
--- a/pkgs/development/python-modules/django-formtools/default.nix
+++ b/pkgs/development/python-modules/django-formtools/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jazzband";
+    owner = "django-commons";
     repo = "django-formtools";
     tag = finalAttrs.version;
     hash = "sha256-/985+Q2o3BoxxicyDFTYl4m4++d/4Vc+y5qQFpUc9RM=";
@@ -42,7 +42,7 @@ buildPythonPackage (finalAttrs: {
     "TestStorage"
   ]
   ++ lib.optionals (lib.versionAtLeast django.version "6.1") [
-    # https://github.com/jazzband/django-formtools/issues/303
+    # https://github.com/django-commons/django-formtools/issues/303
     "test_manipulated_cookie"
   ];
 
@@ -50,8 +50,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "High-level abstractions for Django forms";
-    homepage = "https://github.com/jazzband/django-formtools";
-    changelog = "https://github.com/jazzband/django-formtools/blob/${finalAttrs.src.tag}/docs/changelog.rst";
+    homepage = "https://github.com/django-commons/django-formtools";
+    changelog = "https://github.com/django-commons/django-formtools/blob/${finalAttrs.src.tag}/docs/changelog.rst";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/django-js-asset/default.nix b/pkgs/development/python-modules/django-js-asset/default.nix
index aafbc960d93d..12c6499b033f 100644
--- a/pkgs/development/python-modules/django-js-asset/default.nix
+++ b/pkgs/development/python-modules/django-js-asset/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "matthiask";
+    owner = "feincms";
     repo = "django-js-asset";
     tag = version;
     hash = "sha256-DGaVoscW76sLqP7E1goKgzphIk1tyqeW3B5ZCoCyGtM=";
@@ -36,9 +36,9 @@ buildPythonPackage rec {
   '';
 
   meta = {
-    changelog = "https://github.com/matthiask/django-js-asset/blob/${version}/CHANGELOG.rst";
+    changelog = "https://github.com/feincms/django-js-asset/blob/${version}/CHANGELOG.rst";
     description = "Script tag with additional attributes for django.forms.Media";
-    homepage = "https://github.com/matthiask/django-js-asset";
+    homepage = "https://github.com/feincms/django-js-asset";
     maintainers = with lib.maintainers; [ hexa ];
     license = lib.licenses.bsd3;
   };
diff --git a/pkgs/development/python-modules/django-mcp-server/default.nix b/pkgs/development/python-modules/django-mcp-server/default.nix
index 10154a74ae9a..d90cd91a005d 100644
--- a/pkgs/development/python-modules/django-mcp-server/default.nix
+++ b/pkgs/development/python-modules/django-mcp-server/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "omarbenhamid";
+    owner = "gts360";
     repo = "django-mcp-server";
     tag = "v${version}";
     hash = "sha256-HR4AzeDT/oWJe/exsV5AqwSebJPGT/vlzuk3qTgVb/M=";
@@ -44,7 +44,7 @@ buildPythonPackage rec {
   meta = {
     broken = lib.versionAtLeast mcp.version "2";
     description = "Django MCP Server implementation";
-    homepage = "https://github.com/omarbenhamid/django-mcp-server";
+    homepage = "https://github.com/gts360/django-mcp-server";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mrmebelman ];
   };
diff --git a/pkgs/development/python-modules/django-oauth-toolkit/2.nix b/pkgs/development/python-modules/django-oauth-toolkit/2.nix
index 2606c4514c02..3803e4498e54 100644
--- a/pkgs/development/python-modules/django-oauth-toolkit/2.nix
+++ b/pkgs/development/python-modules/django-oauth-toolkit/2.nix
@@ -26,7 +26,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jazzband";
+    owner = "django-oauth";
     repo = "django-oauth-toolkit";
     tag = finalAttrs.version;
     hash = "sha256-oGg5MD9p4PSUVkt5pGLwjAF4SHHf4Aqr+/3FsuFaybY=";
@@ -64,8 +64,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "OAuth2 goodies for the Djangonauts";
-    homepage = "https://github.com/jazzband/django-oauth-toolkit";
-    changelog = "https://github.com/jazzband/django-oauth-toolkit/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/django-oauth/django-oauth-toolkit";
+    changelog = "https://github.com/django-oauth/django-oauth-toolkit/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.bsd2;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/django-oauth-toolkit/default.nix b/pkgs/development/python-modules/django-oauth-toolkit/default.nix
index 48a990eaf6f8..f58ab7ac79b4 100644
--- a/pkgs/development/python-modules/django-oauth-toolkit/default.nix
+++ b/pkgs/development/python-modules/django-oauth-toolkit/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jazzband";
+    owner = "django-oauth";
     repo = "django-oauth-toolkit";
     tag = finalAttrs.version;
     hash = "sha256-UsnfGOyVk5w0grG6cTgMmfo+HyrZtsER338YobLyk08=";
@@ -70,8 +70,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "OAuth2 goodies for the Djangonauts";
-    homepage = "https://github.com/jazzband/django-oauth-toolkit";
-    changelog = "https://github.com/jazzband/django-oauth-toolkit/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/django-oauth/django-oauth-toolkit";
+    changelog = "https://github.com/django-oauth/django-oauth-toolkit/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.bsd2;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/django-pghistory/default.nix b/pkgs/development/python-modules/django-pghistory/default.nix
index 55dba9bed81b..bf3adb6f350a 100644
--- a/pkgs/development/python-modules/django-pghistory/default.nix
+++ b/pkgs/development/python-modules/django-pghistory/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "Opus10";
+    owner = "AmbitionEng";
     repo = "django-pghistory";
     tag = version;
     hash = "sha256-YW2zcLSE3AALtyBe9KGMQpkF/HOvF90TW2ffmzj8u9o=";
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "pghistory" ];
 
   meta = {
-    changelog = "https://github.com/Opus10/django-pghistory/releases/tag/${src.tag}";
+    changelog = "https://github.com/AmbitionEng/django-pghistory/releases/tag/${src.tag}";
     description = "History tracking for Django and Postgres";
     homepage = "https://django-pghistory.readthedocs.io";
     maintainers = with lib.maintainers; [ pyrox0 ];
diff --git a/pkgs/development/python-modules/django-polymorphic/default.nix b/pkgs/development/python-modules/django-polymorphic/default.nix
index 9e64db47993c..3a6ca7937201 100644
--- a/pkgs/development/python-modules/django-polymorphic/default.nix
+++ b/pkgs/development/python-modules/django-polymorphic/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "django-polymorphic";
+    owner = "django-commons";
     repo = "django-polymorphic";
     tag = "v${version}";
     hash = "sha256-8MZrQErWWd4GiNaIEnGvj4jONGFzsi3bu5NervF4AnE=";
@@ -47,7 +47,7 @@ buildPythonPackage rec {
 
   meta = {
     changelog = "https://github.com/jazzband/django-polymorphic/releases/tag/${src.tag}";
-    homepage = "https://github.com/django-polymorphic/django-polymorphic";
+    homepage = "https://github.com/django-commons/django-polymorphic";
     description = "Improved Django model inheritance with automatic downcasting";
     license = lib.licenses.bsd3;
     maintainers = [ ];
diff --git a/pkgs/development/python-modules/django-rest-knox/default.nix b/pkgs/development/python-modules/django-rest-knox/default.nix
index cf1231855f71..5620a9855a01 100644
--- a/pkgs/development/python-modules/django-rest-knox/default.nix
+++ b/pkgs/development/python-modules/django-rest-knox/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jazzband";
+    owner = "django-commons";
     repo = "django-rest-knox";
     tag = finalAttrs.version;
     hash = "sha256-YK2dD2QAnrgDqWy506afRnEbnla4VT8RFV4Rg0BRjEY=";
@@ -43,8 +43,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Authentication module for Django REST Framework";
-    homepage = "https://github.com/jazzband/django-rest-knox";
-    changelog = "https://github.com/jazzband/django-rest-knox/blob/${finalAttrs.version}/CHANGELOG.md";
+    homepage = "https://github.com/django-commons/django-rest-knox";
+    changelog = "https://github.com/django-commons/django-rest-knox/blob/${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ darshancode2005 ];
   };
diff --git a/pkgs/development/python-modules/django-rest-polymorphic/default.nix b/pkgs/development/python-modules/django-rest-polymorphic/default.nix
index 13b2fdca3865..b90d843093ae 100644
--- a/pkgs/development/python-modules/django-rest-polymorphic/default.nix
+++ b/pkgs/development/python-modules/django-rest-polymorphic/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage {
   format = "setuptools";
 
   src = fetchFromGitHub {
-    owner = "apirobot";
+    owner = "denisorehovsky";
     repo = "django-rest-polymorphic";
     # https://github.com/denisorehovsky/django-rest-polymorphic/issues/42
     rev = "9d920eb91ef13144094426f9ebc0ca80247c0fe3";
@@ -41,7 +41,7 @@ buildPythonPackage {
 
   meta = {
     description = "Polymorphic serializers for Django REST Framework";
-    homepage = "https://github.com/apirobot/django-rest-polymorphic";
+    homepage = "https://github.com/denisorehovsky/django-rest-polymorphic";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/django-simple-history/default.nix b/pkgs/development/python-modules/django-simple-history/default.nix
index 2c2c7e05cc40..af2b673d5ff7 100644
--- a/pkgs/development/python-modules/django-simple-history/default.nix
+++ b/pkgs/development/python-modules/django-simple-history/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jazzband";
+    owner = "django-commons";
     repo = "django-simple-history";
     tag = version;
     hash = "sha256-pTWorV++YSr/oIdcShrJTBUFfn5ekJ29rNn6ltDhN5Q=";
@@ -39,8 +39,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Module to store Django model state on every create/update/delete";
-    homepage = "https://github.com/jazzband/django-simple-history/";
-    changelog = "https://github.com/jazzband/django-simple-history/releases/tag/${src.tag}";
+    homepage = "https://github.com/django-commons/django-simple-history/";
+    changelog = "https://github.com/django-commons/django-simple-history/releases/tag/${src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ derdennisop ];
   };
diff --git a/pkgs/development/python-modules/django-widget-tweaks/default.nix b/pkgs/development/python-modules/django-widget-tweaks/default.nix
index 3fec9f9fc3bd..2941e9838669 100644
--- a/pkgs/development/python-modules/django-widget-tweaks/default.nix
+++ b/pkgs/development/python-modules/django-widget-tweaks/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jazzband";
+    owner = "django-commons";
     repo = "django-widget-tweaks";
     tag = version;
     hash = "sha256-ymjBuNGfndUwQdBU2xnc9CA51oOaEPA+RaAspJMKQ04=";
@@ -30,8 +30,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Tweak the form field rendering in templates, not in python-level form definitions";
-    homepage = "https://github.com/jazzband/django-widget-tweaks";
-    changelog = "https://github.com/jazzband/django-widget-tweaks/blob/${src.tag}/CHANGES.rst";
+    homepage = "https://github.com/django-commons/django-widget-tweaks";
+    changelog = "https://github.com/django-commons/django-widget-tweaks/blob/${src.tag}/CHANGES.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ maxxk ];
   };
diff --git a/pkgs/development/python-modules/dlms-cosem/default.nix b/pkgs/development/python-modules/dlms-cosem/default.nix
index 1f7e5bee54bb..408d723802a2 100644
--- a/pkgs/development/python-modules/dlms-cosem/default.nix
+++ b/pkgs/development/python-modules/dlms-cosem/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "pwitab";
+    owner = "u9n";
     repo = "dlms-cosem";
     tag = version;
     hash = "sha256-ZsF+GUVG9bZNZE5daROQJIZZgqpjAkB/bFyre2oGu+E=";
@@ -48,8 +48,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python module to parse DLMS/COSEM";
-    homepage = "https://github.com/pwitab/dlms-cosem";
-    changelog = "https://github.com/pwitab/dlms-cosem/blob/${src.tag}/HISTORY.md";
+    homepage = "https://github.com/u9n/dlms-cosem";
+    changelog = "https://github.com/u9n/dlms-cosem/blob/${src.tag}/HISTORY.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/dlx/default.nix b/pkgs/development/python-modules/dlx/default.nix
index 252a86a07ea1..117ee10c37c9 100644
--- a/pkgs/development/python-modules/dlx/default.nix
+++ b/pkgs/development/python-modules/dlx/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage {
   # untagged releases
   src = fetchFromGitHub {
     owner = "sraaphorst";
-    repo = "dlx_python";
+    repo = "dlx-python";
     rev = "02d1ed534df60513095633da07e67a6593b9e9b4";
     hash = "sha256-E5bdXwybaahHdjEEIgemp7FRTwm34zSzN73y6xddzTA=";
   };
@@ -28,7 +28,7 @@ buildPythonPackage {
 
   meta = {
     description = "Implementation of Donald Knuth's Dancing Links algorithm";
-    homepage = "https://github.com/sraaphorst/dlx_python";
+    homepage = "https://github.com/sraaphorst/dlx-python";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/dm-haiku/default.nix b/pkgs/development/python-modules/dm-haiku/default.nix
index 1b4f444fe47c..cdfaa965ce33 100644
--- a/pkgs/development/python-modules/dm-haiku/default.nix
+++ b/pkgs/development/python-modules/dm-haiku/default.nix
@@ -40,13 +40,13 @@ buildPythonPackage (finalAttrs: {
   __srtructuredAttrs = true;
 
   src = fetchFromGitHub {
-    owner = "deepmind";
+    owner = "google-deepmind";
     repo = "dm-haiku";
     tag = "v${finalAttrs.version}";
     hash = "sha256-CXEMEuQY6VyQ3Ahn1vYYN6slyqABSbIBeJuxJTPapvw=";
   };
 
-  # https://github.com/deepmind/dm-haiku/pull/672
+  # https://github.com/google-deepmind/dm-haiku/pull/672
   postPatch = ''
     substituteInPlace setup.py \
       --replace-fail \
@@ -96,7 +96,7 @@ buildPythonPackage (finalAttrs: {
     # unregistered operation 'vhlo.composite_v2' found in dialect ('vhlo') that does not allow unknown operations
     "JaxToTfTest"
 
-    # See https://github.com/deepmind/dm-haiku/issues/366.
+    # See https://github.com/google-deepmind/dm-haiku/issues/366.
     "test_jit_Recurrent"
 
     # Assertion errors
@@ -143,7 +143,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Haiku is a simple neural network library for JAX developed by some of the authors of Sonnet";
-    homepage = "https://github.com/deepmind/dm-haiku";
+    homepage = "https://github.com/google-deepmind/dm-haiku";
     changelog = "https://github.com/google-deepmind/dm-haiku/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ ndl ];
diff --git a/pkgs/development/python-modules/dm-sonnet/default.nix b/pkgs/development/python-modules/dm-sonnet/default.nix
index a113283d5591..ea133cb33a0b 100644
--- a/pkgs/development/python-modules/dm-sonnet/default.nix
+++ b/pkgs/development/python-modules/dm-sonnet/default.nix
@@ -29,7 +29,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "deepmind";
+    owner = "google-deepmind";
     repo = "sonnet";
     tag = "v${version}";
     hash = "sha256-WkloUbqSyPG3cbLG8ktsjdluACkCbUZ7t6rYWst8rs8=";
@@ -89,7 +89,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Library for building neural networks in TensorFlow";
-    homepage = "https://github.com/deepmind/sonnet";
+    homepage = "https://github.com/google-deepmind/sonnet";
     changelog = "https://github.com/google-deepmind/sonnet/releases/tag/v${version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ onny ];
diff --git a/pkgs/development/python-modules/dm-tree/default.nix b/pkgs/development/python-modules/dm-tree/default.nix
index e6d6f3c25105..016a70799523 100644
--- a/pkgs/development/python-modules/dm-tree/default.nix
+++ b/pkgs/development/python-modules/dm-tree/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "deepmind";
+    owner = "google-deepmind";
     repo = "tree";
     tag = finalAttrs.version;
     hash = "sha256-L1DOwgJriFoS0rf6g+f3qcw94Q/ia4N6kZ1ai6F/Qng=";
@@ -68,7 +68,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Python library for working with nested data structures";
-    homepage = "https://github.com/deepmind/tree";
+    homepage = "https://github.com/google-deepmind/tree";
     changelog = "https://github.com/google-deepmind/tree/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
diff --git a/pkgs/development/python-modules/dparse2/default.nix b/pkgs/development/python-modules/dparse2/default.nix
index d6ee8725415c..3488d5d7c41d 100644
--- a/pkgs/development/python-modules/dparse2/default.nix
+++ b/pkgs/development/python-modules/dparse2/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   format = "setuptools";
 
   src = fetchFromGitHub {
-    owner = "nexB";
+    owner = "aboutcode-org";
     repo = "dparse2";
     tag = version;
     hash = "sha256-JUTL+SVf1RRIXQqwFR7MnExsgGseSiO0a5YzzcqdXHw=";
@@ -37,8 +37,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Module to parse Python dependency files";
-    homepage = "https://github.com/nexB/dparse2";
-    changelog = "https://github.com/nexB/dparse2/blob/${version}/CHANGELOG.rst";
+    homepage = "https://github.com/aboutcode-org/dparse2";
+    changelog = "https://github.com/aboutcode-org/dparse2/blob/${version}/CHANGELOG.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/draftjs-exporter/default.nix b/pkgs/development/python-modules/draftjs-exporter/default.nix
index e925a2173587..26364a64b960 100644
--- a/pkgs/development/python-modules/draftjs-exporter/default.nix
+++ b/pkgs/development/python-modules/draftjs-exporter/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     repo = "draftjs_exporter";
-    owner = "springload";
+    owner = "wagtail";
     tag = "v${version}";
     hash = "sha256-AR8CK75UdtEThE68WSE6DFSqryI509GTW1fBl1SL29w=";
   };
@@ -42,8 +42,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Library to convert Draft.js ContentState to HTML";
-    homepage = "https://github.com/springload/draftjs_exporter";
-    changelog = "https://github.com/springload/draftjs_exporter/blob/${src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/wagtail/draftjs_exporter";
+    changelog = "https://github.com/wagtail/draftjs_exporter/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sephi ];
   };
diff --git a/pkgs/development/python-modules/ds-store/default.nix b/pkgs/development/python-modules/ds-store/default.nix
index e98e3f479cc3..eae36ca46e3e 100644
--- a/pkgs/development/python-modules/ds-store/default.nix
+++ b/pkgs/development/python-modules/ds-store/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "al45tair";
+    owner = "dmgbuild";
     repo = "ds_store";
     tag = "v${version}";
     hash = "sha256-UqBZ6w9y+eOQ+OdhXJReT4GwaxEbrGFvmUQMrNyBdjU=";
@@ -33,7 +33,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "ds_store" ];
 
   meta = {
-    homepage = "https://github.com/al45tair/ds_store";
+    homepage = "https://github.com/dmgbuild/ds_store";
     description = "Manipulate Finder .DS_Store files from Python";
     mainProgram = "ds_store";
     license = lib.licenses.mit;
diff --git a/pkgs/development/python-modules/dvc-data/default.nix b/pkgs/development/python-modules/dvc-data/default.nix
index 65df794ae3b1..aab1ce4a693d 100644
--- a/pkgs/development/python-modules/dvc-data/default.nix
+++ b/pkgs/development/python-modules/dvc-data/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage (finalAttrs: {
   disabled = pythonOlder "3.12";
 
   src = fetchFromGitHub {
-    owner = "iterative";
+    owner = "treeverse";
     repo = "dvc-data";
     tag = finalAttrs.version;
     hash = "sha256-0kEbkauFT2cVEuFUyKYtA37Vh/cn3O5H0PdEPsl9Bkk=";
@@ -50,8 +50,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "DVC's data management subsystem";
-    homepage = "https://github.com/iterative/dvc-data";
-    changelog = "https://github.com/iterative/dvc-data/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/treeverse/dvc-data";
+    changelog = "https://github.com/treeverse/dvc-data/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "dvc-data";
diff --git a/pkgs/development/python-modules/dvc-gdrive/default.nix b/pkgs/development/python-modules/dvc-gdrive/default.nix
index b8c4dbcf6061..116c85c3774c 100644
--- a/pkgs/development/python-modules/dvc-gdrive/default.nix
+++ b/pkgs/development/python-modules/dvc-gdrive/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "iterative";
+    owner = "treeverse";
     repo = "dvc-gdrive";
     tag = finalAttrs.version;
     hash = "sha256-oqHSMmwfR24ydJlpXGI3cCxIlF0BwNdgje5zKa0c7FA=";
@@ -37,8 +37,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Google Drive plugin for DVC";
-    homepage = "https://github.com/iterative/dvc-gdrive";
-    changelog = "https://github.com/iterative/dvc-gdrive/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/treeverse/dvc-gdrive";
+    changelog = "https://github.com/treeverse/dvc-gdrive/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/dvc-hdfs/default.nix b/pkgs/development/python-modules/dvc-hdfs/default.nix
index 0aedb3a6691f..a821a7369e1a 100644
--- a/pkgs/development/python-modules/dvc-hdfs/default.nix
+++ b/pkgs/development/python-modules/dvc-hdfs/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "iterative";
+    owner = "treeverse";
     repo = "dvc-hdfs";
     tag = finalAttrs.version;
     hash = "sha256-Bo8+El5GC7iyT8SxaJquWFG29BOeilmEMDtTG+RkDGI=";
@@ -38,8 +38,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "HDFS/WebHDFS plugin for dvc";
-    homepage = "https://github.com/iterative/dvc-hdfs";
-    changelog = "https://github.com/iterative/dvc-hdfs/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/treeverse/dvc-hdfs";
+    changelog = "https://github.com/treeverse/dvc-hdfs/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/dvc-http/default.nix b/pkgs/development/python-modules/dvc-http/default.nix
index 812acb9228a4..b9cf82f84da7 100644
--- a/pkgs/development/python-modules/dvc-http/default.nix
+++ b/pkgs/development/python-modules/dvc-http/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "iterative";
+    owner = "treeverse";
     repo = "dvc-http";
     tag = finalAttrs.version;
     hash = "sha256-ru/hOFv/RcS/7SBpTJU8xFxdllmaiH4dV1ouS6GGKkY=";
@@ -42,8 +42,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "HTTP plugin for dvc";
-    homepage = "https://github.com/iterative/dvc-http";
-    changelog = "https://github.com/iterative/dvc-http/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/treeverse/dvc-http";
+    changelog = "https://github.com/treeverse/dvc-http/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/dvc-objects/default.nix b/pkgs/development/python-modules/dvc-objects/default.nix
index 7d5dcdd27705..a80d854d93d2 100644
--- a/pkgs/development/python-modules/dvc-objects/default.nix
+++ b/pkgs/development/python-modules/dvc-objects/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "iterative";
+    owner = "treeverse";
     repo = "dvc-objects";
     tag = version;
     hash = "sha256-COrHD7RtmShdC7YWFc+S3xi/Xxt+Afrj3vaCLfE8t28=";
@@ -49,8 +49,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Library for DVC objects";
-    homepage = "https://github.com/iterative/dvc-objects";
-    changelog = "https://github.com/iterative/dvc-objects/releases/tag/${src.tag}";
+    homepage = "https://github.com/treeverse/dvc-objects";
+    changelog = "https://github.com/treeverse/dvc-objects/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/dvc-render/default.nix b/pkgs/development/python-modules/dvc-render/default.nix
index ef572d0909e3..7a35f3318dc6 100644
--- a/pkgs/development/python-modules/dvc-render/default.nix
+++ b/pkgs/development/python-modules/dvc-render/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "iterative";
+    owner = "treeverse";
     repo = "dvc-render";
     tag = finalAttrs.version;
     hash = "sha256-V4QVZu4PSOW9poT6YUWbgTjJpIJ8YUtGDAE4Ijgm5Ac=";
@@ -57,8 +57,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Library for rendering DVC plots";
-    homepage = "https://github.com/iterative/dvc-render";
-    changelog = "https://github.com/iterative/dvc-render/releases/tag/${finalAttrs.version}";
+    homepage = "https://github.com/treeverse/dvc-render";
+    changelog = "https://github.com/treeverse/dvc-render/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/dvc-studio-client/default.nix b/pkgs/development/python-modules/dvc-studio-client/default.nix
index 31e6673e9b59..b1e283b0488e 100644
--- a/pkgs/development/python-modules/dvc-studio-client/default.nix
+++ b/pkgs/development/python-modules/dvc-studio-client/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "iterative";
+    owner = "treeverse";
     repo = "dvc-studio-client";
     tag = version;
     hash = "sha256-Zc6DQ/memnEwxHkSMPi1/fLBgvinqaMpWSOBfAI4sUk=";
@@ -37,8 +37,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Library to post data from DVC/DVCLive to Iterative Studio";
-    homepage = "https://github.com/iterative/dvc-studio-client";
-    changelog = "https://github.com/iterative/dvc-studio-client/releases/tag/${src.tag}";
+    homepage = "https://github.com/treeverse/dvc-studio-client";
+    changelog = "https://github.com/treeverse/dvc-studio-client/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
   };
 }
diff --git a/pkgs/development/python-modules/dvc-task/default.nix b/pkgs/development/python-modules/dvc-task/default.nix
index e838e5f41a4e..1dab9b29c669 100644
--- a/pkgs/development/python-modules/dvc-task/default.nix
+++ b/pkgs/development/python-modules/dvc-task/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "iterative";
+    owner = "treeverse";
     repo = "dvc-task";
     tag = finalAttrs.version;
     hash = "sha256-bRQJLncxCigYPEtlvKjUtKqhcBkB7erEtoJQ30yGamE=";
@@ -56,8 +56,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Celery task queue used in DVC";
-    homepage = "https://github.com/iterative/dvc-task";
-    changelog = "https://github.com/iterative/dvc-task/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/treeverse/dvc-task";
+    changelog = "https://github.com/treeverse/dvc-task/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/dvclive/default.nix b/pkgs/development/python-modules/dvclive/default.nix
index 900434d31081..04aa5e432cb3 100644
--- a/pkgs/development/python-modules/dvclive/default.nix
+++ b/pkgs/development/python-modules/dvclive/default.nix
@@ -45,7 +45,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "iterative";
+    owner = "treeverse";
     repo = "dvclive";
     tag = version;
     hash = "sha256-jjYglvXPtwPJEp2Qo309QeRLYooUmsDhO1Dc1S3OjQg=";
@@ -122,8 +122,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Library for logging machine learning metrics and other metadata in simple file formats";
-    homepage = "https://github.com/iterative/dvclive";
-    changelog = "https://github.com/iterative/dvclive/releases/tag/${src.tag}";
+    homepage = "https://github.com/treeverse/dvclive";
+    changelog = "https://github.com/treeverse/dvclive/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/emulated-roku/default.nix b/pkgs/development/python-modules/emulated-roku/default.nix
index 0854add08ed6..6d0d45a273ac 100644
--- a/pkgs/development/python-modules/emulated-roku/default.nix
+++ b/pkgs/development/python-modules/emulated-roku/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "mindigmarton";
+    owner = "martonperei";
     repo = "emulated_roku";
     tag = version;
     hash = "sha256-KwDEajkrEEgobORetM/rROMDLZvw9AJmmr1jmXAJJbk=";
@@ -30,7 +30,7 @@ buildPythonPackage rec {
   meta = {
     changelog = "https://github.com/martonperei/emulated_roku/releases/tag/${src.tag}";
     description = "Library to emulate a roku server to serve as a proxy for remotes such as Harmony";
-    homepage = "https://github.com/mindigmarton/emulated_roku";
+    homepage = "https://github.com/martonperei/emulated_roku";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
diff --git a/pkgs/development/python-modules/energyflow/default.nix b/pkgs/development/python-modules/energyflow/default.nix
index 79cca7ae1c49..611754a2c74d 100644
--- a/pkgs/development/python-modules/energyflow/default.nix
+++ b/pkgs/development/python-modules/energyflow/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "pkomiske";
+    owner = "thaler-lab";
     repo = "EnergyFlow";
     tag = "v${finalAttrs.version}";
     hash = "sha256-4RzhpeOOty8IaVGByHD+PyeaeWgR7ZF98mSCJYoM9wY=";
diff --git a/pkgs/development/python-modules/entry-points-txt/default.nix b/pkgs/development/python-modules/entry-points-txt/default.nix
index f0274f997831..e205c8e1aaac 100644
--- a/pkgs/development/python-modules/entry-points-txt/default.nix
+++ b/pkgs/development/python-modules/entry-points-txt/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jwodder";
+    owner = "wheelodex";
     repo = "entry-points-txt";
     tag = "v${version}";
     hash = "sha256-8oGK7aIDgXkCLh/d38hWzfF367KhmggG2s820D2r/EA=";
@@ -30,7 +30,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Read & write entry_points.txt files";
-    homepage = "https://github.com/jwodder/entry-points-txt";
+    homepage = "https://github.com/wheelodex/entry-points-txt";
     changelog = "https://github.com/wheelodex/entry-points-txt/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ayazhafiz ];
diff --git a/pkgs/development/python-modules/eradicate/default.nix b/pkgs/development/python-modules/eradicate/default.nix
index 92863b1f92c4..f9a2fbed7d79 100644
--- a/pkgs/development/python-modules/eradicate/default.nix
+++ b/pkgs/development/python-modules/eradicate/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "wemake-services";
+    owner = "PyCQA";
     repo = "eradicate";
     tag = version;
     hash = "sha256-D9V9PQ3HVmShmPgTInOJaVmujy1fQyQn6qYn/Pa0kMg=";
@@ -30,7 +30,7 @@ buildPythonPackage rec {
     description = "Library to remove commented-out code from Python files";
     mainProgram = "eradicate";
     homepage = "https://github.com/myint/eradicate";
-    changelog = "https://github.com/wemake-services/eradicate/releases/tag/${src.tag}";
+    changelog = "https://github.com/PyCQA/eradicate/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mmlb ];
   };
diff --git a/pkgs/development/python-modules/eth-abi/default.nix b/pkgs/development/python-modules/eth-abi/default.nix
index 4350c0851aab..48f6f19f5db6 100644
--- a/pkgs/development/python-modules/eth-abi/default.nix
+++ b/pkgs/development/python-modules/eth-abi/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "ethereum";
+    owner = "ApeWorX";
     repo = "eth-abi";
     tag = "v${version}";
     hash = "sha256-/tyGm/lH72oZEKfTd25t+k0y3TuAZQg+hUABT4YCP2g=";
@@ -55,8 +55,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Ethereum ABI utilities";
-    homepage = "https://github.com/ethereum/eth-abi";
-    changelog = "https://github.com/ethereum/eth-abi/blob/v${version}/docs/release_notes.rst";
+    homepage = "https://github.com/ApeWorX/eth-abi";
+    changelog = "https://github.com/ApeWorX/eth-abi/blob/v${version}/docs/release_notes.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hellwolf ];
   };
diff --git a/pkgs/development/python-modules/eth-account/default.nix b/pkgs/development/python-modules/eth-account/default.nix
index 43b996fa24ce..d6f858becdef 100644
--- a/pkgs/development/python-modules/eth-account/default.nix
+++ b/pkgs/development/python-modules/eth-account/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "ethereum";
+    owner = "ApeWorX";
     repo = "eth-account";
     tag = "v${version}";
     hash = "sha256-Ipz2zIKCpIzKBtX0UZnvpKZeTUcDPbGTzMgmcJC/4qs=";
@@ -79,8 +79,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Account abstraction library for web3.py";
-    homepage = "https://github.com/ethereum/eth-account";
-    changelog = "https://github.com/ethereum/eth-account/blob/v${version}/docs/release_notes.rst";
+    homepage = "https://github.com/ApeWorX/eth-account";
+    changelog = "https://github.com/ApeWorX/eth-account/blob/v${version}/docs/release_notes.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hellwolf ];
   };
diff --git a/pkgs/development/python-modules/eth-bloom/default.nix b/pkgs/development/python-modules/eth-bloom/default.nix
index c1283a0a2540..59328434f820 100644
--- a/pkgs/development/python-modules/eth-bloom/default.nix
+++ b/pkgs/development/python-modules/eth-bloom/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "ethereum";
+    owner = "ApeWorX";
     repo = "eth-bloom";
     tag = "v${version}";
     hash = "sha256-WrBLFICPyb+1bIitHZ172A1p1VYqLR75YfJ5/IBqDr8=";
@@ -43,8 +43,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Implementation of the Ethereum bloom filter";
-    homepage = "https://github.com/ethereum/eth-bloom";
-    changelog = "https://github.com/ethereum/eth-bloom/blob/v${version}/CHANGELOG.rst";
+    homepage = "https://github.com/ApeWorX/eth-bloom";
+    changelog = "https://github.com/ApeWorX/eth-bloom/blob/v${version}/CHANGELOG.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hellwolf ];
   };
diff --git a/pkgs/development/python-modules/eth-keyfile/default.nix b/pkgs/development/python-modules/eth-keyfile/default.nix
index 62be7f6e7307..2a875d66fad8 100644
--- a/pkgs/development/python-modules/eth-keyfile/default.nix
+++ b/pkgs/development/python-modules/eth-keyfile/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "ethereum";
+    owner = "ApeWorX";
     repo = "eth-keyfile";
     tag = "v${version}";
     fetchSubmodules = true;
@@ -48,8 +48,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Tools for handling the encrypted keyfile format used to store private keys";
-    homepage = "https://github.com/ethereum/eth-keyfile";
-    changelog = "https://github.com/ethereum/eth-keyfile/blob/v${version}/CHANGELOG.rst";
+    homepage = "https://github.com/ApeWorX/eth-keyfile";
+    changelog = "https://github.com/ApeWorX/eth-keyfile/blob/v${version}/CHANGELOG.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hellwolf ];
   };
diff --git a/pkgs/development/python-modules/eth-keys/default.nix b/pkgs/development/python-modules/eth-keys/default.nix
index c5787c8703db..d2fe758fb1b9 100644
--- a/pkgs/development/python-modules/eth-keys/default.nix
+++ b/pkgs/development/python-modules/eth-keys/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "ethereum";
+    owner = "ApeWorX";
     repo = "eth-keys";
     tag = "v${version}";
     hash = "sha256-H/s/D4f4tqP/WTil9uLmFw2Do9sEjMWwEreQEooeszQ=";
@@ -59,8 +59,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Common API for Ethereum key operations";
-    homepage = "https://github.com/ethereum/eth-keys";
-    changelog = "https://github.com/ethereum/eth-keys/blob/v${version}/CHANGELOG.rst";
+    homepage = "https://github.com/ApeWorX/eth-keys";
+    changelog = "https://github.com/ApeWorX/eth-keys/blob/v${version}/CHANGELOG.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hellwolf ];
   };
diff --git a/pkgs/development/python-modules/eth-rlp/default.nix b/pkgs/development/python-modules/eth-rlp/default.nix
index fcd3eebc1e3c..9b681fbfe503 100644
--- a/pkgs/development/python-modules/eth-rlp/default.nix
+++ b/pkgs/development/python-modules/eth-rlp/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "ethereum";
+    owner = "ApeWorX";
     repo = "eth-rlp";
     rev = "v${version}";
     hash = "sha256-e8nPfxk3OnFEcPnfTy1IEUCHVId6E/ssNOUeAe331+U=";
@@ -45,7 +45,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "RLP definitions for common Ethereum objects";
-    homepage = "https://github.com/ethereum/eth-rlp";
+    homepage = "https://github.com/ApeWorX/eth-rlp";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/eth-tester/default.nix b/pkgs/development/python-modules/eth-tester/default.nix
index f83a8f3e5253..f84bb251926b 100644
--- a/pkgs/development/python-modules/eth-tester/default.nix
+++ b/pkgs/development/python-modules/eth-tester/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "ethereum";
+    owner = "ApeWorX";
     repo = "eth-tester";
     tag = "v${version}";
     hash = "sha256-ssPtsEQAyaJde/empEpGU1bf3s4yxwlEXqpacN5GWDw=";
@@ -55,8 +55,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Tool suite for testing ethereum applications";
-    homepage = "https://github.com/ethereum/eth-tester";
-    changelog = "https://github.com/ethereum/eth-tester/blob/v${version}/CHANGELOG.rst";
+    homepage = "https://github.com/ApeWorX/eth-tester";
+    changelog = "https://github.com/ApeWorX/eth-tester/blob/v${version}/CHANGELOG.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hellwolf ];
   };
diff --git a/pkgs/development/python-modules/fairseq/default.nix b/pkgs/development/python-modules/fairseq/default.nix
index cf397c378d48..e2679fb10bfd 100644
--- a/pkgs/development/python-modules/fairseq/default.nix
+++ b/pkgs/development/python-modules/fairseq/default.nix
@@ -34,7 +34,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "pytorch";
+    owner = "facebookresearch";
     repo = "fairseq";
     rev = "v${version}";
     hash = "sha256-XX/grU5ljQCwx33miGoFc/7Uj9fZDtmhm4Fz7L4U+Bc=";
@@ -113,7 +113,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Facebook AI Research Sequence-to-Sequence Toolkit";
-    homepage = "https://github.com/pytorch/fairseq";
+    homepage = "https://github.com/facebookresearch/fairseq";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
     hydraPlatforms = [ ];
diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
index 033864f50246..5d526f5207ff 100644
--- a/pkgs/development/python-modules/fastapi/default.nix
+++ b/pkgs/development/python-modules/fastapi/default.nix
@@ -45,7 +45,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "tiangolo";
+    owner = "fastapi";
     repo = "fastapi";
     tag = finalAttrs.version;
     hash = "sha256-5P9aDMS7gLti2CBlrucvjgl4Od1mti9ityPdqxI1RIM=";
diff --git a/pkgs/development/python-modules/fastcore/default.nix b/pkgs/development/python-modules/fastcore/default.nix
index b7cba08bf023..cebfc866424e 100644
--- a/pkgs/development/python-modules/fastcore/default.nix
+++ b/pkgs/development/python-modules/fastcore/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "fastai";
+    owner = "AnswerDotAI";
     repo = "fastcore";
     tag = finalAttrs.version;
     hash = "sha256-OqLQVZD4WVB4GqYlrGRG5HD4DMXAIvLk/aewP3N3g+A=";
@@ -29,8 +29,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Python module for Fast AI";
-    homepage = "https://github.com/fastai/fastcore";
-    changelog = "https://github.com/fastai/fastcore/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/AnswerDotAI/fastcore";
+    changelog = "https://github.com/AnswerDotAI/fastcore/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/fastprogress/default.nix b/pkgs/development/python-modules/fastprogress/default.nix
index 5094394374c9..632245c5a3a9 100644
--- a/pkgs/development/python-modules/fastprogress/default.nix
+++ b/pkgs/development/python-modules/fastprogress/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "fastai";
+    owner = "AnswerDotAI";
     repo = "fastprogress";
     tag = finalAttrs.version;
     hash = "sha256-KQ8CYS+SSTve905k695w3TjCFBdWxGR3PqDsYTV8b4k=";
@@ -35,7 +35,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "fastprogress" ];
 
   meta = {
-    homepage = "https://github.com/fastai/fastprogress";
+    homepage = "https://github.com/AnswerDotAI/fastprogress";
     changelog = "https://github.com/AnswerDotAI/fastprogress/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Simple and flexible progress bar for Jupyter Notebook and console";
     license = lib.licenses.asl20;
diff --git a/pkgs/development/python-modules/fingerprints/default.nix b/pkgs/development/python-modules/fingerprints/default.nix
index a8a4b207875d..84055679a791 100644
--- a/pkgs/development/python-modules/fingerprints/default.nix
+++ b/pkgs/development/python-modules/fingerprints/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "alephdata";
+    owner = "opensanctions";
     repo = "fingerprints";
     tag = version;
     hash = "sha256-Q+XCsuGMHPtOqB0SauVuYInR5FGMuG6aNhqiAwTJvSI=";
@@ -29,7 +29,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Library to generate entity fingerprints";
-    homepage = "https://github.com/alephdata/fingerprints";
+    homepage = "https://github.com/opensanctions/fingerprints";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/firecrawl-py/default.nix b/pkgs/development/python-modules/firecrawl-py/default.nix
index 2fc6ae5dc233..721e225c3465 100644
--- a/pkgs/development/python-modules/firecrawl-py/default.nix
+++ b/pkgs/development/python-modules/firecrawl-py/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "mendableai";
+    owner = "firecrawl";
     repo = "firecrawl";
     # The Python SDK version is decoupled from the firecrawl monorepo tags.
     tag = "v2.11.226";
@@ -47,7 +47,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Turn entire websites into LLM-ready markdown or structured data. Scrape, crawl and extract with a single API";
     homepage = "https://firecrawl.dev";
-    changelog = "https://github.com/mendableai/firecrawl/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/firecrawl/firecrawl/releases/tag/${finalAttrs.src.tag}";
     license =
       with lib.licenses;
       AND [
diff --git a/pkgs/development/python-modules/flask-admin/default.nix b/pkgs/development/python-modules/flask-admin/default.nix
index 5c75fca02d7e..fdc44414108b 100644
--- a/pkgs/development/python-modules/flask-admin/default.nix
+++ b/pkgs/development/python-modules/flask-admin/default.nix
@@ -56,7 +56,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "flask-admin";
+    owner = "pallets-eco";
     repo = "flask-admin";
     tag = "v${version}";
     hash = "sha256-lRLyGvCat6nBixFKkrn4NxeVF52Hl32admAL37mf9wc=";
@@ -151,8 +151,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Admin interface framework for Flask";
-    homepage = "https://github.com/flask-admin/flask-admin/";
-    changelog = "https://github.com/flask-admin/flask-admin/releases/tag/v${version}";
+    homepage = "https://github.com/pallets-eco/flask-admin/";
+    changelog = "https://github.com/pallets-eco/flask-admin/releases/tag/v${version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ nickcao ];
   };
diff --git a/pkgs/development/python-modules/fleep/default.nix b/pkgs/development/python-modules/fleep/default.nix
index e276bc310225..12392ccff6fa 100644
--- a/pkgs/development/python-modules/fleep/default.nix
+++ b/pkgs/development/python-modules/fleep/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage {
 
   # Pypi version does not have tests
   src = fetchFromGitHub {
-    owner = "floyernick";
+    owner = "ua-nick";
     repo = "fleep-py";
     rev = "994bc2c274482d80ab13d89d8f7343eb316d3e44";
     hash = "sha256-TaU7njx98nxkhZawGMFqWj4g+yCtIX9aPWQHoamzfMY=";
@@ -29,7 +29,7 @@ buildPythonPackage {
 
   meta = {
     description = "File format determination library";
-    homepage = "https://github.com/floyernick/fleep-py";
+    homepage = "https://github.com/ua-nick/fleep-py";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/flowlogs-reader/default.nix b/pkgs/development/python-modules/flowlogs-reader/default.nix
index f7bf5064ad11..cc3dc17c130d 100644
--- a/pkgs/development/python-modules/flowlogs-reader/default.nix
+++ b/pkgs/development/python-modules/flowlogs-reader/default.nix
@@ -15,9 +15,9 @@ buildPythonPackage rec {
   format = "setuptools";
 
   src = fetchFromGitHub {
-    owner = "obsrvbl";
+    owner = "obsrvbl-oss";
     repo = "flowlogs-reader";
-    # https://github.com/obsrvbl/flowlogs-reader/issues/57
+    # https://github.com/obsrvbl-oss/flowlogs-reader/issues/57
     tag = "v${version}";
     hash = "sha256-9UwCRLRKuIFRTh3ntAzlXCyN175J1wobT3GSLAhl+08=";
   };
@@ -36,7 +36,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python library to make retrieving Amazon VPC Flow Logs from CloudWatch Logs a bit easier";
     mainProgram = "flowlogs_reader";
-    homepage = "https://github.com/obsrvbl/flowlogs-reader";
+    homepage = "https://github.com/obsrvbl-oss/flowlogs-reader";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ cransom ];
   };
diff --git a/pkgs/development/python-modules/flux-led/default.nix b/pkgs/development/python-modules/flux-led/default.nix
index f759be3ac9f8..78eef20e3be8 100644
--- a/pkgs/development/python-modules/flux-led/default.nix
+++ b/pkgs/development/python-modules/flux-led/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "Danielhiversen";
+    owner = "lightinglibs";
     repo = "flux_led";
     tag = version;
     hash = "sha256-+i+/WMHdz4HPKDlRPV1Aq9QqrTo5gZiulSc7Hinn+kI=";
@@ -44,8 +44,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python library to communicate with the flux_led smart bulbs";
-    homepage = "https://github.com/Danielhiversen/flux_led";
-    changelog = "https://github.com/Danielhiversen/flux_led/releases/tag/${version}";
+    homepage = "https://github.com/lightinglibs/flux_led";
+    changelog = "https://github.com/lightinglibs/flux_led/releases/tag/${version}";
     license = lib.licenses.lgpl3Plus;
     maintainers = [ ];
     mainProgram = "flux_led";
diff --git a/pkgs/development/python-modules/fnv-hash-fast/default.nix b/pkgs/development/python-modules/fnv-hash-fast/default.nix
index 538759009559..7a0d67485b36 100644
--- a/pkgs/development/python-modules/fnv-hash-fast/default.nix
+++ b/pkgs/development/python-modules/fnv-hash-fast/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "bdraco";
+    owner = "Bluetooth-Devices";
     repo = "fnv-hash-fast";
     tag = "v${finalAttrs.version}";
     hash = "sha256-yDEgVNaSqZ1AJivpkpinZznKlPEXH6mjXBe5aVp/3hQ=";
@@ -41,7 +41,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Fast version of fnv1a";
-    homepage = "https://github.com/bdraco/fnv-hash-fast";
+    homepage = "https://github.com/Bluetooth-Devices/fnv-hash-fast";
     changelog = "https://github.com/Bluetooth-Devices/fnv-hash-fast/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hexa ];
diff --git a/pkgs/development/python-modules/fsspec-xrootd/default.nix b/pkgs/development/python-modules/fsspec-xrootd/default.nix
index e07fdec45aab..59479847a3f9 100644
--- a/pkgs/development/python-modules/fsspec-xrootd/default.nix
+++ b/pkgs/development/python-modules/fsspec-xrootd/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "CoffeaTeam";
+    owner = "scikit-hep";
     repo = "fsspec-xrootd";
     tag = "v${finalAttrs.version}";
     hash = "sha256-dlSh2TH7SQ95kFNPlSjMa697WdBURRlBxNtNf04uaBU=";
@@ -59,8 +59,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "XRootD implementation for fsspec";
-    homepage = "https://github.com/CoffeaTeam/fsspec-xrootd";
-    changelog = "https://github.com/CoffeaTeam/fsspec-xrootd/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/scikit-hep/fsspec-xrootd";
+    changelog = "https://github.com/scikit-hep/fsspec-xrootd/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
diff --git a/pkgs/development/python-modules/ghapi/default.nix b/pkgs/development/python-modules/ghapi/default.nix
index 0a628c7ea138..6e679f7eeff4 100644
--- a/pkgs/development/python-modules/ghapi/default.nix
+++ b/pkgs/development/python-modules/ghapi/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "fastai";
+    owner = "AnswerDotAI";
     repo = "ghapi";
     tag = finalAttrs.version;
     hash = "sha256-K5+m6MKBhX+v/IdAJQZ5s0YkKSELv3YV4PrE1RMfzGA=";
@@ -35,8 +35,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Python interface to GitHub's API";
-    homepage = "https://github.com/fastai/ghapi";
-    changelog = "https://github.com/fastai/ghapi/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/AnswerDotAI/ghapi";
+    changelog = "https://github.com/AnswerDotAI/ghapi/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/gmpy/default.nix b/pkgs/development/python-modules/gmpy/default.nix
index e3c9761142cc..ad9188e0552e 100644
--- a/pkgs/development/python-modules/gmpy/default.nix
+++ b/pkgs/development/python-modules/gmpy/default.nix
@@ -19,8 +19,8 @@ buildPythonPackage rec {
   disabled = isPyPy || pythonAtLeast "3.11";
 
   src = fetchFromGitHub {
-    owner = "aleaxit";
-    repo = "gmpy";
+    owner = "gmpy2";
+    repo = "gmpy2";
     tag = "v${version}";
     hash = "sha256-joeHec/d82sovfASCU3nlNL6SaThnS/XYPqujiZ9h8s=";
   };
@@ -33,7 +33,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "GMP or MPIR interface to Python 2.4+ and 3.x";
-    homepage = "https://github.com/aleaxit/gmpy/";
+    homepage = "https://github.com/gmpy2/gmpy2/";
     license = lib.licenses.lgpl21Plus;
   };
 }
diff --git a/pkgs/development/python-modules/gmpy2/default.nix b/pkgs/development/python-modules/gmpy2/default.nix
index 2d8b46b150d3..72b30765abd8 100644
--- a/pkgs/development/python-modules/gmpy2/default.nix
+++ b/pkgs/development/python-modules/gmpy2/default.nix
@@ -23,8 +23,8 @@ buildPythonPackage (finalAttrs: {
   disabled = isPyPy;
 
   src = fetchFromGitHub {
-    owner = "aleaxit";
-    repo = "gmpy";
+    owner = "gmpy2";
+    repo = "gmpy2";
     tag = "v${finalAttrs.version}";
     hash = "sha256-joeHec/d82sovfASCU3nlNL6SaThnS/XYPqujiZ9h8s=";
   };
@@ -56,9 +56,9 @@ buildPythonPackage (finalAttrs: {
   };
 
   meta = {
-    changelog = "https://github.com/aleaxit/gmpy/blob/${finalAttrs.src.rev}/docs/history.rst";
+    changelog = "https://github.com/gmpy2/gmpy2/blob/${finalAttrs.src.rev}/docs/history.rst";
     description = "Interface to GMP, MPFR, and MPC for Python 3.7+";
-    homepage = "https://github.com/aleaxit/gmpy/";
+    homepage = "https://github.com/gmpy2/gmpy2/";
     license = lib.licenses.lgpl3Plus;
     maintainers = with lib.maintainers; [ tomasajt ];
   };
diff --git a/pkgs/development/python-modules/google-generativeai/default.nix b/pkgs/development/python-modules/google-generativeai/default.nix
index 03f594e82fec..7aee957da7a8 100644
--- a/pkgs/development/python-modules/google-generativeai/default.nix
+++ b/pkgs/development/python-modules/google-generativeai/default.nix
@@ -19,8 +19,8 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "google";
-    repo = "generative-ai-python";
+    owner = "google-gemini";
+    repo = "deprecated-generative-ai-python";
     tag = "v${version}";
     hash = "sha256-zUNgQqpGgMyCBhW+Z9EiSJIyuIQh2XhwlCdgrTymCVk=";
   };
@@ -47,8 +47,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python client library for Google's large language model PaLM API";
-    homepage = "https://github.com/google/generative-ai-python";
-    changelog = "https://github.com/google/generative-ai-python/releases/tag/${src.tag}";
+    homepage = "https://github.com/google-gemini/deprecated-generative-ai-python";
+    changelog = "https://github.com/google-gemini/deprecated-generative-ai-python/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/pycasbin/default.nix b/pkgs/development/python-modules/pycasbin/default.nix
index 06210b965936..c1d5d63e3027 100644
--- a/pkgs/development/python-modules/pycasbin/default.nix
+++ b/pkgs/development/python-modules/pycasbin/default.nix
@@ -15,8 +15,8 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "casbin";
-    repo = "pycasbin";
+    owner = "apache";
+    repo = "casbin-pycasbin";
     tag = "v${version}";
     hash = "sha256-jK6zmT5trj6qBcS6edXPmK8eHfqw58seraswEQQzhZ0=";
   };
@@ -38,8 +38,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Authorization library that supports access control models like ACL, RBAC and ABAC";
-    homepage = "https://github.com/casbin/pycasbin";
-    changelog = "https://github.com/casbin/pycasbin/blob/${src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/apache/casbin-pycasbin";
+    changelog = "https://github.com/apache/casbin-pycasbin/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };

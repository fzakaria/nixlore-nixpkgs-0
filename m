From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.syrupy_6: drop
Date: Sat, 17 Oct 2026 02:09:22 +0000
Message-ID: <575084.patch.715a36e5cd59@nixpkgs.nixlore.dev>
In-Reply-To: <575084@nixpkgs.nixlore.dev>
References: <575084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575084/commits/715a36e5cd5996224c3172cedb58c091b7f64df4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioimmich/default.nix        | 4 ++--
 pkgs/development/python-modules/aiolibrenms/default.nix      | 4 ++--
 pkgs/development/python-modules/brother/default.nix          | 4 ++--
 pkgs/development/python-modules/energyzero/default.nix       | 4 ++--
 pkgs/development/python-modules/env-canada/default.nix       | 4 ++--
 pkgs/development/python-modules/fumis/default.nix            | 4 ++--
 pkgs/development/python-modules/ical/default.nix             | 4 ++--
 pkgs/development/python-modules/imgw-pib/default.nix         | 4 ++--
 pkgs/development/python-modules/nextdns/default.nix          | 4 ++--
 pkgs/development/python-modules/powerfox/default.nix         | 4 ++--
 pkgs/development/python-modules/pyrainbird/default.nix       | 4 ++--
 pkgs/development/python-modules/python-hotspring/default.nix | 4 ++--
 pkgs/development/python-modules/radios/default.nix           | 4 ++--
 pkgs/development/python-modules/renault-api/default.nix      | 4 ++--
 pkgs/top-level/python-aliases.nix                            | 1 +
 pkgs/top-level/python-packages.nix                           | 2 --
 16 files changed, 29 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/python-modules/aioimmich/default.nix b/pkgs/development/python-modules/aioimmich/default.nix
index 1dbc0fdc5eea..f6044f18c154 100644
--- a/pkgs/development/python-modules/aioimmich/default.nix
+++ b/pkgs/development/python-modules/aioimmich/default.nix
@@ -9,7 +9,7 @@
   pytest-asyncio,
   pytestCheckHook,
   setuptools,
-  syrupy_6,
+  syrupy,
 }:
 
 buildPythonPackage rec {
@@ -43,7 +43,7 @@ buildPythonPackage rec {
     aiointercept
     pytest-asyncio
     pytestCheckHook
-    syrupy_6
+    syrupy
   ];
 
   meta = {
diff --git a/pkgs/development/python-modules/aiolibrenms/default.nix b/pkgs/development/python-modules/aiolibrenms/default.nix
index 624a34537a6d..f5066be5a49a 100644
--- a/pkgs/development/python-modules/aiolibrenms/default.nix
+++ b/pkgs/development/python-modules/aiolibrenms/default.nix
@@ -8,7 +8,7 @@
   pytest-asyncio,
   pytestCheckHook,
   setuptools,
-  syrupy_6,
+  syrupy,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -39,7 +39,7 @@ buildPythonPackage (finalAttrs: {
     aiointercept
     pytest-asyncio
     pytestCheckHook
-    syrupy_6
+    syrupy
   ];
 
   pythonImportsCheck = [ "aiolibrenms" ];
diff --git a/pkgs/development/python-modules/brother/default.nix b/pkgs/development/python-modules/brother/default.nix
index 25a19c73008e..3bc6f6d4753a 100644
--- a/pkgs/development/python-modules/brother/default.nix
+++ b/pkgs/development/python-modules/brother/default.nix
@@ -11,7 +11,7 @@
   pytestCheckHook,
   pythonOlder,
   setuptools,
-  syrupy_6,
+  syrupy,
 }:
 
 buildPythonPackage rec {
@@ -44,7 +44,7 @@ buildPythonPackage rec {
     pytest-asyncio
     pytest-error-for-skips
     pytestCheckHook
-    syrupy_6
+    syrupy
   ];
 
   pythonImportsCheck = [ "brother" ];
diff --git a/pkgs/development/python-modules/energyzero/default.nix b/pkgs/development/python-modules/energyzero/default.nix
index 0e17e46b4c50..d095a9e8739a 100644
--- a/pkgs/development/python-modules/energyzero/default.nix
+++ b/pkgs/development/python-modules/energyzero/default.nix
@@ -9,7 +9,7 @@
   pytest-cov-stub,
   pytest-freezer,
   pytestCheckHook,
-  syrupy_6,
+  syrupy,
   yarl,
 }:
 
@@ -43,7 +43,7 @@ buildPythonPackage rec {
     pytest-cov-stub
     pytest-freezer
     pytestCheckHook
-    syrupy_6
+    syrupy
   ];
 
   pythonImportsCheck = [ "energyzero" ];
diff --git a/pkgs/development/python-modules/env-canada/default.nix b/pkgs/development/python-modules/env-canada/default.nix
index d959099b170d..5c3c15cbad92 100644
--- a/pkgs/development/python-modules/env-canada/default.nix
+++ b/pkgs/development/python-modules/env-canada/default.nix
@@ -14,7 +14,7 @@
   pytestCheckHook,
   python-dateutil,
   setuptools,
-  syrupy_6,
+  syrupy,
   voluptuous,
 }:
 
@@ -48,7 +48,7 @@ buildPythonPackage (finalAttrs: {
     pytest-asyncio
     freezegun
     pytestCheckHook
-    syrupy_6
+    syrupy
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/fumis/default.nix b/pkgs/development/python-modules/fumis/default.nix
index df2b4cee5919..5d9095462557 100644
--- a/pkgs/development/python-modules/fumis/default.nix
+++ b/pkgs/development/python-modules/fumis/default.nix
@@ -12,7 +12,7 @@
   pytest-cov-stub,
   pytestCheckHook,
   rich,
-  syrupy_6,
+  syrupy,
   textual,
   textual-plotext,
   typer,
@@ -60,7 +60,7 @@ buildPythonPackage (finalAttrs: {
     pytest-asyncio
     pytest-cov-stub
     pytestCheckHook
-    syrupy_6
+    syrupy
   ]
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
diff --git a/pkgs/development/python-modules/ical/default.nix b/pkgs/development/python-modules/ical/default.nix
index 50e50dd244ca..fef6d62ba9c2 100644
--- a/pkgs/development/python-modules/ical/default.nix
+++ b/pkgs/development/python-modules/ical/default.nix
@@ -13,7 +13,7 @@
   pytestCheckHook,
   python-dateutil,
   setuptools,
-  syrupy_6,
+  syrupy,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -47,7 +47,7 @@ buildPythonPackage (finalAttrs: {
     pytest-aiohttp
     pytest-benchmark
     pytestCheckHook
-    syrupy_6
+    syrupy
   ]
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
diff --git a/pkgs/development/python-modules/imgw-pib/default.nix b/pkgs/development/python-modules/imgw-pib/default.nix
index 7a6a5573f997..d7992970f5f8 100644
--- a/pkgs/development/python-modules/imgw-pib/default.nix
+++ b/pkgs/development/python-modules/imgw-pib/default.nix
@@ -12,7 +12,7 @@
   pytest-asyncio,
   pytestCheckHook,
   setuptools,
-  syrupy_6,
+  syrupy,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -51,7 +51,7 @@ buildPythonPackage (finalAttrs: {
     freezegun
     pytest-asyncio
     pytestCheckHook
-    syrupy_6
+    syrupy
   ];
 
   meta = {
diff --git a/pkgs/development/python-modules/nextdns/default.nix b/pkgs/development/python-modules/nextdns/default.nix
index 8bd3042bb59c..025270c3f62e 100644
--- a/pkgs/development/python-modules/nextdns/default.nix
+++ b/pkgs/development/python-modules/nextdns/default.nix
@@ -10,7 +10,7 @@
   pytest-error-for-skips,
   pytestCheckHook,
   setuptools,
-  syrupy_6,
+  syrupy,
   tenacity,
 }:
 
@@ -41,7 +41,7 @@ buildPythonPackage (finalAttrs: {
     pytest-asyncio
     pytest-error-for-skips
     pytestCheckHook
-    syrupy_6
+    syrupy
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/powerfox/default.nix b/pkgs/development/python-modules/powerfox/default.nix
index c2070065a53b..a7d9d0cae1f6 100644
--- a/pkgs/development/python-modules/powerfox/default.nix
+++ b/pkgs/development/python-modules/powerfox/default.nix
@@ -11,7 +11,7 @@
   pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
-  syrupy_6,
+  syrupy,
   yarl,
 }:
 
@@ -45,7 +45,7 @@ buildPythonPackage (finalAttrs: {
     pytest-asyncio
     pytest-cov-stub
     pytestCheckHook
-    syrupy_6
+    syrupy
   ];
 
   pythonImportsCheck = [ "powerfox" ];
diff --git a/pkgs/development/python-modules/pyrainbird/default.nix b/pkgs/development/python-modules/pyrainbird/default.nix
index 9cbbd0d3d10f..54c442cc7a9a 100644
--- a/pkgs/development/python-modules/pyrainbird/default.nix
+++ b/pkgs/development/python-modules/pyrainbird/default.nix
@@ -18,7 +18,7 @@
   python-dateutil,
   pyyaml,
   setuptools,
-  syrupy_6,
+  syrupy,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -60,7 +60,7 @@ buildPythonPackage (finalAttrs: {
     pytest-golden
     pytest-mock
     pytestCheckHook
-    syrupy_6
+    syrupy
   ];
 
   pythonImportsCheck = [ "pyrainbird" ];
diff --git a/pkgs/development/python-modules/python-hotspring/default.nix b/pkgs/development/python-modules/python-hotspring/default.nix
index 8a83dcc307c2..d3134284acaf 100644
--- a/pkgs/development/python-modules/python-hotspring/default.nix
+++ b/pkgs/development/python-modules/python-hotspring/default.nix
@@ -11,7 +11,7 @@
   pytest-cov-stub,
   pytestCheckHook,
   python-backoff,
-  syrupy_6,
+  syrupy,
   yarl,
 }:
 
@@ -43,7 +43,7 @@ buildPythonPackage (finalAttrs: {
     pytest-asyncio
     pytest-cov-stub
     pytestCheckHook
-    syrupy_6
+    syrupy
   ];
 
   pythonImportsCheck = [ "hotspring" ];
diff --git a/pkgs/development/python-modules/radios/default.nix b/pkgs/development/python-modules/radios/default.nix
index 1ae09a4c366a..c95d298d05c4 100644
--- a/pkgs/development/python-modules/radios/default.nix
+++ b/pkgs/development/python-modules/radios/default.nix
@@ -16,7 +16,7 @@
   pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
-  syrupy_6,
+  syrupy,
 }:
 
 buildPythonPackage rec {
@@ -59,7 +59,7 @@ buildPythonPackage rec {
     pytest-asyncio
     pytest-cov-stub
     pytestCheckHook
-    syrupy_6
+    syrupy
   ];
 
   disabledTestPaths = [
diff --git a/pkgs/development/python-modules/renault-api/default.nix b/pkgs/development/python-modules/renault-api/default.nix
index c88e4f9dc297..b24ab55b04da 100644
--- a/pkgs/development/python-modules/renault-api/default.nix
+++ b/pkgs/development/python-modules/renault-api/default.nix
@@ -12,7 +12,7 @@
   pyprojectVersionPatchHook,
   pytest-asyncio,
   pytestCheckHook,
-  syrupy_6,
+  syrupy,
   tabulate,
   typeguard,
   uv-build,
@@ -58,7 +58,7 @@ buildPythonPackage (finalAttrs: {
     aiointercept
     pytest-asyncio
     pytestCheckHook
-    syrupy_6
+    syrupy
     typeguard
   ]
   ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 220e45a84c01..f79f4c3dabce 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -754,6 +754,7 @@ mapAliases {
   supervise_api = throw "'supervise_api' has been renamed to/replaced by 'supervise-api'"; # Converted to throw 2025-10-29
   swh-perfecthash = throw "'swh-perfecthash' has been renamed to/replaced by 'swh-shard'"; # added 2025-11-13
   synologydsm-api = throw "'synologydsm-api' has been renamed to/replaced by 'py-synologydsm-api'"; # Converted to throw 2025-10-29
+  syrupy_6 = syrupy; # added 2026-10-16
   systembridge = throw "systembridge has been removed because it is unmaintained upstream"; # Added 2025-11-23
   systemd = throw "systemd was removed because it was misnamed; use systemd-python instead"; # added 2025-11-09
   sysv_ipc = throw "'sysv_ipc' has been renamed to/replaced by 'sysv-ipc'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 00259849c3e7..22b7cb8d932f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20420,8 +20420,6 @@ self: super: with self; {
 
   syrupy = callPackage ../development/python-modules/syrupy { };
 
-  syrupy_6 = callPackage ../development/python-modules/syrupy/6.nix { };
-
   syslog-rfc5424-formatter = callPackage ../development/python-modules/syslog-rfc5424-formatter { };
 
   sysrsync = callPackage ../development/python-modules/sysrsync { };

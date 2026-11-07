From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: follow some GitHub redirects for fetchFromGitHub
Date: Sat, 07 Nov 2026 21:11:50 +0000
Message-ID: <584695.patch.1ec8cfb00cfc@nixpkgs.nixlore.dev>
In-Reply-To: <584695@nixpkgs.nixlore.dev>
References: <584695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584695/commits/1ec8cfb00cfc5595b2006c18e5af44188f72c34c
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generated using https://git.kybe.xyz/2kybe3/nixpkgs-github-redirect
continuation of: #581558
---
 .../python-modules/django-markdownify/default.nix         | 6 +++---
 .../python-modules/esphome-glyphsets/default.nix          | 6 +++---
 .../python-modules/graphql-server-core/default.nix        | 6 +++---
 .../python-modules/great-expectations/default.nix         | 4 ++--
 .../python-modules/ha-mqtt-discoverable/default.nix       | 6 +++---
 .../python-modules/hatch-nodejs-version/default.nix       | 4 ++--
 pkgs/development/python-modules/headerparser/default.nix  | 4 ++--
 pkgs/development/python-modules/hexbytes/default.nix      | 6 +++---
 pkgs/development/python-modules/highdicom/default.nix     | 2 +-
 pkgs/development/python-modules/holidays/default.nix      | 4 ++--
 .../development/python-modules/html-tag-names/default.nix | 4 ++--
 .../python-modules/html-void-elements/default.nix         | 4 ++--
 pkgs/development/python-modules/html2pdf4doc/default.nix  | 6 +++---
 pkgs/development/python-modules/hydra-core/default.nix    | 8 ++++----
 pkgs/development/python-modules/iamdata/default.nix       | 6 +++---
 .../python-modules/icalendar-compatibility/default.nix    | 4 ++--
 .../python-modules/icalendar-searcher/default.nix         | 6 +++---
 pkgs/development/python-modules/icalevents/default.nix    | 6 +++---
 pkgs/development/python-modules/image-go-nord/default.nix | 4 ++--
 .../python-modules/incomfort-client/default.nix           | 4 ++--
 pkgs/development/python-modules/instructor/default.nix    | 6 +++---
 pkgs/development/python-modules/itypes/default.nix        | 4 ++--
 pkgs/development/python-modules/jarowinkler/default.nix   | 6 +++---
 pkgs/development/python-modules/jax/default.nix           | 8 ++++----
 pkgs/development/python-modules/jishaku/default.nix       | 4 ++--
 pkgs/development/python-modules/jmp/default.nix           | 4 ++--
 pkgs/development/python-modules/jpype1/default.nix        | 4 ++--
 pkgs/development/python-modules/jsonargparse/default.nix  | 6 +++---
 pkgs/development/python-modules/jsonpath-ng/default.nix   | 6 +++---
 pkgs/development/python-modules/jupytext/default.nix      | 6 +++---
 pkgs/development/python-modules/kagglesdk/default.nix     | 6 +++---
 pkgs/development/python-modules/kasa-crypt/default.nix    | 6 +++---
 pkgs/development/python-modules/kinparse/default.nix      | 4 ++--
 pkgs/development/python-modules/kiss-headers/default.nix  | 4 ++--
 .../lance-namespace-urllib3-client/default.nix            | 4 ++--
 .../python-modules/lance-namespace/default.nix            | 4 ++--
 pkgs/development/python-modules/lanms-neo/default.nix     | 4 ++--
 pkgs/development/python-modules/lazy-loader/default.nix   | 6 +++---
 pkgs/development/python-modules/libpass/default.nix       | 6 +++---
 pkgs/development/python-modules/linode-api/default.nix    | 4 ++--
 pkgs/development/python-modules/llm-deepseek/default.nix  | 6 +++---
 pkgs/development/python-modules/llm-lmstudio/default.nix  | 6 +++---
 pkgs/development/python-modules/loqedapi/default.nix      | 6 +++---
 pkgs/development/python-modules/lsassy/default.nix        | 6 +++---
 pkgs/development/python-modules/matrix-nio/default.nix    | 6 +++---
 pkgs/development/python-modules/maxcube-api/default.nix   | 4 ++--
 pkgs/development/python-modules/maya/default.nix          | 8 ++++----
 pkgs/development/python-modules/mdformat/default.nix      | 4 ++--
 pkgs/development/python-modules/mflux/default.nix         | 6 +++---
 pkgs/development/python-modules/mirakuru/default.nix      | 4 ++--
 .../mkdocs-custom-tags-attributes/default.nix             | 6 +++---
 .../python-modules/mkdocs-embed-file-plugin/default.nix   | 8 ++++----
 pkgs/development/python-modules/mlx-vlm/default.nix       | 6 +++---
 .../python-modules/moderngl-window/default.nix            | 2 +-
 .../python-modules/monotonic-alignment-search/default.nix | 6 +++---
 .../python-modules/motioneye-client/default.nix           | 4 ++--
 pkgs/development/python-modules/mqtt2influxdb/default.nix | 6 +++---
 pkgs/development/python-modules/msgspec/default.nix       | 6 +++---
 pkgs/development/python-modules/nad-receiver/default.nix  | 6 +++---
 pkgs/development/python-modules/nbconflux/default.nix     | 2 +-
 pkgs/development/python-modules/nexia/default.nix         | 6 +++---
 .../python-modules/ome-zarr-models/default.nix            | 6 +++---
 pkgs/development/python-modules/omegaconf/default.nix     | 8 ++++----
 pkgs/development/python-modules/openapi-core/default.nix  | 2 +-
 .../python-modules/openapi-schema-validator/default.nix   | 2 +-
 pkgs/development/python-modules/optax/default.nix         | 6 +++---
 pkgs/development/python-modules/optiland/default.nix      | 4 ++--
 pkgs/development/python-modules/ormar/default.nix         | 6 +++---
 pkgs/development/python-modules/ormsgpack/default.nix     | 6 +++---
 pkgs/development/python-modules/outlines/default.nix      | 4 ++--
 pkgs/development/python-modules/paho-mqtt/1.nix           | 6 +++---
 pkgs/development/python-modules/paho-mqtt/default.nix     | 6 +++---
 pkgs/development/python-modules/pcffont/default.nix       | 4 ++--
 pkgs/development/python-modules/pendulum/default.nix      | 6 +++---
 pkgs/development/python-modules/pickpack/default.nix      | 4 ++--
 pkgs/development/python-modules/pinecone/default.nix      | 2 +-
 .../python-modules/pip-requirements-parser/default.nix    | 6 +++---
 pkgs/development/python-modules/pip-tools/default.nix     | 6 +++---
 pkgs/development/python-modules/plexapi/default.nix       | 6 +++---
 pkgs/development/python-modules/plover-stroke/default.nix | 6 +++---
 pkgs/development/python-modules/port-for/default.nix      | 6 +++---
 .../python-modules/preprocess-cancellation/default.nix    | 4 ++--
 pkgs/development/python-modules/prettytable/default.nix   | 6 +++---
 pkgs/development/python-modules/prophet/default.nix       | 4 ++--
 pkgs/development/python-modules/publicsuffix2/default.nix | 6 +++---
 .../python-modules/py-bip39-bindings/default.nix          | 6 +++---
 pkgs/development/python-modules/py-ccm15/default.nix      | 8 ++++----
 .../development/python-modules/py-nextbusnext/default.nix | 4 ++--
 pkgs/development/python-modules/py-tes/default.nix        | 6 +++---
 pkgs/development/python-modules/pyatmo/default.nix        | 6 +++---
 pkgs/development/python-modules/pyaussiebb/default.nix    | 4 ++--
 .../python-modules/pybind11-stubgen/default.nix           | 6 +++---
 pkgs/development/python-modules/pycognito/default.nix     | 4 ++--
 pkgs/development/python-modules/pygccxml/default.nix      | 4 ++--
 pkgs/development/python-modules/pygmars/default.nix       | 4 ++--
 .../python-modules/pyhive-integration/default.nix         | 6 +++---
 pkgs/development/python-modules/pyhomepilot/default.nix   | 4 ++--
 pkgs/development/python-modules/pyinputevent/default.nix  | 4 ++--
 pkgs/development/python-modules/python-jobspy/default.nix | 8 ++++----
 99 files changed, 256 insertions(+), 256 deletions(-)

diff --git a/pkgs/development/python-modules/django-markdownify/default.nix b/pkgs/development/python-modules/django-markdownify/default.nix
index 7e48c9b19448..bcc1d0c0c50c 100644
--- a/pkgs/development/python-modules/django-markdownify/default.nix
+++ b/pkgs/development/python-modules/django-markdownify/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "erwinmatijsen";
+    owner = "django-markdownify";
     repo = "django-markdownify";
     tag = finalAttrs.version;
     hash = "sha256-Zl6t/ja/VAYrVOM6xkjcayn+vCss6JLQr+vBGsGGp+k=";
@@ -50,8 +50,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Markdown template filter for Django";
-    homepage = "https://github.com/erwinmatijsen/django-markdownify";
-    changelog = "https://github.com/erwinmatijsen/django-markdownify/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/django-markdownify/django-markdownify";
+    changelog = "https://github.com/django-markdownify/django-markdownify/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ kurogeek ];
   };
diff --git a/pkgs/development/python-modules/esphome-glyphsets/default.nix b/pkgs/development/python-modules/esphome-glyphsets/default.nix
index 6375004854d2..191e9762cb90 100644
--- a/pkgs/development/python-modules/esphome-glyphsets/default.nix
+++ b/pkgs/development/python-modules/esphome-glyphsets/default.nix
@@ -11,7 +11,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "esphome";
+    owner = "esphome-libs";
     repo = "esphome-glyphsets";
     tag = "v${version}";
     hash = "sha256-nM8omtLIWwIY6AGVqVR2/4twmMlOj21+9cSuyXzAAXY=";
@@ -26,8 +26,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Lightweight version of glyphsets for ESPHome";
-    homepage = "https://github.com/esphome/esphome-glyphsets";
-    changelog = "https://github.com/esphome/esphome-glyphsets/blob/${src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/esphome-libs/esphome-glyphsets";
+    changelog = "https://github.com/esphome-libs/esphome-glyphsets/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/graphql-server-core/default.nix b/pkgs/development/python-modules/graphql-server-core/default.nix
index f54301891344..5eccc5b8ec9a 100644
--- a/pkgs/development/python-modules/graphql-server-core/default.nix
+++ b/pkgs/development/python-modules/graphql-server-core/default.nix
@@ -15,14 +15,14 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "graphql-python";
-    repo = "graphql-server-core";
+    repo = "graphql-server";
     rev = "v${version}";
     hash = "sha256-2aUtiTiR6cypYe937n6oj6QqWCLgAy95XqEK9cWOa/A=";
   };
 
   patches = [
     (fetchpatch {
-      url = "https://github.com/graphql-python/graphql-server-core/commit/865ee9d5602f352c958f6f7e15adbe9abe216784.patch";
+      url = "https://github.com/graphql-python/graphql-server/commit/865ee9d5602f352c958f6f7e15adbe9abe216784.patch";
       hash = "sha256-hkhDAYRCbiVohsWVuzlmgim7VkxQwKpePdpnJMkl5A4=";
     })
   ];
@@ -39,7 +39,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Core package for using GraphQL in a custom server easily";
-    homepage = "https://github.com/graphql-python/graphql-server-core";
+    homepage = "https://github.com/graphql-python/graphql-server";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/great-expectations/default.nix b/pkgs/development/python-modules/great-expectations/default.nix
index 18d22d633d39..36ffe647ef96 100644
--- a/pkgs/development/python-modules/great-expectations/default.nix
+++ b/pkgs/development/python-modules/great-expectations/default.nix
@@ -44,7 +44,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "great-expectations";
+    owner = "fivetran";
     repo = "great_expectations";
     tag = finalAttrs.version;
     hash = "sha256-8yKuEVupqbwlBGeUDu25pvGltybljkmpbkcbC+G+/VI=";
@@ -138,7 +138,7 @@ buildPythonPackage (finalAttrs: {
     broken = true; # 408 tests fail
     description = "Library for writing unit tests for data validation";
     homepage = "https://docs.greatexpectations.io";
-    changelog = "https://github.com/great-expectations/great_expectations/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/fivetran/great_expectations/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ bcdarwin ];
   };
diff --git a/pkgs/development/python-modules/ha-mqtt-discoverable/default.nix b/pkgs/development/python-modules/ha-mqtt-discoverable/default.nix
index 37b3efaef306..6a2624960dd0 100644
--- a/pkgs/development/python-modules/ha-mqtt-discoverable/default.nix
+++ b/pkgs/development/python-modules/ha-mqtt-discoverable/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "unixorn";
+    owner = "Home-Assistant-Tooling";
     repo = "ha-mqtt-discoverable";
     tag = "v${finalAttrs.version}";
     hash = "sha256-ftlLESG+XbYCjwPbvIzHhKqmrwwo6sTJwI9EFDo0ddM=";
@@ -48,8 +48,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Python module to create MQTT entities that are automatically discovered by Home Assistant";
-    homepage = "https://github.com/unixorn/ha-mqtt-discoverable";
-    changelog = "https://github.com/unixorn/ha-mqtt-discoverable/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/Home-Assistant-Tooling/ha-mqtt-discoverable";
+    changelog = "https://github.com/Home-Assistant-Tooling/ha-mqtt-discoverable/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/hatch-nodejs-version/default.nix b/pkgs/development/python-modules/hatch-nodejs-version/default.nix
index 9e77a03aa930..84903f158588 100644
--- a/pkgs/development/python-modules/hatch-nodejs-version/default.nix
+++ b/pkgs/development/python-modules/hatch-nodejs-version/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "agoose77";
+    owner = "jupyterlab";
     repo = "hatch-nodejs-version";
     tag = "v${version}";
     hash = "sha256-Oe07HFzhhnAGTWM51xSgRmpJgIZg0oMIxkmMxKRPMwI=";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Plugins for dealing with NodeJS versions";
-    homepage = "https://github.com/agoose77/hatch-nodejs-version";
+    homepage = "https://github.com/jupyterlab/hatch-nodejs-version";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ cpcloud ];
   };
diff --git a/pkgs/development/python-modules/headerparser/default.nix b/pkgs/development/python-modules/headerparser/default.nix
index 188635539cee..f7ede7663544 100644
--- a/pkgs/development/python-modules/headerparser/default.nix
+++ b/pkgs/development/python-modules/headerparser/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jwodder";
+    owner = "wheelodex";
     repo = "headerparser";
     tag = "v${version}";
     hash = "sha256-fn9Nlazte6r5JMmp9ynq0qmkLEoJGv8witgZlD7zJNM=";
@@ -37,7 +37,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Module to parse key-value pairs in the style of RFC 822 (e-mail) headers";
-    homepage = "https://github.com/jwodder/headerparser";
+    homepage = "https://github.com/wheelodex/headerparser";
     changelog = "https://github.com/wheelodex/headerparser/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ayazhafiz ];
diff --git a/pkgs/development/python-modules/hexbytes/default.nix b/pkgs/development/python-modules/hexbytes/default.nix
index 22413df3d3da..7a4792eec99c 100644
--- a/pkgs/development/python-modules/hexbytes/default.nix
+++ b/pkgs/development/python-modules/hexbytes/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "ethereum";
+    owner = "ApeWorX";
     repo = "hexbytes";
     tag = "v${version}";
     hash = "sha256-xYXxlyVGdsksxZJtSpz1V3pj4NL7IzX0gaQeCoiHr8g=";
@@ -36,8 +36,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "`bytes` subclass that decodes hex, with a readable console output";
-    homepage = "https://github.com/ethereum/hexbytes";
-    changelog = "https://github.com/ethereum/hexbytes/blob/v${version}/docs/release_notes.rst";
+    homepage = "https://github.com/ApeWorX/hexbytes";
+    changelog = "https://github.com/ApeWorX/hexbytes/blob/v${version}/docs/release_notes.rst";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/highdicom/default.nix b/pkgs/development/python-modules/highdicom/default.nix
index 94f89f5e3513..f2f25f28ba6b 100644
--- a/pkgs/development/python-modules/highdicom/default.nix
+++ b/pkgs/development/python-modules/highdicom/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "MGHComputationalPathology";
+    owner = "ImagingDataCommons";
     repo = "highdicom";
     tag = "v${version}";
     hash = "sha256-Tfy7u5MVapRE24CZLFzTnYChnH9JJ9V7FuUhDoktBFc=";
diff --git a/pkgs/development/python-modules/holidays/default.nix b/pkgs/development/python-modules/holidays/default.nix
index d2f8426e201a..a32a8c50aef8 100644
--- a/pkgs/development/python-modules/holidays/default.nix
+++ b/pkgs/development/python-modules/holidays/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "vacanza";
-    repo = "python-holidays";
+    repo = "holidays";
     tag = "v${finalAttrs.version}";
     hash = "sha256-DPp8gejmRsOYhIT0BZRrYsFHEQGpyWbH+K6BpWEecTE=";
   };
@@ -63,7 +63,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Generate and work with holidays in Python";
-    homepage = "https://github.com/vacanza/python-holidays";
+    homepage = "https://github.com/vacanza/holidays";
     changelog = "https://github.com/vacanza/holidays/blob/${finalAttrs.src.tag}/CHANGES.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
diff --git a/pkgs/development/python-modules/html-tag-names/default.nix b/pkgs/development/python-modules/html-tag-names/default.nix
index 3cce64266afb..651e4295bed7 100644
--- a/pkgs/development/python-modules/html-tag-names/default.nix
+++ b/pkgs/development/python-modules/html-tag-names/default.nix
@@ -11,7 +11,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "Riverside-Healthcare";
+    owner = "djlint";
     repo = "html-tag-names";
     rev = version;
     hash = "sha256-2YywP4/0yocejuJwanC5g9BR7mcy5C+zMhCjNZ9FRH4=";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "List of known HTML tags";
-    homepage = "https://github.com/Riverside-Healthcare/html-tag-names";
+    homepage = "https://github.com/djlint/html-tag-names";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ traxys ];
   };
diff --git a/pkgs/development/python-modules/html-void-elements/default.nix b/pkgs/development/python-modules/html-void-elements/default.nix
index df94cbaaf311..08be4598fee0 100644
--- a/pkgs/development/python-modules/html-void-elements/default.nix
+++ b/pkgs/development/python-modules/html-void-elements/default.nix
@@ -11,7 +11,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "Riverside-Healthcare";
+    owner = "djlint";
     repo = "html-void-elements";
     rev = version;
     hash = "sha256-Q5OEczTdgCCyoOsKv3MKRE3w4t/qyPG4YKbF19jlC88=";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "List of HTML void tag names";
-    homepage = "https://github.com/Riverside-Healthcare/html-void-elements";
+    homepage = "https://github.com/djlint/html-void-elements";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ traxys ];
   };
diff --git a/pkgs/development/python-modules/html2pdf4doc/default.nix b/pkgs/development/python-modules/html2pdf4doc/default.nix
index f47f4012a0f5..6c77b0bc50f9 100644
--- a/pkgs/development/python-modules/html2pdf4doc/default.nix
+++ b/pkgs/development/python-modules/html2pdf4doc/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "mettta";
+    owner = "strictdoc-project";
     repo = "html2pdf4doc_python";
     tag = version;
     hash = "sha256-d5Y1llC7Yb1Vw2tvxAhgIw7wk18mFJ+sm8Rrr+UwxUI=";
@@ -43,8 +43,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Print HTML to PDF in the Browser – Python Package for HTML2PDF.js";
-    homepage = "https://github.com/mettta/html2pdf4doc_python";
-    changelog = "https://github.com/mettta/html2pdf4doc_python/releases/tag/${src.tag}";
+    homepage = "https://github.com/strictdoc-project/html2pdf4doc_python";
+    changelog = "https://github.com/strictdoc-project/html2pdf4doc_python/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ puzzlewolf ];
   };
diff --git a/pkgs/development/python-modules/hydra-core/default.nix b/pkgs/development/python-modules/hydra-core/default.nix
index bf80bfb70c7a..1b2166bad304 100644
--- a/pkgs/development/python-modules/hydra-core/default.nix
+++ b/pkgs/development/python-modules/hydra-core/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "facebookresearch";
+    owner = "hydra-ecosystem";
     repo = "hydra";
     tag = "v${finalAttrs.version}";
     hash = "sha256-Z71H0kE/iRh88b71jX7iPW8B2W3nscCj+SyVNfMkoXw=";
@@ -40,10 +40,10 @@ buildPythonPackage (finalAttrs: {
     (replaceVars ./antlr4.patch {
       antlr_jar = "${antlr4.out}/share/java/antlr-${antlr4.version}-complete.jar";
     })
-    # https://github.com/facebookresearch/hydra/pull/2731
+    # https://github.com/hydra-ecosystem/hydra/pull/2731
     (fetchpatch {
       name = "setuptools-67.5.0-test-compatibility.patch";
-      url = "https://github.com/facebookresearch/hydra/commit/25873841ed8159ab25a0c652781c75cc4a9d6e08.patch";
+      url = "https://github.com/hydra-ecosystem/hydra/commit/25873841ed8159ab25a0c652781c75cc4a9d6e08.patch";
       hash = "sha256-oUfHlJP653o3RDtknfb8HaaF4fpebdR/OcbKHzJFK/Q=";
     })
   ];
@@ -146,7 +146,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Framework for configuring complex applications";
     homepage = "https://hydra.cc";
-    changelog = "https://github.com/facebookresearch/hydra/blob/${finalAttrs.src.tag}/NEWS.md";
+    changelog = "https://github.com/hydra-ecosystem/hydra/blob/${finalAttrs.src.tag}/NEWS.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ bcdarwin ];
   };
diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index ad67b7ef523e..678253aa73a6 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "cloud-copilot";
+    owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
     hash = "sha256-otga2dNu+XFCVdRTeHVWbfgFWNUeaJw9aPvYSQvh9VE=";
@@ -30,8 +30,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Module for utilizing AWS IAM data for Services, Actions, Resources, and Condition Keys";
-    homepage = "https://github.com/cloud-copilot/iam-data-python";
-    changelog = "https://github.com/cloud-copilot/iam-data-python/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/act-security-labs/iam-data-python";
+    changelog = "https://github.com/act-security-labs/iam-data-python/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/icalendar-compatibility/default.nix b/pkgs/development/python-modules/icalendar-compatibility/default.nix
index 8db36d809ef2..0c69d09e2ad0 100644
--- a/pkgs/development/python-modules/icalendar-compatibility/default.nix
+++ b/pkgs/development/python-modules/icalendar-compatibility/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "niccokunzmann";
+    owner = "PyCalendar";
     repo = "icalendar_compatibility";
     tag = "v${version}";
     hash = "sha256-rHx4wuLKSBI3/3ShxtpyyuK+iWULpbzfDN8DCNUryHg=";
@@ -40,7 +40,7 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
-    # https://github.com/niccokunzmann/icalendar_compatibility/issues/5
+    # https://github.com/PyCalendar/icalendar_compatibility/issues/5
     "test_geo_location_is_also_escaped"
   ];
 
diff --git a/pkgs/development/python-modules/icalendar-searcher/default.nix b/pkgs/development/python-modules/icalendar-searcher/default.nix
index 219df721c4fa..867936117b1d 100644
--- a/pkgs/development/python-modules/icalendar-searcher/default.nix
+++ b/pkgs/development/python-modules/icalendar-searcher/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "python-caldav";
+    owner = "PyCalendar";
     repo = "icalendar-searcher";
     tag = "v${version}";
     hash = "sha256-FNrc+SQar8vftn2zGtMtQW5Tb9KwELSozt8oO4ogxn0=";
@@ -44,9 +44,9 @@ buildPythonPackage rec {
   ++ lib.concatAttrValues optional-dependencies;
 
   meta = {
-    changelog = "https://github.com/python-caldav/icalendar-searcher/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/PyCalendar/icalendar-searcher/blob/${src.tag}/CHANGELOG.md";
     description = "Search, filter and sort iCalendar components";
-    homepage = "https://github.com/python-caldav/icalendar-searcher";
+    homepage = "https://github.com/PyCalendar/icalendar-searcher";
     license = lib.licenses.agpl3Only;
     maintainers = [ lib.maintainers.dotlambda ];
   };
diff --git a/pkgs/development/python-modules/icalevents/default.nix b/pkgs/development/python-modules/icalevents/default.nix
index c1677c364ce5..f26e6a60856b 100644
--- a/pkgs/development/python-modules/icalevents/default.nix
+++ b/pkgs/development/python-modules/icalevents/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jazzband";
+    owner = "eigenmannmartin";
     repo = "icalevents";
     tag = version;
     hash = "sha256-QDqmcZY/UANVKRjk1ZFEFHgrjtD+hXE4qd3tX64sE7c=";
@@ -48,9 +48,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "icalevents" ];
 
   meta = {
-    changelog = "https://github.com/jazzband/icalevents/releases/tag/${src.tag}";
+    changelog = "https://github.com/eigenmannmartin/icalevents/releases/tag/${src.tag}";
     description = "Python module for iCal URL/file parsing and querying";
-    homepage = "https://github.com/jazzband/icalevents";
+    homepage = "https://github.com/eigenmannmartin/icalevents";
     maintainers = with lib.maintainers; [ jamiemagee ];
     license = lib.licenses.mit;
   };
diff --git a/pkgs/development/python-modules/image-go-nord/default.nix b/pkgs/development/python-modules/image-go-nord/default.nix
index c01936c1ce60..c38b8a110775 100644
--- a/pkgs/development/python-modules/image-go-nord/default.nix
+++ b/pkgs/development/python-modules/image-go-nord/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   pyproject = false;
 
   src = fetchFromGitHub {
-    owner = "Schrodinger-Hat";
+    owner = "Schroedinger-Hat";
     repo = "ImageGoNord-pip";
     tag = "v${version}";
     hash = "sha256-rPp4QrkbDhrdpfynRUYgxpNgUNxU+3h54Ea7s/+u1kI=";
@@ -41,7 +41,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Tool that can convert rgb images to nordtheme palette";
-    homepage = "https://github.com/Schrodinger-Hat/ImageGoNord-pip";
+    homepage = "https://github.com/Schroedinger-Hat/ImageGoNord-pip";
     changelog = "https://github.com/Schroedinger-Hat/ImageGoNord-pip/releases/tag/v${version}";
     license = lib.licenses.agpl3Only;
     maintainers = [ ];
diff --git a/pkgs/development/python-modules/incomfort-client/default.nix b/pkgs/development/python-modules/incomfort-client/default.nix
index 200e542e006c..3283ca576229 100644
--- a/pkgs/development/python-modules/incomfort-client/default.nix
+++ b/pkgs/development/python-modules/incomfort-client/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "zxdavb";
+    owner = "jbouwh";
     repo = "incomfort-client";
     tag = "v${finalAttrs.version}";
     hash = "sha256-OxrsRoP3HLHEE2YVLUEXA+VlYNoAJR+1Uph11M/Zv68=";
@@ -36,7 +36,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Python module to poll Intergas boilers via a Lan2RF gateway";
-    homepage = "https://github.com/zxdavb/incomfort-client";
+    homepage = "https://github.com/jbouwh/incomfort-client";
     changelog = "https://github.com/jbouwh/incomfort-client/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
diff --git a/pkgs/development/python-modules/instructor/default.nix b/pkgs/development/python-modules/instructor/default.nix
index 6d7dd15fec70..b1947c43e3f0 100644
--- a/pkgs/development/python-modules/instructor/default.nix
+++ b/pkgs/development/python-modules/instructor/default.nix
@@ -37,7 +37,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jxnl";
+    owner = "567-labs";
     repo = "instructor";
     tag = "v${finalAttrs.version}";
     hash = "sha256-nBVjmd+Y/woAOtLU4pUQiKrVAtpSBng0PpDc8TLk8fE=";
@@ -120,8 +120,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Structured outputs for llm";
-    homepage = "https://github.com/jxnl/instructor";
-    changelog = "https://github.com/jxnl/instructor/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/567-labs/instructor";
+    changelog = "https://github.com/567-labs/instructor/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mic92 ];
     mainProgram = "instructor";
diff --git a/pkgs/development/python-modules/itypes/default.nix b/pkgs/development/python-modules/itypes/default.nix
index c58ce134a5f3..6dc07bbaf6c0 100644
--- a/pkgs/development/python-modules/itypes/default.nix
+++ b/pkgs/development/python-modules/itypes/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     repo = "itypes";
-    owner = "tomchristie";
+    owner = "PavanTatikonda";
     rev = version;
     hash = "sha256-omQmXzO0rk2Zh26idAPosdMW/r0bFQ2v2HkxddOVUNI=";
   };
@@ -25,7 +25,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Simple immutable types for python";
-    homepage = "https://github.com/tomchristie/itypes";
+    homepage = "https://github.com/PavanTatikonda/itypes";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/jarowinkler/default.nix b/pkgs/development/python-modules/jarowinkler/default.nix
index df5bc14be9b2..2736b69736b8 100644
--- a/pkgs/development/python-modules/jarowinkler/default.nix
+++ b/pkgs/development/python-modules/jarowinkler/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "maxbachmann";
+    owner = "rapidfuzz";
     repo = "JaroWinkler";
     tag = "v${version}";
     hash = "sha256-B3upTBNqMyi+CH7Zx04wceEXjGJnr6S3BIl87AQkfbo=";
@@ -34,8 +34,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Library for fast approximate string matching using Jaro and Jaro-Winkler similarity";
-    homepage = "https://github.com/maxbachmann/JaroWinkler";
-    changelog = "https://github.com/maxbachmann/JaroWinkler/blob/${src.rev}/CHANGELOG.md";
+    homepage = "https://github.com/rapidfuzz/JaroWinkler";
+    changelog = "https://github.com/rapidfuzz/JaroWinkler/blob/${src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
index 6acd44c2a3c4..becd13aa22db 100644
--- a/pkgs/development/python-modules/jax/default.nix
+++ b/pkgs/development/python-modules/jax/default.nix
@@ -48,7 +48,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "google";
+    owner = "jax-ml";
     repo = "jax";
     # google/jax contains tags for jax and jaxlib. Only use jax tags!
     tag = "jax-v${finalAttrs.version}";
@@ -58,7 +58,7 @@ buildPythonPackage (finalAttrs: {
   build-system = [ setuptools ];
 
   # The version is automatically set to ".dev" if this variable is not set.
-  # https://github.com/google/jax/commit/e01f2617b85c5bdffc5ffb60b3d8d8ca9519a1f3
+  # https://github.com/jax-ml/jax/commit/e01f2617b85c5bdffc5ffb60b3d8d8ca9519a1f3
   env.JAX_RELEASE = "1";
 
   dependencies = [
@@ -115,7 +115,7 @@ buildPythonPackage (finalAttrs: {
   preCheck =
     # Prevents `tests/export_back_compat_test.py::CompatTest::test_*` tests from failing on darwin with
     # PermissionError: [Errno 13] Permission denied: '/tmp/back_compat_testdata/test_*.py'
-    # See https://github.com/google/jax/blob/jaxlib-v0.4.27/jax/_src/internal_test_util/export_back_compat_test_util.py#L240-L241
+    # See https://github.com/jax-ml/jax/blob/jaxlib-v0.4.27/jax/_src/internal_test_util/export_back_compat_test_util.py#L240-L241
     # NOTE: this doesn't seem to be an issue on linux
     lib.optionalString stdenv.hostPlatform.isDarwin ''
       export TEST_UNDECLARED_OUTPUTS_DIR=$(mktemp -d)
@@ -131,7 +131,7 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ lib.optionals usingMKL [
     # See
-    #  * https://github.com/google/jax/issues/9705
+    #  * https://github.com/jax-ml/jax/issues/9705
     #  * https://discourse.nixos.org/t/getting-different-results-for-the-same-build-on-two-equally-configured-machines/17921
     #  * https://github.com/NixOS/nixpkgs/issues/161960
     "test_custom_linear_solve_cholesky"
diff --git a/pkgs/development/python-modules/jishaku/default.nix b/pkgs/development/python-modules/jishaku/default.nix
index 582b1a306064..31148b538a5b 100644
--- a/pkgs/development/python-modules/jishaku/default.nix
+++ b/pkgs/development/python-modules/jishaku/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "Gorialis";
+    owner = "scarletcafe";
     repo = "jishaku";
     tag = finalAttrs.version;
     hash = "sha256-8kSdzrut7LYjglpHc5dToOIQTrPsW4lVAeIWY4rzdmU=";
@@ -55,7 +55,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Debugging and testing cog for discord.py bots";
     homepage = "https://jishaku.readthedocs.io/en/latest";
-    changelog = "https://github.com/Gorialis/jishaku/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/scarletcafe/jishaku/releases/tag/${finalAttrs.src.tag}";
     maintainers = [ ];
     mainProgram = "jishaku";
     license = lib.licenses.mit;
diff --git a/pkgs/development/python-modules/jmp/default.nix b/pkgs/development/python-modules/jmp/default.nix
index 8fbf44af45b2..a30d6a4c145f 100644
--- a/pkgs/development/python-modules/jmp/default.nix
+++ b/pkgs/development/python-modules/jmp/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "deepmind";
+    owner = "google-deepmind";
     repo = "jmp";
     tag = "v${finalAttrs.version}";
     hash = "sha256-+PefZU1209vvf1SfF8DXiTvKYEnZ4y8iiIr8yKikx9Y=";
@@ -46,7 +46,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "This library implements support for mixed precision training in JAX";
-    homepage = "https://github.com/deepmind/jmp";
+    homepage = "https://github.com/google-deepmind/jmp";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ ndl ];
   };
diff --git a/pkgs/development/python-modules/jpype1/default.nix b/pkgs/development/python-modules/jpype1/default.nix
index bfb58b5382d5..a30550fc583e 100644
--- a/pkgs/development/python-modules/jpype1/default.nix
+++ b/pkgs/development/python-modules/jpype1/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "originell";
+    owner = "jpype-project";
     repo = "jpype";
     tag = "v${version}";
     hash = "sha256-CDiVQugxLgmUwAG0e0ryamWvrjUaJxJrU0YSFIIWS1I=";
@@ -56,7 +56,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    homepage = "https://github.com/originell/jpype/";
+    homepage = "https://github.com/jpype-project/jpype/";
     sourceProvenance = with lib.sourceTypes; [
       fromSource
       binaryBytecode
diff --git a/pkgs/development/python-modules/jsonargparse/default.nix b/pkgs/development/python-modules/jsonargparse/default.nix
index 2cb679a3eab1..551b3d27d3b6 100644
--- a/pkgs/development/python-modules/jsonargparse/default.nix
+++ b/pkgs/development/python-modules/jsonargparse/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "omni-us";
+    owner = "mauvilsa";
     repo = "jsonargparse";
     tag = "v${finalAttrs.version}";
     hash = "sha256-DVt6gytbGFMXVUDWFoqjV7i2HILSStRQDVQ0IOdxNkw=";
@@ -83,8 +83,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Module to implement minimal boilerplate CLIs derived from various sources";
-    homepage = "https://github.com/omni-us/jsonargparse";
-    changelog = "https://github.com/omni-us/jsonargparse/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
+    homepage = "https://github.com/mauvilsa/jsonargparse";
+    changelog = "https://github.com/mauvilsa/jsonargparse/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/jsonpath-ng/default.nix b/pkgs/development/python-modules/jsonpath-ng/default.nix
index d826559764f4..b8bb949dd2bc 100644
--- a/pkgs/development/python-modules/jsonpath-ng/default.nix
+++ b/pkgs/development/python-modules/jsonpath-ng/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   pypropject = true;
 
   src = fetchFromGitHub {
-    owner = "h2non";
+    owner = "jsonpath-ng";
     repo = "jsonpath-ng";
     tag = "v${version}";
     hash = "sha256-soCSMOHJpAM/tOaydvv8tGS/VewtSMBteDNipSPttI0=";
@@ -35,8 +35,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "JSONPath implementation";
-    homepage = "https://github.com/h2non/jsonpath-ng";
-    changelog = "https://github.com/h2non/jsonpath-ng/blob/v${version}/History.md";
+    homepage = "https://github.com/jsonpath-ng/jsonpath-ng";
+    changelog = "https://github.com/jsonpath-ng/jsonpath-ng/blob/v${version}/History.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "jsonpath_ng";
diff --git a/pkgs/development/python-modules/jupytext/default.nix b/pkgs/development/python-modules/jupytext/default.nix
index d5b98e95b5eb..ceee3408ff9f 100644
--- a/pkgs/development/python-modules/jupytext/default.nix
+++ b/pkgs/development/python-modules/jupytext/default.nix
@@ -35,7 +35,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "mwouts";
+    owner = "jupytext";
     repo = "jupytext";
     tag = "v${finalAttrs.version}";
     hash = "sha256-Zu06i29qOW6cRu966Q3D7uGoLyO0yQEetzrLOrwOmKc=";
@@ -120,8 +120,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Jupyter notebooks as Markdown documents, Julia, Python or R scripts";
-    homepage = "https://github.com/mwouts/jupytext";
-    changelog = "https://github.com/mwouts/jupytext/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/jupytext/jupytext";
+    changelog = "https://github.com/jupytext/jupytext/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     teams = [ lib.teams.jupyter ];
     mainProgram = "jupytext";
diff --git a/pkgs/development/python-modules/kagglesdk/default.nix b/pkgs/development/python-modules/kagglesdk/default.nix
index d46a1a773580..8e411631346a 100644
--- a/pkgs/development/python-modules/kagglesdk/default.nix
+++ b/pkgs/development/python-modules/kagglesdk/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "Kaggle";
-    repo = "kagglesdk";
+    repo = "kaggle-sdk-python";
     tag = "v${finalAttrs.version}";
     hash = "sha256-R88x9jlvY2UIksiDjgQJHvb+dpkda1GPYwEh9KWkZi4=";
   };
@@ -40,8 +40,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Bindings to access Kaggle endpoints";
-    homepage = "https://github.com/Kaggle/kagglesdk";
-    changelog = "https://github.com/Kaggle/kagglesdk/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/Kaggle/kaggle-sdk-python";
+    changelog = "https://github.com/Kaggle/kaggle-sdk-python/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
diff --git a/pkgs/development/python-modules/kasa-crypt/default.nix b/pkgs/development/python-modules/kasa-crypt/default.nix
index 1570db48c76b..dcc31ee71e8c 100644
--- a/pkgs/development/python-modules/kasa-crypt/default.nix
+++ b/pkgs/development/python-modules/kasa-crypt/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "bdraco";
+    owner = "python-kasa";
     repo = "kasa-crypt";
     tag = "v${version}";
     hash = "sha256-rSRLrlV3QLatI2G8sd2jDwd6U8k4MrJil62ki1kNEMc=";
@@ -36,8 +36,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Fast kasa crypt";
-    homepage = "https://github.com/bdraco/kasa-crypt";
-    changelog = "https://github.com/bdraco/kasa-crypt/blob/${src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/python-kasa/kasa-crypt";
+    changelog = "https://github.com/python-kasa/kasa-crypt/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/kinparse/default.nix b/pkgs/development/python-modules/kinparse/default.nix
index 7dc864b5b834..f832d0420c15 100644
--- a/pkgs/development/python-modules/kinparse/default.nix
+++ b/pkgs/development/python-modules/kinparse/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "xesscorp";
+    owner = "devbisme";
     repo = "kinparse";
     tag = version;
     hash = "sha256-170e2uhqpk6u/hahivWYubr3Ptb8ijymJSxhxrAfuyI=";
@@ -43,7 +43,7 @@ buildPythonPackage rec {
   meta = {
     description = "Parser for KiCad EESCHEMA netlists";
     mainProgram = "kinparse";
-    homepage = "https://github.com/xesscorp/kinparse";
+    homepage = "https://github.com/devbisme/kinparse";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ matthuszagh ];
   };
diff --git a/pkgs/development/python-modules/kiss-headers/default.nix b/pkgs/development/python-modules/kiss-headers/default.nix
index c8a8a6aaec8d..0a952a28ffca 100644
--- a/pkgs/development/python-modules/kiss-headers/default.nix
+++ b/pkgs/development/python-modules/kiss-headers/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "Ousret";
+    owner = "jawah";
     repo = "kiss-headers";
     tag = version;
     hash = "sha256-h0e7kFbn6qxIeSG85qetBg6IeSi/2YAaZLGS0+JH2g8=";
@@ -43,7 +43,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python package for HTTP/1.1 style headers";
-    homepage = "https://github.com/Ousret/kiss-headers";
+    homepage = "https://github.com/jawah/kiss-headers";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/lance-namespace-urllib3-client/default.nix b/pkgs/development/python-modules/lance-namespace-urllib3-client/default.nix
index 8e6c7c5f2b7f..1c277e6065e9 100644
--- a/pkgs/development/python-modules/lance-namespace-urllib3-client/default.nix
+++ b/pkgs/development/python-modules/lance-namespace-urllib3-client/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "lancedb";
+    owner = "lance-format";
     repo = "lance-namespace";
     tag = "v${finalAttrs.version}";
     hash = "sha256-Wnm9zQCVnlRECxiLZYjX46/+2rU8tpC/s/NKyoS5rO0=";
@@ -49,7 +49,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Lance namespace OpenAPI specification";
-    homepage = "https://github.com/lancedb/lance-namespace/tree/main/python/lance_namespace_urllib3_client";
+    homepage = "https://github.com/lance-format/lance-namespace/tree/main/python/lance_namespace_urllib3_client";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
diff --git a/pkgs/development/python-modules/lance-namespace/default.nix b/pkgs/development/python-modules/lance-namespace/default.nix
index 0ff5f4385464..3ee802db71f8 100644
--- a/pkgs/development/python-modules/lance-namespace/default.nix
+++ b/pkgs/development/python-modules/lance-namespace/default.nix
@@ -34,7 +34,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "lancedb";
+    owner = "lance-format";
     repo = "lance-namespace";
     tag = "v${finalAttrs.version}";
     hash = "sha256-Wnm9zQCVnlRECxiLZYjX46/+2rU8tpC/s/NKyoS5rO0=";
@@ -101,7 +101,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Open specification on top of the storage-based Lance table and file format to standardize access to a collection of Lance tables";
-    homepage = "https://github.com/lancedb/lance-namespace/tree/main/python/lance_namespace";
+    homepage = "https://github.com/lance-format/lance-namespace/tree/main/python/lance_namespace";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
diff --git a/pkgs/development/python-modules/lanms-neo/default.nix b/pkgs/development/python-modules/lanms-neo/default.nix
index 6346abae1317..3119736a97d2 100644
--- a/pkgs/development/python-modules/lanms-neo/default.nix
+++ b/pkgs/development/python-modules/lanms-neo/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage {
   format = "setuptools";
 
   src = fetchFromGitHub {
-    owner = "gen-ko";
+    owner = "yuanliu939";
     repo = "lanms-neo";
     rev = "6510e19e731a1e105d42b2fbda64de41c169ce2e";
     hash = "sha256-0fs4RNN1ptiir7GfR9B8HK0VqTkk5PbVJxgKiDId3po=";
@@ -30,7 +30,7 @@ buildPythonPackage {
 
   meta = {
     description = "Standalone module for Locality-Aware NMS";
-    homepage = "https://github.com/gen-ko/lanms-neo";
+    homepage = "https://github.com/yuanliu939/lanms-neo";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ happysalada ];
   };
diff --git a/pkgs/development/python-modules/lazy-loader/default.nix b/pkgs/development/python-modules/lazy-loader/default.nix
index 13e560eee151..30dac57d54fb 100644
--- a/pkgs/development/python-modules/lazy-loader/default.nix
+++ b/pkgs/development/python-modules/lazy-loader/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "scientific-python";
-    repo = "lazy_loader";
+    repo = "lazy-loader";
     tag = "v${version}";
     hash = "sha256-4Kid6yhm9C2liPoW+NlCsOiBZvv6iYt7hDunARc4PRY=";
   };
@@ -26,8 +26,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Populate library namespace without incurring immediate import costs";
-    homepage = "https://github.com/scientific-python/lazy_loader";
-    changelog = "https://github.com/scientific-python/lazy_loader/releases/tag/v${version}";
+    homepage = "https://github.com/scientific-python/lazy-loader";
+    changelog = "https://github.com/scientific-python/lazy-loader/releases/tag/v${version}";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/libpass/default.nix b/pkgs/development/python-modules/libpass/default.nix
index ff93897c47da..c8806da2fd71 100644
--- a/pkgs/development/python-modules/libpass/default.nix
+++ b/pkgs/development/python-modules/libpass/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "ThirVondukr";
+    owner = "notypecheck";
     repo = "passlib";
     tag = finalAttrs.version;
     hash = "sha256-d+iBTJrUzzLXAnbIJ56NHg8dZrv7Qd3ikNWOhXBiUzM=";
@@ -57,9 +57,9 @@ buildPythonPackage (finalAttrs: {
   ];
 
   meta = {
-    changelog = "https://github.com/ThirVondukr/passlib/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/notypecheck/passlib/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Comprehensive password hashing framework supporting over 30 schemes";
-    homepage = "https://github.com/ThirVondukr/passlib";
+    homepage = "https://github.com/notypecheck/passlib";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
diff --git a/pkgs/development/python-modules/linode-api/default.nix b/pkgs/development/python-modules/linode-api/default.nix
index c9896d748284..66e419bf512d 100644
--- a/pkgs/development/python-modules/linode-api/default.nix
+++ b/pkgs/development/python-modules/linode-api/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   # Sources from Pypi exclude test fixtures
   src = fetchFromGitHub {
     owner = "linode";
-    repo = "python-linode-api";
+    repo = "linode_api4-python";
     tag = "v${version}";
     hash = "sha256-d9VgHHbyEcFHy3bM2KpuwUN3Su7ABYqYRWL+nOZ1Xd4=";
   };
@@ -47,7 +47,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python library for the Linode API v4";
-    homepage = "https://github.com/linode/python-linode-api";
+    homepage = "https://github.com/linode/linode_api4-python";
     changelog = "https://github.com/linode/linode_api4-python/releases/tag/${src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ glenns ];
diff --git a/pkgs/development/python-modules/llm-deepseek/default.nix b/pkgs/development/python-modules/llm-deepseek/default.nix
index c0cb3668dc7f..2ff7c29b2164 100644
--- a/pkgs/development/python-modules/llm-deepseek/default.nix
+++ b/pkgs/development/python-modules/llm-deepseek/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "abrasumente233";
+    owner = "rumisle";
     repo = "llm-deepseek";
     tag = version;
     hash = "sha256-yrNvIGnU9Q/0H786DsM0wGEwfxZYIk8IXhqC4mWaQAA=";
@@ -29,8 +29,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "LLM plugin providing access to Deepseek models.";
-    homepage = "https://github.com/abrasumente233/llm-deepseek";
-    changelog = "https://github.com/abrasumente233/llm-deepseek/releases/tag/${version}/CHANGELOG.md";
+    homepage = "https://github.com/rumisle/llm-deepseek";
+    changelog = "https://github.com/rumisle/llm-deepseek/releases/tag/${version}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ philiptaron ];
   };
diff --git a/pkgs/development/python-modules/llm-lmstudio/default.nix b/pkgs/development/python-modules/llm-lmstudio/default.nix
index 35ea01899c26..5d4c745cce64 100644
--- a/pkgs/development/python-modules/llm-lmstudio/default.nix
+++ b/pkgs/development/python-modules/llm-lmstudio/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "agustif";
+    owner = "llm-lmstudio";
     repo = "llm-lmstudio";
     rev = "v${version}";
     hash = "sha256-dPrkvoVLDIk/JxUhvUUyjMzovH+Q/O13eTdA6qvdKxY=";
@@ -51,8 +51,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Plugin to use local models via LM Studio API with https://llm.datasette.io";
-    homepage = "https://github.com/agustif/llm-lmstudio";
-    changelog = "https://github.com/agustif/llm-lmstudio/blob/${src.rev}/CHANGELOG.md";
+    homepage = "https://github.com/llm-lmstudio/llm-lmstudio";
+    changelog = "https://github.com/llm-lmstudio/llm-lmstudio/blob/${src.rev}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ dwt ];
   };
diff --git a/pkgs/development/python-modules/loqedapi/default.nix b/pkgs/development/python-modules/loqedapi/default.nix
index bf6e24d6f0c9..ec1d69304bd8 100644
--- a/pkgs/development/python-modules/loqedapi/default.nix
+++ b/pkgs/development/python-modules/loqedapi/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "cpolhout";
+    owner = "mikewoudenberg";
     repo = "loqedAPI";
     tag = "v${finalAttrs.version}";
     hash = "sha256-9IYVFa2yQshDhc2vGJs3ZfF4Ju6wlkif0UivWFl8jCw=";
@@ -37,8 +37,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Module to interact with the Loqed Smart Door Lock API";
-    homepage = "https://github.com/cpolhout/loqedAPI";
-    changelog = "https://github.com/cpolhout/loqedAPI/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/mikewoudenberg/loqedAPI";
+    changelog = "https://github.com/mikewoudenberg/loqedAPI/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/lsassy/default.nix b/pkgs/development/python-modules/lsassy/default.nix
index 00a0ebab97cc..c6c06c41e929 100644
--- a/pkgs/development/python-modules/lsassy/default.nix
+++ b/pkgs/development/python-modules/lsassy/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "Hackndo";
+    owner = "login-securite";
     repo = "lsassy";
     tag = "v${finalAttrs.version}";
     hash = "sha256-lPbZnoR6qWfVBSRAbTJsKpjBieidNsYgAXI3CXHEt1w=";
@@ -43,8 +43,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Python module to extract data from Local Security Authority Subsystem Service (LSASS)";
-    homepage = "https://github.com/Hackndo/lsassy";
-    changelog = "https://github.com/Hackndo/lsassy/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/login-securite/lsassy";
+    changelog = "https://github.com/login-securite/lsassy/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "lsassy";
diff --git a/pkgs/development/python-modules/matrix-nio/default.nix b/pkgs/development/python-modules/matrix-nio/default.nix
index 2eb6b284fec3..3676d59ed49c 100644
--- a/pkgs/development/python-modules/matrix-nio/default.nix
+++ b/pkgs/development/python-modules/matrix-nio/default.nix
@@ -49,7 +49,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "poljar";
+    owner = "matrix-nio";
     repo = "matrix-nio";
     tag = version;
     hash = "sha256-bypPBVArN+UnS4Zje603CgJspQsirgkkIHm6juwRigc=";
@@ -165,8 +165,8 @@ buildPythonPackage rec {
   };
 
   meta = {
-    homepage = "https://github.com/poljar/matrix-nio";
-    changelog = "https://github.com/poljar/matrix-nio/blob/${version}/CHANGELOG.md";
+    homepage = "https://github.com/matrix-nio/matrix-nio";
+    changelog = "https://github.com/matrix-nio/matrix-nio/blob/${version}/CHANGELOG.md";
     description = "Python Matrix client library, designed according to sans I/O principles";
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [
diff --git a/pkgs/development/python-modules/maxcube-api/default.nix b/pkgs/development/python-modules/maxcube-api/default.nix
index 07fe03a4f79f..c9e327fe8bb9 100644
--- a/pkgs/development/python-modules/maxcube-api/default.nix
+++ b/pkgs/development/python-modules/maxcube-api/default.nix
@@ -11,7 +11,7 @@ buildPythonPackage rec {
   format = "setuptools";
 
   src = fetchFromGitHub {
-    owner = "hackercowboy";
+    owner = "uebelack";
     repo = "python-${pname}";
     rev = "V${version}";
     hash = "sha256-1Zu+sv0g2gbF2antSDJL6hh5cD8pdzzucJJie90LZoI=";
@@ -35,7 +35,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "eQ-3/ELV MAX! Cube Python API";
-    homepage = "https://github.com/hackercowboy/python-maxcube-api";
+    homepage = "https://github.com/uebelack/python-maxcube-api";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/maya/default.nix b/pkgs/development/python-modules/maya/default.nix
index 82a064973683..f6a15f862fb7 100644
--- a/pkgs/development/python-modules/maya/default.nix
+++ b/pkgs/development/python-modules/maya/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "timofurrer";
+    owner = "kennethreitz";
     repo = "maya";
     tag = "v${version}";
     hash = "sha256-4fUyUqVQk/AcQL3xMnU1cQlF5yiD/N9NPAsUPuDTTNY=";
@@ -52,14 +52,14 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "maya" ];
 
   disabledTests = [
-    # https://github.com/timofurrer/maya/issues/202
+    # https://github.com/kennethreitz/maya/issues/202
     "test_parse_iso8601"
   ];
 
   meta = {
     description = "Datetimes for Humans";
-    homepage = "https://github.com/timofurrer/maya";
-    changelog = "https://github.com/timofurrer/maya/releases/tag/v${version}";
+    homepage = "https://github.com/kennethreitz/maya";
+    changelog = "https://github.com/kennethreitz/maya/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/mdformat/default.nix b/pkgs/development/python-modules/mdformat/default.nix
index d818cf5f9a59..fad0ceaf0496 100644
--- a/pkgs/development/python-modules/mdformat/default.nix
+++ b/pkgs/development/python-modules/mdformat/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
   disabled = pythonOlder "3.12";
 
   src = fetchFromGitHub {
-    owner = "executablebooks";
+    owner = "hukkin";
     repo = "mdformat";
     tag = finalAttrs.version;
     hash = "sha256-fo4xO4Y89qPAggEjwuf6dnTyu1JzhZVdJyUqGNpti7g=";
@@ -41,7 +41,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "CommonMark compliant Markdown formatter";
     homepage = "https://mdformat.rtfd.io/";
-    changelog = "https://github.com/executablebooks/mdformat/blob/${finalAttrs.src.tag}/docs/users/changelog.md";
+    changelog = "https://github.com/hukkin/mdformat/blob/${finalAttrs.src.tag}/docs/users/changelog.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       fab
diff --git a/pkgs/development/python-modules/mflux/default.nix b/pkgs/development/python-modules/mflux/default.nix
index 23b689e6b8ed..919de3bf588d 100644
--- a/pkgs/development/python-modules/mflux/default.nix
+++ b/pkgs/development/python-modules/mflux/default.nix
@@ -41,7 +41,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "filipstrand";
+    owner = "mflux-community";
     repo = "mflux";
     tag = "v.${finalAttrs.version}";
     hash = "sha256-rubwj4/XCUajnr1wp64rnzbvS+yXt9zbG6eT+DXEdko=";
@@ -152,8 +152,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "MLX native implementations of state-of-the-art generative image models";
-    homepage = "https://github.com/filipstrand/mflux";
-    changelog = "https://github.com/filipstrand/mflux/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/mflux-community/mflux";
+    changelog = "https://github.com/mflux-community/mflux/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
diff --git a/pkgs/development/python-modules/mirakuru/default.nix b/pkgs/development/python-modules/mirakuru/default.nix
index e7c105adca1b..1985bd81e8c8 100644
--- a/pkgs/development/python-modules/mirakuru/default.nix
+++ b/pkgs/development/python-modules/mirakuru/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "ClearcodeHQ";
+    owner = "dbfixtures";
     repo = "mirakuru";
     tag = "v${version}";
     hash = "sha256-3WyjvHxr+6kG+cLSCEZkHoA70mSoT66ubmp0W9g2yJM=";
@@ -67,7 +67,7 @@ buildPythonPackage rec {
   meta = {
     homepage = "https://github.com/dbfixtures/mirakuru";
     description = "Process orchestration tool designed for functional and integration tests";
-    changelog = "https://github.com/ClearcodeHQ/mirakuru/blob/${src.tag}/CHANGES.rst";
+    changelog = "https://github.com/dbfixtures/mirakuru/blob/${src.tag}/CHANGES.rst";
     license = lib.licenses.lgpl3Plus;
     maintainers = with lib.maintainers; [ bcdarwin ];
   };
diff --git a/pkgs/development/python-modules/mkdocs-custom-tags-attributes/default.nix b/pkgs/development/python-modules/mkdocs-custom-tags-attributes/default.nix
index 2a6f07b73c7e..db3bc59b1289 100644
--- a/pkgs/development/python-modules/mkdocs-custom-tags-attributes/default.nix
+++ b/pkgs/development/python-modules/mkdocs-custom-tags-attributes/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "Mara-Li";
+    owner = "Enveloppe";
     repo = "mkdocs-custom-tags-attributes";
     tag = "v${finalAttrs.version}";
     hash = "sha256-AtjUMk7v3+QI76nnPslqW/8LO11ld0YLSacHI6eaurs=";
@@ -34,8 +34,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "A mkdocs plugin to create custom attributes using hashtags";
-    homepage = "https://github.com/Mara-Li/mkdocs-custom-tags-attributes";
-    changelog = "https://github.com/Mara-Li/mkdocs-custom-tags-attributes/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    homepage = "https://github.com/Enveloppe/mkdocs-custom-tags-attributes";
+    changelog = "https://github.com/Enveloppe/mkdocs-custom-tags-attributes/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ drupol ];
     mainProgram = "mkdocs-custom-tags-attributes";
diff --git a/pkgs/development/python-modules/mkdocs-embed-file-plugin/default.nix b/pkgs/development/python-modules/mkdocs-embed-file-plugin/default.nix
index 4d7ce6705f38..0f800e21bbd4 100644
--- a/pkgs/development/python-modules/mkdocs-embed-file-plugin/default.nix
+++ b/pkgs/development/python-modules/mkdocs-embed-file-plugin/default.nix
@@ -21,8 +21,8 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "ObsidianPublisher";
-    repo = "mkdocs-embed_file-plugin";
+    owner = "Enveloppe";
+    repo = "mkdocs-embed-file";
     tag = "v${finalAttrs.version}";
     hash = "sha256-6FmMMaR+gyp5Gx0oXiDYvsr6uA8hwrV93YYrYkJsMNY=";
   };
@@ -58,8 +58,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "A way to embed a file present in your docs";
-    homepage = "https://github.com/ObsidianPublisher/mkdocs-embed_file-plugin";
-    changelog = "https://github.com/ObsidianPublisher/mkdocs-embed_file-plugin/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    homepage = "https://github.com/Enveloppe/mkdocs-embed-file";
+    changelog = "https://github.com/Enveloppe/mkdocs-embed-file/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = with lib.licenses; [
       agpl3Only
       agpl3Plus
diff --git a/pkgs/development/python-modules/mlx-vlm/default.nix b/pkgs/development/python-modules/mlx-vlm/default.nix
index 62375d7a6a56..54f3f3def93f 100644
--- a/pkgs/development/python-modules/mlx-vlm/default.nix
+++ b/pkgs/development/python-modules/mlx-vlm/default.nix
@@ -33,7 +33,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "Blaizzy";
+    owner = "Neywa-Labs";
     repo = "mlx-vlm";
     tag = "v${finalAttrs.version}";
     hash = "sha256-08cSwN8IkERxUaXyT9qAg9vmLw7FvU5qDygAkDsOxpU=";
@@ -92,8 +92,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Inference and fine-tuning of Vision Language Models (VLMs) on your Mac using MLX";
-    homepage = "https://github.com/Blaizzy/mlx-vlm";
-    changelog = "https://github.com/Blaizzy/mlx-vlm/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/Neywa-Labs/mlx-vlm";
+    changelog = "https://github.com/Neywa-Labs/mlx-vlm/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
     broken = true;
diff --git a/pkgs/development/python-modules/moderngl-window/default.nix b/pkgs/development/python-modules/moderngl-window/default.nix
index 5ab5711dc8e3..2090e9c2e568 100644
--- a/pkgs/development/python-modules/moderngl-window/default.nix
+++ b/pkgs/development/python-modules/moderngl-window/default.nix
@@ -34,7 +34,7 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "moderngl";
-    repo = "moderngl_window";
+    repo = "moderngl-window";
     tag = version;
     hash = "sha256-pElSwzNbZlZT8imK1UsLy2TyvS8TEM7hsVqLxEK1tbg=";
   };
diff --git a/pkgs/development/python-modules/monotonic-alignment-search/default.nix b/pkgs/development/python-modules/monotonic-alignment-search/default.nix
index ee2363c5e4e2..1bf1eb81ca93 100644
--- a/pkgs/development/python-modules/monotonic-alignment-search/default.nix
+++ b/pkgs/development/python-modules/monotonic-alignment-search/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "eginhard";
+    owner = "tts-hub";
     repo = "monotonic_alignment_search";
     tag = "v${version}";
     hash = "sha256-/a/hQW3LjpvbgjK/Z+nDeYkhEoIvdf1tRHesNIL1FWA=";
@@ -45,9 +45,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "monotonic_alignment_search" ];
 
   meta = {
-    homepage = "https://github.com/eginhard/monotonic_alignment_search";
+    homepage = "https://github.com/tts-hub/monotonic_alignment_search";
     description = "Monotonically align text and speech";
-    changelog = "https://github.com/eginhard/monotonic_alignment_search/releases/tag/${src.tag}";
+    changelog = "https://github.com/tts-hub/monotonic_alignment_search/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jbgi ];
   };
diff --git a/pkgs/development/python-modules/motioneye-client/default.nix b/pkgs/development/python-modules/motioneye-client/default.nix
index fab95b36d054..4300a1d81b64 100644
--- a/pkgs/development/python-modules/motioneye-client/default.nix
+++ b/pkgs/development/python-modules/motioneye-client/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "dermotduffy";
+    owner = "motioneye-project";
     repo = "motioneye-client";
     rev = "v${version}";
     hash = "sha256-YNeq0rmJWrOOW5zWAY+mshfB4EDXAXBHsC27O2EluGw=";
@@ -43,7 +43,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python library for motionEye";
-    homepage = "https://github.com/dermotduffy/motioneye-client";
+    homepage = "https://github.com/motioneye-project/motioneye-client";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     broken = stdenv.hostPlatform.isDarwin;
diff --git a/pkgs/development/python-modules/mqtt2influxdb/default.nix b/pkgs/development/python-modules/mqtt2influxdb/default.nix
index e950291e1db0..1be6c619707f 100644
--- a/pkgs/development/python-modules/mqtt2influxdb/default.nix
+++ b/pkgs/development/python-modules/mqtt2influxdb/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "hardwario";
-    repo = "bch-mqtt2influxdb";
+    repo = "mqtt2influxdb";
     tag = "v${version}";
     hash = "sha256-DS1k3JcTUK0yXRkJSFMeIZHSXpiIgSXJPZb3+72Wqko=";
   };
@@ -49,8 +49,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Flexible MQTT to InfluxDB Bridge";
-    homepage = "https://github.com/hardwario/bch-mqtt2influxdb";
-    changelog = "https://github.com/hardwario/bch-mqtt2influxdb/releases/tag/${src.tag}";
+    homepage = "https://github.com/hardwario/mqtt2influxdb";
+    changelog = "https://github.com/hardwario/mqtt2influxdb/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ cynerd ];
     mainProgram = "mqtt2influxdb";
diff --git a/pkgs/development/python-modules/msgspec/default.nix b/pkgs/development/python-modules/msgspec/default.nix
index 92849fbfa705..5534f2484811 100644
--- a/pkgs/development/python-modules/msgspec/default.nix
+++ b/pkgs/development/python-modules/msgspec/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jcrist";
+    owner = "msgspec";
     repo = "msgspec";
     tag = version;
     # Note that this hash changes after some time after release because they
@@ -94,8 +94,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Module to handle JSON/MessagePack";
-    homepage = "https://github.com/jcrist/msgspec";
-    changelog = "https://github.com/jcrist/msgspec/releases/tag/${src.tag}";
+    homepage = "https://github.com/msgspec/msgspec";
+    changelog = "https://github.com/msgspec/msgspec/releases/tag/${src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/nad-receiver/default.nix b/pkgs/development/python-modules/nad-receiver/default.nix
index 3ea17ff1489c..b13f777e18a2 100644
--- a/pkgs/development/python-modules/nad-receiver/default.nix
+++ b/pkgs/development/python-modules/nad-receiver/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "joopert";
+    owner = "gladhorn";
     repo = "nad_receiver";
     tag = finalAttrs.version;
     hash = "sha256-CViZZCX/3s/ZbRoJN3VfpG2Nt70eNnaN7k9nD1glfRE=";
@@ -34,8 +34,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Python interface for NAD receivers";
-    homepage = "https://github.com/joopert/nad_receiver";
-    changelog = "https://github.com/joopert/nad_receiver/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/gladhorn/nad_receiver";
+    changelog = "https://github.com/gladhorn/nad_receiver/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/nbconflux/default.nix b/pkgs/development/python-modules/nbconflux/default.nix
index aa74f2e509f5..5efac3de7f68 100644
--- a/pkgs/development/python-modules/nbconflux/default.nix
+++ b/pkgs/development/python-modules/nbconflux/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "vericast";
+    owner = "adtech-labs";
     repo = "nbconflux";
     tag = version;
     hash = "sha256-kHIuboFKLVsu5zlZ0bM1BUoQR8f1l0XWcaaVI9bECJw=";
diff --git a/pkgs/development/python-modules/nexia/default.nix b/pkgs/development/python-modules/nexia/default.nix
index 1417f7a378ee..4091bc57aa55 100644
--- a/pkgs/development/python-modules/nexia/default.nix
+++ b/pkgs/development/python-modules/nexia/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "bdraco";
+    owner = "hvaclibs";
     repo = "nexia";
     tag = finalAttrs.version;
     hash = "sha256-jkyosr829jyR/aSDL9L+8xYZwwja0/TRETYFFBbwiFg=";
@@ -43,8 +43,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Python module for Nexia thermostats";
-    homepage = "https://github.com/bdraco/nexia";
-    changelog = "https://github.com/bdraco/nexia/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/hvaclibs/nexia";
+    changelog = "https://github.com/hvaclibs/nexia/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/ome-zarr-models/default.nix b/pkgs/development/python-modules/ome-zarr-models/default.nix
index cacc2b72cd26..ac3bc9424bbe 100644
--- a/pkgs/development/python-modules/ome-zarr-models/default.nix
+++ b/pkgs/development/python-modules/ome-zarr-models/default.nix
@@ -29,7 +29,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "ome-zarr-models";
+    owner = "ome-zarr-py";
     repo = "ome-zarr-models-py";
     tag = "v${finalAttrs.version}";
     hash = "sha256-yC62hrlv3OOSXp6c3et3ZRa51iMHQkyXv1W7eyJCxlM=";
@@ -96,8 +96,8 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Minimal Python package for reading, writing and validating OME-Zarr (meta)data";
     homepage = "https://ome-zarr-models-py.readthedocs.io/en/stable";
-    downloadPage = "https://github.com/ome-zarr-models/ome-zarr-models-py";
-    changelog = "https://github.com/ome-zarr-models/ome-zarr-models-py/releases/tag/${finalAttrs.src.tag}";
+    downloadPage = "https://github.com/ome-zarr-py/ome-zarr-models-py";
+    changelog = "https://github.com/ome-zarr-py/ome-zarr-models-py/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
diff --git a/pkgs/development/python-modules/omegaconf/default.nix b/pkgs/development/python-modules/omegaconf/default.nix
index e0f6acec894a..f9b8dcf1cc5e 100644
--- a/pkgs/development/python-modules/omegaconf/default.nix
+++ b/pkgs/development/python-modules/omegaconf/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "omry";
+    owner = "hydra-ecosystem";
     repo = "omegaconf";
     tag = "v${version}";
     hash = "sha256-Qxa4uIiX5TAyQ5rFkizdev60S4iVAJ08ES6FpNqf8zI=";
@@ -32,7 +32,7 @@ buildPythonPackage rec {
       antlr_jar = "${antlr4.out}/share/java/antlr-${antlr4.version}-complete.jar";
     })
 
-    # https://github.com/omry/omegaconf/pull/1137
+    # https://github.com/hydra-ecosystem/omegaconf/pull/1137
     ./0000-add-support-for-dataclasses_missing_type.patch
   ];
 
@@ -80,8 +80,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Framework for configuring complex applications";
-    homepage = "https://github.com/omry/omegaconf";
-    changelog = "https://github.com/omry/omegaconf/blob/v${version}/NEWS.md";
+    homepage = "https://github.com/hydra-ecosystem/omegaconf";
+    changelog = "https://github.com/hydra-ecosystem/omegaconf/blob/v${version}/NEWS.md";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ bcdarwin ];
   };
diff --git a/pkgs/development/python-modules/openapi-core/default.nix b/pkgs/development/python-modules/openapi-core/default.nix
index 81b42d959021..96cd2aedd287 100644
--- a/pkgs/development/python-modules/openapi-core/default.nix
+++ b/pkgs/development/python-modules/openapi-core/default.nix
@@ -34,7 +34,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "p1c2u";
+    owner = "python-openapi";
     repo = "openapi-core";
     tag = version;
     hash = "sha256-wGaRx+IEqsvs7ygCDgh1H4di662SQhjmpB9LMP/YGKM=";
diff --git a/pkgs/development/python-modules/openapi-schema-validator/default.nix b/pkgs/development/python-modules/openapi-schema-validator/default.nix
index af544f92e181..2ca7e835cbbf 100644
--- a/pkgs/development/python-modules/openapi-schema-validator/default.nix
+++ b/pkgs/development/python-modules/openapi-schema-validator/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "p1c2u";
+    owner = "python-openapi";
     repo = "openapi-schema-validator";
     tag = version;
     hash = "sha256-XOtSnlJJGEa6pOQDHTFRF0zqNxJIB2VlZvFv5kxwUIM=";
diff --git a/pkgs/development/python-modules/optax/default.nix b/pkgs/development/python-modules/optax/default.nix
index d37345deeb20..dc678e2e8ae5 100644
--- a/pkgs/development/python-modules/optax/default.nix
+++ b/pkgs/development/python-modules/optax/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "deepmind";
+    owner = "google-deepmind";
     repo = "optax";
     tag = "v${finalAttrs.version}";
     hash = "sha256-dVmMacQx6V5lv0z4nWUTlekuEDqtIZlxJazAeA9UR+E=";
@@ -58,8 +58,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Gradient processing and optimization library for JAX";
-    homepage = "https://github.com/deepmind/optax";
-    changelog = "https://github.com/deepmind/optax/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/google-deepmind/optax";
+    changelog = "https://github.com/google-deepmind/optax/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ ndl ];
   };
diff --git a/pkgs/development/python-modules/optiland/default.nix b/pkgs/development/python-modules/optiland/default.nix
index fb5488015299..c717791bfea7 100644
--- a/pkgs/development/python-modules/optiland/default.nix
+++ b/pkgs/development/python-modules/optiland/default.nix
@@ -38,7 +38,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "HarrisonKramer";
+    owner = "optiland";
     repo = "optiland";
     tag = "v${finalAttrs.version}";
     hash = "sha256-iyTvY+aqczzNCa13i/PnEiVAxXlqw9TWviqBANBV/sw=";
@@ -111,7 +111,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Comprehensive optical design, optimization, and analysis in Python, including GPU-accelerated and differentiable ray tracing via PyTorch";
-    homepage = "https://github.com/HarrisonKramer/optiland";
+    homepage = "https://github.com/optiland/optiland";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ doronbehar ];
     # Intentionally not setting optiland meta.mainProgram, as it is not
diff --git a/pkgs/development/python-modules/ormar/default.nix b/pkgs/development/python-modules/ormar/default.nix
index 9970cd906aac..dcedd5381bea 100644
--- a/pkgs/development/python-modules/ormar/default.nix
+++ b/pkgs/development/python-modules/ormar/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "collerek";
+    owner = "ormar-orm";
     repo = "ormar";
     tag = version;
     hash = "sha256-DjqjHvRmlFyOQt1FlqZ9iT1zy25FdizRrXfKwMy2uI0=";
@@ -132,8 +132,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Async ORM with fastapi in mind and pydantic validation";
-    homepage = "https://github.com/collerek/ormar";
-    changelog = "https://github.com/collerek/ormar/releases/tag/${src.tag}";
+    homepage = "https://github.com/ormar-orm/ormar";
+    changelog = "https://github.com/ormar-orm/ormar/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ andreasfelix ];
     broken = true;
diff --git a/pkgs/development/python-modules/ormsgpack/default.nix b/pkgs/development/python-modules/ormsgpack/default.nix
index 6c2d074e0f5e..9a96c13c19c6 100644
--- a/pkgs/development/python-modules/ormsgpack/default.nix
+++ b/pkgs/development/python-modules/ormsgpack/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "aviramha";
+    owner = "ormsgpack";
     repo = "ormsgpack";
     tag = version;
     hash = "sha256-O4497RObrvDViQVKbpsG2XCG4L570pDGpZEfIGDxEmM=";
@@ -60,8 +60,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Fast msgpack serialization library for Python derived from orjson";
-    homepage = "https://github.com/aviramha/ormsgpack";
-    changelog = "https://github.com/aviramha/ormsgpack/releases/tag/${version}";
+    homepage = "https://github.com/ormsgpack/ormsgpack";
+    changelog = "https://github.com/ormsgpack/ormsgpack/releases/tag/${version}";
     license = with lib.licenses; [
       asl20
       mit
diff --git a/pkgs/development/python-modules/outlines/default.nix b/pkgs/development/python-modules/outlines/default.nix
index db55099dd100..b9fcdc447fa7 100644
--- a/pkgs/development/python-modules/outlines/default.nix
+++ b/pkgs/development/python-modules/outlines/default.nix
@@ -49,7 +49,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "outlines-dev";
+    owner = "dottxt-ai";
     repo = "outlines";
     tag = finalAttrs.version;
     hash = "sha256-DPxtvaEbPv3go2WD9lqXB6AfTSmIA+MsqZwxXVcpyXk=";
@@ -250,7 +250,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Structured text generation";
-    homepage = "https://github.com/outlines-dev/outlines";
+    homepage = "https://github.com/dottxt-ai/outlines";
     changelog = "https://github.com/dottxt-ai/outlines/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ lach ];
diff --git a/pkgs/development/python-modules/paho-mqtt/1.nix b/pkgs/development/python-modules/paho-mqtt/1.nix
index 10a103af9389..646b60ba672b 100644
--- a/pkgs/development/python-modules/paho-mqtt/1.nix
+++ b/pkgs/development/python-modules/paho-mqtt/1.nix
@@ -9,7 +9,7 @@
 
 let
   testing = fetchFromGitHub {
-    owner = "eclipse";
+    owner = "eclipse-paho";
     repo = "paho.mqtt.testing";
     rev = "a4dc694010217b291ee78ee13a6d1db812f9babd";
     hash = "sha256-SQoNdkWMjnasPjpXQF2yV97MUra8gb27pc3rNoA8Rjw=";
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "eclipse";
+    owner = "eclipse-paho";
     repo = "paho.mqtt.python";
     tag = "v${finalAttrs.version}";
     hash = "sha256-9nH6xROVpmI+iTKXfwv2Ar1PAmWbEunI3HO0pZyK6Rg=";
@@ -58,7 +58,7 @@ buildPythonPackage (finalAttrs: {
   };
 
   meta = {
-    changelog = "https://github.com/eclipse/paho.mqtt.python/blob/${finalAttrs.src.tag}/ChangeLog.txt";
+    changelog = "https://github.com/eclipse-paho/paho.mqtt.python/blob/${finalAttrs.src.tag}/ChangeLog.txt";
     description = "MQTT version 5.0/3.1.1 client class";
     homepage = "https://eclipse.org/paho";
     license = lib.licenses.epl20;
diff --git a/pkgs/development/python-modules/paho-mqtt/default.nix b/pkgs/development/python-modules/paho-mqtt/default.nix
index 9812780158a9..8dbf5b8a77f2 100644
--- a/pkgs/development/python-modules/paho-mqtt/default.nix
+++ b/pkgs/development/python-modules/paho-mqtt/default.nix
@@ -11,7 +11,7 @@
 
 let
   testing = fetchFromGitHub {
-    owner = "eclipse";
+    owner = "eclipse-paho";
     repo = "paho.mqtt.testing";
     rev = "a4dc694010217b291ee78ee13a6d1db812f9babd";
     hash = "sha256-SQoNdkWMjnasPjpXQF2yV97MUra8gb27pc3rNoA8Rjw=";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "eclipse";
+    owner = "eclipse-paho";
     repo = "paho.mqtt.python";
     rev = "v${version}";
     hash = "sha256-VMq+WTW+njK34QUUTE6fR2j2OmHxVzR0wrC92zYb1rY=";
@@ -84,7 +84,7 @@ buildPythonPackage rec {
   };
 
   meta = {
-    changelog = "https://github.com/eclipse/paho.mqtt.python/blob/${src.rev}/ChangeLog.txt";
+    changelog = "https://github.com/eclipse-paho/paho.mqtt.python/blob/${src.rev}/ChangeLog.txt";
     description = "MQTT version 5.0/3.1.1 client class";
     homepage = "https://eclipse.org/paho";
     license = lib.licenses.epl20;
diff --git a/pkgs/development/python-modules/pcffont/default.nix b/pkgs/development/python-modules/pcffont/default.nix
index ce304fb4dce8..f2258d3e5425 100644
--- a/pkgs/development/python-modules/pcffont/default.nix
+++ b/pkgs/development/python-modules/pcffont/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "TakWolf";
-    repo = "pcffont";
+    repo = "pcffont-python";
     tag = version;
     hash = "sha256-inK/+oQkWfhIwhUjN3TkKvyk0AAxoliSsUzR84tLt9U=";
   };
@@ -34,7 +34,7 @@ buildPythonPackage rec {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    homepage = "https://github.com/TakWolf/pcffont";
+    homepage = "https://github.com/TakWolf/pcffont-python";
     description = "Library for manipulating Portable Compiled Format (PCF) Fonts";
     platforms = lib.platforms.all;
     license = lib.licenses.mit;
diff --git a/pkgs/development/python-modules/pendulum/default.nix b/pkgs/development/python-modules/pendulum/default.nix
index 0ca5fd267f9e..a4c64e2c7643 100644
--- a/pkgs/development/python-modules/pendulum/default.nix
+++ b/pkgs/development/python-modules/pendulum/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "sdispater";
+    owner = "python-pendulum";
     repo = "pendulum";
     tag = finalAttrs.version;
     hash = "sha256-zpBymeYhCy+yu6RPhOuN5xOVk6928hd3+oRsfiBPPuY=";
@@ -69,8 +69,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Python datetimes made easy";
-    homepage = "https://github.com/sdispater/pendulum";
-    changelog = "https://github.com/sdispater/pendulum/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/python-pendulum/pendulum";
+    changelog = "https://github.com/python-pendulum/pendulum/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/pickpack/default.nix b/pkgs/development/python-modules/pickpack/default.nix
index 98a96749f592..0911f6b8c098 100644
--- a/pkgs/development/python-modules/pickpack/default.nix
+++ b/pkgs/development/python-modules/pickpack/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "anafvana";
+    owner = "gc-av";
     repo = "pickpack";
     rev = "v${version}";
     hash = "sha256-IUIs+Cgl2fvjSougyVSzhmY2SeEYL2T2ODrBWBg3zZM=";
@@ -37,7 +37,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Curses-based (and pick-based) interactive picker for the terminal. Now covering trees also";
-    homepage = "https://github.com/anafvana/pickpack";
+    homepage = "https://github.com/gc-av/pickpack";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ doronbehar ];
   };
diff --git a/pkgs/development/python-modules/pinecone/default.nix b/pkgs/development/python-modules/pinecone/default.nix
index a944cd9a9f46..312cd100fa7e 100644
--- a/pkgs/development/python-modules/pinecone/default.nix
+++ b/pkgs/development/python-modules/pinecone/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "pinecone-io";
-    repo = "pinecone-python-client";
+    repo = "python-sdk";
     tag = "v${version}";
     hash = "sha256-cb0AO4F0x4RAzLA+wI1BCQ0GCrlPZg0oijqTHUwT2qQ=";
   };
diff --git a/pkgs/development/python-modules/pip-requirements-parser/default.nix b/pkgs/development/python-modules/pip-requirements-parser/default.nix
index f29f9cd71d08..2317b14c22da 100644
--- a/pkgs/development/python-modules/pip-requirements-parser/default.nix
+++ b/pkgs/development/python-modules/pip-requirements-parser/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "nexB";
+    owner = "aboutcode-org";
     repo = "pip-requirements-parser";
     tag = "v${finalAttrs.version}";
     hash = "sha256-UMrwDXxk+sD3P2jk7s95y4OX6DRBjWWZZ8IhkR6tnZ4=";
@@ -54,8 +54,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Module to parse pip requirements";
-    homepage = "https://github.com/nexB/pip-requirements-parser";
-    changelog = "https://github.com/nexB/pip-requirements-parser/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
+    homepage = "https://github.com/aboutcode-org/pip-requirements-parser";
+    changelog = "https://github.com/aboutcode-org/pip-requirements-parser/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/pip-tools/default.nix b/pkgs/development/python-modules/pip-tools/default.nix
index 897b1309d94e..a254d4223956 100644
--- a/pkgs/development/python-modules/pip-tools/default.nix
+++ b/pkgs/development/python-modules/pip-tools/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jazzband";
+    owner = "pypa";
     repo = "pip-tools";
     tag = "v${finalAttrs.version}";
     hash = "sha256-gh1oe4Ghz492LofyT2ZLRBuQ9DKn+tYVc2EpkWJ4bfc=";
@@ -99,8 +99,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Keeps your pinned dependencies fresh";
-    homepage = "https://github.com/jazzband/pip-tools/";
-    changelog = "https://github.com/jazzband/pip-tools/releases/tag/${finalAttrs.version}";
+    homepage = "https://github.com/pypa/pip-tools/";
+    changelog = "https://github.com/pypa/pip-tools/releases/tag/${finalAttrs.version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ zimbatm ];
   };
diff --git a/pkgs/development/python-modules/plexapi/default.nix b/pkgs/development/python-modules/plexapi/default.nix
index a495508d0700..820c307e3469 100644
--- a/pkgs/development/python-modules/plexapi/default.nix
+++ b/pkgs/development/python-modules/plexapi/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "pkkid";
+    owner = "pushingkarmaorg";
     repo = "python-plexapi";
     tag = version;
     hash = "sha256-mwmJUY2xdLe3NPdFkUZ3NmI71yuDMQ4oteR3rbrWc7g=";
@@ -35,8 +35,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python bindings for the Plex API";
-    homepage = "https://github.com/pkkid/python-plexapi";
-    changelog = "https://github.com/pkkid/python-plexapi/releases/tag/${src.tag}";
+    homepage = "https://github.com/pushingkarmaorg/python-plexapi";
+    changelog = "https://github.com/pushingkarmaorg/python-plexapi/releases/tag/${src.tag}";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/plover-stroke/default.nix b/pkgs/development/python-modules/plover-stroke/default.nix
index d3ee6e6d7b35..c440205c2f7d 100644
--- a/pkgs/development/python-modules/plover-stroke/default.nix
+++ b/pkgs/development/python-modules/plover-stroke/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "openstenoproject";
+    owner = "opensteno";
     repo = "plover_stroke";
     tag = finalAttrs.version;
     hash = "sha256-A75OMzmEn0VmDAvmQCp6/7uptxzwWJTwsih3kWlYioA=";
@@ -49,8 +49,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Helper class for working with steno strokes";
-    homepage = "https://github.com/openstenoproject/plover_stroke";
-    license = lib.licenses.gpl2Plus; # https://github.com/openstenoproject/plover_stroke/issues/4
+    homepage = "https://github.com/opensteno/plover_stroke";
+    license = lib.licenses.gpl2Plus; # https://github.com/opensteno/plover_stroke/issues/4
     maintainers = with lib.maintainers; [ pandapip1 ];
   };
 })
diff --git a/pkgs/development/python-modules/port-for/default.nix b/pkgs/development/python-modules/port-for/default.nix
index ec97d4a3e939..69db25c1be9f 100644
--- a/pkgs/development/python-modules/port-for/default.nix
+++ b/pkgs/development/python-modules/port-for/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "kmike";
+    owner = "fizyk";
     repo = "port-for";
     tag = "v${version}";
     hash = "sha256-vv2xjXyUh6g7T0zGDAlOs3K+YM18wSE8rEvgSP1ZBL4=";
@@ -25,10 +25,10 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "port_for" ];
 
   meta = {
-    homepage = "https://github.com/kmike/port-for";
+    homepage = "https://github.com/fizyk/port-for";
     description = "Command-line utility and library that helps with TCP port management";
     mainProgram = "port-for";
-    changelog = "https://github.com/kmike/port-for/blob/v${version}/CHANGES.rst";
+    changelog = "https://github.com/fizyk/port-for/blob/v${version}/CHANGES.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ bcdarwin ];
   };
diff --git a/pkgs/development/python-modules/preprocess-cancellation/default.nix b/pkgs/development/python-modules/preprocess-cancellation/default.nix
index f19608992fe0..b9862c7f494f 100644
--- a/pkgs/development/python-modules/preprocess-cancellation/default.nix
+++ b/pkgs/development/python-modules/preprocess-cancellation/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   # No tests in PyPI
   src = fetchFromGitHub {
     owner = "kageurufu";
-    repo = "cancelobject-preprocessor";
+    repo = "preprocess_cancellation";
     tag = version;
     hash = "sha256-MJ4mwOFswLYHhg2LNZ+/ZwDvSjoxElVxlaWjArHV2NY=";
   };
@@ -44,7 +44,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Klipper GCode Preprocessor for Object Cancellation";
-    homepage = "https://github.com/kageurufu/cancelobject-preprocessor";
+    homepage = "https://github.com/kageurufu/preprocess_cancellation";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ zhaofengli ];
   };
diff --git a/pkgs/development/python-modules/prettytable/default.nix b/pkgs/development/python-modules/prettytable/default.nix
index 93c0ebd32c4c..0b2a58994c76 100644
--- a/pkgs/development/python-modules/prettytable/default.nix
+++ b/pkgs/development/python-modules/prettytable/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jazzband";
+    owner = "prettytable";
     repo = "prettytable";
     tag = version;
     hash = "sha256-Wx3mt6b+tg3yz0f6r9NVFduLKWr8GBXXJI99RBc1VO4=";
@@ -43,8 +43,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Display tabular data in a visually appealing ASCII table format";
-    homepage = "https://github.com/jazzband/prettytable";
-    changelog = "https://github.com/jazzband/prettytable/releases/tag/${version}";
+    homepage = "https://github.com/prettytable/prettytable";
+    changelog = "https://github.com/prettytable/prettytable/releases/tag/${version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
diff --git a/pkgs/development/python-modules/prophet/default.nix b/pkgs/development/python-modules/prophet/default.nix
index d12564bae9b1..3b3d8efa9065 100644
--- a/pkgs/development/python-modules/prophet/default.nix
+++ b/pkgs/development/python-modules/prophet/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "facebook";
+    owner = "meta";
     repo = "prophet";
     tag = "v${finalAttrs.version}";
     hash = "sha256-Bu+ztg6sj1jh2iair6v1CdbF0Fi4b+h8yLzB3xTMD3Y=";
@@ -63,7 +63,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "prophet" ];
 
   meta = {
-    changelog = "https://github.com/facebook/prophet/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/meta/prophet/releases/tag/${finalAttrs.src.tag}";
     description = "Tool for producing high quality forecasts for time series data that has multiple seasonality with linear or non-linear growth";
     homepage = "https://facebook.github.io/prophet/";
     license = lib.licenses.mit;
diff --git a/pkgs/development/python-modules/publicsuffix2/default.nix b/pkgs/development/python-modules/publicsuffix2/default.nix
index 0732ff4c9794..4655c37143e7 100644
--- a/pkgs/development/python-modules/publicsuffix2/default.nix
+++ b/pkgs/development/python-modules/publicsuffix2/default.nix
@@ -11,12 +11,12 @@ in
 buildPythonPackage {
   pname = "publicsuffix2";
   # tags have dashes, while the library version does not
-  # see https://github.com/nexB/python-publicsuffix2/issues/12
+  # see https://github.com/aboutcode-org/python-publicsuffix2/issues/12
   version = lib.replaceStrings [ "-" ] [ "" ] tagVersion;
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "nexB";
+    owner = "aboutcode-org";
     repo = "python-publicsuffix2";
     rev = "release-${tagVersion}";
     hash = "sha256-OV0O4LLxQ2LQiEHc1JTvScu35o2IWxo/hgn/COh2e7Y=";
@@ -37,7 +37,7 @@ buildPythonPackage {
 
   meta = {
     description = "Get a public suffix for a domain name using the Public Suffix List";
-    homepage = "https://github.com/nexB/python-publicsuffix2";
+    homepage = "https://github.com/aboutcode-org/python-publicsuffix2";
     license = lib.licenses.mpl20;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/py-bip39-bindings/default.nix b/pkgs/development/python-modules/py-bip39-bindings/default.nix
index 8f7c3496d6d1..84bfe364f72f 100644
--- a/pkgs/development/python-modules/py-bip39-bindings/default.nix
+++ b/pkgs/development/python-modules/py-bip39-bindings/default.nix
@@ -14,8 +14,8 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "polkascan";
-    repo = "py-bip39-bindings";
+    owner = "JAMdotTech";
+    repo = "py-bip39";
     tag = "v${version}";
     hash = "sha256-jpBlupIjlH2LJkSm3tzxrH5wT2+eziugNMR4B01gSdE=";
   };
@@ -40,7 +40,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python bindings for the tiny-bip39 library";
-    homepage = "https://github.com/polkascan/py-bip39-bindings";
+    homepage = "https://github.com/JAMdotTech/py-bip39";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ stargate01 ];
   };
diff --git a/pkgs/development/python-modules/py-ccm15/default.nix b/pkgs/development/python-modules/py-ccm15/default.nix
index ace59fce7e14..986e016b8d18 100644
--- a/pkgs/development/python-modules/py-ccm15/default.nix
+++ b/pkgs/development/python-modules/py-ccm15/default.nix
@@ -15,11 +15,11 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "ocalvo";
+    owner = "HomeOps";
     repo = "py-ccm15";
     # Upstream does not have a tag for this release and this is the exact release commit
     # Therefore it should not be marked unstable
-    # upstream issue: https://github.com/ocalvo/py-ccm15/issues/10
+    # upstream issue: https://github.com/HomeOps/py-ccm15/issues/10
     tag = "v${version}";
     hash = "sha256-qEowsu7ebnD5eCR7SiWEqLwR3yqoqOnuw4wSQm4rmHQ=";
   };
@@ -42,9 +42,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "ccm15" ];
 
   meta = {
-    changelog = "https://github.com/ocalvo/py-ccm15/releases/tag/${src.tag}";
+    changelog = "https://github.com/HomeOps/py-ccm15/releases/tag/${src.tag}";
     description = "Python Library to access a Midea CCM15 data converter";
-    homepage = "https://github.com/ocalvo/py-ccm15";
+    homepage = "https://github.com/HomeOps/py-ccm15";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/py-nextbusnext/default.nix b/pkgs/development/python-modules/py-nextbusnext/default.nix
index 4c33145571b5..ba237b244b30 100644
--- a/pkgs/development/python-modules/py-nextbusnext/default.nix
+++ b/pkgs/development/python-modules/py-nextbusnext/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "ViViDboarder";
-    repo = "py_nextbus";
+    repo = "py_nextbusnext";
     tag = "v${version}";
     hash = "sha256-zTOP2wj1ZseXYbWGNgehIkgZQkV4u74yjI0mhn35e4E=";
   };
@@ -37,7 +37,7 @@ buildPythonPackage rec {
   meta = {
     changelog = "https://github.com/ViViDboarder/py_nextbusnext/releases/tag/${src.tag}";
     description = "Minimalistic Python client for the NextBus public API";
-    homepage = "https://github.com/ViViDboarder/py_nextbus";
+    homepage = "https://github.com/ViViDboarder/py_nextbusnext";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
diff --git a/pkgs/development/python-modules/py-tes/default.nix b/pkgs/development/python-modules/py-tes/default.nix
index 78fdd19276ea..604238e72fac 100644
--- a/pkgs/development/python-modules/py-tes/default.nix
+++ b/pkgs/development/python-modules/py-tes/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "ohsu-comp-bio";
+    owner = "calypr";
     repo = "py-tes";
     tag = finalAttrs.version;
     hash = "sha256-/xgycSDFp17rPzC6ICf4e+vrIKWYPftDngx/u1/KHWk=";
@@ -46,8 +46,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Python SDK for the GA4GH Task Execution API";
-    homepage = "https://github.com/ohsu-comp-bio/py-tes";
-    changelog = "https://github.com/ohsu-comp-bio/py-tes/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/calypr/py-tes";
+    changelog = "https://github.com/calypr/py-tes/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/pyatmo/default.nix b/pkgs/development/python-modules/pyatmo/default.nix
index f22bcef9361e..c12b052016da 100644
--- a/pkgs/development/python-modules/pyatmo/default.nix
+++ b/pkgs/development/python-modules/pyatmo/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jabesq";
+    owner = "jabesq-org";
     repo = "pyatmo";
     tag = "v${version}";
     hash = "sha256-TJHCBGO9Pi3elewj4C9kIf4J9pyhSO5bYGONA3onvRE=";
@@ -62,8 +62,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Simple API to access Netatmo weather station data";
-    homepage = "https://github.com/jabesq/pyatmo";
-    changelog = "https://github.com/jabesq/pyatmo/blob/${src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/jabesq-org/pyatmo";
+    changelog = "https://github.com/jabesq-org/pyatmo/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
diff --git a/pkgs/development/python-modules/pyaussiebb/default.nix b/pkgs/development/python-modules/pyaussiebb/default.nix
index 43cd58701663..81993a6d6f7c 100644
--- a/pkgs/development/python-modules/pyaussiebb/default.nix
+++ b/pkgs/development/python-modules/pyaussiebb/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "yaleman";
-    repo = "aussiebb";
+    repo = "pyaussiebb";
     tag = "v${version}";
     hash = "sha256-GD04Bq+uJs2JuTjtnGh6QKD4uFXwmGcOMB1Hu9yBlkI=";
   };
@@ -35,7 +35,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Module for interacting with the Aussie Broadband APIs";
-    homepage = "https://github.com/yaleman/aussiebb";
+    homepage = "https://github.com/yaleman/pyaussiebb";
     changelog = "https://github.com/yaleman/pyaussiebb/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
diff --git a/pkgs/development/python-modules/pybind11-stubgen/default.nix b/pkgs/development/python-modules/pybind11-stubgen/default.nix
index f8cb91097f84..d8d5d6d562f9 100644
--- a/pkgs/development/python-modules/pybind11-stubgen/default.nix
+++ b/pkgs/development/python-modules/pybind11-stubgen/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage (finalAttrs: {
   build-system = [ setuptools ];
 
   src = fetchFromGitHub {
-    owner = "sizmailov";
+    owner = "pybind";
     repo = "pybind11-stubgen";
     tag = "v${finalAttrs.version}";
     hash = "sha256-J2LydgkiNQp+2/agwBCSTtr+Ci4zONLkHmnMLFBww24=";
@@ -28,9 +28,9 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "pybind11_stubgen" ];
 
   meta = {
-    changelog = "https://github.com/sizmailov/pybind11-stubgen/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/pybind/pybind11-stubgen/releases/tag/v${finalAttrs.version}";
     description = "Generates stubs for python modules";
-    homepage = "https://github.com/sizmailov/pybind11-stubgen";
+    homepage = "https://github.com/pybind/pybind11-stubgen";
     license = lib.licenses.bsd3Lbnl;
     maintainers = with lib.maintainers; [ qbisi ];
   };
diff --git a/pkgs/development/python-modules/pycognito/default.nix b/pkgs/development/python-modules/pycognito/default.nix
index a908b3c90b20..6d29db171b61 100644
--- a/pkgs/development/python-modules/pycognito/default.nix
+++ b/pkgs/development/python-modules/pycognito/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "pvizeli";
+    owner = "NabuCasa";
     repo = "pycognito";
     tag = version;
     hash = "sha256-U23fFLru4j6GnWMcYtsCW9BVJkVcCoefPH6oMijYGew=";
@@ -56,7 +56,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python class to integrate Boto3's Cognito client so it is easy to login users. With SRP support";
-    homepage = "https://github.com/pvizeli/pycognito";
+    homepage = "https://github.com/NabuCasa/pycognito";
     changelog = "https://github.com/NabuCasa/pycognito/releases/tag/${version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ mic92 ];
diff --git a/pkgs/development/python-modules/pygccxml/default.nix b/pkgs/development/python-modules/pygccxml/default.nix
index 5032731cfc81..5c8276b7273c 100644
--- a/pkgs/development/python-modules/pygccxml/default.nix
+++ b/pkgs/development/python-modules/pygccxml/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "gccxml";
+    owner = "CastXML";
     repo = "pygccxml";
     tag = "v${version}";
     hash = "sha256-pIo25/tKiXpyiWUkpILPDPTNWIUEGK4uRSTpvoGwS1Q=";
@@ -32,7 +32,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python package for easy C++ declarations navigation";
-    homepage = "https://github.com/gccxml/pygccxml";
+    homepage = "https://github.com/CastXML/pygccxml";
     changelog = "https://github.com/CastXML/pygccxml/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.boost;
     maintainers = with lib.maintainers; [ teto ];
diff --git a/pkgs/development/python-modules/pygmars/default.nix b/pkgs/development/python-modules/pygmars/default.nix
index 553d614b6ea1..1af8ecf8e84c 100644
--- a/pkgs/development/python-modules/pygmars/default.nix
+++ b/pkgs/development/python-modules/pygmars/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "nexB";
+    owner = "aboutcode-org";
     repo = "pygmars";
     tag = "v${version}";
     hash = "sha256-AbBhWR9ycOFrxS7Vz0bSsSyS3FEEm2bXJAvMhIba6XQ=";
@@ -28,7 +28,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python lexing and parsing library";
-    homepage = "https://github.com/nexB/pygmars";
+    homepage = "https://github.com/aboutcode-org/pygmars";
     changelog = "https://github.com/aboutcode-org/pygmars/blob/${src.tag}/CHANGELOG.rst";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
diff --git a/pkgs/development/python-modules/pyhive-integration/default.nix b/pkgs/development/python-modules/pyhive-integration/default.nix
index d6ef2c20300f..ed3d31478785 100644
--- a/pkgs/development/python-modules/pyhive-integration/default.nix
+++ b/pkgs/development/python-modules/pyhive-integration/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "Pyhass";
-    repo = "Pyhiveapi";
+    repo = "Pyhive";
     tag = "v${finalAttrs.version}";
     hash = "sha256-WGEwmvoUWo3T0A5QBkmomAMMfAEkGOtMZ2938GeOw1Y=";
   };
@@ -52,8 +52,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Python library to interface with the Hive API";
-    homepage = "https://github.com/Pyhass/Pyhiveapi";
-    changelog = "https://github.com/Pyhass/Pyhiveapi/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/Pyhass/Pyhive";
+    changelog = "https://github.com/Pyhass/Pyhive/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
diff --git a/pkgs/development/python-modules/pyhomepilot/default.nix b/pkgs/development/python-modules/pyhomepilot/default.nix
index 5113b405d618..134a54744751 100644
--- a/pkgs/development/python-modules/pyhomepilot/default.nix
+++ b/pkgs/development/python-modules/pyhomepilot/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "nico0302";
+    owner = "ngres";
     repo = "pyhomepilot";
     tag = "v${finalAttrs.version}";
     hash = "sha256-nscfONzo+numYygUBRO35rWM3/UoU8tYLKFpzlDH9QE=";
@@ -30,7 +30,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Python module to communicate with the Rademacher HomePilot API";
-    homepage = "https://github.com/nico0302/pyhomepilot";
+    homepage = "https://github.com/ngres/pyhomepilot";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
diff --git a/pkgs/development/python-modules/pyinputevent/default.nix b/pkgs/development/python-modules/pyinputevent/default.nix
index 3a06821b58c9..b8ab396b5b42 100644
--- a/pkgs/development/python-modules/pyinputevent/default.nix
+++ b/pkgs/development/python-modules/pyinputevent/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "ntzrmtthihu777";
+    owner = "hanetzer";
     repo = "pyinputevent";
     rev = "d2075fa5db5d8a402735fe788bb33cf9fe272a5b";
     hash = "sha256-K2qTGejOeG4Ulg0MusMnQtEG95ppydMBYDI5dDvQcWY=";
@@ -21,7 +21,7 @@ buildPythonPackage {
   build-system = [ setuptools ];
 
   meta = {
-    homepage = "https://github.com/ntzrmtthihu777/pyinputevent";
+    homepage = "https://github.com/hanetzer/pyinputevent";
     description = "Python interface to the Input Subsystem's input_event and uinput";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
diff --git a/pkgs/development/python-modules/python-jobspy/default.nix b/pkgs/development/python-modules/python-jobspy/default.nix
index a0f8ff03e872..546204353d18 100644
--- a/pkgs/development/python-modules/python-jobspy/default.nix
+++ b/pkgs/development/python-modules/python-jobspy/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "Bunsly";
+    owner = "speedyapply";
     repo = "JobSpy";
     tag = finalAttrs.version;
     hash = "sha256-iLtUIM7QBIl6UAcb1RvKt2uw5gHEIQXuo4z/OQu86wM=";
@@ -51,9 +51,9 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Jobs scraper library for job sites";
-    downloadPage = "https://github.com/Bunsly/JobSpy";
-    homepage = "https://github.com/Bunsly/JobSpy";
-    changelog = "https://github.com/Bunsly/JobSpy/releases/tag/${finalAttrs.src.rev}";
+    downloadPage = "https://github.com/speedyapply/JobSpy";
+    homepage = "https://github.com/speedyapply/JobSpy";
+    changelog = "https://github.com/speedyapply/JobSpy/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ethancedwards8 ];
   };

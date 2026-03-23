From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.idea-oss: 2025.3.3 -> 2025.3.4
Date: Mon, 23 Mar 2026 18:36:14 +0000
Message-ID: <502757.patch.ca5223f829de@nixpkgs.nixlore.dev>
In-Reply-To: <502757@nixpkgs.nixlore.dev>
References: <502757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502757/commits/ca5223f829de59d27d34b21604e5f76dba1687fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/ides/idea-oss.nix       |   8 +-
 .../source/idea_maven_artefacts.json          | 170 +++++++++---------
 2 files changed, 89 insertions(+), 89 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/ides/idea-oss.nix b/pkgs/applications/editors/jetbrains/ides/idea-oss.nix
index 0bf3d67671da..3654469d56ea 100644
--- a/pkgs/applications/editors/jetbrains/ides/idea-oss.nix
+++ b/pkgs/applications/editors/jetbrains/ides/idea-oss.nix
@@ -8,11 +8,11 @@
 let
   src = mkJetBrainsSource {
     # update-script-start: source-args
-    version = "2025.3.3";
-    buildNumber = "253.31033.145";
+    version = "2025.3.4";
+    buildNumber = "253.32098.37";
     buildType = "idea";
-    ideaHash = "sha256-A1hivdgvGeF+BMrq9s2LLDB/jZN3AXNqmGfyH+PavJ8=";
-    androidHash = "sha256-FA/6ry1M7+RISJL+2SR9QkDvAGJAkXhFMh9YoOEU5nk=";
+    ideaHash = "sha256-5rPaXIGOeWY9tcHRs5p376kgo4EbUtEltwcmNpPSsM8=";
+    androidHash = "sha256-uvoDTv/7RlyxRp1d9v2tN9IJkv9d1QEkZpp23hae84k=";
     jpsHash = "sha256-iHpt926BDLNUwHRXvkqVgwlWiLo1qSZEaGeJcS0Fjmk=";
     restarterHash = "sha256-acCmC58URd6p9uKZrm0qWgdZkqu9yqCs23v8qgxV2Ag=";
     mvnDeps = ../source/idea_maven_artefacts.json;
diff --git a/pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json b/pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json
index 750a8dee2e0d..b9c407680f67 100644
--- a/pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json
+++ b/pkgs/applications/editors/jetbrains/source/idea_maven_artefacts.json
@@ -6415,14 +6415,14 @@
         "path": "org/jetbrains/intellij/plugins/structure-intellij/3.316/structure-intellij-3.316.jar"
     },
     {
-        "url": "org/jetbrains/jediterm/jediterm-core/3.61/jediterm-core-3.61.jar",
-        "hash": "7a84af314d92bb8bf16ed6d09ba7ec7f563ebb8ba026001ba84aa88db7bd2636",
-        "path": "org/jetbrains/jediterm/jediterm-core/3.61/jediterm-core-3.61.jar"
+        "url": "org/jetbrains/jediterm/jediterm-core/3.62/jediterm-core-3.62.jar",
+        "hash": "2c7eb9f888ed6c0e247d9eca44931c286cd6bd4eb6cc5508ea257d2f6e3beed5",
+        "path": "org/jetbrains/jediterm/jediterm-core/3.62/jediterm-core-3.62.jar"
     },
     {
-        "url": "org/jetbrains/jediterm/jediterm-ui/3.61/jediterm-ui-3.61.jar",
-        "hash": "145640c1d64abfd24facb16ccead88ecb4af8a9c6a0b5fd5fc507563cc037edd",
-        "path": "org/jetbrains/jediterm/jediterm-ui/3.61/jediterm-ui-3.61.jar"
+        "url": "org/jetbrains/jediterm/jediterm-ui/3.62/jediterm-ui-3.62.jar",
+        "hash": "056dd0d54495434625f006197b0d078b732f4feacc97dfcf0c6f58b7e1d2f3b3",
+        "path": "org/jetbrains/jediterm/jediterm-ui/3.62/jediterm-ui-3.62.jar"
     },
     {
         "url": "org/jetbrains/jetCheck/0.2.2/jetCheck-0.2.2.jar",
@@ -6435,79 +6435,79 @@
         "path": "org/jetbrains/jps/jps-javac-extension/10/jps-javac-extension-10.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/allopen-compiler-plugin-for-ide/2.3.20-ij253-105/allopen-compiler-plugin-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/allopen-compiler-plugin-for-ide/2.3.20-ij253-119/allopen-compiler-plugin-for-ide-2.3.20-ij253-119.jar",
         "hash": "f7374912dbbcfc18686114a78804a7f4ba91aa54b6f3bf4be10a54bb643f8a61",
-        "path": "org/jetbrains/kotlin/allopen-compiler-plugin-for-ide/2.3.20-ij253-105/allopen-compiler-plugin-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/allopen-compiler-plugin-for-ide/2.3.20-ij253-119/allopen-compiler-plugin-for-ide-2.3.20-ij253-119.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/analysis-api-fe10-for-ide/2.3.20-ij253-105/analysis-api-fe10-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/analysis-api-fe10-for-ide/2.3.20-ij253-119/analysis-api-fe10-for-ide-2.3.20-ij253-119.jar",
         "hash": "a43d956c010eedbf6df9e7050705c13abade18f3803264ac26cfa3fc00c72dd7",
-        "path": "org/jetbrains/kotlin/analysis-api-fe10-for-ide/2.3.20-ij253-105/analysis-api-fe10-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/analysis-api-fe10-for-ide/2.3.20-ij253-119/analysis-api-fe10-for-ide-2.3.20-ij253-119.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/analysis-api-for-ide/2.3.20-ij253-105/analysis-api-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/analysis-api-for-ide/2.3.20-ij253-119/analysis-api-for-ide-2.3.20-ij253-119.jar",
         "hash": "956c4e4e9c423e4a3a4f90a6436aabc6f377765621bfdc9eb862207160216b02",
-        "path": "org/jetbrains/kotlin/analysis-api-for-ide/2.3.20-ij253-105/analysis-api-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/analysis-api-for-ide/2.3.20-ij253-119/analysis-api-for-ide-2.3.20-ij253-119.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/analysis-api-impl-base-for-ide/2.3.20-ij253-105/analysis-api-impl-base-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/analysis-api-impl-base-for-ide/2.3.20-ij253-119/analysis-api-impl-base-for-ide-2.3.20-ij253-119.jar",
         "hash": "4954ca1501a0963e7e0ac3c9ef633e1976f795e8c6bf1c52d0a28b08e5751ffb",
-        "path": "org/jetbrains/kotlin/analysis-api-impl-base-for-ide/2.3.20-ij253-105/analysis-api-impl-base-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/analysis-api-impl-base-for-ide/2.3.20-ij253-119/analysis-api-impl-base-for-ide-2.3.20-ij253-119.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/analysis-api-impl-base-tests-for-ide/2.3.20-ij253-105/analysis-api-impl-base-tests-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/analysis-api-impl-base-tests-for-ide/2.3.20-ij253-119/analysis-api-impl-base-tests-for-ide-2.3.20-ij253-119.jar",
         "hash": "c6deada2fac53b8ea6523dbda77597b128006674616f140f04df23264c6d1aa3",
-        "path": "org/jetbrains/kotlin/analysis-api-impl-base-tests-for-ide/2.3.20-ij253-105/analysis-api-impl-base-tests-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/analysis-api-impl-base-tests-for-ide/2.3.20-ij253-119/analysis-api-impl-base-tests-for-ide-2.3.20-ij253-119.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/analysis-api-k2-for-ide/2.3.20-ij253-105/analysis-api-k2-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/analysis-api-k2-for-ide/2.3.20-ij253-119/analysis-api-k2-for-ide-2.3.20-ij253-119.jar",
         "hash": "a2bfd7be2cbb7e2644e32ee44637cb4b2b71b1e711c8d920d9d5e8e98d3b2bbd",
-        "path": "org/jetbrains/kotlin/analysis-api-k2-for-ide/2.3.20-ij253-105/analysis-api-k2-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/analysis-api-k2-for-ide/2.3.20-ij253-119/analysis-api-k2-for-ide-2.3.20-ij253-119.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/analysis-api-k2-tests-for-ide/2.3.20-ij253-105/analysis-api-k2-tests-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/analysis-api-k2-tests-for-ide/2.3.20-ij253-119/analysis-api-k2-tests-for-ide-2.3.20-ij253-119.jar",
         "hash": "6c86b40290e48e5d05d9a9863a755e3b2441bcf3c2b9b90bcb84552e49aa5683",
-        "path": "org/jetbrains/kotlin/analysis-api-k2-tests-for-ide/2.3.20-ij253-105/analysis-api-k2-tests-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/analysis-api-k2-tests-for-ide/2.3.20-ij253-119/analysis-api-k2-tests-for-ide-2.3.20-ij253-119.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/analysis-api-platform-interface-for-ide/2.3.20-ij253-105/analysis-api-platform-interface-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/analysis-api-platform-interface-for-ide/2.3.20-ij253-119/analysis-api-platform-interface-for-ide-2.3.20-ij253-119.jar",
         "hash": "33db5c2be1f298109a32c67efc9ff9f2351812cd18b1d3e3b6142b8c1f6562a0",
-        "path": "org/jetbrains/kotlin/analysis-api-platform-interface-for-ide/2.3.20-ij253-105/analysis-api-platform-interface-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/analysis-api-platform-interface-for-ide/2.3.20-ij253-119/analysis-api-platform-interface-for-ide-2.3.20-ij253-119.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/assignment-compiler-plugin-for-ide/2.3.20-ij253-105/assignment-compiler-plugin-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/assignment-compiler-plugin-for-ide/2.3.20-ij253-119/assignment-compiler-plugin-for-ide-2.3.20-ij253-119.jar",
         "hash": "a1c99ebaca3f02a43d27c295ff6481a860c8e1e9f3b5a67dca2d6a01d5d977e5",
-        "path": "org/jetbrains/kotlin/assignment-compiler-plugin-for-ide/2.3.20-ij253-105/assignment-compiler-plugin-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/assignment-compiler-plugin-for-ide/2.3.20-ij253-119/assignment-compiler-plugin-for-ide-2.3.20-ij253-119.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/compose-compiler-plugin-for-ide/2.3.20-ij253-105/compose-compiler-plugin-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/compose-compiler-plugin-for-ide/2.3.20-ij253-119/compose-compiler-plugin-for-ide-2.3.20-ij253-119.jar",
         "hash": "72c22e9d2b44ab4e3c2c7065b6abee94e99a5a4cde0b4559580eb01753b214bf",
-        "path": "org/jetbrains/kotlin/compose-compiler-plugin-for-ide/2.3.20-ij253-105/compose-compiler-plugin-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/compose-compiler-plugin-for-ide/2.3.20-ij253-119/compose-compiler-plugin-for-ide-2.3.20-ij253-119.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/incremental-compilation-impl-tests-for-ide/2.3.20-ij253-105/incremental-compilation-impl-tests-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/incremental-compilation-impl-tests-for-ide/2.3.20-ij253-119/incremental-compilation-impl-tests-for-ide-2.3.20-ij253-119.jar",
         "hash": "9d2369a7e71ff367dbed384ee50976c25743b09e4be68a58f9412ad165d8e0d7",
-        "path": "org/jetbrains/kotlin/incremental-compilation-impl-tests-for-ide/2.3.20-ij253-105/incremental-compilation-impl-tests-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/incremental-compilation-impl-tests-for-ide/2.3.20-ij253-119/incremental-compilation-impl-tests-for-ide-2.3.20-ij253-119.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/js-plain-objects-compiler-plugin-for-ide/2.3.20-ij253-105/js-plain-objects-compiler-plugin-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/js-plain-objects-compiler-plugin-for-ide/2.3.20-ij253-119/js-plain-objects-compiler-plugin-for-ide-2.3.20-ij253-119.jar",
         "hash": "c3c265fa976e6e50758aece13351510a9b9a7f0de3ac476f5de7d617e926d3f4",
-        "path": "org/jetbrains/kotlin/js-plain-objects-compiler-plugin-for-ide/2.3.20-ij253-105/js-plain-objects-compiler-plugin-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/js-plain-objects-compiler-plugin-for-ide/2.3.20-ij253-119/js-plain-objects-compiler-plugin-for-ide-2.3.20-ij253-119.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-build-common-tests-for-ide/2.3.20-ij253-105/kotlin-build-common-tests-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/kotlin-build-common-tests-for-ide/2.3.20-ij253-119/kotlin-build-common-tests-for-ide-2.3.20-ij253-119.jar",
         "hash": "d0d925a63436683c9ba594cdef82902d0186c38b28d40489f358ca94989012f1",
-        "path": "org/jetbrains/kotlin/kotlin-build-common-tests-for-ide/2.3.20-ij253-105/kotlin-build-common-tests-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/kotlin-build-common-tests-for-ide/2.3.20-ij253-119/kotlin-build-common-tests-for-ide-2.3.20-ij253-119.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-compiler-cli-for-ide/2.3.20-ij253-105/kotlin-compiler-cli-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/kotlin-compiler-cli-for-ide/2.3.20-ij253-119/kotlin-compiler-cli-for-ide-2.3.20-ij253-119.jar",
         "hash": "fb52f096c512486941155004f0f90522eda247f61014235860a7d95011600f56",
-        "path": "org/jetbrains/kotlin/kotlin-compiler-cli-for-ide/2.3.20-ij253-105/kotlin-compiler-cli-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/kotlin-compiler-cli-for-ide/2.3.20-ij253-119/kotlin-compiler-cli-for-ide-2.3.20-ij253-119.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-compiler-common-for-ide/2.3.20-ij253-105/kotlin-compiler-common-for-ide-2.3.20-ij253-105.jar",
-        "hash": "ff3a4d5d35bf75d4381f5bbb9a6c3a923578671b33c3ce9ee3a9f4a244ec7b06",
-        "path": "org/jetbrains/kotlin/kotlin-compiler-common-for-ide/2.3.20-ij253-105/kotlin-compiler-common-for-ide-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/kotlin-compiler-common-for-ide/2.3.20-ij253-119/kotlin-compiler-common-for-ide-2.3.20-ij253-119.jar",
+        "hash": "9c77dd206366e2ddb0eb54395684978e7138df4bca59b7a01a651f9374ff92e0",
+        "path": "org/jetbrains/kotlin/kotlin-compiler-common-for-ide/2.3.20-ij253-119/kotlin-compiler-common-for-ide-2.3.20-ij253-119.jar"
     },
     {
         "url": "org/jetbrains/kotlin/kotlin-compiler-embeddable/2.0.21/kotlin-compiler-embeddable-2.0.21.jar",
@@ -6520,24 +6520,24 @@
         "path": "org/jetbrains/kotlin/kotlin-compiler-embeddable/2.0.21/kotlin-compiler-embeddable-2.0.21.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-compiler-fe10-for-ide/2.3.20-ij253-105/kotlin-compiler-fe10-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/kotlin-compiler-fe10-for-ide/2.3.20-ij253-119/kotlin-compiler-fe10-for-ide-2.3.20-ij253-119.jar",
         "hash": "862a7043999f5212182d41840e25c81f7bb837302d7d7ad1907c82154900ef92",
-        "path": "org/jetbrains/kotlin/kotlin-compiler-fe10-for-ide/2.3.20-ij253-105/kotlin-compiler-fe10-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/kotlin-compiler-fe10-for-ide/2.3.20-ij253-119/kotlin-compiler-fe10-for-ide-2.3.20-ij253-119.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-compiler-fir-for-ide/2.3.20-ij253-105/kotlin-compiler-fir-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/kotlin-compiler-fir-for-ide/2.3.20-ij253-119/kotlin-compiler-fir-for-ide-2.3.20-ij253-119.jar",
         "hash": "625870d24e4314d042315c2c3b3afc0d7ec4488185ad28d05113e3d7ebb571b9",
-        "path": "org/jetbrains/kotlin/kotlin-compiler-fir-for-ide/2.3.20-ij253-105/kotlin-compiler-fir-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/kotlin-compiler-fir-for-ide/2.3.20-ij253-119/kotlin-compiler-fir-for-ide-2.3.20-ij253-119.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-compiler-ir-for-ide/2.3.20-ij253-105/kotlin-compiler-ir-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/kotlin-compiler-ir-for-ide/2.3.20-ij253-119/kotlin-compiler-ir-for-ide-2.3.20-ij253-119.jar",
         "hash": "3e864a41449ef1e2f106473953950d34e6278aa1350b5671357b30e7afbb1be1",
-        "path": "org/jetbrains/kotlin/kotlin-compiler-ir-for-ide/2.3.20-ij253-105/kotlin-compiler-ir-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/kotlin-compiler-ir-for-ide/2.3.20-ij253-119/kotlin-compiler-ir-for-ide-2.3.20-ij253-119.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-compiler-tests-for-ide/2.3.20-ij253-105/kotlin-compiler-tests-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/kotlin-compiler-tests-for-ide/2.3.20-ij253-119/kotlin-compiler-tests-for-ide-2.3.20-ij253-119.jar",
         "hash": "f3e930788cd79cb3e5123b7b95d34ed8dc2deedfd42e9565ba097c953e32674d",
-        "path": "org/jetbrains/kotlin/kotlin-compiler-tests-for-ide/2.3.20-ij253-105/kotlin-compiler-tests-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/kotlin-compiler-tests-for-ide/2.3.20-ij253-119/kotlin-compiler-tests-for-ide-2.3.20-ij253-119.jar"
     },
     {
         "url": "org/jetbrains/kotlin/kotlin-compose-compiler-plugin/2.2.20/kotlin-compose-compiler-plugin-2.2.20.jar",
@@ -6555,9 +6555,9 @@
         "path": "org/jetbrains/kotlin/kotlin-daemon-embeddable/2.0.21/kotlin-daemon-embeddable-2.0.21.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-dataframe-compiler-plugin-for-ide/2.3.20-ij253-105/kotlin-dataframe-compiler-plugin-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/kotlin-dataframe-compiler-plugin-for-ide/2.3.20-ij253-119/kotlin-dataframe-compiler-plugin-for-ide-2.3.20-ij253-119.jar",
         "hash": "5be504a59ebb1faaad1b947e70da101b79554cee42c6f7c4738bffed5babedcf",
-        "path": "org/jetbrains/kotlin/kotlin-dataframe-compiler-plugin-for-ide/2.3.20-ij253-105/kotlin-dataframe-compiler-plugin-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/kotlin-dataframe-compiler-plugin-for-ide/2.3.20-ij253-119/kotlin-dataframe-compiler-plugin-for-ide-2.3.20-ij253-119.jar"
     },
     {
         "url": "org/jetbrains/kotlin/kotlin-dist-for-ide/2.2.20/kotlin-dist-for-ide-2.2.20.jar",
@@ -6575,14 +6575,14 @@
         "path": "org/jetbrains/kotlin/kotlin-gradle-plugin-idea/1.9.20-dev-8162/kotlin-gradle-plugin-idea-1.9.20-dev-8162.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-gradle-statistics-for-ide/2.3.20-ij253-105/kotlin-gradle-statistics-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/kotlin-gradle-statistics-for-ide/2.3.20-ij253-119/kotlin-gradle-statistics-for-ide-2.3.20-ij253-119.jar",
         "hash": "5ed51fde2e2c308a5e51c93f0c306e2df361d995358fe320e0fee3eafd88d0a7",
-        "path": "org/jetbrains/kotlin/kotlin-gradle-statistics-for-ide/2.3.20-ij253-105/kotlin-gradle-statistics-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/kotlin-gradle-statistics-for-ide/2.3.20-ij253-119/kotlin-gradle-statistics-for-ide-2.3.20-ij253-119.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-jps-common-for-ide/2.3.20-ij253-105/kotlin-jps-common-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/kotlin-jps-common-for-ide/2.3.20-ij253-119/kotlin-jps-common-for-ide-2.3.20-ij253-119.jar",
         "hash": "4c42b6d0419bbdcb988df9ee3bd1d4f10fd90a3b1985966f66a9400d9c7a4ab0",
-        "path": "org/jetbrains/kotlin/kotlin-jps-common-for-ide/2.3.20-ij253-105/kotlin-jps-common-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/kotlin-jps-common-for-ide/2.3.20-ij253-119/kotlin-jps-common-for-ide-2.3.20-ij253-119.jar"
     },
     {
         "url": "org/jetbrains/kotlin/kotlin-jps-plugin-classpath/2.2.0/kotlin-jps-plugin-classpath-2.2.0.jar",
@@ -6595,9 +6595,9 @@
         "path": "org/jetbrains/kotlin/kotlin-jps-plugin-classpath/2.2.20/kotlin-jps-plugin-classpath-2.2.20.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-jps-plugin-classpath/2.3.20-ij253-105/kotlin-jps-plugin-classpath-2.3.20-ij253-105.jar",
-        "hash": "05d0e86d2a5bb97b0a3f10f49f101727a888fe5560096cbfcd6bad1cb7e7a2d3",
-        "path": "org/jetbrains/kotlin/kotlin-jps-plugin-classpath/2.3.20-ij253-105/kotlin-jps-plugin-classpath-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/kotlin-jps-plugin-classpath/2.3.20-ij253-119/kotlin-jps-plugin-classpath-2.3.20-ij253-119.jar",
+        "hash": "9edc9a7dcccb7f32650e6e560f39eb298b4a86eca275eaf4aa2c5e62a1c72e2a",
+        "path": "org/jetbrains/kotlin/kotlin-jps-plugin-classpath/2.3.20-ij253-119/kotlin-jps-plugin-classpath-2.3.20-ij253-119.jar"
     },
     {
         "url": "org/jetbrains/kotlin/kotlin-jps-plugin-tests-for-ide/2.2.20/kotlin-jps-plugin-tests-for-ide-2.2.20.jar",
@@ -6650,9 +6650,9 @@
         "path": "org/jetbrains/kotlin/kotlin-script-runtime/2.2.20/kotlin-script-runtime-2.2.20.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-script-runtime/2.3.20-ij253-105/kotlin-script-runtime-2.3.20-ij253-105.jar",
-        "hash": "fa89d0587868efc8e58e4404fe13388c5ffd3a6af7621de2126f7fb1852abac1",
-        "path": "org/jetbrains/kotlin/kotlin-script-runtime/2.3.20-ij253-105/kotlin-script-runtime-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/kotlin-script-runtime/2.3.20-ij253-119/kotlin-script-runtime-2.3.20-ij253-119.jar",
+        "hash": "71d5e2a358327446cca5c8ecdc7b4227963cee1d9f24b06865e35263e67b7eae",
+        "path": "org/jetbrains/kotlin/kotlin-script-runtime/2.3.20-ij253-119/kotlin-script-runtime-2.3.20-ij253-119.jar"
     },
     {
         "url": "org/jetbrains/kotlin/kotlin-scripting-common/2.0.21/kotlin-scripting-common-2.0.21.jar",
@@ -6660,9 +6660,9 @@
         "path": "org/jetbrains/kotlin/kotlin-scripting-common/2.0.21/kotlin-scripting-common-2.0.21.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-scripting-common/2.3.20-ij253-105/kotlin-scripting-common-2.3.20-ij253-105.jar",
-        "hash": "32d24738025ee167848efaf649ddf71ffcbf6d7cdd6663c1c0b806e8a126cc5c",
-        "path": "org/jetbrains/kotlin/kotlin-scripting-common/2.3.20-ij253-105/kotlin-scripting-common-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/kotlin-scripting-common/2.3.20-ij253-119/kotlin-scripting-common-2.3.20-ij253-119.jar",
+        "hash": "ffb488572cd71bbd9212059e9db13a57a0cebabfe4b4b37122a89e9639a1967f",
+        "path": "org/jetbrains/kotlin/kotlin-scripting-common/2.3.20-ij253-119/kotlin-scripting-common-2.3.20-ij253-119.jar"
     },
     {
         "url": "org/jetbrains/kotlin/kotlin-scripting-compiler-embeddable/2.0.21/kotlin-scripting-compiler-embeddable-2.0.21.jar",
@@ -6675,14 +6675,14 @@
         "path": "org/jetbrains/kotlin/kotlin-scripting-compiler-impl-embeddable/2.0.21/kotlin-scripting-compiler-impl-embeddable-2.0.21.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-scripting-compiler-impl/2.3.20-ij253-105/kotlin-scripting-compiler-impl-2.3.20-ij253-105.jar",
-        "hash": "82a77f3df8d9b487e47c1a8611ae28ebcf64da2b1e879167d79edc99184950e9",
-        "path": "org/jetbrains/kotlin/kotlin-scripting-compiler-impl/2.3.20-ij253-105/kotlin-scripting-compiler-impl-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/kotlin-scripting-compiler-impl/2.3.20-ij253-119/kotlin-scripting-compiler-impl-2.3.20-ij253-119.jar",
+        "hash": "6fd1143a1ba01ffa1fb106142c62babc48452645074fd7486a927b9be688545d",
+        "path": "org/jetbrains/kotlin/kotlin-scripting-compiler-impl/2.3.20-ij253-119/kotlin-scripting-compiler-impl-2.3.20-ij253-119.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-scripting-dependencies/2.3.20-ij253-105/kotlin-scripting-dependencies-2.3.20-ij253-105.jar",
-        "hash": "17a074363f443471816ed7aaf2220c0aa3506fb66cd5e5ea88b69fe93609a93c",
-        "path": "org/jetbrains/kotlin/kotlin-scripting-dependencies/2.3.20-ij253-105/kotlin-scripting-dependencies-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/kotlin-scripting-dependencies/2.3.20-ij253-119/kotlin-scripting-dependencies-2.3.20-ij253-119.jar",
+        "hash": "122d60bd8aabadb8265b0d168d71268cb7deddc66ce1ffe6e3d69da54feb4d58",
+        "path": "org/jetbrains/kotlin/kotlin-scripting-dependencies/2.3.20-ij253-119/kotlin-scripting-dependencies-2.3.20-ij253-119.jar"
     },
     {
         "url": "org/jetbrains/kotlin/kotlin-scripting-jvm/2.0.21/kotlin-scripting-jvm-2.0.21.jar",
@@ -6690,9 +6690,9 @@
         "path": "org/jetbrains/kotlin/kotlin-scripting-jvm/2.0.21/kotlin-scripting-jvm-2.0.21.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlin-scripting-jvm/2.3.20-ij253-105/kotlin-scripting-jvm-2.3.20-ij253-105.jar",
-        "hash": "fcefe72ece37dcd425701c4731bd1a5e8bc63322563898b1229b98fb4f2a4997",
-        "path": "org/jetbrains/kotlin/kotlin-scripting-jvm/2.3.20-ij253-105/kotlin-scripting-jvm-2.3.20-ij253-105.jar"
+        "url": "org/jetbrains/kotlin/kotlin-scripting-jvm/2.3.20-ij253-119/kotlin-scripting-jvm-2.3.20-ij253-119.jar",
+        "hash": "ed5bdec1d7034eccb8bed4226c8cff22059ff80d786a3442c77c38fb858908a4",
+        "path": "org/jetbrains/kotlin/kotlin-scripting-jvm/2.3.20-ij253-119/kotlin-scripting-jvm-2.3.20-ij253-119.jar"
     },
     {
         "url": "org/jetbrains/kotlin/kotlin-stdlib-common/1.7.20/kotlin-stdlib-common-1.7.20.jar",
@@ -6730,44 +6730,44 @@
         "path": "org/jetbrains/kotlin/kotlin-tooling-core/1.9.20-dev-8162/kotlin-tooling-core-1.9.20-dev-8162.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/kotlinx-serialization-compiler-plugin-for-ide/2.3.20-ij253-105/kotlinx-serialization-compiler-plugin-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/kotlinx-serialization-compiler-plugin-for-ide/2.3.20-ij253-119/kotlinx-serialization-compiler-plugin-for-ide-2.3.20-ij253-119.jar",
         "hash": "7810d0e3a97b3722d380c5a95e13936b3320acabd1123b80214bde25ea21345b",
-        "path": "org/jetbrains/kotlin/kotlinx-serialization-compiler-plugin-for-ide/2.3.20-ij253-105/kotlinx-serialization-compiler-plugin-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/kotlinx-serialization-compiler-plugin-for-ide/2.3.20-ij253-119/kotlinx-serialization-compiler-plugin-for-ide-2.3.20-ij253-119.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/lombok-compiler-plugin-for-ide/2.3.20-ij253-105/lombok-compiler-plugin-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/lombok-compiler-plugin-for-ide/2.3.20-ij253-119/lombok-compiler-plugin-for-ide-2.3.20-ij253-119.jar",
         "hash": "8bc0ca5c9bb47b4ae74ab75306e8c0481d2748b3165dc850165d72d199540653",
-        "path": "org/jetbrains/kotlin/lombok-compiler-plugin-for-ide/2.3.20-ij253-105/lombok-compiler-plugin-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/lombok-compiler-plugin-for-ide/2.3.20-ij253-119/lombok-compiler-plugin-for-ide-2.3.20-ij253-119.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/low-level-api-fir-for-ide/2.3.20-ij253-105/low-level-api-fir-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/low-level-api-fir-for-ide/2.3.20-ij253-119/low-level-api-fir-for-ide-2.3.20-ij253-119.jar",
         "hash": "7630bf98643864a6f420375e1c49fbd851b9a284e6e691f1e60fb55a21426898",
-        "path": "org/jetbrains/kotlin/low-level-api-fir-for-ide/2.3.20-ij253-105/low-level-api-fir-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/low-level-api-fir-for-ide/2.3.20-ij253-119/low-level-api-fir-for-ide-2.3.20-ij253-119.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/noarg-compiler-plugin-for-ide/2.3.20-ij253-105/noarg-compiler-plugin-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/noarg-compiler-plugin-for-ide/2.3.20-ij253-119/noarg-compiler-plugin-for-ide-2.3.20-ij253-119.jar",
         "hash": "261a90d908355e185f0a291aa71b3ce1f4e3c67aa31411244ef8c124958b0c77",
-        "path": "org/jetbrains/kotlin/noarg-compiler-plugin-for-ide/2.3.20-ij253-105/noarg-compiler-plugin-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/noarg-compiler-plugin-for-ide/2.3.20-ij253-119/noarg-compiler-plugin-for-ide-2.3.20-ij253-119.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/parcelize-compiler-plugin-for-ide/2.3.20-ij253-105/parcelize-compiler-plugin-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/parcelize-compiler-plugin-for-ide/2.3.20-ij253-119/parcelize-compiler-plugin-for-ide-2.3.20-ij253-119.jar",
         "hash": "5aeded4499d6d8a99b5392944a93b8948b7721d7f13ddefd6046b22294f08408",
-        "path": "org/jetbrains/kotlin/parcelize-compiler-plugin-for-ide/2.3.20-ij253-105/parcelize-compiler-plugin-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/parcelize-compiler-plugin-for-ide/2.3.20-ij253-119/parcelize-compiler-plugin-for-ide-2.3.20-ij253-119.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/sam-with-receiver-compiler-plugin-for-ide/2.3.20-ij253-105/sam-with-receiver-compiler-plugin-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/sam-with-receiver-compiler-plugin-for-ide/2.3.20-ij253-119/sam-with-receiver-compiler-plugin-for-ide-2.3.20-ij253-119.jar",
         "hash": "98457d26126f1095049a8769d78168ff7d0907f0b472ee28967073709b4b4607",
-        "path": "org/jetbrains/kotlin/sam-with-receiver-compiler-plugin-for-ide/2.3.20-ij253-105/sam-with-receiver-compiler-plugin-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/sam-with-receiver-compiler-plugin-for-ide/2.3.20-ij253-119/sam-with-receiver-compiler-plugin-for-ide-2.3.20-ij253-119.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/scripting-compiler-plugin-for-ide/2.3.20-ij253-105/scripting-compiler-plugin-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/scripting-compiler-plugin-for-ide/2.3.20-ij253-119/scripting-compiler-plugin-for-ide-2.3.20-ij253-119.jar",
         "hash": "75048ae78a873e992533ba3c376a65701cff28fbcafd79d587efc999a638e0bd",
-        "path": "org/jetbrains/kotlin/scripting-compiler-plugin-for-ide/2.3.20-ij253-105/scripting-compiler-plugin-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/scripting-compiler-plugin-for-ide/2.3.20-ij253-119/scripting-compiler-plugin-for-ide-2.3.20-ij253-119.jar"
     },
     {
-        "url": "org/jetbrains/kotlin/symbol-light-classes-for-ide/2.3.20-ij253-105/symbol-light-classes-for-ide-2.3.20-ij253-105.jar",
+        "url": "org/jetbrains/kotlin/symbol-light-classes-for-ide/2.3.20-ij253-119/symbol-light-classes-for-ide-2.3.20-ij253-119.jar",
         "hash": "298e61756dab332adc36712f14803e47f65f114f736c41cace04eaef2cce380e",
-        "path": "org/jetbrains/kotlin/symbol-light-classes-for-ide/2.3.20-ij253-105/symbol-light-classes-for-ide-2.3.20-ij253-105.jar"
+        "path": "org/jetbrains/kotlin/symbol-light-classes-for-ide/2.3.20-ij253-119/symbol-light-classes-for-ide-2.3.20-ij253-119.jar"
     },
     {
         "url": "org/jetbrains/kotlinx/atomicfu-jvm/0.20.2/atomicfu-jvm-0.20.2.jar",

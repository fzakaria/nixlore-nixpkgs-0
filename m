From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/22] python3Packages.langchain*: ignore dev, alpha, and rc when updating
Date: Wed, 15 Oct 2025 18:28:35 +0000
Message-ID: <452333.patch.5416031dd06e@nixpkgs.nixlore.dev>
In-Reply-To: <452333@nixpkgs.nixlore.dev>
References: <452333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452333/commits/5416031dd06e263a25a3416ef605353ed50aba24
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-anthropic/default.nix  | 1 +
 pkgs/development/python-modules/langchain-aws/default.nix        | 1 +
 .../python-modules/langchain-azure-dynamic-sessions/default.nix  | 1 +
 pkgs/development/python-modules/langchain-chroma/default.nix     | 1 +
 pkgs/development/python-modules/langchain-core/default.nix       | 1 +
 pkgs/development/python-modules/langchain-deepseek/default.nix   | 1 +
 pkgs/development/python-modules/langchain-fireworks/default.nix  | 1 +
 pkgs/development/python-modules/langchain-groq/default.nix       | 1 +
 .../development/python-modules/langchain-huggingface/default.nix | 1 +
 pkgs/development/python-modules/langchain-mistralai/default.nix  | 1 +
 pkgs/development/python-modules/langchain-mongodb/default.nix    | 1 +
 pkgs/development/python-modules/langchain-ollama/default.nix     | 1 +
 pkgs/development/python-modules/langchain-openai/default.nix     | 1 +
 pkgs/development/python-modules/langchain-perplexity/default.nix | 1 +
 pkgs/development/python-modules/langchain-tests/default.nix      | 1 +
 .../python-modules/langchain-text-splitters/default.nix          | 1 +
 pkgs/development/python-modules/langchain-xai/default.nix        | 1 +
 pkgs/development/python-modules/langchain/default.nix            | 1 +
 18 files changed, 18 insertions(+)

diff --git a/pkgs/development/python-modules/langchain-anthropic/default.nix b/pkgs/development/python-modules/langchain-anthropic/default.nix
index a0d9e62488cc..b330ff4c5bf5 100644
--- a/pkgs/development/python-modules/langchain-anthropic/default.nix
+++ b/pkgs/development/python-modules/langchain-anthropic/default.nix
@@ -65,6 +65,7 @@ buildPythonPackage rec {
     skipBulkUpdate = true;
     updateScript = gitUpdater {
       rev-prefix = "langchain-anthropic==";
+      ignoredVersions = "[0-9]+\.?(a|dev|rc)[0-9]+$";
     };
   };
 
diff --git a/pkgs/development/python-modules/langchain-aws/default.nix b/pkgs/development/python-modules/langchain-aws/default.nix
index 2877c9edfff8..66ae385f6e25 100644
--- a/pkgs/development/python-modules/langchain-aws/default.nix
+++ b/pkgs/development/python-modules/langchain-aws/default.nix
@@ -74,6 +74,7 @@ buildPythonPackage rec {
     skipBulkUpdate = true;
     updateScript = gitUpdater {
       rev-prefix = "langchain-aws==";
+      ignoredVersions = "[0-9]+\.?(a|dev|rc)[0-9]+$";
     };
   };
 
diff --git a/pkgs/development/python-modules/langchain-azure-dynamic-sessions/default.nix b/pkgs/development/python-modules/langchain-azure-dynamic-sessions/default.nix
index dafa4f5af501..59fda5a8b855 100644
--- a/pkgs/development/python-modules/langchain-azure-dynamic-sessions/default.nix
+++ b/pkgs/development/python-modules/langchain-azure-dynamic-sessions/default.nix
@@ -79,6 +79,7 @@ buildPythonPackage rec {
     skipBulkUpdate = true;
     updateScript = gitUpdater {
       rev-prefix = "langchain-azure-dynamic-sessions==";
+      ignoredVersions = "[0-9]+\.?(a|dev|rc)[0-9]+$";
     };
   };
 
diff --git a/pkgs/development/python-modules/langchain-chroma/default.nix b/pkgs/development/python-modules/langchain-chroma/default.nix
index e412b4e02738..34840ffeb843 100644
--- a/pkgs/development/python-modules/langchain-chroma/default.nix
+++ b/pkgs/development/python-modules/langchain-chroma/default.nix
@@ -69,6 +69,7 @@ buildPythonPackage rec {
     skipBulkUpdate = true;
     updateScript = gitUpdater {
       rev-prefix = "langchain-chroma==";
+      ignoredVersions = "[0-9]+\.?(a|dev|rc)[0-9]+$";
     };
   };
 
diff --git a/pkgs/development/python-modules/langchain-core/default.nix b/pkgs/development/python-modules/langchain-core/default.nix
index 80ef77828e11..29b7f90c265f 100644
--- a/pkgs/development/python-modules/langchain-core/default.nix
+++ b/pkgs/development/python-modules/langchain-core/default.nix
@@ -94,6 +94,7 @@ buildPythonPackage rec {
     skipBulkUpdate = true;
     updateScript = gitUpdater {
       rev-prefix = "langchain-core==";
+      ignoredVersions = "[0-9]+\.?(a|dev|rc)[0-9]+$";
     };
   };
 
diff --git a/pkgs/development/python-modules/langchain-deepseek/default.nix b/pkgs/development/python-modules/langchain-deepseek/default.nix
index e6978addf2e8..17b80dcdd3f7 100644
--- a/pkgs/development/python-modules/langchain-deepseek/default.nix
+++ b/pkgs/development/python-modules/langchain-deepseek/default.nix
@@ -65,6 +65,7 @@ buildPythonPackage rec {
     skipBulkUpdate = true;
     updateScript = gitUpdater {
       rev-prefix = "langchain-deepseek==";
+      ignoredVersions = "[0-9]+\.?(a|dev|rc)[0-9]+$";
     };
   };
 
diff --git a/pkgs/development/python-modules/langchain-fireworks/default.nix b/pkgs/development/python-modules/langchain-fireworks/default.nix
index 3a614511e244..730476cf819d 100644
--- a/pkgs/development/python-modules/langchain-fireworks/default.nix
+++ b/pkgs/development/python-modules/langchain-fireworks/default.nix
@@ -67,6 +67,7 @@ buildPythonPackage rec {
     skipBulkUpdate = true;
     updateScript = gitUpdater {
       rev-prefix = "langchain-fireworks==";
+      ignoredVersions = "[0-9]+\.?(a|dev|rc)[0-9]+$";
     };
   };
 
diff --git a/pkgs/development/python-modules/langchain-groq/default.nix b/pkgs/development/python-modules/langchain-groq/default.nix
index 96478eb5fa85..18c901522e79 100644
--- a/pkgs/development/python-modules/langchain-groq/default.nix
+++ b/pkgs/development/python-modules/langchain-groq/default.nix
@@ -59,6 +59,7 @@ buildPythonPackage rec {
     skipBulkUpdate = true;
     updateScript = gitUpdater {
       rev-prefix = "langchain-groq==";
+      ignoredVersions = "[0-9]+\.?(a|dev|rc)[0-9]+$";
     };
   };
 
diff --git a/pkgs/development/python-modules/langchain-huggingface/default.nix b/pkgs/development/python-modules/langchain-huggingface/default.nix
index e8a1dd68fc1a..411cd5b0b2f9 100644
--- a/pkgs/development/python-modules/langchain-huggingface/default.nix
+++ b/pkgs/development/python-modules/langchain-huggingface/default.nix
@@ -85,6 +85,7 @@ buildPythonPackage rec {
     skipBulkUpdate = true;
     updateScript = gitUpdater {
       rev-prefix = "langchain-huggingface==";
+      ignoredVersions = "[0-9]+\.?(a|dev|rc)[0-9]+$";
     };
   };
 
diff --git a/pkgs/development/python-modules/langchain-mistralai/default.nix b/pkgs/development/python-modules/langchain-mistralai/default.nix
index 9b6f5d9abc4c..432a63d04283 100644
--- a/pkgs/development/python-modules/langchain-mistralai/default.nix
+++ b/pkgs/development/python-modules/langchain-mistralai/default.nix
@@ -67,6 +67,7 @@ buildPythonPackage rec {
     skipBulkUpdate = true;
     updateScript = gitUpdater {
       rev-prefix = "langchain-mistralai==";
+      ignoredVersions = "[0-9]+\.?(a|dev|rc)[0-9]+$";
     };
   };
 
diff --git a/pkgs/development/python-modules/langchain-mongodb/default.nix b/pkgs/development/python-modules/langchain-mongodb/default.nix
index 293aebc76c04..d907376e1e21 100644
--- a/pkgs/development/python-modules/langchain-mongodb/default.nix
+++ b/pkgs/development/python-modules/langchain-mongodb/default.nix
@@ -71,6 +71,7 @@ buildPythonPackage rec {
     skipBulkUpdate = true;
     updateScript = gitUpdater {
       rev-prefix = "langchain-mongodb==";
+      ignoredVersions = "[0-9]+\.?(a|dev|rc)[0-9]+$";
     };
   };
 
diff --git a/pkgs/development/python-modules/langchain-ollama/default.nix b/pkgs/development/python-modules/langchain-ollama/default.nix
index b315678abe78..f131396209cd 100644
--- a/pkgs/development/python-modules/langchain-ollama/default.nix
+++ b/pkgs/development/python-modules/langchain-ollama/default.nix
@@ -65,6 +65,7 @@ buildPythonPackage rec {
     skipBulkUpdate = true;
     updateScript = gitUpdater {
       rev-prefix = "langchain-ollama==";
+      ignoredVersions = "[0-9]+\.?(a|dev|rc)[0-9]+$";
     };
   };
 
diff --git a/pkgs/development/python-modules/langchain-openai/default.nix b/pkgs/development/python-modules/langchain-openai/default.nix
index 2e6bb2ab23fe..43b3e238e1ae 100644
--- a/pkgs/development/python-modules/langchain-openai/default.nix
+++ b/pkgs/development/python-modules/langchain-openai/default.nix
@@ -107,6 +107,7 @@ buildPythonPackage rec {
     skipBulkUpdate = true;
     updateScript = gitUpdater {
       rev-prefix = "langchain-openai==";
+      ignoredVersions = "[0-9]+\.?(a|dev|rc)[0-9]+$";
     };
   };
 
diff --git a/pkgs/development/python-modules/langchain-perplexity/default.nix b/pkgs/development/python-modules/langchain-perplexity/default.nix
index 9638e5aa883d..f9454b5ce0a8 100644
--- a/pkgs/development/python-modules/langchain-perplexity/default.nix
+++ b/pkgs/development/python-modules/langchain-perplexity/default.nix
@@ -65,6 +65,7 @@ buildPythonPackage rec {
     skipBulkUpdate = true;
     updateScript = gitUpdater {
       rev-prefix = "langchain-perplexity==";
+      ignoredVersions = "[0-9]+\.?(a|dev|rc)[0-9]+$";
     };
   };
 
diff --git a/pkgs/development/python-modules/langchain-tests/default.nix b/pkgs/development/python-modules/langchain-tests/default.nix
index 485477679311..b6de0323de2c 100644
--- a/pkgs/development/python-modules/langchain-tests/default.nix
+++ b/pkgs/development/python-modules/langchain-tests/default.nix
@@ -77,6 +77,7 @@ buildPythonPackage rec {
     skipBulkUpdate = true;
     updateScript = gitUpdater {
       rev-prefix = "langchain-tests==";
+      ignoredVersions = "[0-9]+\.?(a|dev|rc)[0-9]+$";
     };
   };
 
diff --git a/pkgs/development/python-modules/langchain-text-splitters/default.nix b/pkgs/development/python-modules/langchain-text-splitters/default.nix
index d331a852ca61..31669dc03b39 100644
--- a/pkgs/development/python-modules/langchain-text-splitters/default.nix
+++ b/pkgs/development/python-modules/langchain-text-splitters/default.nix
@@ -57,6 +57,7 @@ buildPythonPackage rec {
     skipBulkUpdate = true;
     updateScript = gitUpdater {
       rev-prefix = "langchain-text-splitters==";
+      ignoredVersions = "[0-9]+\.?(a|dev|rc)[0-9]+$";
     };
   };
 
diff --git a/pkgs/development/python-modules/langchain-xai/default.nix b/pkgs/development/python-modules/langchain-xai/default.nix
index 6769f74c3440..2d559f47c1f5 100644
--- a/pkgs/development/python-modules/langchain-xai/default.nix
+++ b/pkgs/development/python-modules/langchain-xai/default.nix
@@ -75,6 +75,7 @@ buildPythonPackage rec {
     skipBulkUpdate = true;
     updateScript = gitUpdater {
       rev-prefix = "langchain-xai==";
+      ignoredVersions = "[0-9]+\.?(a|dev|rc)[0-9]+$";
     };
   };
 
diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
index 96754ea94d52..e70c99e93005 100644
--- a/pkgs/development/python-modules/langchain/default.nix
+++ b/pkgs/development/python-modules/langchain/default.nix
@@ -152,6 +152,7 @@ buildPythonPackage rec {
 
   passthru.updateScript = gitUpdater {
     rev-prefix = "langchain==";
+    ignoredVersions = "[0-9]+\.?(a|dev|rc)[0-9]+$";
   };
 
   __darwinAllowLocalNetworking = true;

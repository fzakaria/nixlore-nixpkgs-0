From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cryptodatahub: 1.6.1 -> 1.6.0
Date: Mon, 09 Nov 2026 14:13:02 +0000
Message-ID: <585490.patch.11ca2f57498c@nixpkgs.nixlore.dev>
In-Reply-To: <585490@nixpkgs.nixlore.dev>
References: <585490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585490/commits/11ca2f57498c4e4312aa142075b3fff68b3bbd9a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cryptodatahub/default.nix | 4 ++--
 pkgs/development/python-modules/cryptolyzer/default.nix   | 4 ++--
 pkgs/development/python-modules/cryptoparser/default.nix  | 4 ++--
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/cryptodatahub/default.nix b/pkgs/development/python-modules/cryptodatahub/default.nix
index cafff67ba90f..3b9e922a0acd 100644
--- a/pkgs/development/python-modules/cryptodatahub/default.nix
+++ b/pkgs/development/python-modules/cryptodatahub/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cryptodatahub";
-  version = "1.6.1";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "coroner";
     repo = "cryptodatahub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iR+21qY1IxaGg9s9E82RbxSLMA+50ztDBXci1+iJPXY=";
+    hash = "sha256-FcOk+iSuakJz3+vd6OHs7ZnnPG7bFzC2ZxGXCzGrdTg=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/cryptolyzer/default.nix b/pkgs/development/python-modules/cryptolyzer/default.nix
index 7edc469bad10..a9983a402c95 100644
--- a/pkgs/development/python-modules/cryptolyzer/default.nix
+++ b/pkgs/development/python-modules/cryptolyzer/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cryptolyzer";
-  version = "1.6.1";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "coroner";
     repo = "cryptolyzer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wGPxK6yL2g7EPb1hyfenm3Op3xJIpJsaWQJcTXx6O/o=";
+    hash = "sha256-dh+s8h2B3wCoY8qpVZRfJQS8GZGwdytAzvduiOaGt/4=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/cryptoparser/default.nix b/pkgs/development/python-modules/cryptoparser/default.nix
index 21ce354027e5..6cbae8ea8e98 100644
--- a/pkgs/development/python-modules/cryptoparser/default.nix
+++ b/pkgs/development/python-modules/cryptoparser/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cryptoparser";
-  version = "1.6.1";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "coroner";
     repo = "cryptoparser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V2h2lQjdDorqffLyo3RV3r0G/1wAYj2sa7LfKC25wjY=";
+    hash = "sha256-vOTH4QDP2mkyWxBvBhd7iLHW5myJm++vQlzUXbOR0oA=";
   };
 
   build-system = [

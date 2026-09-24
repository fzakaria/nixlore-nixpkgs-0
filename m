From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocket-tts: 3.1.0 -> 3.3.0
Date: Thu, 24 Sep 2026 15:37:19 +0000
Message-ID: <566549.patch.b27511573a6a@nixpkgs.nixlore.dev>
In-Reply-To: <566549@nixpkgs.nixlore.dev>
References: <566549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566549/commits/b27511573a6a95429669ad155e0ac2d7fb72efab
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kyutai-labs/pocket-tts/compare/v3.1.0...v3.3.0

Changelog: https://github.com/kyutai-labs/pocket-tts/releases/tag/v3.3.0
---
 pkgs/development/python-modules/pocket-tts/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pocket-tts/default.nix b/pkgs/development/python-modules/pocket-tts/default.nix
index dc296297d203..4ed6ba1b572f 100644
--- a/pkgs/development/python-modules/pocket-tts/default.nix
+++ b/pkgs/development/python-modules/pocket-tts/default.nix
@@ -17,6 +17,7 @@
   safetensors,
   scipy,
   sentencepiece,
+  tokenizers,
   torch,
   typer,
   typing-extensions,
@@ -29,7 +30,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pocket-tts";
-  version = "3.1.0";
+  version = "3.3.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -37,7 +38,7 @@ buildPythonPackage (finalAttrs: {
     owner = "kyutai-labs";
     repo = "pocket-tts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ilCoDUw9UfW4olLdzQp+YdlHtHYmFlLxnhbntDeGiK0=";
+    hash = "sha256-5ymwdjYUcRbC8Qfscvg/8ebg3zyRrEbgiCLO0KyYBl4=";
   };
 
   build-system = [
@@ -55,6 +56,7 @@ buildPythonPackage (finalAttrs: {
     safetensors
     scipy
     sentencepiece
+    tokenizers
     torch
     typer
     typing-extensions

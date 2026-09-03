From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocket-tts: 3.0.2 -> 3.1.0
Date: Thu, 03 Sep 2026 16:12:05 +0000
Message-ID: <559569.patch.b3eb084e30a0@nixpkgs.nixlore.dev>
In-Reply-To: <559569@nixpkgs.nixlore.dev>
References: <559569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559569/commits/b3eb084e30a0cec9b5a4ebda3b24c727396cefb3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kyutai-labs/pocket-tts/compare/v3.0.2...v3.1.0

Changelog: https://github.com/kyutai-labs/pocket-tts/releases/tag/v3.1.0
---
 pkgs/development/python-modules/pocket-tts/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pocket-tts/default.nix b/pkgs/development/python-modules/pocket-tts/default.nix
index eae65524de18..dc296297d203 100644
--- a/pkgs/development/python-modules/pocket-tts/default.nix
+++ b/pkgs/development/python-modules/pocket-tts/default.nix
@@ -7,7 +7,6 @@
   hatchling,
 
   # dependencies
-  beartype,
   einops,
   fastapi,
   huggingface-hub,
@@ -30,7 +29,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pocket-tts";
-  version = "3.0.2";
+  version = "3.1.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -38,7 +37,7 @@ buildPythonPackage (finalAttrs: {
     owner = "kyutai-labs";
     repo = "pocket-tts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/8MLr8Z1UDqrS5DBVPdsKOKO2XCFjk8aK+CXY1lYjRQ=";
+    hash = "sha256-ilCoDUw9UfW4olLdzQp+YdlHtHYmFlLxnhbntDeGiK0=";
   };
 
   build-system = [
@@ -46,7 +45,6 @@ buildPythonPackage (finalAttrs: {
   ];
 
   dependencies = [
-    beartype
     einops
     fastapi
     huggingface-hub

From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.plopp: 26.2.1 -> 26.3.0
Date: Sun, 08 Mar 2026 18:35:03 +0000
Message-ID: <497981.patch.92a94dce55b1@nixpkgs.nixlore.dev>
In-Reply-To: <497981@nixpkgs.nixlore.dev>
References: <497981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497981/commits/92a94dce55b117bfc48a3b9b931727567e867179
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scipp/plopp/compare/26.2.1...26.3.0
---
 pkgs/development/python-modules/plopp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/plopp/default.nix b/pkgs/development/python-modules/plopp/default.nix
index 74d4d9ff8617..8de0eb4d91c0 100644
--- a/pkgs/development/python-modules/plopp/default.nix
+++ b/pkgs/development/python-modules/plopp/default.nix
@@ -36,14 +36,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "plopp";
-  version = "26.2.1";
+  version = "26.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scipp";
     repo = "plopp";
     tag = finalAttrs.version;
-    hash = "sha256-31F6hVrVRNdvzAEifdeNsa5B52D/VtNWn4F9qUcSKJ0=";
+    hash = "sha256-8J/W40eWJS/zOEK26V1NYMklQ1mSw3zo+W0NVFn8YSw=";
   };
 
   build-system = [
@@ -81,7 +81,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   env = {
-    # See: https://github.com/scipp/plopp/blob/25.05.0/src/plopp/data/examples.py
+    # See: https://github.com/scipp/plopp/blob/26.3.0/src/plopp/data/examples.py
     PLOPP_DATA_DIR =
       let
         # NOTE this might be changed by upstream in the future.

From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hishel: 0.1.3 -> 1.1.7
Date: Sat, 13 Dec 2025 09:12:52 +0000
Message-ID: <470393.patch.de6ad6656304@nixpkgs.nixlore.dev>
In-Reply-To: <470393@nixpkgs.nixlore.dev>
References: <470393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470393/commits/de6ad66563044640f760da2ed3369c026ace79c2
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/karpetrosyan/hishel/blob/1.1.7/CHANGELOG.md?rgh-link-date=2025-12-13T09%3A12%3A51Z
Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/development/python-modules/hishel/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/hishel/default.nix b/pkgs/development/python-modules/hishel/default.nix
index c226fb96b68a..1dae67f1148f 100644
--- a/pkgs/development/python-modules/hishel/default.nix
+++ b/pkgs/development/python-modules/hishel/default.nix
@@ -8,6 +8,7 @@
   hatchling,
   httpx,
   moto,
+  msgpack,
   pytest-asyncio,
   pytestCheckHook,
   pythonOlder,
@@ -18,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "hishel";
-  version = "0.1.3";
+  version = "1.1.7";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -27,7 +28,7 @@ buildPythonPackage rec {
     owner = "karpetrosyan";
     repo = "hishel";
     tag = version;
-    hash = "sha256-3dcXj9MPPtHBzafdccrOeh+Wrn9hulDA8L3itOe8ZXw=";
+    hash = "sha256-OT9kGfh9wDftmkHr88kas1tCPF2L2S1PNQnABsNmsnk=";
   };
 
   build-system = [
@@ -35,7 +36,10 @@ buildPythonPackage rec {
     hatchling
   ];
 
-  dependencies = [ httpx ];
+  dependencies = [
+    httpx
+    msgpack
+  ];
 
   optional-dependencies = {
     redis = [ redis ];

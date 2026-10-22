From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-discovery: 1.4.2 -> 1.6.4
Date: Thu, 22 Oct 2026 06:46:47 +0000
Message-ID: <577206.patch.f382ed2ebe50@nixpkgs.nixlore.dev>
In-Reply-To: <577206@nixpkgs.nixlore.dev>
References: <577206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577206/commits/f382ed2ebe50dc945cdcbc977a3509fcdc3ae2f1
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tox-dev/python-discovery/blob/1.6.4/docs/changelog.rst
---
 .../development/python-modules/python-discovery/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-discovery/default.nix b/pkgs/development/python-modules/python-discovery/default.nix
index 7569fa80659d..9bce847361d6 100644
--- a/pkgs/development/python-modules/python-discovery/default.nix
+++ b/pkgs/development/python-modules/python-discovery/default.nix
@@ -14,18 +14,19 @@
   # tests
   pytest-mock,
   pytestCheckHook,
+  vermin,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "python-discovery";
-  version = "1.4.2";
+  version = "1.6.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tox-dev";
     repo = "python-discovery";
     tag = finalAttrs.version;
-    hash = "sha256-xnQWXXStdgu99riKFW4+O7tqYL4w5f7etjC872q/LWc=";
+    hash = "sha256-9CHK00PQ1x5L1OntVTSCmq08zFIR9FhHwEI+3jUobL4=";
   };
 
   build-system = [
@@ -43,6 +44,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     pytest-mock
     pytestCheckHook
+    vermin
   ];
 
   meta = {

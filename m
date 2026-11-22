From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.appthreat-vulnerability-db: 6.7.2 -> 6.7.8
Date: Sun, 22 Nov 2026 09:43:24 +0000
Message-ID: <591671.patch.06fd27fcecfb@nixpkgs.nixlore.dev>
In-Reply-To: <591671@nixpkgs.nixlore.dev>
References: <591671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591671/commits/06fd27fcecfbb3f7f8bf37684a70970398e52463
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/AppThreat/vulnerability-db/releases/tag/v6.7.8
Diff: https://github.com/AppThreat/vulnerability-db/compare/v6.7.2...v6.7.8

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../python-modules/appthreat-vulnerability-db/default.nix   | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
index 006d637e9ad3..4bed8f193f55 100644
--- a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
+++ b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
@@ -9,6 +9,7 @@
   msgpack,
   oras,
   orjson,
+  packaging,
   packageurl-python,
   pydantic,
   pytest-cov-stub,
@@ -23,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "appthreat-vulnerability-db";
-  version = "6.7.2";
+  version = "6.7.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AppThreat";
     repo = "vulnerability-db";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XgVOq8+U2FrhL3lauwyk7onSojtbfxWPmGySLD4qCPA=";
+    hash = "sha256-w5TOQOU/b6qRkFlyo7AANYrj2Vnt7/Bwlkkm0xeeSuU=";
   };
 
   pythonRelaxDeps = [
@@ -47,6 +48,7 @@ buildPythonPackage (finalAttrs: {
     httpx
     msgpack
     orjson
+    packaging
     packageurl-python
     pydantic
     rich

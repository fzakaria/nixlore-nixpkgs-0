From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.chirpstack-api: 3.12.5 -> 4.19.2
Date: Sun, 18 Oct 2026 10:39:54 +0000
Message-ID: <575560.patch.60e25dff1c62@nixpkgs.nixlore.dev>
In-Reply-To: <575560@nixpkgs.nixlore.dev>
References: <575560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575560/commits/60e25dff1c6270d8cead4f201099a0e44e5b443b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/chirpstack/chirpstack/compare/v3.12.5...v4.19.2
---
 .../python-modules/chirpstack-api/default.nix        | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/chirpstack-api/default.nix b/pkgs/development/python-modules/chirpstack-api/default.nix
index 5a2365b7929e..a799fa3f584c 100644
--- a/pkgs/development/python-modules/chirpstack-api/default.nix
+++ b/pkgs/development/python-modules/chirpstack-api/default.nix
@@ -9,19 +9,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "chirpstack-api";
-  version = "3.12.5";
+  version = "4.19.2";
   pyproject = true;
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
-    owner = "brocaar";
-    repo = "chirpstack-api";
+    owner = "chirpstack";
+    repo = "chirpstack";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TDwvUNnGAbt10lLg6U7q+JMg7uu8TLySYqNyt/uk8UY=";
+    hash = "sha256-8fRvGxUOZzqK55lvD8mK3GXT+BQrMbLXnrqLiJiX7g0=";
   };
 
-  sourceRoot = "${finalAttrs.src.name}/python/src";
+  sourceRoot = "${finalAttrs.src.name}/api/python/src";
 
   build-system = [ setuptools ];
 
@@ -37,7 +37,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "ChirpStack gRPC API message and service wrappers for Python";
-    homepage = "https://github.com/brocaar/chirpstack-api";
+    homepage = "https://github.com/chirpstack/chirpstack";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };

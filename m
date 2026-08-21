From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.caido-sdk-client: 0.2.0 -> 0.3.1
Date: Fri, 21 Aug 2026 23:23:36 +0000
Message-ID: <555234.patch.06feeac1b783@nixpkgs.nixlore.dev>
In-Reply-To: <555234@nixpkgs.nixlore.dev>
References: <555234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555234/commits/06feeac1b78391f06da4bdb8712c21bf894c45d9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/caido-sdk-client/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/caido-sdk-client/default.nix b/pkgs/development/python-modules/caido-sdk-client/default.nix
index 3a33f1f953ce..fcfcbee0ba9d 100644
--- a/pkgs/development/python-modules/caido-sdk-client/default.nix
+++ b/pkgs/development/python-modules/caido-sdk-client/default.nix
@@ -6,6 +6,7 @@
   gql,
   nix-update-script,
   pydantic,
+  semver,
   uv-build,
   pytestCheckHook,
   pytest-asyncio,
@@ -13,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "caido-sdk-client";
-  version = "0.2.0";
+  version = "0.3.1";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -21,7 +22,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "caido_sdk_client";
     inherit (finalAttrs) version;
-    hash = "sha256-OZiP4Hs/qcaa29SWYttmDXcH1g2SRRCbFiPe+Xs5usg=";
+    hash = "sha256-9jvd49QePhboxtHDDyWcumliNLX8n2bfOjNjcZWLKDs=";
   };
 
   postPatch = ''
@@ -35,6 +36,7 @@ buildPythonPackage (finalAttrs: {
     caido-server-auth
     gql
     pydantic
+    semver
   ]
   ++ gql.optional-dependencies.aiohttp
   ++ gql.optional-dependencies.websockets;

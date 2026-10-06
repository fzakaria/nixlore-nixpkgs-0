From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.caido-sdk-client: 0.3.1 -> 0.3.2
Date: Tue, 06 Oct 2026 20:56:00 +0000
Message-ID: <571047.patch.f898c8e2a413@nixpkgs.nixlore.dev>
In-Reply-To: <571047@nixpkgs.nixlore.dev>
References: <571047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571047/commits/f898c8e2a413b2b35daab2b98b4a91440d139ad0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/caido-sdk-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/caido-sdk-client/default.nix b/pkgs/development/python-modules/caido-sdk-client/default.nix
index fcfcbee0ba9d..789fe086bdd0 100644
--- a/pkgs/development/python-modules/caido-sdk-client/default.nix
+++ b/pkgs/development/python-modules/caido-sdk-client/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "caido-sdk-client";
-  version = "0.3.1";
+  version = "0.3.2";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "caido_sdk_client";
     inherit (finalAttrs) version;
-    hash = "sha256-9jvd49QePhboxtHDDyWcumliNLX8n2bfOjNjcZWLKDs=";
+    hash = "sha256-lOeCi/FzvtoHFYBDs3mFgGwghY7pBFh72o/wy8pigIA=";
   };
 
   postPatch = ''

From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_python3Packages.stac-validator:_4.1.0_=E2=86=92_4.4?= =?utf-8?q?.0?=
Date: Sat, 20 Jun 2026 17:48:06 +0000
Message-ID: <533666.patch.a30c5815dee3@nixpkgs.nixlore.dev>
In-Reply-To: <533666@nixpkgs.nixlore.dev>
References: <533666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533666/commits/a30c5815dee31505a5290f342424421654bbc99b
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stac-validator/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stac-validator/default.nix b/pkgs/development/python-modules/stac-validator/default.nix
index 1af6890b0e3e..9ee95a50b442 100644
--- a/pkgs/development/python-modules/stac-validator/default.nix
+++ b/pkgs/development/python-modules/stac-validator/default.nix
@@ -7,6 +7,7 @@
   setuptools,
   # runtime deps
   click,
+  fastjsonschema,
   jsonschema,
   pyyaml,
   requests,
@@ -14,14 +15,14 @@
 }:
 buildPythonPackage rec {
   pname = "stac-validator";
-  version = "4.1.0";
+  version = "4.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stac-utils";
     repo = "stac-validator";
     tag = "v${version}";
-    hash = "sha256-qO1DRYpPn+zarHTj2mZQ2LJ2uhmS1bax6Yxy035ZEUA=";
+    hash = "sha256-JrLpny4PDXvjKN1iQ0uxcTuPgNTykZzv7RdQDoMLQT4=";
   };
 
   build-system = [ setuptools ];
@@ -32,6 +33,7 @@ buildPythonPackage rec {
 
   dependencies = [
     click
+    fastjsonschema
     jsonschema
     pyyaml
     requests

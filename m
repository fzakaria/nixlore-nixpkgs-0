From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.alibabacloud-rds20140815: 16.1.0 -> 16.1.1
Date: Thu, 05 Nov 2026 00:42:45 +0000
Message-ID: <583401.patch.8ee6876bcde9@nixpkgs.nixlore.dev>
In-Reply-To: <583401@nixpkgs.nixlore.dev>
References: <583401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583401/commits/8ee6876bcde9fd6ca157aa7b7aa12a0ace5c6bed
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-rds20140815/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix b/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix
index 16f8e8630f80..897677e5b470 100644
--- a/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-rds20140815";
-  version = "16.1.0";
+  version = "16.1.1";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "alibabacloud_rds20140815";
     inherit (finalAttrs) version;
-    hash = "sha256-yjtYg7UWFTSNEDOQlkcIMVGFXrJQqh3dOQT/8ARzKN8=";
+    hash = "sha256-3kFfMLz6XyiQQdJQxPMktIHiRLeeoJykFzInRWmgRUI=";
   };
 
   build-system = [ setuptools ];

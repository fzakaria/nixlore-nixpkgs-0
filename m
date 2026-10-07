From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] python3Packages.url-normalize: 3.0.0 -> 3.0.1
Date: Wed, 07 Oct 2026 16:30:09 +0000
Message-ID: <571402.patch.f1dda6419c2c@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/f1dda6419c2c6a21f192f758cd3fb4c8b9194387
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/niksite/url-normalize/blob/v3.0.1/CHANGELOG.md
---
 pkgs/development/python-modules/url-normalize/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/url-normalize/default.nix b/pkgs/development/python-modules/url-normalize/default.nix
index 149a7f542020..abac24544e3d 100644
--- a/pkgs/development/python-modules/url-normalize/default.nix
+++ b/pkgs/development/python-modules/url-normalize/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "url-normalize";
-  version = "3.0.0";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "niksite";
     repo = "url-normalize";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RZORbZfeRfzGJFsLXJUuqXVFsD8TfcHzjBGb80cTetQ=";
+    hash = "sha256-N1AWJVG12wTLmrSEXFiYfS0+SBvan1I5p3lYaD1D228=";
   };
 
   build-system = [ setuptools ];

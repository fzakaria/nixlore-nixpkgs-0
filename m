From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vulners: 4.3.0 -> 4.4.0
Date: Fri, 23 Oct 2026 23:41:53 +0000
Message-ID: <578090.patch.4dc12d04c396@nixpkgs.nixlore.dev>
In-Reply-To: <578090@nixpkgs.nixlore.dev>
References: <578090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578090/commits/4dc12d04c396a88d016ff70b465b3041e8f55370
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vulnersCom/api/compare/v4.3.0...v4.4.0

Changelog: https://github.com/vulnersCom/api/blob/refs/tags/v4.4.0/CHANGELOG.md
---
 pkgs/development/python-modules/vulners/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vulners/default.nix b/pkgs/development/python-modules/vulners/default.nix
index 2ef3420f8a5c..757ce480e158 100644
--- a/pkgs/development/python-modules/vulners/default.nix
+++ b/pkgs/development/python-modules/vulners/default.nix
@@ -24,7 +24,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "vulners";
-  version = "4.3.0";
+  version = "4.4.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -33,7 +33,7 @@ buildPythonPackage (finalAttrs: {
     owner = "vulnersCom";
     repo = "api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SoU1I+3ERHCKrsb4ej+X5JIoaoWtGyJCXw1rnQ6MeNk=";
+    hash = "sha256-yI8CvSRpxX2O1BWe1rV340xmR8Bmd6Wue2dLj6JaQOA=";
   };
 
   postPatch = ''

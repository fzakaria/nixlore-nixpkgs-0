From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] python313Packages.botocore-stubs: 1.42.27 -> 1.42.28
Date: Wed, 14 Jan 2026 15:40:38 +0000
Message-ID: <480065.patch.c423defbfc2e@nixpkgs.nixlore.dev>
In-Reply-To: <480065@nixpkgs.nixlore.dev>
References: <480065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480065/commits/c423defbfc2ef3f14a35b053e02e8f6d78cb170f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/botocore-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/botocore-stubs/default.nix b/pkgs/development/python-modules/botocore-stubs/default.nix
index 4424f4b4675e..06cf46fa41b0 100644
--- a/pkgs/development/python-modules/botocore-stubs/default.nix
+++ b/pkgs/development/python-modules/botocore-stubs/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "botocore-stubs";
-  version = "1.42.27";
+  version = "1.42.28";
   pyproject = true;
 
   src = fetchPypi {
     pname = "botocore_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-HlvD+IedwMjPmOZo0QizMU002480Kt4qmlPYjyfcMpI=";
+    hash = "sha256-qhMfkvJmwKxHmHPo6RTEYlbDnbOuzqDHPt8IRtME6d8=";
   };
 
   build-system = [ setuptools ];

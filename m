From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.py-ocsf-models: 0.9.0 -> 0.10.0
Date: Sun, 26 Jul 2026 09:02:30 +0000
Message-ID: <545883.patch.58e0525c1aca@nixpkgs.nixlore.dev>
In-Reply-To: <545883@nixpkgs.nixlore.dev>
References: <545883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545883/commits/58e0525c1acaaf7383b8700ef57a8f211db8478e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/prowler-cloud/py-ocsf-models/compare/0.9.0...0.10.0

Changelog: https://github.com/prowler-cloud/py-ocsf-models/releases/tag/0.10.0
---
 pkgs/development/python-modules/py-ocsf-models/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-ocsf-models/default.nix b/pkgs/development/python-modules/py-ocsf-models/default.nix
index 76744b7ddaa4..c1208b0e7a82 100644
--- a/pkgs/development/python-modules/py-ocsf-models/default.nix
+++ b/pkgs/development/python-modules/py-ocsf-models/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "py-ocsf-models";
-  version = "0.9.0";
+  version = "0.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "prowler-cloud";
     repo = "py-ocsf-models";
     tag = finalAttrs.version;
-    hash = "sha256-MdDpCr6FuPEt67PUjF0MjWXiA+ZyKLiACc/XPp+NoII=";
+    hash = "sha256-kKetPpeK05MPJjiZpEJA0S3FkuNuqw1iEKNiPBNUA00=";
   };
 
   pythonRelaxDeps = true;

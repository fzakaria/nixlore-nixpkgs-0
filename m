From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dvc-objects: 5.2.0 -> 5.3.1
Date: Mon, 09 Nov 2026 10:41:16 +0000
Message-ID: <585378.patch.09fa53686fa8@nixpkgs.nixlore.dev>
In-Reply-To: <585378@nixpkgs.nixlore.dev>
References: <585378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585378/commits/09fa53686fa8558d955ad187d9e78329d38426a7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/treeverse/dvc-objects/compare/5.2.0...5.3.1

Changelog: https://github.com/treeverse/dvc-objects/releases/tag/5.3.1
---
 pkgs/development/python-modules/dvc-objects/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dvc-objects/default.nix b/pkgs/development/python-modules/dvc-objects/default.nix
index a80d854d93d2..cd47b955ee98 100644
--- a/pkgs/development/python-modules/dvc-objects/default.nix
+++ b/pkgs/development/python-modules/dvc-objects/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "dvc-objects";
-  version = "5.2.0";
+  version = "5.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "treeverse";
     repo = "dvc-objects";
     tag = version;
-    hash = "sha256-COrHD7RtmShdC7YWFc+S3xi/Xxt+Afrj3vaCLfE8t28=";
+    hash = "sha256-ySmEnc3HivLgY6OAj24a7fMfAPAZ+lt8/VOS8biDhvM=";
   };
 
   postPatch = ''

From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wassima: 2.1.4 -> 2.1.5
Date: Sun, 25 Oct 2026 16:45:56 +0000
Message-ID: <578888.patch.1de23d2ddd06@nixpkgs.nixlore.dev>
In-Reply-To: <578888@nixpkgs.nixlore.dev>
References: <578888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578888/commits/1de23d2ddd06cdbd04347f8ce4f260116cd8fed7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jawah/wassima/compare/2.1.4...2.1.5

Changelog: https://github.com/jawah/wassima/blob/2.1.5/CHANGELOG.md
---
 pkgs/development/python-modules/wassima/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wassima/default.nix b/pkgs/development/python-modules/wassima/default.nix
index 9888eeef6a01..0ca5db106c23 100644
--- a/pkgs/development/python-modules/wassima/default.nix
+++ b/pkgs/development/python-modules/wassima/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "wassima";
-  version = "2.1.4";
+  version = "2.1.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jawah";
     repo = "wassima";
     tag = finalAttrs.version;
-    hash = "sha256-cAJLjcFSabSQi7GQTFjaZNxq4BCXCSiCJIFHGZ/Lsyo=";
+    hash = "sha256-2jVcBTwUvXUVT41uEcIoIajRbPQoCQoOMH/TV8uCm0k=";
   };
 
   build-system = [ hatchling ];

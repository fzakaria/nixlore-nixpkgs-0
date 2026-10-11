From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-markdown: 3.10.2.20260712 -> 3.10.2.20261007
Date: Sun, 11 Oct 2026 21:56:51 +0000
Message-ID: <572982.patch.402b986365da@nixpkgs.nixlore.dev>
In-Reply-To: <572982@nixpkgs.nixlore.dev>
References: <572982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572982/commits/402b986365dad22dcd437992da5f234b6a0e77c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-markdown/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-markdown/default.nix b/pkgs/development/python-modules/types-markdown/default.nix
index a4f7f7800271..6f8230060fee 100644
--- a/pkgs/development/python-modules/types-markdown/default.nix
+++ b/pkgs/development/python-modules/types-markdown/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-markdown";
-  version = "3.10.2.20260712";
+  version = "3.10.2.20261007";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_markdown";
     inherit (finalAttrs) version;
-    hash = "sha256-Ja6hcoJJDzWraxeod3Gr0vR5GFqv+Oj0oANQQ/AvLFI=";
+    hash = "sha256-AlnHBkMpH0oYQdeV36vNhjgGJdtoVOXepjn9qunkpiM=";
   };
 
   build-system = [ setuptools ];

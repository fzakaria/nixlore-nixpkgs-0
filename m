From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.alibabacloud-cs20151215: 7.2.2 -> 7.2.4
Date: Fri, 30 Oct 2026 09:06:26 +0000
Message-ID: <580881.patch.c93979cb76cc@nixpkgs.nixlore.dev>
In-Reply-To: <580881@nixpkgs.nixlore.dev>
References: <580881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580881/commits/c93979cb76ccfc1f1e05b77f84223f9c7273ba1c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-cs20151215/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix b/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix
index a0d8cecbcdd3..8f32b2b5f8ec 100644
--- a/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-cs20151215";
-  version = "7.2.2";
+  version = "7.2.4";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "alibabacloud_cs20151215";
     inherit (finalAttrs) version;
-    hash = "sha256-e6Vw9GfYHgEhozhrbd4oAoWVeFZ3MYSRATZ4BvA52+Q=";
+    hash = "sha256-o3DC4nYT05Z3FqKGAHOw7BEvQehxcTn450sGR+RbbxQ=";
   };
 
   build-system = [ setuptools ];

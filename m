From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alibabacloud-cs20151215: 7.1.3 -> 7.2.0
Date: Fri, 28 Aug 2026 19:35:33 +0000
Message-ID: <557483.patch.43d10bf2083e@nixpkgs.nixlore.dev>
In-Reply-To: <557483@nixpkgs.nixlore.dev>
References: <557483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557483/commits/43d10bf2083e5cfd4be8439c045b5df7c6847c28
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-cs20151215/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix b/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix
index 830eaf23f46e..acc68a5b2323 100644
--- a/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-cs20151215";
-  version = "7.1.3";
+  version = "7.2.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "alibabacloud_cs20151215";
     inherit (finalAttrs) version;
-    hash = "sha256-W90qky+z1ngagV0tjQ0HgugBwycqT0AouutHA9ieUOU=";
+    hash = "sha256-faic3DP7Med6DUW7x3r+FYiqCdP36FgnnQrBpIfnpOY=";
   };
 
   build-system = [ setuptools ];

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.alibabacloud-cs20151215: 7.2.0 -> 7.2.2
Date: Fri, 23 Oct 2026 16:25:40 +0000
Message-ID: <577936.patch.cd3a8aed4443@nixpkgs.nixlore.dev>
In-Reply-To: <577936@nixpkgs.nixlore.dev>
References: <577936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577936/commits/cd3a8aed44433d8c260e29450491ff77bc93b37c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-cs20151215/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix b/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix
index acc68a5b2323..a0d8cecbcdd3 100644
--- a/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-cs20151215";
-  version = "7.2.0";
+  version = "7.2.2";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "alibabacloud_cs20151215";
     inherit (finalAttrs) version;
-    hash = "sha256-faic3DP7Med6DUW7x3r+FYiqCdP36FgnnQrBpIfnpOY=";
+    hash = "sha256-e6Vw9GfYHgEhozhrbd4oAoWVeFZ3MYSRATZ4BvA52+Q=";
   };
 
   build-system = [ setuptools ];

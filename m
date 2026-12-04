From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.alibabacloud-cs20151215: 7.4.2 -> 7.4.3
Date: Fri, 04 Dec 2026 11:10:20 +0000
Message-ID: <597463.patch.6b2fef761f56@nixpkgs.nixlore.dev>
In-Reply-To: <597463@nixpkgs.nixlore.dev>
References: <597463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597463/commits/6b2fef761f56e8aca5ea2253ac4e82966e61d7cd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-cs20151215/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix b/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix
index fe6f23989465..552c4da1ded1 100644
--- a/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-cs20151215";
-  version = "7.4.2";
+  version = "7.4.3";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_cs20151215";
     inherit (finalAttrs) version;
-    hash = "sha256-n4qm27kKLgm5/PxImCrLDpI5lutovlzjuFNkmhSZSmY=";
+    hash = "sha256-QBFGnKNKWXM3RQg3ai9lLjzwyQUt+P1f8lAscSg04L0=";
   };
 
   build-system = [ setuptools ];

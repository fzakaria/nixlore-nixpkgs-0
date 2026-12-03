From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.standardwebhooks: 1.3.0 -> 1.4.1
Date: Thu, 03 Dec 2026 08:22:40 +0000
Message-ID: <596978.patch.c8a2401e3e54@nixpkgs.nixlore.dev>
In-Reply-To: <596978@nixpkgs.nixlore.dev>
References: <596978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596978/commits/c8a2401e3e543a2e8ee480b1631bcaffcaeb0882
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/standardwebhooks/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/standardwebhooks/default.nix b/pkgs/development/python-modules/standardwebhooks/default.nix
index c1648af6b134..aa9911c01cc0 100644
--- a/pkgs/development/python-modules/standardwebhooks/default.nix
+++ b/pkgs/development/python-modules/standardwebhooks/default.nix
@@ -13,12 +13,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "standardwebhooks";
-  version = "1.3.0";
+  version = "1.4.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-7gcdRU8dNJgCZ41JkP3r1sLWKb4RvilPVhNDttsgBgg=";
+    hash = "sha256-kfS9kvz46TMjlTk21N1QpNlwUK7HQQvEjzCU41B+Kx8=";
   };
 
   build-system = [ hatchling ];

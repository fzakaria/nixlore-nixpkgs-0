From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyvmomi: 9.0.0.0 -> 9.1.0.0
Date: Tue, 30 Jun 2026 16:54:12 +0000
Message-ID: <537125.patch.df5ff59b605d@nixpkgs.nixlore.dev>
In-Reply-To: <537125@nixpkgs.nixlore.dev>
References: <537125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537125/commits/df5ff59b605d06d21cbe294e93747e1c313abfea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyvmomi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyvmomi/default.nix b/pkgs/development/python-modules/pyvmomi/default.nix
index 4892564584ee..ff3c49c90ee7 100644
--- a/pkgs/development/python-modules/pyvmomi/default.nix
+++ b/pkgs/development/python-modules/pyvmomi/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pyvmomi";
-  version = "9.0.0.0";
+  version = "9.1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vmware";
     repo = "pyvmomi";
     tag = "v${version}";
-    hash = "sha256-4r0UtLR1dhhNQ+Lx12JiEozDAjMxPly+RR0LWRg/A4E=";
+    hash = "sha256-r7knotP4vRX7LA3dsdUoCjzj6Z3TjMLEBs7BnRWSl0A=";
   };
 
   build-system = [ setuptools ];

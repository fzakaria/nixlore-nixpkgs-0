From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-pooldose: 0.9.6 -> 0.9.9
Date: Sun, 23 Aug 2026 05:31:39 +0000
Message-ID: <555626.patch.aa3f9a23a307@nixpkgs.nixlore.dev>
In-Reply-To: <555626@nixpkgs.nixlore.dev>
References: <555626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555626/commits/aa3f9a23a3077f4c326bcc0993df677d5aa484f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-pooldose/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-pooldose/default.nix b/pkgs/development/python-modules/python-pooldose/default.nix
index 04c2ac7ecbea..3ceca78f0a92 100644
--- a/pkgs/development/python-modules/python-pooldose/default.nix
+++ b/pkgs/development/python-modules/python-pooldose/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "python-pooldose";
-  version = "0.9.6";
+  version = "0.9.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lmaertin";
     repo = "python-pooldose";
     tag = version;
-    hash = "sha256-eSFe3PRKhVMuwJ7XUHRec8nPilSxGUQ1T2k2loLubUg=";
+    hash = "sha256-03U6x1Q0f8oH58Z3IDUW82dc24Od9+fqF/fF0mbzcgg=";
   };
 
   build-system = [ setuptools ];

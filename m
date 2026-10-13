From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.urlextract: 1.9.0 -> 1.10.0
Date: Tue, 13 Oct 2026 03:37:06 +0000
Message-ID: <573475.patch.3bfa20535f46@nixpkgs.nixlore.dev>
In-Reply-To: <573475@nixpkgs.nixlore.dev>
References: <573475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573475/commits/3bfa20535f4698e637886348d6aeaa5d4a82dea8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/urlextract/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/urlextract/default.nix b/pkgs/development/python-modules/urlextract/default.nix
index 3d0579b5a846..979c48405804 100644
--- a/pkgs/development/python-modules/urlextract/default.nix
+++ b/pkgs/development/python-modules/urlextract/default.nix
@@ -13,12 +13,12 @@
 
 buildPythonPackage rec {
   pname = "urlextract";
-  version = "1.9.0";
+  version = "1.10.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-cFCOArqd83LiXPBkLbNnzs4nPocSzQzngXj8XdfqANs=";
+    hash = "sha256-VckUA+CfTh99NroO+4iIPkdu8UyNQjvdzgmDlckL4dg=";
   };
 
   nativeBuildInputs = [ setuptools ];

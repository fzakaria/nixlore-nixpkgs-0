From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydroplet: 2.4.1 -> 2.5.0
Date: Tue, 06 Oct 2026 00:37:03 +0000
Message-ID: <570682.patch.ebff7a0d5e8b@nixpkgs.nixlore.dev>
In-Reply-To: <570682@nixpkgs.nixlore.dev>
References: <570682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570682/commits/ebff7a0d5e8b44546fb118af999349a0c2db891f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydroplet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydroplet/default.nix b/pkgs/development/python-modules/pydroplet/default.nix
index e5f1e01788ab..4f9f5b2de1e3 100644
--- a/pkgs/development/python-modules/pydroplet/default.nix
+++ b/pkgs/development/python-modules/pydroplet/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pydroplet";
-  version = "2.4.1";
+  version = "2.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Hydrific";
     repo = "pydroplet";
     tag = "v${version}";
-    hash = "sha256-jf27FDDwkYBLkWJPDMFav6VIbFr7dJwYmbygqTc3pfc=";
+    hash = "sha256-4DZN4uFKmYpE2A+Hmy7mkJjhqNGRrZO6JJ5P+vnagHY=";
   };
 
   build-system = [ setuptools ];

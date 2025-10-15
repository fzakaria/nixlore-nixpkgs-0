From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aesedb: 0.1.6 -> 0.1.7
Date: Wed, 15 Oct 2025 17:36:31 +0000
Message-ID: <452322.patch.1f4d6f76d60e@nixpkgs.nixlore.dev>
In-Reply-To: <452322@nixpkgs.nixlore.dev>
References: <452322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452322/commits/1f4d6f76d60e8fda6257e27ad7108cb22e57e08d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aesedb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aesedb/default.nix b/pkgs/development/python-modules/aesedb/default.nix
index 784f27641135..c976a92b5df9 100644
--- a/pkgs/development/python-modules/aesedb/default.nix
+++ b/pkgs/development/python-modules/aesedb/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "aesedb";
-  version = "0.1.6";
+  version = "0.1.7";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "skelsec";
     repo = "aesedb";
     tag = version;
-    hash = "sha256-nYuMWE03Rsw1XuD/bxccpu8rddeXgS/EKJcO1VBLTLU=";
+    hash = "sha256-jT5Aru/BqvJf4HpD418+GrkZ0/g2XcTV3oWSOmo0Sbw=";
   };
 
   nativeBuildInputs = [ setuptools ];

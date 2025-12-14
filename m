From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.complycube: 1.1.6 -> 1.1.8
Date: Sun, 14 Dec 2025 16:55:52 +0000
Message-ID: <470787.patch.d08110c9aa7b@nixpkgs.nixlore.dev>
In-Reply-To: <470787@nixpkgs.nixlore.dev>
References: <470787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470787/commits/d08110c9aa7b8e11b2c61c4c9d772cc77d77f8d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/complycube/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/complycube/default.nix b/pkgs/development/python-modules/complycube/default.nix
index 7e74f3d56ba9..c06abaeb7784 100644
--- a/pkgs/development/python-modules/complycube/default.nix
+++ b/pkgs/development/python-modules/complycube/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "complycube";
-  version = "1.1.6";
+  version = "1.1.8";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "complycube";
-    hash = "sha256-hetcn5RX582CRVmtG5dAvr+NXD+7NKJjaqgOo8LlpqM=";
+    hash = "sha256-lN8J9QQ9YvclYzuXtck+lt1IgS5McOE1YU0NLl9rW0I=";
   };
 
   nativeBuildInputs = [ setuptools ];

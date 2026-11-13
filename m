From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.complycube: 1.1.8 -> 1.1.9
Date: Fri, 13 Nov 2026 18:19:09 +0000
Message-ID: <587791.patch.fff05e480127@nixpkgs.nixlore.dev>
In-Reply-To: <587791@nixpkgs.nixlore.dev>
References: <587791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587791/commits/fff05e48012797dbd2d3946bc23de97a482781a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/complycube/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/complycube/default.nix b/pkgs/development/python-modules/complycube/default.nix
index c06abaeb7784..fd913b27b16c 100644
--- a/pkgs/development/python-modules/complycube/default.nix
+++ b/pkgs/development/python-modules/complycube/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "complycube";
-  version = "1.1.8";
+  version = "1.1.9";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "complycube";
-    hash = "sha256-lN8J9QQ9YvclYzuXtck+lt1IgS5McOE1YU0NLl9rW0I=";
+    hash = "sha256-ZcttKDUb2HEzfxbjHi2gb12UJCcbZCYUlpIf4KObQB8=";
   };
 
   nativeBuildInputs = [ setuptools ];

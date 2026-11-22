From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gmqtt: 0.8.1 -> 0.10.0
Date: Sun, 22 Nov 2026 16:55:04 +0000
Message-ID: <591780.patch.267a33ec84c9@nixpkgs.nixlore.dev>
In-Reply-To: <591780@nixpkgs.nixlore.dev>
References: <591780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591780/commits/267a33ec84c9eb1acd98001816fb7bbfa2b70bed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gmqtt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gmqtt/default.nix b/pkgs/development/python-modules/gmqtt/default.nix
index 193ec6b8ce95..3af827b55aa4 100644
--- a/pkgs/development/python-modules/gmqtt/default.nix
+++ b/pkgs/development/python-modules/gmqtt/default.nix
@@ -13,12 +13,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gmqtt";
-  version = "0.8.1";
+  version = "0.10.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-S3YbuVn3fC7Gjt8rLJ0ET19kzWzVvmW0AgajnZ4m53Q=";
+    hash = "sha256-2N8qsu6aNZt3E0GjEspvqNacPFTC7EWT7aaziPG5zFs=";
   };
 
   build-system = [ setuptools ];

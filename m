From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-keyvault-certificates: 4.11.2 -> 4.11.3
Date: Sun, 04 Oct 2026 04:27:06 +0000
Message-ID: <570055.patch.b61651daceaa@nixpkgs.nixlore.dev>
In-Reply-To: <570055@nixpkgs.nixlore.dev>
References: <570055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570055/commits/b61651daceaa8c4db7474ec3e4901c2cb94fbf62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-keyvault-certificates/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-keyvault-certificates/default.nix b/pkgs/development/python-modules/azure-keyvault-certificates/default.nix
index b8ef6b88fc71..78f436b19d87 100644
--- a/pkgs/development/python-modules/azure-keyvault-certificates/default.nix
+++ b/pkgs/development/python-modules/azure-keyvault-certificates/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "azure-keyvault-certificates";
-  version = "4.11.2";
+  version = "4.11.3";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_keyvault_certificates";
     inherit version;
-    hash = "sha256-H7wd8a4bm1tJpbWRX4JuwLFmLs/ukJzHV601IIOYv70=";
+    hash = "sha256-vob3IlSpyOuRgiCl9io4hWie1lJnQ7ZLqz3JTnYyf7A=";
   };
 
   nativeBuildInputs = [ setuptools ];

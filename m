From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-storage-file-datalake: 12.21.0 -> 12.23.0
Date: Sat, 04 Apr 2026 12:40:32 +0000
Message-ID: <506605.patch.d66ba1e16155@nixpkgs.nixlore.dev>
In-Reply-To: <506605@nixpkgs.nixlore.dev>
References: <506605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506605/commits/d66ba1e161555b213c88af363a59237a84507919
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-storage-file-datalake/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-storage-file-datalake/default.nix b/pkgs/development/python-modules/azure-storage-file-datalake/default.nix
index 97b1688542c8..67a8e593b127 100644
--- a/pkgs/development/python-modules/azure-storage-file-datalake/default.nix
+++ b/pkgs/development/python-modules/azure-storage-file-datalake/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "azure-storage-file-datalake";
-  version = "12.21.0";
+  version = "12.23.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_storage_file_datalake";
     inherit version;
-    hash = "sha256-tJzSFW6jJfb0So9mdNc8WUnprEjWSA+vkBspOYVfzdM=";
+    hash = "sha256-lM4aIJ5ya846VCZoIpAfoZDSApyJtSvm9eeNfl+xCS8=";
   };
 
   build-system = [ setuptools ];

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-storage-file-share: 12.26.0 -> 12.27.1
Date: Mon, 12 Jan 2026 02:25:58 +0000
Message-ID: <479213.patch.cc240435a2f2@nixpkgs.nixlore.dev>
In-Reply-To: <479213@nixpkgs.nixlore.dev>
References: <479213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479213/commits/cc240435a2f2cbb2e1a8c653d28a580b097ff434
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-storage-file-share/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-storage-file-share/default.nix b/pkgs/development/python-modules/azure-storage-file-share/default.nix
index ea5afa5a3393..24b5e5f25b6f 100644
--- a/pkgs/development/python-modules/azure-storage-file-share/default.nix
+++ b/pkgs/development/python-modules/azure-storage-file-share/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "azure-storage-file-share";
-  version = "12.26.0";
+  version = "12.27.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_storage_file_share";
     inherit version;
-    hash = "sha256-CM+LxDbfUyzbm/3857sQxfHYPVE2CVTNju9Wy8z0MAo=";
+    hash = "sha256-vJcP6zuPpOOBlE3lFszqaX2T4ghnhAd15NwG/JFdCvE=";
   };
 
   build-system = [ setuptools ];

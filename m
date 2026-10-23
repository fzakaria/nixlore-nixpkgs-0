From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-storage-queue: 12.17.0 -> 12.18.1
Date: Fri, 23 Oct 2026 07:42:49 +0000
Message-ID: <577700.patch.30ebb024c57c@nixpkgs.nixlore.dev>
In-Reply-To: <577700@nixpkgs.nixlore.dev>
References: <577700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577700/commits/30ebb024c57cd060a0684d631cfcd4239873db2a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-storage-queue/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-storage-queue/default.nix b/pkgs/development/python-modules/azure-storage-queue/default.nix
index 2944e567ed9e..0fdb14340678 100644
--- a/pkgs/development/python-modules/azure-storage-queue/default.nix
+++ b/pkgs/development/python-modules/azure-storage-queue/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "azure-storage-queue";
-  version = "12.17.0";
+  version = "12.18.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_storage_queue";
     inherit version;
-    hash = "sha256-brEIqIVUvjcf6y66lxX6Dj97rKez8AwZ7EF/x85bODQ=";
+    hash = "sha256-7VKTGp+/8Tg6GY0tkLlpJTWjHgM5GTzP1ap1zcGAjR0=";
   };
 
   build-system = [ setuptools ];

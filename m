From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stackit-resourcemanager: 0.11.1 -> 0.12.0
Date: Mon, 02 Nov 2026 15:41:00 +0000
Message-ID: <582283.patch.b56fddefecf7@nixpkgs.nixlore.dev>
In-Reply-To: <582283@nixpkgs.nixlore.dev>
References: <582283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582283/commits/b56fddefecf76372eba7776d8c5e64e5e2f9f0f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/stackit-resourcemanager/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stackit-resourcemanager/default.nix b/pkgs/development/python-modules/stackit-resourcemanager/default.nix
index 1c5f9c30bc2f..b719941a0ca1 100644
--- a/pkgs/development/python-modules/stackit-resourcemanager/default.nix
+++ b/pkgs/development/python-modules/stackit-resourcemanager/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "stackit-resourcemanager";
-  version = "0.11.1";
+  version = "0.12.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "stackit_resourcemanager";
     inherit (finalAttrs) version;
-    hash = "sha256-o17wo/xevH+iKtrwHjsNAiCRUNnNCn2v9xz2L+WtcAo=";
+    hash = "sha256-P4ebZi9vGPoCTSWfskXhGR0+Qb3sL70oTiBN9m//4ZM=";
   };
 
   build-system = [ hatchling ];

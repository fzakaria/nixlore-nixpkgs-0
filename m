From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stackit-resourcemanager: 0.12.0 -> 0.13.0
Date: Sat, 14 Nov 2026 06:34:42 +0000
Message-ID: <587984.patch.33dee81d9bb7@nixpkgs.nixlore.dev>
In-Reply-To: <587984@nixpkgs.nixlore.dev>
References: <587984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587984/commits/33dee81d9bb7e915b520d692dd5fb5d15171a7ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/stackit-resourcemanager/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stackit-resourcemanager/default.nix b/pkgs/development/python-modules/stackit-resourcemanager/default.nix
index aff0d823c333..b96951c26cd2 100644
--- a/pkgs/development/python-modules/stackit-resourcemanager/default.nix
+++ b/pkgs/development/python-modules/stackit-resourcemanager/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "stackit-resourcemanager";
-  version = "0.12.0";
+  version = "0.13.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "stackit_resourcemanager";
     inherit (finalAttrs) version;
-    hash = "sha256-P4ebZi9vGPoCTSWfskXhGR0+Qb3sL70oTiBN9m//4ZM=";
+    hash = "sha256-eG0i31gR5ellv7VoeRvnvMcm4EgOR10/3MjWq5kSB7s=";
   };
 
   build-system = [ hatchling ];

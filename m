From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-tqdm: 4.70.0.20261106 -> 4.70.0.20261122
Date: Tue, 01 Dec 2026 16:19:48 +0000
Message-ID: <596163.patch.cdec9394bfec@nixpkgs.nixlore.dev>
In-Reply-To: <596163@nixpkgs.nixlore.dev>
References: <596163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596163/commits/cdec9394bfec14484a5b3e239797a3923df526e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-tqdm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-tqdm/default.nix b/pkgs/development/python-modules/types-tqdm/default.nix
index 6a8cf2d7f2dc..b41df8e93444 100644
--- a/pkgs/development/python-modules/types-tqdm/default.nix
+++ b/pkgs/development/python-modules/types-tqdm/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-tqdm";
-  version = "4.70.0.20261106";
+  version = "4.70.0.20261122";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_tqdm";
     inherit (finalAttrs) version;
-    hash = "sha256-TgthcxYkyEMOYN7XBepPQnDDepJj0Z1plGN1pSLvnnk=";
+    hash = "sha256-8sSsXgQ+5U1zzRq8PxEdx6KrnucX61k7jnMwwybD5ho=";
   };
 
   build-system = [ setuptools ];

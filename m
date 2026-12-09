From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] jetbrains-toolbox: 3.9.2.89815 -> 3.10.0.90010
Date: Wed, 09 Dec 2026 16:42:46 +0000
Message-ID: <599916.patch.db9df7f5f81b@nixpkgs.nixlore.dev>
In-Reply-To: <599916@nixpkgs.nixlore.dev>
References: <599916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599916/commits/db9df7f5f81b7d05bb87bab09a5ec21a82997bb9
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jetbrains-toolbox/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/je/jetbrains-toolbox/package.nix b/pkgs/by-name/je/jetbrains-toolbox/package.nix
index b2c786e0b7dd..4773a48ce40a 100644
--- a/pkgs/by-name/je/jetbrains-toolbox/package.nix
+++ b/pkgs/by-name/je/jetbrains-toolbox/package.nix
@@ -10,7 +10,7 @@
 
 let
   pname = "jetbrains-toolbox";
-  version = "3.9.2.89815";
+  version = "3.10.0.90010";
 
   updateScript = ./update.sh;
 
@@ -57,9 +57,9 @@ let
         aarch64 = "-arm64";
       };
       hash = selectSystem {
-        x86_64-linux = "sha256-ZQJoH5fxwBJ+S/Kvw2Oart3DgdInOgjnr3Ih82aV0po=";
-        aarch64-linux = "sha256-I7esskFilef31S5bRWkrsfiXu/xDqXI7HXU+k8Gl/ac=";
-        aarch64-darwin = "sha256-qtzKUZgx2aoYBgrZyJmE/H1pGWqfE/Hn3BfkPHCODsI=";
+        x86_64-linux = "sha256-2mfNFX9vLZCLBmiSALcFgR3KfIkqzDIcBIL76XPeIYc=";
+        aarch64-linux = "sha256-55wLOvr6byfh3wnZKdFjuo8R9tKLDPHPcX+Ozx+Ut8g=";
+        aarch64-darwin = "sha256-A+xaDOEIBAx4au9E5exfUbeNrNG1FTp4Rq8pvHKlgqs=";
       };
     in
     selectKernel {

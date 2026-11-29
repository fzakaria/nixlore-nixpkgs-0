From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains-toolbox: 3.9.1.89198 -> 3.9.2.89815
Date: Sun, 29 Nov 2026 04:52:42 +0000
Message-ID: <594889.patch.1e0da780a1eb@nixpkgs.nixlore.dev>
In-Reply-To: <594889@nixpkgs.nixlore.dev>
References: <594889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594889/commits/1e0da780a1eb340b73a08a2e8094ec8f113c431c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jetbrains-toolbox/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/je/jetbrains-toolbox/package.nix b/pkgs/by-name/je/jetbrains-toolbox/package.nix
index 66259ee2b4a1..b2c786e0b7dd 100644
--- a/pkgs/by-name/je/jetbrains-toolbox/package.nix
+++ b/pkgs/by-name/je/jetbrains-toolbox/package.nix
@@ -10,7 +10,7 @@
 
 let
   pname = "jetbrains-toolbox";
-  version = "3.9.1.89198";
+  version = "3.9.2.89815";
 
   updateScript = ./update.sh;
 
@@ -57,9 +57,9 @@ let
         aarch64 = "-arm64";
       };
       hash = selectSystem {
-        x86_64-linux = "sha256-21MTezmZpvxgilxdkFCciUBG6gYi7CYFCYmz2jGcfP4=";
-        aarch64-linux = "sha256-TgCtfwiq9NvjgOnc9i1gQ3FwVNrRyqM82dB2+FZ68AQ=";
-        aarch64-darwin = "sha256-vU7XgWa7m6q50hGwCkn8hlwYen7wKyggB/BNiJpj+m0=";
+        x86_64-linux = "sha256-ZQJoH5fxwBJ+S/Kvw2Oart3DgdInOgjnr3Ih82aV0po=";
+        aarch64-linux = "sha256-I7esskFilef31S5bRWkrsfiXu/xDqXI7HXU+k8Gl/ac=";
+        aarch64-darwin = "sha256-qtzKUZgx2aoYBgrZyJmE/H1pGWqfE/Hn3BfkPHCODsI=";
       };
     in
     selectKernel {

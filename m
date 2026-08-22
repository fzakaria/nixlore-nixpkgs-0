From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/chromadb: fix double dot in option description
Date: Sat, 22 Aug 2026 22:49:32 +0000
Message-ID: <555531.patch.0300d50adb93@nixpkgs.nixlore.dev>
In-Reply-To: <555531@nixpkgs.nixlore.dev>
References: <555531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555531/commits/0300d50adb93bda93a5cf3e920df677fd879e3f0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/chromadb.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/chromadb.nix b/nixos/modules/services/databases/chromadb.nix
index e7a4e9b13093..fef9ecb501de 100644
--- a/nixos/modules/services/databases/chromadb.nix
+++ b/nixos/modules/services/databases/chromadb.nix
@@ -27,7 +27,7 @@ in
 
   options = {
     services.chromadb = {
-      enable = mkEnableOption "ChromaDB, an open-source AI application database.";
+      enable = mkEnableOption "ChromaDB, an open-source AI application database";
 
       package = mkPackageOption pkgs [ "python3Packages" "chromadb" ] { };
 

From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onlyoffice-documentserver: 9.3.1 -> 99.99.99.4652
Date: Wed, 19 Aug 2026 20:28:37 +0000
Message-ID: <554454.patch.6253706cba13@nixpkgs.nixlore.dev>
In-Reply-To: <554454@nixpkgs.nixlore.dev>
References: <554454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554454/commits/6253706cba131e90e8e65cf67fdb373799dd1b25
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onlyoffice-documentserver/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/on/onlyoffice-documentserver/package.nix b/pkgs/by-name/on/onlyoffice-documentserver/package.nix
index b2b889c966ef..cbbb5a2d4b57 100644
--- a/pkgs/by-name/on/onlyoffice-documentserver/package.nix
+++ b/pkgs/by-name/on/onlyoffice-documentserver/package.nix
@@ -147,7 +147,7 @@ let
   # var/www/onlyoffice/documentserver/server/DocService/docservice
   onlyoffice-documentserver = stdenv.mkDerivation {
     pname = "onlyoffice-documentserver";
-    version = "9.3.1";
+    version = "99.99.99.4652";
 
     src = fetchFromGitHub {
       owner = "ONLYOFFICE";

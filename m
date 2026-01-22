From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariadb-connector-c_3_{1,2,3}: split man output
Date: Thu, 22 Jan 2026 14:18:27 +0000
Message-ID: <482693.patch.8a81792aaa97@nixpkgs.nixlore.dev>
In-Reply-To: <482693@nixpkgs.nixlore.dev>
References: <482693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482693/commits/8a81792aaa97ec78beb9567d9ffe51fd85ba9fb8
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mariadb/connector-c/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/sql/mariadb/connector-c/default.nix b/pkgs/servers/sql/mariadb/connector-c/default.nix
index 7d7d2c7b3eaf..1290a7280e97 100644
--- a/pkgs/servers/sql/mariadb/connector-c/default.nix
+++ b/pkgs/servers/sql/mariadb/connector-c/default.nix
@@ -46,6 +46,7 @@ stdenv.mkDerivation {
 
   outputs = [
     "out"
+    "man"
     "dev"
   ];
 

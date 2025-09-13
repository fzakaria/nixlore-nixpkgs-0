From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mariadb-connector-c: set a homepage
Date: Sat, 13 Sep 2025 14:18:25 +0000
Message-ID: <442634.patch.a7712eb1f38f@nixpkgs.nixlore.dev>
In-Reply-To: <442634@nixpkgs.nixlore.dev>
References: <442634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442634/commits/a7712eb1f38fee933d3abd4d798e49d80fc075b5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mariadb/connector-c/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/sql/mariadb/connector-c/default.nix b/pkgs/servers/sql/mariadb/connector-c/default.nix
index 29e2b3d6d0ff..cf60c92808d6 100644
--- a/pkgs/servers/sql/mariadb/connector-c/default.nix
+++ b/pkgs/servers/sql/mariadb/connector-c/default.nix
@@ -86,6 +86,7 @@ stdenv.mkDerivation {
 
   meta = with lib; {
     description = "Client library that can be used to connect to MySQL or MariaDB";
+    homepage = "https://github.com/mariadb-corporation/mariadb-connector-c";
     license = licenses.lgpl21Plus;
     maintainers = with maintainers; [ globin ];
     platforms = platforms.all;

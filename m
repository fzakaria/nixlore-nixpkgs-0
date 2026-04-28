From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/42] mariadb-connector-java: update changelog
Date: Tue, 28 Apr 2026 22:01:13 +0000
Message-ID: <514568.patch.06cf9f77d7fc@nixpkgs.nixlore.dev>
In-Reply-To: <514568@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568/commits/06cf9f77d7fcaf6a3253f37136afb52d126fe060
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mariadb-connector-java/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mariadb-connector-java/package.nix b/pkgs/by-name/ma/mariadb-connector-java/package.nix
index c354e2578df9..67560bd661f3 100644
--- a/pkgs/by-name/ma/mariadb-connector-java/package.nix
+++ b/pkgs/by-name/ma/mariadb-connector-java/package.nix
@@ -31,7 +31,7 @@ maven.buildMavenPackage rec {
   meta = {
     description = "MariaDB Connector/J is used to connect applications developed in Java to MariaDB and MySQL databases";
     homepage = "https://mariadb.com/kb/en/about-mariadb-connector-j/";
-    changelog = "https://mariadb.com/kb/en/mariadb-connector-j-release-notes/";
+    changelog = "https://mariadb.com/docs/release-notes/connectors/java";
     license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [ anthonyroussel ];
     platforms = lib.platforms.all;

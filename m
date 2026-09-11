From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mssql_jdbc: 13.4.0 -> 13.6.2
Date: Fri, 11 Sep 2026 10:41:18 +0000
Message-ID: <562237.patch.a39ed0cfad2b@nixpkgs.nixlore.dev>
In-Reply-To: <562237@nixpkgs.nixlore.dev>
References: <562237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562237/commits/a39ed0cfad2bae24c1424422284198a38eaab3bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/mssql_jdbc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ms/mssql_jdbc/package.nix b/pkgs/by-name/ms/mssql_jdbc/package.nix
index 014077667538..619b154fd9a2 100644
--- a/pkgs/by-name/ms/mssql_jdbc/package.nix
+++ b/pkgs/by-name/ms/mssql_jdbc/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "mssql-jdbc";
-  version = "13.4.0";
+  version = "13.6.2";
 
   src = fetchurl {
     url = "https://github.com/Microsoft/mssql-jdbc/releases/download/v${version}/mssql-jdbc-${version}.jre8.jar";
-    sha256 = "sha256-gba5hgxxO1PCN70x9tZQJRUXgYqD2T5emf3/JQol+NM=";
+    sha256 = "sha256-hOLrcTeK8muu5FfLPHXxLSJ4x2mOqX8ELgzDUX4jQOs=";
   };
 
   dontUnpack = true;

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mssql_jdbc: 13.6.2 -> 13.6.3
Date: Tue, 01 Dec 2026 08:23:39 +0000
Message-ID: <596006.patch.9536b322a23d@nixpkgs.nixlore.dev>
In-Reply-To: <596006@nixpkgs.nixlore.dev>
References: <596006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596006/commits/9536b322a23dc877b9111a88075cdfcd063d42a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/mssql_jdbc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ms/mssql_jdbc/package.nix b/pkgs/by-name/ms/mssql_jdbc/package.nix
index 619b154fd9a2..9fb168af767b 100644
--- a/pkgs/by-name/ms/mssql_jdbc/package.nix
+++ b/pkgs/by-name/ms/mssql_jdbc/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "mssql-jdbc";
-  version = "13.6.2";
+  version = "13.6.3";
 
   src = fetchurl {
     url = "https://github.com/Microsoft/mssql-jdbc/releases/download/v${version}/mssql-jdbc-${version}.jre8.jar";
-    sha256 = "sha256-hOLrcTeK8muu5FfLPHXxLSJ4x2mOqX8ELgzDUX4jQOs=";
+    sha256 = "sha256-dDQq3sfuUhOCEapcOCmYplNBYe3HtDP0QtmxO4RpJZs=";
   };
 
   dontUnpack = true;

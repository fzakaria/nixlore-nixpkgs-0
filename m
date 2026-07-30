From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mysql_jdbc: 9.7.0 -> 26.10.0
Date: Thu, 30 Jul 2026 09:30:37 +0000
Message-ID: <547361.patch.6fb4d3f9258d@nixpkgs.nixlore.dev>
In-Reply-To: <547361@nixpkgs.nixlore.dev>
References: <547361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547361/commits/6fb4d3f9258d2fb579e8b8ffcefd2d884dce5b96
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mysql_jdbc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/my/mysql_jdbc/package.nix b/pkgs/by-name/my/mysql_jdbc/package.nix
index ccc926bff99e..2006d2e187ab 100644
--- a/pkgs/by-name/my/mysql_jdbc/package.nix
+++ b/pkgs/by-name/my/mysql_jdbc/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mysql-connector-java";
-  version = "9.7.0";
+  version = "26.10.0";
 
   src = fetchurl {
     url = "https://dev.mysql.com/get/Downloads/Connector-J/mysql-connector-j-${finalAttrs.version}.zip";
-    hash = "sha256-RsiF8d7hqq96RLp5+bYvuJ0cZUoz23SE9GVwvC9LPaM=";
+    hash = "sha256-AaWibMXvUqVTATiMq/cOP0T4TegOoWK/M6C4Dy4YHoI=";
   };
 
   installPhase = ''

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlcl: 26.2.1.222.1617 -> 26.3.2.330.1443
Date: Tue, 01 Sep 2026 01:09:51 +0000
Message-ID: <558640.patch.00d4004c4c71@nixpkgs.nixlore.dev>
In-Reply-To: <558640@nixpkgs.nixlore.dev>
References: <558640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558640/commits/00d4004c4c7139a3d908d9afbb14f2f6ab15163e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlcl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sq/sqlcl/package.nix b/pkgs/by-name/sq/sqlcl/package.nix
index b4edf602a48f..689c75abfbd3 100644
--- a/pkgs/by-name/sq/sqlcl/package.nix
+++ b/pkgs/by-name/sq/sqlcl/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sqlcl";
-  version = "26.2.1.222.1617";
+  version = "26.3.2.330.1443";
 
   src = fetchurl {
     url = "https://download.oracle.com/otn_software/java/sqldeveloper/sqlcl-${finalAttrs.version}.zip";
-    hash = "sha256-/4EJVJk5J4NrMEnrfGQE09py61ObKj9yVQT3KXNnL6M=";
+    hash = "sha256-O4CKGS6GsbugfJ2AxzeMVVxhUPcs/mWn7DQDqHPlv2k=";
   };
 
   nativeBuildInputs = [

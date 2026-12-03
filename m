From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lis: 2.1.24 -> 2.1.26
Date: Thu, 03 Dec 2026 12:07:13 +0000
Message-ID: <597043.patch.19a657bcb33b@nixpkgs.nixlore.dev>
In-Reply-To: <597043@nixpkgs.nixlore.dev>
References: <597043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597043/commits/19a657bcb33b66b1a66a03776d35cd4c44963352
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lis/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lis/package.nix b/pkgs/by-name/li/lis/package.nix
index 16f1498b2c9d..5e7339e7cca2 100644
--- a/pkgs/by-name/li/lis/package.nix
+++ b/pkgs/by-name/li/lis/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lis";
-  version = "2.1.24";
+  version = "2.1.26";
 
   src = fetchzip {
     url = "https://www.ssisc.org/lis/dl/lis-${finalAttrs.version}.zip";
-    hash = "sha256-JFiMZjeov/4tbl2Gaiz2ibrP2jAdXicLdQ548wsgvkg=";
+    hash = "sha256-REe1KzuiLBl6PyVNjJ/eA4n4jVefVu3IbjnMTZsUjtE=";
   };
 
   enableParallelBuilding = true;

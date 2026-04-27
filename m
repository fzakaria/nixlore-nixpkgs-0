From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] warehouse: 2.1.0 -> 2.2.0
Date: Mon, 27 Apr 2026 09:53:36 +0000
Message-ID: <513966.patch.214009d688d3@nixpkgs.nixlore.dev>
In-Reply-To: <513966@nixpkgs.nixlore.dev>
References: <513966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513966/commits/214009d688d3406d4484bf91a384ec722a85e057
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2470c5981f04a5844e607a96d5b3488a193fdc12)
---
 pkgs/by-name/wa/warehouse/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/warehouse/package.nix b/pkgs/by-name/wa/warehouse/package.nix
index b07aff78550a..d78541632775 100644
--- a/pkgs/by-name/wa/warehouse/package.nix
+++ b/pkgs/by-name/wa/warehouse/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "warehouse";
-  version = "2.1.0";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "flattool";
     repo = "warehouse";
     tag = finalAttrs.version;
-    hash = "sha256-3xtC6pcZo6MTypeILy+cNMBaPK+PlshIXaeJW6KGyV0=";
+    hash = "sha256-71nFtOLHVfJn8YW8HihoRnywn3fVr7JCO8ohEI3/Mgo=";
   };
 
   nativeBuildInputs = [

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sql-formatter: 15.9.0 -> 15.10.0
Date: Wed, 25 Nov 2026 14:36:20 +0000
Message-ID: <593102.patch.65f9f51bf031@nixpkgs.nixlore.dev>
In-Reply-To: <593102@nixpkgs.nixlore.dev>
References: <593102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593102/commits/65f9f51bf031e27d5054343b4789c714f6913e92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sql-formatter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sq/sql-formatter/package.nix b/pkgs/by-name/sq/sql-formatter/package.nix
index 8d35b63971e3..fb2c962aaee2 100644
--- a/pkgs/by-name/sq/sql-formatter/package.nix
+++ b/pkgs/by-name/sq/sql-formatter/package.nix
@@ -14,13 +14,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sql-formatter";
-  version = "15.9.0";
+  version = "15.10.0";
 
   src = fetchFromGitHub {
     owner = "sql-formatter-org";
     repo = "sql-formatter";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-nVzmQ9rg+1FYKJXc0K05aEgkdJZIIdyyH/U6eE7AW2Y=";
+    hash = "sha256-QNTA0UfbE7aVoDXuFj5RheaLkbjjWc923OXjO/JR4vU=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-EH8Jj7tbIKFc0lcLK5WyWZzMPC53qKWCNyGYtQHTh8o=";
+    hash = "sha256-XVgAOdV3F3j6V1f2gxGFxMUALdEvClmFDbN6FYP0kiw=";
   };
 
   nativeBuildInputs = [

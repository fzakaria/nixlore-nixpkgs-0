From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eslint_d: 15.1.0 -> 15.1.1
Date: Wed, 18 Nov 2026 13:34:33 +0000
Message-ID: <589919.patch.68ec6b03d488@nixpkgs.nixlore.dev>
In-Reply-To: <589919@nixpkgs.nixlore.dev>
References: <589919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589919/commits/68ec6b03d4889da22c67ef9abc80c329270e63a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/eslint_d/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/es/eslint_d/package.nix b/pkgs/by-name/es/eslint_d/package.nix
index db5d771a60a0..646181f1198b 100644
--- a/pkgs/by-name/es/eslint_d/package.nix
+++ b/pkgs/by-name/es/eslint_d/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage rec {
   pname = "eslint_d";
-  version = "15.1.0";
+  version = "15.1.1";
 
   src = fetchFromGitHub {
     owner = "mantoni";
     repo = "eslint_d.js";
     rev = "v${version}";
-    hash = "sha256-PHprTzShYWqMAW/oaqgX5T4eiA3/wh+aZ3YSQfCY2Cg=";
+    hash = "sha256-/b1dOUtaAHdpitlyEgbnJTeSGfJ1JwmaBxGSHL/kIpk=";
   };
 
-  npmDepsHash = "sha256-XdNPxKw9d9udHRsELrrjaq0iUxWYnDh7XpWFa8O46yg=";
+  npmDepsHash = "sha256-BUFoXWD3JrxdSDCtYlZYS3cxErEEq33jLm7T2kZivf4=";
 
   dontNpmBuild = true;
 

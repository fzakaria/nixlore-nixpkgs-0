From: "macbucheron1" <nathandeprat@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.postgrest: 2.28.0 -> 2.28.3
Date: Mon, 16 Mar 2026 15:01:23 +0000
Message-ID: <500418.patch.a12343aeae5e@nixpkgs.nixlore.dev>
In-Reply-To: <500418@nixpkgs.nixlore.dev>
References: <500418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500418/commits/a12343aeae5e9b89ac2516fd79c3d7a6736a342f
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/postgrest/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/postgrest/default.nix b/pkgs/development/python-modules/postgrest/default.nix
index 89a92b980ce5..c43e09d93f3b 100644
--- a/pkgs/development/python-modules/postgrest/default.nix
+++ b/pkgs/development/python-modules/postgrest/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "postgrest";
-  version = "2.28.0";
+  version = "2.28.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "supabase";
     repo = "supabase-py";
     tag = "v${version}";
-    hash = "sha256-nK+IZRrKjNy84EC8krBvAZll5E0+jV3bLJh8qIVRElI=";
+    hash = "sha256-Ra7Ig9IMWouMIadx6mg/pe8GlgLCavR6OsPjqgySTCw=";
   };
 
   sourceRoot = "${src.name}/src/postgrest";

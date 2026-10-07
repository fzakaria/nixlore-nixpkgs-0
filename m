From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openapi-generator-cli: 7.25.0 -> 7.26.0
Date: Wed, 07 Oct 2026 11:31:46 +0000
Message-ID: <571281.patch.bc8f25e2e10c@nixpkgs.nixlore.dev>
In-Reply-To: <571281@nixpkgs.nixlore.dev>
References: <571281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571281/commits/bc8f25e2e10c1b0d2c5d70038f608359dca05e4d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openapi-generator-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openapi-generator-cli/package.nix b/pkgs/by-name/op/openapi-generator-cli/package.nix
index a705d4567df4..d18fe7f61286 100644
--- a/pkgs/by-name/op/openapi-generator-cli/package.nix
+++ b/pkgs/by-name/op/openapi-generator-cli/package.nix
@@ -30,7 +30,7 @@ let
       "jdk.unsupported"
     ];
   };
-  version = "7.25.0";
+  version = "7.26.0";
   mainProgram = "openapi-generator-cli";
   this = maven.buildMavenPackage {
     inherit version;
@@ -41,7 +41,7 @@ let
       owner = "OpenAPITools";
       repo = "openapi-generator";
       tag = "v${version}";
-      hash = "sha256-smgA02D6LX/BAAhz5C3cJNW4tMx/z5Up6jhnPl04csg=";
+      hash = "sha256-i9gHAJMOOjpr9q++fxKFii1eMvZtalvA3bIU2B8OEkg=";
     };
 
     patches = [
@@ -52,7 +52,7 @@ let
       })
     ];
 
-    mvnHash = "sha256-XRUDsVXu11lYmgFkGBqCUQFTb1rfmkrpCa/sX/b4Jfg=";
+    mvnHash = "sha256-YePEx215CgQZucTzBzqaL6neiyvwowyGojRmWtU+yB0=";
     mvnParameters = "-Duser.home=$TMPDIR";
     doCheck = false;
 

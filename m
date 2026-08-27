From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openapi-generator-cli: 7.24.0 -> 7.25.0
Date: Thu, 27 Aug 2026 02:05:23 +0000
Message-ID: <556889.patch.7e73009fc34a@nixpkgs.nixlore.dev>
In-Reply-To: <556889@nixpkgs.nixlore.dev>
References: <556889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556889/commits/7e73009fc34a0ee2f36d9aa41c4f2f91d9a0fae2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openapi-generator-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openapi-generator-cli/package.nix b/pkgs/by-name/op/openapi-generator-cli/package.nix
index 93394e162040..a705d4567df4 100644
--- a/pkgs/by-name/op/openapi-generator-cli/package.nix
+++ b/pkgs/by-name/op/openapi-generator-cli/package.nix
@@ -30,7 +30,7 @@ let
       "jdk.unsupported"
     ];
   };
-  version = "7.24.0";
+  version = "7.25.0";
   mainProgram = "openapi-generator-cli";
   this = maven.buildMavenPackage {
     inherit version;
@@ -41,7 +41,7 @@ let
       owner = "OpenAPITools";
       repo = "openapi-generator";
       tag = "v${version}";
-      hash = "sha256-LUJmC82d8efH5vIxM9r+5HmypmX/OPFrCMSTk6kE5lY=";
+      hash = "sha256-smgA02D6LX/BAAhz5C3cJNW4tMx/z5Up6jhnPl04csg=";
     };
 
     patches = [
@@ -52,7 +52,7 @@ let
       })
     ];
 
-    mvnHash = "sha256-pgTBxCtLGs7NRNugiYSrAH3/BsNuI9EYwhqHwnh40iU=";
+    mvnHash = "sha256-XRUDsVXu11lYmgFkGBqCUQFTb1rfmkrpCa/sX/b4Jfg=";
     mvnParameters = "-Duser.home=$TMPDIR";
     doCheck = false;
 

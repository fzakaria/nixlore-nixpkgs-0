From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openapi-generator-cli: 7.26.0 -> 7.27.0
Date: Sun, 08 Nov 2026 23:18:10 +0000
Message-ID: <585173.patch.1237a44c3d60@nixpkgs.nixlore.dev>
In-Reply-To: <585173@nixpkgs.nixlore.dev>
References: <585173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585173/commits/1237a44c3d603a20a360383d27c040f22d2dcc7c
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openapi-generator-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openapi-generator-cli/package.nix b/pkgs/by-name/op/openapi-generator-cli/package.nix
index d5b1ed3991e4..a41b42ab7c86 100644
--- a/pkgs/by-name/op/openapi-generator-cli/package.nix
+++ b/pkgs/by-name/op/openapi-generator-cli/package.nix
@@ -30,7 +30,7 @@ let
       "jdk.unsupported"
     ];
   };
-  version = "7.26.0";
+  version = "7.27.0";
   mainProgram = "openapi-generator-cli";
   this = maven.buildMavenPackage {
     inherit version;
@@ -41,7 +41,7 @@ let
       owner = "OpenAPITools";
       repo = "openapi-generator";
       tag = "v${version}";
-      hash = "sha256-i9gHAJMOOjpr9q++fxKFii1eMvZtalvA3bIU2B8OEkg=";
+      hash = "sha256-NGTwKOdFt4dOCng2TO8G2Gc+4cgxPRxVWyHriL92VxU=";
     };
 
     patches = [
@@ -52,7 +52,7 @@ let
       })
     ];
 
-    mvnHash = "sha256-E9nNtv/g4HI1hAnUbXQYxnYaWsS5jNdrx8Vy7cU6KxE=";
+    mvnHash = "sha256-Ww7ir2YSARXAWiHzW+UZttjeMylCILkhLFFAwuhjB00=";
     mvnParameters = "-Duser.home=$TMPDIR";
     doCheck = false;
 

From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openapi-generator-cli: 7.22.0 -> 7.24.0
Date: Tue, 21 Jul 2026 02:05:36 +0000
Message-ID: <544044.patch.61eb228815c4@nixpkgs.nixlore.dev>
In-Reply-To: <544044@nixpkgs.nixlore.dev>
References: <544044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544044/commits/61eb228815c461dc67d9ef033715388d1dbb02f5
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
https://github.com/OpenAPITools/openapi-generator/releases/tag/v7.23.0
https://github.com/OpenAPITools/openapi-generator/releases/tag/v7.24.0
---
 pkgs/by-name/op/openapi-generator-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openapi-generator-cli/package.nix b/pkgs/by-name/op/openapi-generator-cli/package.nix
index a60cffc52fa1..93394e162040 100644
--- a/pkgs/by-name/op/openapi-generator-cli/package.nix
+++ b/pkgs/by-name/op/openapi-generator-cli/package.nix
@@ -30,7 +30,7 @@ let
       "jdk.unsupported"
     ];
   };
-  version = "7.22.0";
+  version = "7.24.0";
   mainProgram = "openapi-generator-cli";
   this = maven.buildMavenPackage {
     inherit version;
@@ -41,7 +41,7 @@ let
       owner = "OpenAPITools";
       repo = "openapi-generator";
       tag = "v${version}";
-      hash = "sha256-G3MuOJFXVpKNG9Y3JEVMJFxt2wWv1I1dSGuxni4JYdc=";
+      hash = "sha256-LUJmC82d8efH5vIxM9r+5HmypmX/OPFrCMSTk6kE5lY=";
     };
 
     patches = [
@@ -52,7 +52,7 @@ let
       })
     ];
 
-    mvnHash = "sha256-oJnXNHAYZxWi9YDHw+RR1HWf7hlTKoZmnDIHxXNpp1M=";
+    mvnHash = "sha256-pgTBxCtLGs7NRNugiYSrAH3/BsNuI9EYwhqHwnh40iU=";
     mvnParameters = "-Duser.home=$TMPDIR";
     doCheck = false;
 

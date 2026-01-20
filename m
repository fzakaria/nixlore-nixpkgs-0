From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openapi-generator-cli: 7.18.0 -> 7.20.0
Date: Tue, 20 Jan 2026 19:01:34 +0000
Message-ID: <482034.patch.520657c06651@nixpkgs.nixlore.dev>
In-Reply-To: <482034@nixpkgs.nixlore.dev>
References: <482034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482034/commits/520657c066511848e5cd32e834a884ce03e55bb2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openapi-generator-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openapi-generator-cli/package.nix b/pkgs/by-name/op/openapi-generator-cli/package.nix
index 20ebc46eebd9..bb7d93d51403 100644
--- a/pkgs/by-name/op/openapi-generator-cli/package.nix
+++ b/pkgs/by-name/op/openapi-generator-cli/package.nix
@@ -10,7 +10,7 @@
 
 let
   jre = jre_headless;
-  version = "7.18.0";
+  version = "7.20.0";
   mainProgram = "openapi-generator-cli";
   this = maven.buildMavenPackage {
     inherit version;
@@ -21,10 +21,10 @@ let
       owner = "OpenAPITools";
       repo = "openapi-generator";
       tag = "v${version}";
-      hash = "sha256-D7F4fbgXqUMH0ZOsnGtB3gVWmans0MPdD7ix6ImXsfA=";
+      hash = "sha256-/rr3TY+vNo0gnK0Ei2nirkKknsOfNPP32LjdkosjM4w=";
     };
 
-    mvnHash = "sha256-17siKb+TIYAuY1p7+1mcc3QY+Rfnsoy+CJiWT5LFM0w=";
+    mvnHash = "sha256-EXSqSBjBEQTerrSuFDdMOVZDAIWXRNZhtUMiI7pWUKQ=";
     mvnParameters = "-Duser.home=$TMPDIR";
     doCheck = false;
 

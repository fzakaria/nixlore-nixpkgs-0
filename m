From: "4a-42" <22332960+4a-42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openapi-generator-cli: 7.16.0 -> 7.17.0
Date: Sun, 02 Nov 2025 01:33:01 +0000
Message-ID: <457682.patch.cbb30140cfd5@nixpkgs.nixlore.dev>
In-Reply-To: <457682@nixpkgs.nixlore.dev>
References: <457682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457682/commits/cbb30140cfd5c750b614008458f7ab24cd6054b6
X-GitHub-Login: 4a-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Damien Cassou <damien@cassou.me>
---
 pkgs/by-name/op/openapi-generator-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openapi-generator-cli/package.nix b/pkgs/by-name/op/openapi-generator-cli/package.nix
index 10f37d24530e..c6a5b4950696 100644
--- a/pkgs/by-name/op/openapi-generator-cli/package.nix
+++ b/pkgs/by-name/op/openapi-generator-cli/package.nix
@@ -9,7 +9,7 @@
 
 let
   jre = jre_headless;
-  version = "7.16.0";
+  version = "7.17.0";
   mainProgram = "openapi-generator-cli";
   this = maven.buildMavenPackage {
     inherit version;
@@ -20,10 +20,10 @@ let
       owner = "OpenAPITools";
       repo = "openapi-generator";
       tag = "v${version}";
-      hash = "sha256-CoztWf2H2rXcx4d8Av8cBXzMqIZsrSCgx21i3+o2ufo=";
+      hash = "sha256-9jO+u08wrxW0RcXTGDh8mpPp9Eu2PwRifKNsso6s3QM=";
     };
 
-    mvnHash = "sha256-5Kzv9h3X5s/1D0Gd1XQRvNGVAyf44QcriJFvS07wdZo=";
+    mvnHash = "sha256-PiLpJponpJUXakdno+KGxzDvZG6jYRPp3t5q/G5JX+M=";
     mvnParameters = "-Duser.home=$TMPDIR";
     doCheck = false;
 

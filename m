From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinymediamanager: 5.3.3 -> 5.3.4
Date: Wed, 07 Oct 2026 18:31:23 +0000
Message-ID: <571456.patch.aa4ed3f3c85f@nixpkgs.nixlore.dev>
In-Reply-To: <571456@nixpkgs.nixlore.dev>
References: <571456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571456/commits/aa4ed3f3c85fd84f9fea0cb211d0dec5e3a491cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinymediamanager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tinymediamanager/package.nix b/pkgs/by-name/ti/tinymediamanager/package.nix
index 950f0495d2be..bb388462bf11 100644
--- a/pkgs/by-name/ti/tinymediamanager/package.nix
+++ b/pkgs/by-name/ti/tinymediamanager/package.nix
@@ -48,7 +48,7 @@ let
 in
 maven.buildMavenPackage rec {
   pname = "tinyMediaManager";
-  version = "5.3.3";
+  version = "5.3.4";
 
   mvnHash = "sha256-pLySrUiZz55ZpTn2JABtnFjoVa1iUlLN7oDeaIg9O8s=";
 
@@ -56,7 +56,7 @@ maven.buildMavenPackage rec {
     owner = "tinyMediaManager";
     repo = "tinyMediaManager";
     tag = "tinyMediaManager-${version}";
-    hash = "sha256-Z6UAhfJdDy9nfk4R+JBpQfeSTMQZWX4Shhtnaf2Q578=";
+    hash = "sha256-zGR8iHs6zQNV0uwWD3/fFdplwwVrz828kg+w5Un2qVA=";
   };
 
   # remove other builds from pom.xml to speed up build

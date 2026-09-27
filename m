From: "gamebeaker" <play4freenew@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tinymediamanager: 5.3.2 -> 5.3.3
Date: Sun, 27 Sep 2026 11:56:01 +0000
Message-ID: <567459.patch.a24f36ddec41@nixpkgs.nixlore.dev>
In-Reply-To: <567459@nixpkgs.nixlore.dev>
References: <567459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567459/commits/a24f36ddec4123101024eb47177ccd2538389afe
X-GitHub-Login: gamebeaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinymediamanager/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/tinymediamanager/package.nix b/pkgs/by-name/ti/tinymediamanager/package.nix
index 78f6f47fda5a..a3bf0dd16f7d 100644
--- a/pkgs/by-name/ti/tinymediamanager/package.nix
+++ b/pkgs/by-name/ti/tinymediamanager/package.nix
@@ -47,15 +47,15 @@ let
 in
 maven.buildMavenPackage rec {
   pname = "tinyMediaManager";
-  version = "5.3.2";
+  version = "5.3.3";
 
-  mvnHash = "sha256-1JRA/5bXR/SpVpYBkqTT5RjQTNRzkhxgRoNSWr0O1fg=";
+  mvnHash = "sha256-pLySrUiZz55ZpTn2JABtnFjoVa1iUlLN7oDeaIg9O8s=";
 
   src = fetchFromGitLab {
     owner = "tinyMediaManager";
     repo = "tinyMediaManager";
     tag = "tinyMediaManager-${version}";
-    hash = "sha256-t6QcETlKFkahEzE4oY2InKZkvo7YToaV02ZUCvqT0Uw=";
+    hash = "sha256-Z6UAhfJdDy9nfk4R+JBpQfeSTMQZWX4Shhtnaf2Q578=";
   };
 
   # remove other builds from pom.xml to speed up build

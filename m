From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eask-cli: 0.12.9 -> 0.12.10
Date: Sun, 08 Mar 2026 12:37:26 +0000
Message-ID: <497892.patch.acd9473b1729@nixpkgs.nixlore.dev>
In-Reply-To: <497892@nixpkgs.nixlore.dev>
References: <497892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497892/commits/acd9473b1729d30fe4dd9edddb27fc37cf74f14b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/eask-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ea/eask-cli/package.nix b/pkgs/by-name/ea/eask-cli/package.nix
index 0d81e23ef65d..d1a97f7b6044 100644
--- a/pkgs/by-name/ea/eask-cli/package.nix
+++ b/pkgs/by-name/ea/eask-cli/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "eask-cli";
-  version = "0.12.9";
+  version = "0.12.10";
 
   src = fetchFromGitHub {
     owner = "emacs-eask";
     repo = "cli";
     tag = finalAttrs.version;
-    hash = "sha256-jYdx+MYgUop01MzcKPxtm+ZW6lsy9eCqH00uQd8imRw=";
+    hash = "sha256-5Ii5TEqnlkOO16+IvH+lhYu4ty866ZkWZNLfF0Zqy5Q=";
   };
 
-  npmDepsHash = "sha256-Xj68un97I8xtAY3RXEq8PNC8ZOZ+NWg6SblnmKzHGMo=";
+  npmDepsHash = "sha256-Ou23QiF3P7hflNkN+zWzbu7iLgdYmCDdH0a+OA+/jlk=";
 
   dontBuild = true;
 

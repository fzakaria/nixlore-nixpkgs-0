From: "Andrew Benbow" <andrew.benbow@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drupal: 11.2.11 -> 11.2.12
Date: Thu, 21 May 2026 01:57:06 +0000
Message-ID: <522451.patch.88182f588010@nixpkgs.nixlore.dev>
In-Reply-To: <522451@nixpkgs.nixlore.dev>
References: <522451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522451/commits/88182f5880101db9b1cd396a8472aad0ad990cf8
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: there is no commit to the master branch for this series, and this commit contains a critical security patch for the 11.2.x series
---
 pkgs/by-name/dr/drupal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/drupal/package.nix b/pkgs/by-name/dr/drupal/package.nix
index aed326fd2d86..4237c6e6b35d 100644
--- a/pkgs/by-name/dr/drupal/package.nix
+++ b/pkgs/by-name/dr/drupal/package.nix
@@ -8,17 +8,17 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "drupal";
-  version = "11.2.11";
+  version = "11.2.12";
 
   src = fetchFromGitLab {
     domain = "git.drupalcode.org";
     owner = "project";
     repo = "drupal";
     tag = finalAttrs.version;
-    hash = "sha256-rdcjcibX6tblmtme9GDhe4xCsMsy7z/TXsqr9hjJg6A=";
+    hash = "sha256-BMD4Mixh1vljGLSqzqEpK0De5x5A0TTeRBieRUjPSuI=";
   };
 
-  vendorHash = "sha256-eQWXb+DrDO7Nm4bz/+aWbtzgozAOsUizsvjHWSQELlE=";
+  vendorHash = "sha256-mzCLjf0onKxkVCC62ggs4c5AkLC9I+hocHP4U/ZLa34=";
   composerNoPlugins = false;
 
   passthru = {

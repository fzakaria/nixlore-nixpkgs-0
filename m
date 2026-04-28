From: "Andrew Benbow" <andrew.benbow@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drupal: 11.2.8 -> 11.2.11
Date: Tue, 28 Apr 2026 02:01:17 +0000
Message-ID: <514282.patch.2512095e28d8@nixpkgs.nixlore.dev>
In-Reply-To: <514282@nixpkgs.nixlore.dev>
References: <514282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514282/commits/2512095e28d871d0c8284794a5aaeb33e1b257e2
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: there is no commit on the master branch to upgrade to 11.2.11, and this commit contains security fixes for the 11.2.x series
---
 pkgs/by-name/dr/drupal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/drupal/package.nix b/pkgs/by-name/dr/drupal/package.nix
index db18f23c772b..aed326fd2d86 100644
--- a/pkgs/by-name/dr/drupal/package.nix
+++ b/pkgs/by-name/dr/drupal/package.nix
@@ -8,17 +8,17 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "drupal";
-  version = "11.2.8";
+  version = "11.2.11";
 
   src = fetchFromGitLab {
     domain = "git.drupalcode.org";
     owner = "project";
     repo = "drupal";
     tag = finalAttrs.version;
-    hash = "sha256-y561aeENxRMEFS0i2gMnTtSFfgQwCEM//tdiE3ub3Yc=";
+    hash = "sha256-rdcjcibX6tblmtme9GDhe4xCsMsy7z/TXsqr9hjJg6A=";
   };
 
-  vendorHash = "sha256-filBjabfUnqL4o1Oh3OC+EoyFrVI6xvFbWEyPZKsZ+Q=";
+  vendorHash = "sha256-eQWXb+DrDO7Nm4bz/+aWbtzgozAOsUizsvjHWSQELlE=";
   composerNoPlugins = false;
 
   passthru = {

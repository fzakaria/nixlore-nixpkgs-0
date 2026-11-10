From: "Andrew Benbow" <andrew.benbow@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drupal: 11.3.14 -> 11.3.19
Date: Tue, 10 Nov 2026 21:05:29 +0000
Message-ID: <586399.patch.9edfc1983195@nixpkgs.nixlore.dev>
In-Reply-To: <586399@nixpkgs.nixlore.dev>
References: <586399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586399/commits/9edfc1983195767b33f24bf3698c01914b027cdb
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: the master branch does not have a commit for
this particular version, whcih contains security updates to the 11.3.x
series.
---
 pkgs/by-name/dr/drupal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/drupal/package.nix b/pkgs/by-name/dr/drupal/package.nix
index 9e10bddec488..7c499655203f 100644
--- a/pkgs/by-name/dr/drupal/package.nix
+++ b/pkgs/by-name/dr/drupal/package.nix
@@ -8,18 +8,18 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "drupal";
-  version = "11.3.14";
+  version = "11.3.19";
 
   src = fetchFromGitLab {
     domain = "git.drupalcode.org";
     owner = "project";
     repo = "drupal";
     tag = finalAttrs.version;
-    hash = "sha256-PLi0ArdMfBdRECU8EStvCEOML1sOpGlIJcII7nB8Fqs=";
+    hash = "sha256-YjQDKXwgnovhrf7vcpQ+uBcnTNbdPXFjn39iOlQWGBk=";
   };
 
   composerNoPlugins = false;
-  vendorHash = "sha256-N7lf6AsJvklTRzIbRf4tvjJDBCyAfzYRdAbdPmKYUL8=";
+  vendorHash = "sha256-fRdmU3VWMmEfPEHPkqQxUoBjpU1yqKdiyoS7hhMDctI=";
 
   passthru = {
     tests = {

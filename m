From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drupal: 11.4.12 -> 11.4.13
Date: Sun, 22 Nov 2026 09:54:11 +0000
Message-ID: <591677.patch.d27d91c7e278@nixpkgs.nixlore.dev>
In-Reply-To: <591677@nixpkgs.nixlore.dev>
References: <591677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591677/commits/d27d91c7e278428eb22720a2a745c308fbca5924
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drupal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/drupal/package.nix b/pkgs/by-name/dr/drupal/package.nix
index 2782d8a69110..19cfe549277b 100644
--- a/pkgs/by-name/dr/drupal/package.nix
+++ b/pkgs/by-name/dr/drupal/package.nix
@@ -8,18 +8,18 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "drupal";
-  version = "11.4.12";
+  version = "11.4.13";
 
   src = fetchFromGitLab {
     domain = "git.drupalcode.org";
     owner = "project";
     repo = "drupal";
     tag = finalAttrs.version;
-    hash = "sha256-KYs+yogCvzq9YRiwhTwkyxRc04BW/3a7wPAWVRfp3GQ=";
+    hash = "sha256-fT2VeEuCM6zBw7kK9qwyGc1RhASIknveVu+H/MM8eIc=";
   };
 
   composerNoPlugins = false;
-  vendorHash = "sha256-KV/KLonag+1IyNsjKDLR1DiA5agjIhus2Ek2DTDjW4Y=";
+  vendorHash = "sha256-BHPmK6bxGy1G+0xj8h+XnzQX4VkBSWr09XNLayERTTU=";
 
   passthru = {
     tests = {

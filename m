From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drupal: 11.4.13 -> 11.4.14
Date: Wed, 02 Dec 2026 10:52:22 +0000
Message-ID: <596550.patch.0dd88ae4b0f0@nixpkgs.nixlore.dev>
In-Reply-To: <596550@nixpkgs.nixlore.dev>
References: <596550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596550/commits/0dd88ae4b0f0b19631c5c19a1e633efcd88b93aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drupal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/drupal/package.nix b/pkgs/by-name/dr/drupal/package.nix
index 19cfe549277b..8e3e79cac0f3 100644
--- a/pkgs/by-name/dr/drupal/package.nix
+++ b/pkgs/by-name/dr/drupal/package.nix
@@ -8,18 +8,18 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "drupal";
-  version = "11.4.13";
+  version = "11.4.14";
 
   src = fetchFromGitLab {
     domain = "git.drupalcode.org";
     owner = "project";
     repo = "drupal";
     tag = finalAttrs.version;
-    hash = "sha256-fT2VeEuCM6zBw7kK9qwyGc1RhASIknveVu+H/MM8eIc=";
+    hash = "sha256-jh7S+Xe3wRW3ES/v75wWAnSglvB/80VGbylmh4BPPc4=";
   };
 
   composerNoPlugins = false;
-  vendorHash = "sha256-BHPmK6bxGy1G+0xj8h+XnzQX4VkBSWr09XNLayERTTU=";
+  vendorHash = "sha256-VLcXYFx7qhPNrklFodlV3chZON42x62GInIQmqivAYk=";
 
   passthru = {
     tests = {

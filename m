From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] agorakit: php82 -> php83
Date: Sun, 18 Oct 2026 21:40:44 +0000
Message-ID: <575757.patch.4989e20da16a@nixpkgs.nixlore.dev>
In-Reply-To: <575757@nixpkgs.nixlore.dev>
References: <575757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575757/commits/4989e20da16af54e3beab738f2b19c120c096cf4
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/agorakit.nix | 2 +-
 pkgs/by-name/ag/agorakit/package.nix         | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/agorakit.nix b/nixos/modules/services/web-apps/agorakit.nix
index 24bce060da33..97a460e4de4c 100644
--- a/nixos/modules/services/web-apps/agorakit.nix
+++ b/nixos/modules/services/web-apps/agorakit.nix
@@ -35,7 +35,7 @@ in
   options.services.agorakit = {
     enable = mkEnableOption "agorakit";
 
-    phpPackage = mkPackageOption pkgs "php82" { };
+    phpPackage = mkPackageOption pkgs "php83" { };
 
     user = mkOption {
       default = "agorakit";
diff --git a/pkgs/by-name/ag/agorakit/package.nix b/pkgs/by-name/ag/agorakit/package.nix
index 6cb3ee05791b..b97d5a7b1660 100644
--- a/pkgs/by-name/ag/agorakit/package.nix
+++ b/pkgs/by-name/ag/agorakit/package.nix
@@ -1,12 +1,12 @@
 {
   lib,
   fetchFromGitHub,
-  php82,
+  php83,
   nix-update-script,
   dataDir ? "/var/lib/agorakit",
 }:
 
-php82.buildComposerProject2 (finalAttrs: {
+php83.buildComposerProject2 (finalAttrs: {
   pname = "agorakit";
   version = "1.11";
 

From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] agorakit: php82 -> php83
Date: Tue, 17 Nov 2026 11:16:21 +0000
Message-ID: <589465.patch.5f9fcdd42794@nixpkgs.nixlore.dev>
In-Reply-To: <589465@nixpkgs.nixlore.dev>
References: <589465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589465/commits/5f9fcdd42794ba8d56407bdb5a5840ef4579234b
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4989e20da16af54e3beab738f2b19c120c096cf4)
---
 nixos/modules/services/web-apps/agorakit.nix | 2 +-
 pkgs/by-name/ag/agorakit/package.nix         | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/agorakit.nix b/nixos/modules/services/web-apps/agorakit.nix
index 84bda144718f..3910af35931a 100644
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
 

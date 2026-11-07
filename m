From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jetbrains.phpstorm: 2026.2.4 -> 2026.3
Date: Sat, 07 Nov 2026 13:14:30 +0000
Message-ID: <584477.patch.dcadd5ceb37e@nixpkgs.nixlore.dev>
In-Reply-To: <584477@nixpkgs.nixlore.dev>
References: <584477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584477/commits/dcadd5ceb37e897d0a1794fdb1b83bfd9d993a2c
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: Package renamed on master
---
 .../editors/jetbrains/ides/phpstorm.nix       | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/ides/phpstorm.nix b/pkgs/applications/editors/jetbrains/ides/phpstorm.nix
index 4c9852d0b2f9..5578f9040ee8 100644
--- a/pkgs/applications/editors/jetbrains/ides/phpstorm.nix
+++ b/pkgs/applications/editors/jetbrains/ides/phpstorm.nix
@@ -12,20 +12,20 @@ let
   # update-script-start: urls
   urls = {
     x86_64-linux = {
-      url = "https://download.jetbrains.com/webide/PhpStorm-2026.2.4.tar.gz";
-      hash = "sha256-ghO65qLT8JJROdML6HmlfJ3E5N/xOv4d884ZwFJEuMU=";
+      url = "https://download.jetbrains.com/webide/PhpStorm-2026.3.tar.gz";
+      hash = "sha256-lYqIFieuxES9cq66zlLB8alP1NC93YQDjJjwR2fvDg8=";
     };
     aarch64-linux = {
-      url = "https://download.jetbrains.com/webide/PhpStorm-2026.2.4-aarch64.tar.gz";
-      hash = "sha256-SnfEfn3L+1v6NoU6tpQ9mv6CPG7rLN9AXdsflpNNoBo=";
+      url = "https://download.jetbrains.com/webide/PhpStorm-2026.3-aarch64.tar.gz";
+      hash = "sha256-lt7C16ofqf4ZtnrTZtlSyKi4ld4Qs+rfR1F49cbcsfQ=";
     };
     x86_64-darwin = {
-      url = "https://download.jetbrains.com/webide/PhpStorm-2026.2.4.dmg";
-      hash = "sha256-6sc42QHEmM/WNbfTKunEGFwHEgKmuiHLo8g6DB9MmiU=";
+      url = "https://download.jetbrains.com/webide/PhpStorm-2026.3.dmg";
+      hash = "sha256-SnFsCGKBVyvlLVRlAc2rfCurYQLNow9laNW5xXUiYU4=";
     };
     aarch64-darwin = {
-      url = "https://download.jetbrains.com/webide/PhpStorm-2026.2.4-aarch64.dmg";
-      hash = "sha256-ILXULVYd/pDTGQ4lMm+NDOr7aDdluK4ccXbNiWGqd7c=";
+      url = "https://download.jetbrains.com/webide/PhpStorm-2026.3-aarch64.dmg";
+      hash = "sha256-WWgUAW2feaX+wJbc2GPWmfE0rboWU0AEBQXINfjH/tI=";
     };
   };
   # update-script-end: urls
@@ -39,8 +39,8 @@ mkJetBrainsProduct {
   product = "PhpStorm";
 
   # update-script-start: version
-  version = "2026.2.4";
-  buildNumber = "262.11879.104";
+  version = "2026.3";
+  buildNumber = "263.7307.215";
   # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));

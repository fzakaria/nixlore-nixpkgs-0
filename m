From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.phpstorm: 2026.2.0.1 -> 2026.2.3
Date: Wed, 19 Aug 2026 03:36:57 +0000
Message-ID: <554167.patch.3357647a72b4@nixpkgs.nixlore.dev>
In-Reply-To: <554167@nixpkgs.nixlore.dev>
References: <554167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554167/commits/3357647a72b41e9d12c4e7b631ec7ddc3a4dd5a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/ides/phpstorm.nix          | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/ides/phpstorm.nix b/pkgs/applications/editors/jetbrains/ides/phpstorm.nix
index 23b0d0b4ccac..a6a14c78a8b7 100644
--- a/pkgs/applications/editors/jetbrains/ides/phpstorm.nix
+++ b/pkgs/applications/editors/jetbrains/ides/phpstorm.nix
@@ -14,16 +14,16 @@ let
   # update-script-start: urls
   urls = {
     x86_64-linux = {
-      url = "https://download.jetbrains.com/webide/PhpStorm-2026.2.0.1.tar.gz";
-      hash = "sha256-SZr1Qd3ISuTsMuuoLFc0O79kvPMrSz26PmLeKvRJLbQ=";
+      url = "https://download.jetbrains.com/webide/PhpStorm-2026.2.3.tar.gz";
+      hash = "sha256-2frTIFkvrCXkR1PvA6j2iob3714Oif/IaZGwRnsae4c=";
     };
     aarch64-linux = {
-      url = "https://download.jetbrains.com/webide/PhpStorm-2026.2.0.1-aarch64.tar.gz";
-      hash = "sha256-W+59PmLs47hhAtjbM+4ARb1WQS1MmPiL/GuIoQ887mU=";
+      url = "https://download.jetbrains.com/webide/PhpStorm-2026.2.3-aarch64.tar.gz";
+      hash = "sha256-mDeMiX3IviQ4xPzMOj5tw87krP0aVEArXDqSqFb8/WY=";
     };
     aarch64-darwin = {
-      url = "https://download.jetbrains.com/webide/PhpStorm-2026.2.0.1-aarch64.dmg";
-      hash = "sha256-fI60xJ94onmXAzJBy3+GUHnJH+/ukQTCuU2j3s1ZI5o=";
+      url = "https://download.jetbrains.com/webide/PhpStorm-2026.2.3-aarch64.dmg";
+      hash = "sha256-kgetXR/G4rb6BvtvQbgk5kWW4bFkdd8i8OIHplT433M=";
     };
   };
   # update-script-end: urls
@@ -37,8 +37,8 @@ jetbrains.mkJetBrainsProduct {
   product = "PhpStorm";
 
   # update-script-start: version
-  version = "2026.2.0.1";
-  buildNumber = "262.8665.325";
+  version = "2026.2.3";
+  buildNumber = "262.10968.76";
   # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));

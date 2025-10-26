From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] forgejo: 13.0.1 -> 13.0.2
Date: Sun, 26 Oct 2025 13:52:27 +0000
Message-ID: <455866.patch.0671f442a457@nixpkgs.nixlore.dev>
In-Reply-To: <455866@nixpkgs.nixlore.dev>
References: <455866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455866/commits/0671f442a457a49bda86a3d8a5f99de46b404953
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://codeberg.org/forgejo/forgejo/releases/tag/v13.0.2
(cherry picked from commit 816edb555224080250eb6ca7e380ca8593b96493)
---
 pkgs/by-name/fo/forgejo/generic.nix | 4 ++--
 pkgs/by-name/fo/forgejo/package.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
index 9dc76dc61777..e89ad4ac0fd1 100644
--- a/pkgs/by-name/fo/forgejo/generic.nix
+++ b/pkgs/by-name/fo/forgejo/generic.nix
@@ -11,7 +11,7 @@
 {
   bash,
   brotli,
-  buildGoModule,
+  buildGo125Module,
   forgejo,
   git,
   gzip,
@@ -52,7 +52,7 @@ let
     '';
   };
 in
-buildGoModule rec {
+buildGo125Module rec {
   pname = "forgejo" + lib.optionalString lts "-lts";
 
   inherit
diff --git a/pkgs/by-name/fo/forgejo/package.nix b/pkgs/by-name/fo/forgejo/package.nix
index fa6f913ef6b2..5e22cdf065b2 100644
--- a/pkgs/by-name/fo/forgejo/package.nix
+++ b/pkgs/by-name/fo/forgejo/package.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "13.0.1";
-  hash = "sha256-P8ZIBV0pVo3cn9Yroe67Bt+/7KEdz/gBGSypmUz5V2g=";
+  version = "13.0.2";
+  hash = "sha256-5am/WiRo+ma2ArhnKxQ6cpFl2q7R4g4UwtdnSY/+RIM=";
   npmDepsHash = "sha256-7WjcMsKPtKUWJfDrJc65ZXq2tjK8+8DnqwINj+0XyiQ=";
   vendorHash = "sha256-PHItbU27d9ouykUlhr9owylMpF+3wz2vc8c0UTR1RVU=";
   lts = false;

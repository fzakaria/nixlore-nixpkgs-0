From: "Sam" <30577766+Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] scrutiny{,-collector{,-zfs}}: 1.7.2 -> 1.9.1 (testing update scripts)
Date: Tue, 20 Jan 2026 00:20:32 +0000
Message-ID: <481809.patch.3d83e50bd8f1@nixpkgs.nixlore.dev>
In-Reply-To: <481809@nixpkgs.nixlore.dev>
References: <481809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481809/commits/3d83e50bd8f1336dfc55c627fdf52f96512ef8f6
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scrutiny-collector-zfs/package.nix | 4 ++--
 pkgs/by-name/sc/scrutiny-collector/package.nix     | 4 ++--
 pkgs/by-name/sc/scrutiny/package.nix               | 4 ++--
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sc/scrutiny-collector-zfs/package.nix b/pkgs/by-name/sc/scrutiny-collector-zfs/package.nix
index 7ea6d9de37ca..2d39ebe58009 100644
--- a/pkgs/by-name/sc/scrutiny-collector-zfs/package.nix
+++ b/pkgs/by-name/sc/scrutiny-collector-zfs/package.nix
@@ -8,14 +8,14 @@
 }:
 
 buildGoModule (finalAttrs: {
-  version = "1.7.2";
+  version = "1.9.1";
   pname = "scrutiny-collector-zfs";
 
   src = fetchFromGitHub {
     owner = "Starosdev";
     repo = "scrutiny";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xoXL8yLrYyjpkxLmbFQz/pp2BauJAU82x1FcslHCPoE=";
+    hash = "sha256-t0oy1y8aJadgmQE/pR/8kwW4GAuKvsUtU76aV1nhww0=";
   };
 
   subPackages = "collector/cmd/collector-zfs";
diff --git a/pkgs/by-name/sc/scrutiny-collector/package.nix b/pkgs/by-name/sc/scrutiny-collector/package.nix
index 13c3a8a1e718..2e57eeee22ae 100644
--- a/pkgs/by-name/sc/scrutiny-collector/package.nix
+++ b/pkgs/by-name/sc/scrutiny-collector/package.nix
@@ -9,14 +9,14 @@
 }:
 
 buildGoModule (finalAttrs: {
-  version = "1.7.2";
+  version = "1.9.1";
   pname = "scrutiny-collector";
 
   src = fetchFromGitHub {
     owner = "Starosdev";
     repo = "scrutiny";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xoXL8yLrYyjpkxLmbFQz/pp2BauJAU82x1FcslHCPoE=";
+    hash = "sha256-t0oy1y8aJadgmQE/pR/8kwW4GAuKvsUtU76aV1nhww0=";
   };
 
   subPackages = "collector/cmd/collector-metrics";
diff --git a/pkgs/by-name/sc/scrutiny/package.nix b/pkgs/by-name/sc/scrutiny/package.nix
index d87e7c22f813..8ba75817de9d 100644
--- a/pkgs/by-name/sc/scrutiny/package.nix
+++ b/pkgs/by-name/sc/scrutiny/package.nix
@@ -33,13 +33,13 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "scrutiny";
-  version = "1.7.2";
+  version = "1.9.1";
 
   src = fetchFromGitHub {
     owner = "Starosdev";
     repo = "scrutiny";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xoXL8yLrYyjpkxLmbFQz/pp2BauJAU82x1FcslHCPoE=";
+    hash = "sha256-t0oy1y8aJadgmQE/pR/8kwW4GAuKvsUtU76aV1nhww0=";
   };
 
   subPackages = "webapp/backend/cmd/scrutiny";

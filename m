From: "LRFLEW" <LRFLEW@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] framework-settings: add LRFLEW as maintainer
Date: Sun, 15 Nov 2026 03:14:50 +0000
Message-ID: <588455.patch.d8e2b505cfaa@nixpkgs.nixlore.dev>
In-Reply-To: <588455@nixpkgs.nixlore.dev>
References: <588455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588455/commits/d8e2b505cfaa3bf8ed8cf58c4c7e55f38922eee2
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                   | 5 +++++
 pkgs/by-name/fr/framework-settings/frameworkd.nix | 1 +
 pkgs/by-name/fr/framework-settings/package.nix    | 1 +
 3 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 670050cf008c..e60736f69c23 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17344,6 +17344,11 @@
     githubId = 639066;
     name = "Luke Rewega";
   };
+  LRFLEW = {
+    name = "LRFLEW";
+    github = "LRFLEW";
+    githubId = 607715;
+  };
   lriesebos = {
     name = "Leon Riesebos";
     github = "lriesebos";
diff --git a/pkgs/by-name/fr/framework-settings/frameworkd.nix b/pkgs/by-name/fr/framework-settings/frameworkd.nix
index 90b6ea0e7417..2528b2f71deb 100644
--- a/pkgs/by-name/fr/framework-settings/frameworkd.nix
+++ b/pkgs/by-name/fr/framework-settings/frameworkd.nix
@@ -30,6 +30,7 @@ rustPlatform.buildRustPackage {
     homepage = "https://github.com/flamingspaz/framework-settings";
     license = lib.licenses.gpl3Plus;
     mainProgram = "frameworkd";
+    maintainers = with lib.maintainers; [ LRFLEW ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/fr/framework-settings/package.nix b/pkgs/by-name/fr/framework-settings/package.nix
index 07750757a26d..ec5585edbec9 100644
--- a/pkgs/by-name/fr/framework-settings/package.nix
+++ b/pkgs/by-name/fr/framework-settings/package.nix
@@ -81,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Framework Laptop settings GUI, KDE module, and system service";
     homepage = "https://github.com/flamingspaz/framework-settings";
     license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ LRFLEW ];
     platforms = lib.platforms.linux;
   }
   // lib.optionalAttrs withGui {

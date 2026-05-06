From: "zeno" <65364211+telometto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] qmk, qmk-udev-rules, qmk_hid: add maintainers
Date: Wed, 06 May 2026 09:44:01 +0000
Message-ID: <517243.patch.47177e9ffc5e@nixpkgs.nixlore.dev>
In-Reply-To: <517243@nixpkgs.nixlore.dev>
References: <517243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517243/commits/47177e9ffc5eecf6abe67be9f6e53d8a9b31ce7b
X-GitHub-Login: telometto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qm/qmk-udev-rules/package.nix | 6 +++++-
 pkgs/by-name/qm/qmk/package.nix            | 5 ++++-
 pkgs/by-name/qm/qmk_hid/package.nix        | 7 +++++--
 3 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qm/qmk-udev-rules/package.nix b/pkgs/by-name/qm/qmk-udev-rules/package.nix
index 4a38d91b65ea..3d45ea527bee 100644
--- a/pkgs/by-name/qm/qmk-udev-rules/package.nix
+++ b/pkgs/by-name/qm/qmk-udev-rules/package.nix
@@ -40,6 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Official QMK udev rules list";
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ miniharinn ];
+    maintainers = with lib.maintainers; [
+      miniharinn
+      mrdev023
+      telometto
+    ];
   };
 })
diff --git a/pkgs/by-name/qm/qmk/package.nix b/pkgs/by-name/qm/qmk/package.nix
index 07ce3589c831..c925bb42d73b 100644
--- a/pkgs/by-name/qm/qmk/package.nix
+++ b/pkgs/by-name/qm/qmk/package.nix
@@ -79,7 +79,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
       - ... and many more!
     '';
     license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.RossSmyth ];
+    maintainers = with lib.maintainers; [
+      RossSmyth
+      telometto
+    ];
     mainProgram = "qmk";
   };
 })
diff --git a/pkgs/by-name/qm/qmk_hid/package.nix b/pkgs/by-name/qm/qmk_hid/package.nix
index 557277f70e79..092dbc971fae 100644
--- a/pkgs/by-name/qm/qmk_hid/package.nix
+++ b/pkgs/by-name/qm/qmk_hid/package.nix
@@ -35,8 +35,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Commandline tool for interactng with QMK devices over HID";
     homepage = "https://github.com/FrameworkComputer/qmk_hid";
-    license = lib.licenses.bsd3;
-    maintainers = [ ];
+    license = with lib.licenses; [ bsd3 ];
+    maintainers = with lib.maintainers; [
+      mrdev023
+      telometto
+    ];
     mainProgram = "qmk_hid";
   };
 })

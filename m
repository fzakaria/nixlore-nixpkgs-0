From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] alt-tab-macos: 11.4.3 -> 11.7.1
Date: Mon, 28 Sep 2026 12:53:16 +0000
Message-ID: <567863.patch.c1c2d69eb1c4@nixpkgs.nixlore.dev>
In-Reply-To: <567863@nixpkgs.nixlore.dev>
References: <567863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567863/commits/c1c2d69eb1c4136ff0e6b5dc965bab89b8eefc9a
X-GitHub-Login: kalishxern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0004-hide-settings-for-disabled-services.patch            | 4 ++--
 pkgs/by-name/al/alt-tab-macos/package.nix                     | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/al/alt-tab-macos/0004-hide-settings-for-disabled-services.patch b/pkgs/by-name/al/alt-tab-macos/0004-hide-settings-for-disabled-services.patch
index 11608646cf18..8496500c9c9f 100644
--- a/pkgs/by-name/al/alt-tab-macos/0004-hide-settings-for-disabled-services.patch
+++ b/pkgs/by-name/al/alt-tab-macos/0004-hide-settings-for-disabled-services.patch
@@ -11,7 +11,7 @@ diff --git a/src/preferences/settings-window/tabs/GeneralTab.swift b/src/prefere
 index ab64ea9c..19dbef5e 100644
 --- a/src/preferences/settings-window/tabs/GeneralTab.swift
 +++ b/src/preferences/settings-window/tabs/GeneralTab.swift
-@@ -20,12 +20,6 @@ class GeneralTab {
+@@ -21,12 +21,6 @@ class GeneralTab {
              ])
          let language = TableGroupView.Row(leftTitle: NSLocalizedString("Language", comment: ""),
              rightViews: [LabelAndControl.makeDropdown("language", LanguagePreference.allCases, extraAction: setLanguageCallback)])
@@ -24,7 +24,7 @@ index ab64ea9c..19dbef5e 100644
          for i in 0..<MenubarIconPreference.allCases.count {
              let image = NSImage.initCopy("menubar-\(i)")
              image.isTemplate = i < 2
-@@ -45,13 +39,6 @@ class GeneralTab {
+@@ -46,13 +40,6 @@ class GeneralTab {
          table.addRow(captureWindowsInBackground)
          table.addNewTable()
          table.addRow(language)
diff --git a/pkgs/by-name/al/alt-tab-macos/package.nix b/pkgs/by-name/al/alt-tab-macos/package.nix
index 720cf73741e4..080e1b12f4b7 100644
--- a/pkgs/by-name/al/alt-tab-macos/package.nix
+++ b/pkgs/by-name/al/alt-tab-macos/package.nix
@@ -260,13 +260,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "alt-tab-macos";
-  version = "11.4.3";
+  version = "11.7.1";
 
   src = fetchFromGitHub {
     owner = "lwouis";
     repo = "alt-tab-macos";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-izPiRGV8bD67rvOyNWShcpTbUujn6WHnzenPAMAlKoU=";
+    hash = "sha256-bSkuu07gPSH2Abr4E+ZhM2AKHQuOe3A4jUhr4uZaBh8=";
   };
 
   nativeBuildInputs = [

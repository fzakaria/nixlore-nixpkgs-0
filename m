From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lomiri-qt6.morph-browser: Make Lomiri.Thumbnailer QML module available
Date: Mon, 08 Jun 2026 00:17:27 +0000
Message-ID: <529332.patch.818842912fb1@nixpkgs.nixlore.dev>
In-Reply-To: <529332@nixpkgs.nixlore.dev>
References: <529332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529332/commits/818842912fb103e9f89d762fd11c4162f81089f7
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Used in the download page to get download thumbnails.
---
 pkgs/desktops/lomiri/applications/morph-browser/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/lomiri/applications/morph-browser/default.nix b/pkgs/desktops/lomiri/applications/morph-browser/default.nix
index 8b7866bba648..bb06ca3adc4c 100644
--- a/pkgs/desktops/lomiri/applications/morph-browser/default.nix
+++ b/pkgs/desktops/lomiri/applications/morph-browser/default.nix
@@ -11,6 +11,7 @@
   libpsl,
   lomiri-action-api,
   lomiri-content-hub,
+  lomiri-thumbnailer,
   lomiri-ui-extras,
   lomiri-ui-toolkit,
   mesa,
@@ -93,6 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
     # QML
     lomiri-action-api
     lomiri-content-hub
+    lomiri-thumbnailer
     lomiri-ui-extras
     lomiri-ui-toolkit
     qqc2-suru-style

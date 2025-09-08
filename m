From: "Benjamin Lemouzy" <blemouzy.ml@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncthing: add icons for desktop entry
Date: Mon, 08 Sep 2025 15:48:06 +0000
Message-ID: <441236.patch.58b9fee122b3@nixpkgs.nixlore.dev>
In-Reply-To: <441236@nixpkgs.nixlore.dev>
References: <441236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441236/commits/58b9fee122b35895ba37c42e7e407ef806eddc40
X-GitHub-Login: blemouzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/syncthing/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index ca9450625962..de7ce8fecca6 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -106,6 +106,12 @@ in
       done
 
       install -Dm644 etc/linux-desktop/syncthing-ui.desktop $out/share/applications/syncthing-ui.desktop
+      install -Dm644 assets/logo-32.png   $out/share/icons/hicolor/32x32/apps/syncthing.png
+      install -Dm644 assets/logo-64.png   $out/share/icons/hicolor/64x64/apps/syncthing.png
+      install -Dm644 assets/logo-128.png  $out/share/icons/hicolor/128x128/apps/syncthing.png
+      install -Dm644 assets/logo-256.png  $out/share/icons/hicolor/256x256/apps/syncthing.png
+      install -Dm644 assets/logo-512.png  $out/share/icons/hicolor/512x512/apps/syncthing.png
+      install -Dm644 assets/logo-only.svg $out/share/icons/hicolor/scalable/apps/syncthing.svg
 
     ''
     + lib.optionalString (stdenv.hostPlatform.isLinux) ''

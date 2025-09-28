From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] element-desktop: fix taskbar icon on KDE Plasma
Date: Sun, 28 Sep 2025 12:14:21 +0000
Message-ID: <446898.patch.316d1269b882@nixpkgs.nixlore.dev>
In-Reply-To: <446898@nixpkgs.nixlore.dev>
References: <446898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446898/commits/316d1269b882c9d5965ed6da8ffb7eeab99ac44b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3f0a1aac689b578884fdec32c2aafe6b2b4d7e1f)
---
 pkgs/by-name/el/element-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
index bf4a699254f6..6ca097e5a2ab 100644
--- a/pkgs/by-name/el/element-desktop/package.nix
+++ b/pkgs/by-name/el/element-desktop/package.nix
@@ -112,8 +112,8 @@ stdenv.mkDerivation (
       ln -s $out/share/element/electron/lib/i18n/strings/en{-us,}.json
 
       # icon
-      mkdir -p "$out/share/icons/hicolor/icon/apps"
-      ln -s "$out/share/element/electron/build/icon.png" "$out/share/icons/hicolor/icon/apps/element.png"
+      mkdir -p "$out/share/icons/hicolor/512x512/apps"
+      ln -s "$out/share/element/electron/build/icon.png" "$out/share/icons/hicolor/512x512/apps/element.png"
 
       # desktop item
       mkdir -p "$out/share"

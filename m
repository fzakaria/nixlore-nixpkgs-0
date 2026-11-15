From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] euro-office-desktopeditors: 9.3.6 -> 9.3.8
Date: Sun, 15 Nov 2026 18:00:01 +0000
Message-ID: <588686.patch.0447af2fbe8c@nixpkgs.nixlore.dev>
In-Reply-To: <588686@nixpkgs.nixlore.dev>
References: <588686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588686/commits/0447af2fbe8ceb03d5e81fb31e3f59908f705f44
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Euro-Office/DesktopEditors/compare/refs/tags/v9.3.6...v9.3.8

Changelog: https://github.com/Euro-Office/DesktopEditors/blob/v9.3.8/CHANGELOG.md
---
 pkgs/by-name/eu/euro-office-desktopeditors/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/eu/euro-office-desktopeditors/package.nix b/pkgs/by-name/eu/euro-office-desktopeditors/package.nix
index 139440379c54..04709cff0eee 100644
--- a/pkgs/by-name/eu/euro-office-desktopeditors/package.nix
+++ b/pkgs/by-name/eu/euro-office-desktopeditors/package.nix
@@ -87,11 +87,11 @@ let
 
   derivation = stdenv.mkDerivation (finalAttrs: {
     pname = "euro-office-desktopeditors";
-    version = "9.3.6";
+    version = "9.3.8";
     src =
       (fetchurl {
         url = "https://github.com/Euro-Office/DesktopEditors/releases/download/v${finalAttrs.version}/euro-office-euro-office_${sourceVersion finalAttrs.version}_amd64.deb";
-        hash = "sha256-+AWZ9ArJEoEEYBiLkWVoiwise+4zcl/2W7XOuXxay4E=";
+        hash = "sha256-GBbEzV1YBrdXRow9xX7HbCOs0eoIUtRB5Q1qVJ0hfaE=";
       })
       // {
         # Hint for nix-update, only consider stable releases

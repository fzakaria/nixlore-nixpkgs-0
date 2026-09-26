From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] blackbox-terminal: remove unused sassc dependency
Date: Sat, 26 Sep 2026 15:52:04 +0000
Message-ID: <567193.patch.2c18b45a3dc1@nixpkgs.nixlore.dev>
In-Reply-To: <567193@nixpkgs.nixlore.dev>
References: <567193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567193/commits/2c18b45a3dc1f0409fac56556baaa24ccddc4ddc
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blackbox-terminal/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blackbox-terminal/package.nix b/pkgs/by-name/bl/blackbox-terminal/package.nix
index c4c547dca2c3..53b59a0efad5 100644
--- a/pkgs/by-name/bl/blackbox-terminal/package.nix
+++ b/pkgs/by-name/bl/blackbox-terminal/package.nix
@@ -9,7 +9,6 @@
   gtk4,
   vte-gtk4,
   json-glib,
-  sassc,
   libadwaita,
   pcre2,
   libxml2,
@@ -43,11 +42,11 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     pkg-config
     vala
-    sassc
     wrapGAppsHook4
     python3
     desktop-file-utils # For update-desktop-database
   ];
+
   buildInputs = [
     gtk4
     vte-gtk4

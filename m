From: "PassiveLemon" <lemonl3mn@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcmanfm: add support for video file thumbnailing
Date: Mon, 13 Apr 2026 21:42:48 +0000
Message-ID: <509742.patch.3836bc925ee1@nixpkgs.nixlore.dev>
In-Reply-To: <509742@nixpkgs.nixlore.dev>
References: <509742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509742/commits/3836bc925ee19cc43a47a7669b20f3ab668f3c58
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcmanfm/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pc/pcmanfm/package.nix b/pkgs/by-name/pc/pcmanfm/package.nix
index 6eaa493ed6ba..8173cd13e20b 100644
--- a/pkgs/by-name/pc/pcmanfm/package.nix
+++ b/pkgs/by-name/pc/pcmanfm/package.nix
@@ -12,6 +12,7 @@
   wrapGAppsHook3,
   adwaita-icon-theme,
   gtk3,
+  ffmpegthumbnailer,
   gettext,
   nix-update-script,
 }:
@@ -44,6 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     pango
     adwaita-icon-theme
+    ffmpegthumbnailer
   ];
 
   env.ACLOCAL = "aclocal -I ${gettext}/share/gettext/m4";

From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/23] glycin-loaders: Remove unused git
Date: Sun, 18 Jan 2026 17:57:21 +0000
Message-ID: <481377.patch.1fc6c695f306@nixpkgs.nixlore.dev>
In-Reply-To: <481377@nixpkgs.nixlore.dev>
References: <481377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481377/commits/1fc6c695f3065901d1519d618cc1c1d9441f4bcd
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is only used in dev profile.
---
 pkgs/by-name/gl/glycin-loaders/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/gl/glycin-loaders/package.nix b/pkgs/by-name/gl/glycin-loaders/package.nix
index ea0eb152f4d4..8f696d952faa 100644
--- a/pkgs/by-name/gl/glycin-loaders/package.nix
+++ b/pkgs/by-name/gl/glycin-loaders/package.nix
@@ -5,7 +5,6 @@
   cairo,
   cargo,
   gettext,
-  git,
   gnome,
   gtk4,
   lcms2,
@@ -42,7 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cargo
     gettext # for msgfmt
-    git
     meson
     ninja
     pkg-config

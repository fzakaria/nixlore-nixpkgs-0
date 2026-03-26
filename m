From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] czkawka: fix startup on X11
Date: Thu, 26 Mar 2026 20:55:34 +0000
Message-ID: <503851.patch.37e28977edd3@nixpkgs.nixlore.dev>
In-Reply-To: <503851@nixpkgs.nixlore.dev>
References: <503851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503851/commits/37e28977edd306ace9b6df0470389881bd1c708c
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cz/czkawka/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/cz/czkawka/package.nix b/pkgs/by-name/cz/czkawka/package.nix
index 2c7743971002..8908fe329a2d 100644
--- a/pkgs/by-name/cz/czkawka/package.nix
+++ b/pkgs/by-name/cz/czkawka/package.nix
@@ -10,7 +10,11 @@
   gobject-introspection,
   gtk4,
   libglvnd,
+  libx11,
+  libxcursor,
+  libxi,
   libxkbcommon,
+  libxrandr,
   pango,
   pkg-config,
   rustPlatform,
@@ -86,6 +90,10 @@ let
         lib.makeLibraryPath [
           fontconfig
           libglvnd
+          libx11
+          libxcursor
+          libxi
+          libxrandr
           libxkbcommon
           wayland
         ]

From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] wlx-overlay-s: depend on libxcb independently of libx11 propagating it
Date: Wed, 13 Aug 2025 15:08:01 +0000
Message-ID: <433420.patch.b3032a9be95f@nixpkgs.nixlore.dev>
In-Reply-To: <433420@nixpkgs.nixlore.dev>
References: <433420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433420/commits/b3032a9be95fb9605c006edd4d03b511d4d2fea6
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wlx-overlay-s/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wl/wlx-overlay-s/package.nix b/pkgs/by-name/wl/wlx-overlay-s/package.nix
index 597225f104b6..7eb8aa5c7ea7 100644
--- a/pkgs/by-name/wl/wlx-overlay-s/package.nix
+++ b/pkgs/by-name/wl/wlx-overlay-s/package.nix
@@ -6,6 +6,7 @@
   lib,
   libGL,
   libX11,
+  libxcb,
   libXext,
   libXrandr,
   libxkbcommon,
@@ -62,6 +63,7 @@ rustPlatform.buildRustPackage rec {
     fontconfig
     libGL
     libX11
+    libxcb
     libXext
     libXrandr
     libxkbcommon

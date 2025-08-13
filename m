From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] espanso: depend on libxcb independently of libx11 propagating it
Date: Wed, 13 Aug 2025 15:08:02 +0000
Message-ID: <433420.patch.0aaabe273da0@nixpkgs.nixlore.dev>
In-Reply-To: <433420@nixpkgs.nixlore.dev>
References: <433420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433420/commits/0aaabe273da0559db839e4b5dbe7348a0cca14e8
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/espanso/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/es/espanso/package.nix b/pkgs/by-name/es/espanso/package.nix
index a74345c38be3..6c97b4b17f6b 100644
--- a/pkgs/by-name/es/espanso/package.nix
+++ b/pkgs/by-name/es/espanso/package.nix
@@ -7,6 +7,7 @@
   extra-cmake-modules,
   dbus,
   libX11,
+  libxcb,
   libXi,
   libXtst,
   libnotify,
@@ -80,6 +81,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libXi
     libXtst
     libX11
+    libxcb
     xclip
     xdotool
   ];

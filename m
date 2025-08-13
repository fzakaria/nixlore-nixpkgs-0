From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] xidlehook: depend on libxcb independently of libx11 propagating it
Date: Wed, 13 Aug 2025 15:08:00 +0000
Message-ID: <433420.patch.8e379b5ca10e@nixpkgs.nixlore.dev>
In-Reply-To: <433420@nixpkgs.nixlore.dev>
References: <433420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433420/commits/8e379b5ca10e25312255e017e5fc0f7ba1b714ee
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xi/xidlehook/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xi/xidlehook/package.nix b/pkgs/by-name/xi/xidlehook/package.nix
index 3b75ae786987..4d051616ef8d 100644
--- a/pkgs/by-name/xi/xidlehook/package.nix
+++ b/pkgs/by-name/xi/xidlehook/package.nix
@@ -28,6 +28,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     xorg.libX11
+    xorg.libxcb
     xorg.libXScrnSaver
     libpulseaudio
   ];

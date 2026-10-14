From: "FraioVeio" <fraiomobile@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] anydesk: fix missing libevdev runtime dependency
Date: Wed, 14 Oct 2026 16:53:09 +0000
Message-ID: <574064.patch.7fe2ecd78562@nixpkgs.nixlore.dev>
In-Reply-To: <574064@nixpkgs.nixlore.dev>
References: <574064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574064/commits/7fe2ecd78562aba62c21efda06fe54d56977eaae
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7e726fb39650c168b0bb5fed8063defa845a9a8b)
---
 pkgs/by-name/an/anydesk/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/an/anydesk/package.nix b/pkgs/by-name/an/anydesk/package.nix
index 28c2e9e83788..0c005d26167f 100644
--- a/pkgs/by-name/an/anydesk/package.nix
+++ b/pkgs/by-name/an/anydesk/package.nix
@@ -31,6 +31,7 @@
   libice,
   libxkbfile,
   libxcb,
+  libevdev,
   minizip,
   net-tools,
   lsb-release,
@@ -90,6 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     pulseaudio
     libxcb
     libxkbfile
+    libevdev
     libx11
     libxdamage
     libxext

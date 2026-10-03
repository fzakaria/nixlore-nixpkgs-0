From: "FraioVeio" <fraiomobile@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] anydesk: fix missing libevdev runtime dependency
Date: Sat, 03 Oct 2026 16:00:16 +0000
Message-ID: <569882.patch.7e726fb39650@nixpkgs.nixlore.dev>
In-Reply-To: <569882@nixpkgs.nixlore.dev>
References: <569882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569882/commits/7e726fb39650c168b0bb5fed8063defa845a9a8b
X-GitHub-Login: FraioVeio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anydesk/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/an/anydesk/package.nix b/pkgs/by-name/an/anydesk/package.nix
index 9040328d192d..c48197b88452 100644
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
@@ -88,6 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     pulseaudio
     libxcb
     libxkbfile
+    libevdev
     libx11
     libxdamage
     libxext

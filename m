From: "drafolin" <derg@drafolin.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teamspeak6-client: added libvdpau to fix #455691
Date: Mon, 27 Oct 2025 15:20:28 +0000
Message-ID: <456225.patch.19a1d389b81c@nixpkgs.nixlore.dev>
In-Reply-To: <456225@nixpkgs.nixlore.dev>
References: <456225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456225/commits/19a1d389b81ceaa644f30e2f3d355f405a28ec58
X-GitHub-Login: drafolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/teamspeak6-client/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/te/teamspeak6-client/package.nix b/pkgs/by-name/te/teamspeak6-client/package.nix
index 3f3b138a948f..c37fc47d5166 100644
--- a/pkgs/by-name/te/teamspeak6-client/package.nix
+++ b/pkgs/by-name/te/teamspeak6-client/package.nix
@@ -21,6 +21,7 @@
   libpulseaudio,
   libxkbcommon,
   libgbm,
+  libvdpau,
   nss,
   pipewire,
   udev,
@@ -55,6 +56,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     libpulseaudio
     libxkbcommon
     libgbm
+    libvdpau
     nss
     pipewire
     xorg.libX11
@@ -104,6 +106,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
           udev
           libGL
           libpulseaudio
+          libvdpau
           pipewire
         ]
       }"

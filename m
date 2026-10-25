From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] splayer-next: add missing system lib
Date: Sun, 25 Oct 2026 04:01:45 +0000
Message-ID: <578621.patch.fd8bcf234e7c@nixpkgs.nixlore.dev>
In-Reply-To: <578621@nixpkgs.nixlore.dev>
References: <578621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578621/commits/fd8bcf234e7ceb4a701199d28e8f21ec5f3c1e19
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/splayer-next/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sp/splayer-next/package.nix b/pkgs/by-name/sp/splayer-next/package.nix
index b0003dc6f3b0..398786e68054 100644
--- a/pkgs/by-name/sp/splayer-next/package.nix
+++ b/pkgs/by-name/sp/splayer-next/package.nix
@@ -17,6 +17,7 @@
   libpulseaudio,
   pipewire,
   dbus,
+  aws-lc,
   makeWrapper,
   copyDesktopItems,
   makeDesktopItem,
@@ -88,6 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpulseaudio
     pipewire
     dbus
+    aws-lc
   ];
 
   env = {

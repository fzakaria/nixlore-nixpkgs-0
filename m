From: "samhatter" <sammyvincent2001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plex-desktop: adding libxcursor
Date: Sun, 14 Jun 2026 02:35:21 +0000
Message-ID: <531540.patch.a7f12948fd20@nixpkgs.nixlore.dev>
In-Reply-To: <531540@nixpkgs.nixlore.dev>
References: <531540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531540/commits/a7f12948fd206ea2260d28a4302e3aa8f7442b53
X-GitHub-Login: samhatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plex-desktop/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
index 223a5f394320..1471b1b98f11 100644
--- a/pkgs/by-name/pl/plex-desktop/package.nix
+++ b/pkgs/by-name/pl/plex-desktop/package.nix
@@ -32,6 +32,7 @@
   libxinerama,
   libxdamage,
   libxcomposite,
+  libxcursor,
   xrandr,
   libxshmfence,
 }:
@@ -151,6 +152,7 @@ buildFHSEnv {
   targetPkgs = pkgs: [
     alsa-lib
     libdrm
+    libxcursor
     xkeyboard_config
   ];
 

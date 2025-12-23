From: "novenary" <novenary@kwak.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] vintagestory: remove with
Date: Tue, 23 Dec 2025 11:12:48 +0000
Message-ID: <473548.patch.20abb59615ca@nixpkgs.nixlore.dev>
In-Reply-To: <473548@nixpkgs.nixlore.dev>
References: <473548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473548/commits/20abb59615caff6d8364c249f482b2c5dbfd7661
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vintagestory/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index 5ab1b9ce9ebe..3f9c83418be9 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -45,11 +45,11 @@ stdenv.mkDerivation (finalAttrs: {
     pipewire
     libpulseaudio
   ]
-  ++ (with xorg; [
-    libX11
-    libXi
-    libXcursor
-  ]);
+  ++ [
+    xorg.libX11
+    xorg.libXi
+    xorg.libXcursor
+  ];
 
   desktopItems = [
     (makeDesktopItem {

From: "Frozen Moon" <120668955+FrozenOverTheMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] Update package.nix Renamed all libX inputs/args to libx
Date: Fri, 24 Jul 2026 21:08:00 +0000
Message-ID: <545388.patch.1f96697d0040@nixpkgs.nixlore.dev>
In-Reply-To: <545388@nixpkgs.nixlore.dev>
References: <545388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545388/commits/1f96697d0040caa5e08e8119fef23f58f7df3e5c
X-GitHub-Login: FrozenOverTheMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chronicler/package.nix | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ch/chronicler/package.nix b/pkgs/by-name/ch/chronicler/package.nix
index 614f8148f61b..958bc7ef9f57 100644
--- a/pkgs/by-name/ch/chronicler/package.nix
+++ b/pkgs/by-name/ch/chronicler/package.nix
@@ -17,12 +17,12 @@
 , atk
 , libappindicator-gtk3
 , libx11
-, libXcomposite
-, libXdamage
-, libXext
-, libXfixes
-, libXrender
-, libXrandr
+, libxcomposite
+, libxdamage
+, libxext
+, libxfixes
+, libxrender
+, libxrandr
 , libxcb
 , libxkbcommon
 , libdrm
@@ -62,12 +62,12 @@ stdenv.mkDerivation (finalAttrs: {
     at-spi2-atk
     libappindicator-gtk3
     libx11
-    libXcomposite
-    libXdamage
-    libXext
-    libXfixes
-    libXrender
-    libXrandr
+    libxcomposite
+    libxdamage
+    libxext
+    libxfixes
+    libxrender
+    libxrandr
     libxcb
     libxkbcommon
     libdrm

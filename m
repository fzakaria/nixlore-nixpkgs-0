From: "griffi-gh" <prasol258@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] pixieditor: fix homepage
Date: Thu, 15 Jan 2026 15:34:16 +0000
Message-ID: <480399.patch.f9b977ed031c@nixpkgs.nixlore.dev>
In-Reply-To: <480399@nixpkgs.nixlore.dev>
References: <480399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480399/commits/f9b977ed031c5d424bf44aa9aba1df995e287adc
X-GitHub-Login: FrostCoreAlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b3bb20d5e60deb0076cb6105a4203344fd998d36)
---
 pkgs/by-name/pi/pixieditor/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
index 6dc66e05e126..cb836ae71fee 100644
--- a/pkgs/by-name/pi/pixieditor/package.nix
+++ b/pkgs/by-name/pi/pixieditor/package.nix
@@ -173,7 +173,7 @@ buildDotnetModule (finalAttrs: {
       PixiEditor is a universal 2D platform that aims to provide you with tools and features for all your 2D needs.
       Create beautiful sprites for your games, animations, edit images, create logos. All packed in an eye-friendly dark theme
     '';
-    homepage = "https://pixieditor.com";
+    homepage = "https://pixieditor.net/";
     changelog = "https://github.com/PixiEditor/PixiEditor/releases/tag/${finalAttrs.version}";
     mainProgram = "pixieditor";
     license = lib.licenses.lgpl3Only;

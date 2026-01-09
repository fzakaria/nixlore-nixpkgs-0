From: "griffi-gh" <prasol258@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixieditor: fix homepage
Date: Fri, 09 Jan 2026 10:23:46 +0000
Message-ID: <478353.patch.b3bb20d5e60d@nixpkgs.nixlore.dev>
In-Reply-To: <478353@nixpkgs.nixlore.dev>
References: <478353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478353/commits/b3bb20d5e60deb0076cb6105a4203344fd998d36
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

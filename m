From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pigment: fix changelog
Date: Tue, 19 Aug 2025 19:46:23 +0000
Message-ID: <435083.patch.b2c520ff179d@nixpkgs.nixlore.dev>
In-Reply-To: <435083@nixpkgs.nixlore.dev>
References: <435083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435083/commits/b2c520ff179defd2ab71c651b0880d7ffded32cd
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pigment/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pigment/package.nix b/pkgs/by-name/pi/pigment/package.nix
index 95135595e94b..4ff5383133c6 100644
--- a/pkgs/by-name/pi/pigment/package.nix
+++ b/pkgs/by-name/pi/pigment/package.nix
@@ -60,7 +60,7 @@ python3Packages.buildPythonApplication {
     description = "Extract color palettes from your images";
     homepage = "https://jeffser.com/pigment/";
     downloadPage = "https://github.com/Jeffser/Pigment";
-    changelog = "https://github.com/Jeffser/Pigment/releases/tag/v${version}";
+    changelog = "https://github.com/Jeffser/Pigment/releases/tag/${version}";
     license = lib.licenses.gpl3Plus;
     mainProgram = "pigment";
     platforms = lib.platforms.linux;

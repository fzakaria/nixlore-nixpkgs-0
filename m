From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pillow-jxl-plugin: fix license
Date: Wed, 12 Aug 2026 16:45:16 +0000
Message-ID: <551940.patch.7e6656088126@nixpkgs.nixlore.dev>
In-Reply-To: <551940@nixpkgs.nixlore.dev>
References: <551940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551940/commits/7e6656088126b27fee5fe08b7a9b6ae6dc4096cf
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://github.com/NixOS/nixpkgs/pull/543307#discussion_r3768051838
---
 pkgs/development/python-modules/pillow-jxl-plugin/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pillow-jxl-plugin/default.nix b/pkgs/development/python-modules/pillow-jxl-plugin/default.nix
index 4d6363dd7ac1..395cb68d412c 100644
--- a/pkgs/development/python-modules/pillow-jxl-plugin/default.nix
+++ b/pkgs/development/python-modules/pillow-jxl-plugin/default.nix
@@ -59,7 +59,7 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/Isotr0py/pillow-jpegxl-plugin/releases/tag/v${finalAttrs.version}";
     description = "Pillow plugin that adds support for JPEG XL files";
     homepage = "https://github.com/Isotr0py/pillow-jpegxl-plugin";
-    license = lib.licenses.gpl3Only;
+    license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       dandellion
       KunyaKud

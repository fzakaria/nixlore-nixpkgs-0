From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edhm-ui: fix license
Date: Tue, 15 Sep 2026 19:34:57 +0000
Message-ID: <563673.patch.382d0ba5d922@nixpkgs.nixlore.dev>
In-Reply-To: <563673@nixpkgs.nixlore.dev>
References: <563673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563673/commits/382d0ba5d9223f9317b6d929e6f2fdfb2a2a270c
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edhm-ui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ed/edhm-ui/package.nix b/pkgs/by-name/ed/edhm-ui/package.nix
index 3cdf18a1c09f..67cf2cb5da44 100644
--- a/pkgs/by-name/ed/edhm-ui/package.nix
+++ b/pkgs/by-name/ed/edhm-ui/package.nix
@@ -113,7 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "HUD modification manager for Elite Dangerous";
     homepage = "https://github.com/BlueMystical/EDHM_UI";
     license = [
-      lib.licenses.gpl3Only
+      lib.licenses.gpl3Plus
       {
         shortName = "edhm-custom";
         fullName = "EDHM Custom Restrictive License - Non-redistributable";

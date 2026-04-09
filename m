From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] lv_font_conv: migrate from rev to tag
Date: Thu, 09 Apr 2026 16:41:06 +0000
Message-ID: <508358.patch.419e55a28b78@nixpkgs.nixlore.dev>
In-Reply-To: <508358@nixpkgs.nixlore.dev>
References: <508358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508358/commits/419e55a28b78c65fe8a78de7b8f7212419e63bb2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lv/lv_font_conv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lv/lv_font_conv/package.nix b/pkgs/by-name/lv/lv_font_conv/package.nix
index dce3f3cf3391..ab876aa1eded 100644
--- a/pkgs/by-name/lv/lv_font_conv/package.nix
+++ b/pkgs/by-name/lv/lv_font_conv/package.nix
@@ -12,7 +12,7 @@ buildNpmPackage rec {
   src = fetchFromGitHub {
     owner = "lvgl";
     repo = "lv_font_conv";
-    rev = version;
+    tag = version;
     hash = "sha256-tm6xPOW0pOO02M10O1H7ww+yXWq/DJtbDmlfrJ6Lp4Y=";
   };
 

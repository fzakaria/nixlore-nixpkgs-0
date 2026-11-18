From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] notable: switch to SRI hash format
Date: Wed, 18 Nov 2026 22:27:13 +0000
Message-ID: <590124.patch.101b9d05afac@nixpkgs.nixlore.dev>
In-Reply-To: <590124@nixpkgs.nixlore.dev>
References: <590124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590124/commits/101b9d05afacc296d10da19ce0e46045f326ed1c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notable/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/notable/package.nix b/pkgs/by-name/no/notable/package.nix
index 865d38827f08..5bcf4f19fca9 100644
--- a/pkgs/by-name/no/notable/package.nix
+++ b/pkgs/by-name/no/notable/package.nix
@@ -12,7 +12,7 @@ appimageTools.wrapType2 (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/notable/notable/releases/download/v${finalAttrs.version}/Notable-${finalAttrs.version}.AppImage";
-    sha256 = "0rvz8zwsi62kiq89pv8n2wh9h5yb030kvdr1vf65xwqkhqcrzrby";
+    hash = "sha256-fuWfGYYT816M2yG3PcEAyxeYIBcW7ZsQjlOYqPlHf2c=";
   };
 
   profile = ''

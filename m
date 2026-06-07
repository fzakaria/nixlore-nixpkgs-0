From: "Stephen Brandt" <stephen@stephenbrandt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haguichi: Add missing trailing forward slash to changelog URL to prevent 301 redirect response
Date: Sun, 07 Jun 2026 13:35:51 +0000
Message-ID: <529134.patch.a5354f55e8e9@nixpkgs.nixlore.dev>
In-Reply-To: <529134@nixpkgs.nixlore.dev>
References: <529134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529134/commits/a5354f55e8e9411a4ce08288addd5ce0a119f3ca
X-GitHub-Login: ztefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/haguichi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/haguichi/package.nix b/pkgs/by-name/ha/haguichi/package.nix
index 6454262bb09a..d8e49b9d1453 100644
--- a/pkgs/by-name/ha/haguichi/package.nix
+++ b/pkgs/by-name/ha/haguichi/package.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://haguichi.net/";
     changelog = "https://haguichi.net/news/release${
       lib.strings.replaceStrings [ "." ] [ "" ] finalAttrs.version
-    }";
+    }/";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ OPNA2608 ];

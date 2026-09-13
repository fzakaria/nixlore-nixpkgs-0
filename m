From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remnote: 1.28.9 -> 1.28.21
Date: Sun, 13 Sep 2026 15:59:16 +0000
Message-ID: <562929.patch.f572a13b017b@nixpkgs.nixlore.dev>
In-Reply-To: <562929@nixpkgs.nixlore.dev>
References: <562929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562929/commits/f572a13b017bf804c3ffccb1bb234ecc429d18f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remnote/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/remnote/package.nix b/pkgs/by-name/re/remnote/package.nix
index 2ccd9721b90f..2fad214faa8c 100644
--- a/pkgs/by-name/re/remnote/package.nix
+++ b/pkgs/by-name/re/remnote/package.nix
@@ -8,11 +8,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "remnote";
-  version = "1.28.9";
+  version = "1.28.21";
 
   src = fetchurl {
     url = "https://download2.remnote.io/remnote-desktop2/RemNote-${finalAttrs.version}.AppImage";
-    hash = "sha256-Nv0pH4ZTFNs1Tl0CQ5ebXXxBFWHuhT2787k4UOcYfsI=";
+    hash = "sha256-3R9bxO7+ErH50D9kBHhCVm1db6bq7dXnMAgZy05gSPg=";
   };
 
   nativeBuildInputs = [ makeWrapper ];

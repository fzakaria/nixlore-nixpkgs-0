From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] cddiscid: fix homepage
Date: Sat, 26 Sep 2026 10:23:27 +0000
Message-ID: <567135.patch.21450265c445@nixpkgs.nixlore.dev>
In-Reply-To: <567135@nixpkgs.nixlore.dev>
References: <567135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567135/commits/21450265c44594e91e79f1c46715496c86edcc37
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cddiscid/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cd/cddiscid/package.nix b/pkgs/by-name/cd/cddiscid/package.nix
index e866796f09d5..83c904dfcbc1 100644
--- a/pkgs/by-name/cd/cddiscid/package.nix
+++ b/pkgs/by-name/cd/cddiscid/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
-    homepage = "http://linukz.org/cd-discid.shtml";
+    homepage = "https://github.com/taem/cd-discid";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
     description = "Command-line utility to get CDDB discid information from a CD-ROM disc";

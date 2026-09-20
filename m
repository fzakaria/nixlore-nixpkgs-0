From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] cddiscid: fix homepage
Date: Sun, 20 Sep 2026 03:09:36 +0000
Message-ID: <565116.patch.fa787315aa6f@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/fa787315aa6f5ae8dbe0b84ff8fa3d7b15e2c6f3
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

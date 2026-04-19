From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostscript: use -std=gnu17
Date: Sun, 19 Apr 2026 13:01:11 +0000
Message-ID: <511387.patch.d2648b9aee25@nixpkgs.nixlore.dev>
In-Reply-To: <511387@nixpkgs.nixlore.dev>
References: <511387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511387/commits/d2648b9aee2555d00cda02f465afcadee15bdf77
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghostscript/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gh/ghostscript/package.nix b/pkgs/by-name/gh/ghostscript/package.nix
index cd1c640bad8c..fe7912226952 100644
--- a/pkgs/by-name/gh/ghostscript/package.nix
+++ b/pkgs/by-name/gh/ghostscript/package.nix
@@ -165,6 +165,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   configureFlags = [
+    "CFLAGS=-std=gnu17"
     "--with-system-libtiff"
     "--without-tesseract"
   ]

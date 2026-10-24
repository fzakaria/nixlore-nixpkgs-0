From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] radeontop: add booxter as maintainer
Date: Sat, 24 Oct 2026 05:56:35 +0000
Message-ID: <578179.patch.c95ad62ef3da@nixpkgs.nixlore.dev>
In-Reply-To: <578179@nixpkgs.nixlore.dev>
References: <578179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578179/commits/c95ad62ef3da581e7e859857c9d0af041484e661
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radeontop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ra/radeontop/package.nix b/pkgs/by-name/ra/radeontop/package.nix
index 1a7f199974bf..34ce4ce200e1 100644
--- a/pkgs/by-name/ra/radeontop/package.nix
+++ b/pkgs/by-name/ra/radeontop/package.nix
@@ -61,5 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/clbr/radeontop";
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl3;
+    maintainers = [ lib.maintainers.booxter ];
   };
 })

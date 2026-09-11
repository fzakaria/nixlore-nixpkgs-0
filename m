From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xgeometry-select: mark as unfree due to no license
Date: Fri, 11 Sep 2026 01:20:05 +0000
Message-ID: <562065.patch.e8679f70cb18@nixpkgs.nixlore.dev>
In-Reply-To: <562065@nixpkgs.nixlore.dev>
References: <562065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562065/commits/e8679f70cb189bca646deef1e027287999b166d1
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xg/xgeometry-select/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xg/xgeometry-select/package.nix b/pkgs/by-name/xg/xgeometry-select/package.nix
index 3421e66a2bda..ce1eab26d67b 100644
--- a/pkgs/by-name/xg/xgeometry-select/package.nix
+++ b/pkgs/by-name/xg/xgeometry-select/package.nix
@@ -33,5 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ obadz ];
     platforms = lib.platforms.linux;
     mainProgram = "xgeometry-select";
+    license = lib.licenses.unfree;
   };
 })

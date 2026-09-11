From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grin: add license
Date: Fri, 11 Sep 2026 02:19:23 +0000
Message-ID: <562085.patch.c1c0a2d4c5fb@nixpkgs.nixlore.dev>
In-Reply-To: <562085@nixpkgs.nixlore.dev>
References: <562085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562085/commits/c1c0a2d4c5fb9d5594601ec9ac49a50b37222bc1
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grin/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gr/grin/package.nix b/pkgs/by-name/gr/grin/package.nix
index 4a8e0d7a916f..e4ff5ed6d86e 100644
--- a/pkgs/by-name/gr/grin/package.nix
+++ b/pkgs/by-name/gr/grin/package.nix
@@ -26,5 +26,6 @@ python3Packages.buildPythonApplication {
     description = "Grep program configured the way I like it";
     platforms = lib.platforms.all;
     maintainers = [ lib.maintainers.sjagoe ];
+    license = lib.licenses.bsd3;
   };
 }

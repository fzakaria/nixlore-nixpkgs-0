From: "Leon Klingele" <l.klingele@gridx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bmaptool: enable on darwin
Date: Wed, 02 Dec 2026 09:28:21 +0000
Message-ID: <596518.patch.8991b8b94ff0@nixpkgs.nixlore.dev>
In-Reply-To: <596518@nixpkgs.nixlore.dev>
References: <596518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596518/commits/8991b8b94ff0e89b6c3847f04fb3f55b611572d7
X-GitHub-Login: leonklingele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/bm/bmaptool/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bm/bmaptool/package.nix b/pkgs/by-name/bm/bmaptool/package.nix
index 3a7a7922e976..3ebefe6a9116 100644
--- a/pkgs/by-name/bm/bmaptool/package.nix
+++ b/pkgs/by-name/bm/bmaptool/package.nix
@@ -30,7 +30,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/yoctoproject/bmaptool";
     license = lib.licenses.gpl2Only;
     maintainers = [ ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     mainProgram = "bmaptool";
   };
 })

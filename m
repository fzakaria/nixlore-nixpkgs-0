From: "Alexandru Nechita" <alexandru.italia32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] slacky: expand platform support to linux
Date: Fri, 18 Jul 2025 11:57:42 +0000
Message-ID: <426352.patch.38078d86e0da@nixpkgs.nixlore.dev>
In-Reply-To: <426352@nixpkgs.nixlore.dev>
References: <426352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426352/commits/38078d86e0da122a21be47d1f90c8329d3c76631
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slacky/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sl/slacky/package.nix b/pkgs/by-name/sl/slacky/package.nix
index 860ed7fa0e88..8686481126f0 100644
--- a/pkgs/by-name/sl/slacky/package.nix
+++ b/pkgs/by-name/sl/slacky/package.nix
@@ -71,7 +71,7 @@ buildNpmPackage (finalAttrs: {
     changelog = "https://github.com/andirsun/Slacky/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ awwpotato ];
-    platforms = [ "aarch64-linux" ];
+    platforms = lib.platforms.linux;
     mainProgram = "slacky";
   };
 })

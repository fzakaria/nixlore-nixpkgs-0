From: "J0schu" <joschu.dev@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] autorandr: add j0schu as maintainer
Date: Sun, 18 Oct 2026 17:50:10 +0000
Message-ID: <575683.patch.1e3222509683@nixpkgs.nixlore.dev>
In-Reply-To: <575683@nixpkgs.nixlore.dev>
References: <575683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575683/commits/1e322250968399b95ebaefe06acd5294ce7d229b
X-GitHub-Login: J0schu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autorandr/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/autorandr/package.nix b/pkgs/by-name/au/autorandr/package.nix
index 1508c1726c61..7cbd20c63fd3 100644
--- a/pkgs/by-name/au/autorandr/package.nix
+++ b/pkgs/by-name/au/autorandr/package.nix
@@ -82,7 +82,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/phillipberndt/autorandr/";
     description = "Automatically select a display configuration based on connected devices";
     license = lib.licenses.gpl3Plus;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ j0schu ];
     platforms = lib.platforms.unix;
     mainProgram = "autorandr";
   };

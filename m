From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quartz-wm: add booxter as maintainer
Date: Thu, 19 Feb 2026 00:59:23 +0000
Message-ID: <491935.patch.59db8b663c9c@nixpkgs.nixlore.dev>
In-Reply-To: <491935@nixpkgs.nixlore.dev>
References: <491935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491935/commits/59db8b663c9c0d9936b5ce73372c50540aee1357
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quartz-wm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/quartz-wm/package.nix b/pkgs/by-name/qu/quartz-wm/package.nix
index 0354fc7b4b63..68d373ba102a 100644
--- a/pkgs/by-name/qu/quartz-wm/package.nix
+++ b/pkgs/by-name/qu/quartz-wm/package.nix
@@ -43,7 +43,7 @@ clangStdenv.mkDerivation (finalAttrs: {
   meta = {
     license = lib.licenses.apple-psl20;
     platforms = lib.platforms.darwin;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.booxter ];
     mainProgram = "quartz-wm";
   };
 })

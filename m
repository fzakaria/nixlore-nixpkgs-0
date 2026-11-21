From: "Greaka" <git@greaka.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xwin: add greaka as maintainer
Date: Sat, 21 Nov 2026 01:10:49 +0000
Message-ID: <591111.patch.93aeec163ae2@nixpkgs.nixlore.dev>
In-Reply-To: <591111@nixpkgs.nixlore.dev>
References: <591111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591111/commits/93aeec163ae2d34818aa15ae228d6f6c6e51a08f
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xw/xwin/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xw/xwin/package.nix b/pkgs/by-name/xw/xwin/package.nix
index d3bbc932c81c..ae5214072325 100644
--- a/pkgs/by-name/xw/xwin/package.nix
+++ b/pkgs/by-name/xw/xwin/package.nix
@@ -53,7 +53,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       lib.licenses.mit
       lib.licenses.asl20
     ];
-    maintainers = [ lib.maintainers.eveeifyeve ];
+    maintainers = with lib.maintainers; [
+      eveeifyeve
+      greaka
+    ];
     platforms = with lib.platforms; linux ++ darwin ++ windows;
   };
 })

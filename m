From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.importmagic: fix `meta.license`
Date: Sat, 21 Mar 2026 18:16:20 +0000
Message-ID: <502009.patch.340c068a79d5@nixpkgs.nixlore.dev>
In-Reply-To: <502009@nixpkgs.nixlore.dev>
References: <502009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502009/commits/340c068a79d52bc384d689515170dff9bf61573c
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/alecthomas/importmagic/blob/0.2.0/LICENSE
---
 pkgs/development/python-modules/importmagic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/importmagic/default.nix b/pkgs/development/python-modules/importmagic/default.nix
index 609e65a985a8..73d1ec13ed0a 100644
--- a/pkgs/development/python-modules/importmagic/default.nix
+++ b/pkgs/development/python-modules/importmagic/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
     description = "Python Import Magic - automagically add, remove and manage imports";
     homepage = "https://github.com/alecthomas/importmagic";
     changelog = "https://github.com/alecthomas/importmagic/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.bsd0;
+    license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ onny ];
   };
 })

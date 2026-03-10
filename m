From: =?utf-8?q?R=C3=A9mi_Dupr=C3=A9?= <remi@dupre.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dstask: enable darwin platform
Date: Tue, 10 Mar 2026 12:24:58 +0000
Message-ID: <498527.patch.50ddaa9f6779@nixpkgs.nixlore.dev>
In-Reply-To: <498527@nixpkgs.nixlore.dev>
References: <498527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498527/commits/50ddaa9f6779a3fd493e1d39daab9314568cb451
X-GitHub-Login: remi-dupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dstask/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ds/dstask/package.nix b/pkgs/by-name/ds/dstask/package.nix
index dd3d2bed3b60..527df6306f3f 100644
--- a/pkgs/by-name/ds/dstask/package.nix
+++ b/pkgs/by-name/ds/dstask/package.nix
@@ -40,6 +40,5 @@ buildGoModule (finalAttrs: {
     homepage = finalAttrs.src.meta.homepage;
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ stianlagstad ];
-    platforms = lib.platforms.linux;
   };
 })

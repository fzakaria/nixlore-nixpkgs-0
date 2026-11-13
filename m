From: "Sergey Makarov" <12733495+SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fvwm3: add myself as maintainer
Date: Fri, 13 Nov 2026 23:34:31 +0000
Message-ID: <587893.patch.447cd3355e6b@nixpkgs.nixlore.dev>
In-Reply-To: <587893@nixpkgs.nixlore.dev>
References: <587893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587893/commits/447cd3355e6beee2b53bbe11201dd3675b030c10
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is currently unmaintained. Adding myself as a maintainer
to enable providing updates and other stuff.

Signed-off-by: Sergey Makarov <12733495+SeTSeR@users.noreply.github.com>
---
 pkgs/by-name/fv/fvwm3/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fv/fvwm3/package.nix b/pkgs/by-name/fv/fvwm3/package.nix
index e066fa6306fe..7e9af66bab1e 100644
--- a/pkgs/by-name/fv/fvwm3/package.nix
+++ b/pkgs/by-name/fv/fvwm3/package.nix
@@ -116,7 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     changelog = "https://github.com/fvwmorg/fvwm3/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.smakarov ];
     inherit (libx11.meta) platforms;
   };
 })

From: "Sergey Makarov" <12733495+SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libxext: add myself to maintainers
Date: Fri, 13 Nov 2026 23:34:32 +0000
Message-ID: <587893.patch.cab7e0715f42@nixpkgs.nixlore.dev>
In-Reply-To: <587893@nixpkgs.nixlore.dev>
References: <587893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587893/commits/cab7e0715f42ab58ca80c6d2810c9ae9934efe1c
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a dependency for fvwm3.

Signed-off-by: Sergey Makarov <12733495+SeTSeR@users.noreply.github.com>
---
 pkgs/by-name/li/libxext/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libxext/package.nix b/pkgs/by-name/li/libxext/package.nix
index 879d0c6233d9..e953589c7c74 100644
--- a/pkgs/by-name/li/libxext/package.nix
+++ b/pkgs/by-name/li/libxext/package.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
       mit
       isc
     ];
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.smakarov ];
     pkgConfigModules = [ "xext" ];
     platforms = lib.platforms.unix;
   };

From: "emily-lavender" <emily@foggy.city>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] tic-80: remove unnecessary dependency on nixpkgs fennel
Date: Fri, 09 Oct 2026 07:37:21 +0000
Message-ID: <572037.patch.a40493303dc2@nixpkgs.nixlore.dev>
In-Reply-To: <572037@nixpkgs.nixlore.dev>
References: <572037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572037/commits/a40493303dc2424b9f41f7f751cf0e7e9da071ea
X-GitHub-Login: emily-lavender
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tic-80/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/tic-80/package.nix b/pkgs/by-name/ti/tic-80/package.nix
index 0a90d7f497f5..e91df059eb92 100644
--- a/pkgs/by-name/ti/tic-80/package.nix
+++ b/pkgs/by-name/ti/tic-80/package.nix
@@ -92,7 +92,7 @@ stdenv.mkDerivation {
     giflib
     libpng
     janet
-    (lua5_3_compat.withPackages (ps: [ ps.fennel ]))
+    lua5_3_compat
     quickjs
     SDL2
   ];

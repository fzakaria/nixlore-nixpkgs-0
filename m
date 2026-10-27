From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lobster: remove fgaz from maintainers
Date: Tue, 27 Oct 2026 13:57:36 +0000
Message-ID: <579665.patch.c6d9f01a8829@nixpkgs.nixlore.dev>
In-Reply-To: <579665@nixpkgs.nixlore.dev>
References: <579665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579665/commits/c6d9f01a882963d95eefc56ddd516211e90952f0
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lobster/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/lobster/package.nix b/pkgs/by-name/lo/lobster/package.nix
index 4d6a8b7e1499..0663f64fc355 100644
--- a/pkgs/by-name/lo/lobster/package.nix
+++ b/pkgs/by-name/lo/lobster/package.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
       friendly and terse syntax, by doing most of the heavy lifting for you.
     '';
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ fgaz ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })

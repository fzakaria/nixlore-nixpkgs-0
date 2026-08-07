From: "nasso" <git@nasso.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] csfml_2: allow darwin platforms
Date: Fri, 07 Aug 2026 22:15:39 +0000
Message-ID: <550322.patch.3740bbf54349@nixpkgs.nixlore.dev>
In-Reply-To: <550322@nixpkgs.nixlore.dev>
References: <550322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550322/commits/3740bbf54349e82c11185b9c03c54851ce5f7765
X-GitHub-Login: nasso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csfml_2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cs/csfml_2/package.nix b/pkgs/by-name/cs/csfml_2/package.nix
index 0011871c2bb7..f0f169dc97c0 100644
--- a/pkgs/by-name/cs/csfml_2/package.nix
+++ b/pkgs/by-name/cs/csfml_2/package.nix
@@ -42,6 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = lib.licenses.zlib;
     maintainers = [ lib.maintainers.jpdoyle ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })

From: "Benedikt Peetz" <benedikt.peetz@b-peetz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] landrun: add `bpeetz` as maintainer
Date: Sat, 19 Sep 2026 13:40:41 +0000
Message-ID: <564927.patch.745012f18158@nixpkgs.nixlore.dev>
In-Reply-To: <564927@nixpkgs.nixlore.dev>
References: <564927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564927/commits/745012f1815823f579834a1046859851f26373ea
X-GitHub-Login: bpeetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/landrun/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/landrun/package.nix b/pkgs/by-name/la/landrun/package.nix
index 00c15a6177b8..204b74d96aee 100644
--- a/pkgs/by-name/la/landrun/package.nix
+++ b/pkgs/by-name/la/landrun/package.nix
@@ -103,7 +103,10 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/Zouuup/landrun";
     changelog = "https://github.com/Zouuup/landrun/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Only;
-    maintainers = [ lib.maintainers.fliegendewurst ];
+    maintainers = [
+      lib.maintainers.fliegendewurst
+      lib.maintainers.bpeetz
+    ];
     platforms = lib.platforms.linux;
   };
 })

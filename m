From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbe: 1.2 -> 1.3
Date: Tue, 02 Jun 2026 00:37:43 +0000
Message-ID: <526941.patch.a04e63ed96c0@nixpkgs.nixlore.dev>
In-Reply-To: <526941@nixpkgs.nixlore.dev>
References: <526941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526941/commits/a04e63ed96c0cb6ccb0dc72cad18f96d63914f32
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qb/qbe/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qb/qbe/package.nix b/pkgs/by-name/qb/qbe/package.nix
index 3f9faf258dde..4addfe62db90 100644
--- a/pkgs/by-name/qb/qbe/package.nix
+++ b/pkgs/by-name/qb/qbe/package.nix
@@ -6,11 +6,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "qbe";
-  version = "1.2";
+  version = "1.3";
 
   src = fetchzip {
     url = "https://c9x.me/compile/release/qbe-${finalAttrs.version}.tar.xz";
-    hash = "sha256-UgtJnZF/YtD54OBy9HzGRAEHx5tC9Wo2YcUidGwrv+s=";
+    hash = "sha256-IzHO5GT81G7xwoDVhkvQlDwdQGm1ijpJ+dl+IH1P/1s=";
   };
 
   makeFlags = [

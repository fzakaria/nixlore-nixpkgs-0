From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remnote: 1.29.7 -> 1.30.4
Date: Fri, 20 Nov 2026 10:42:52 +0000
Message-ID: <590805.patch.3d1b317f92e1@nixpkgs.nixlore.dev>
In-Reply-To: <590805@nixpkgs.nixlore.dev>
References: <590805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590805/commits/3d1b317f92e16efd0eb8932b939a38b2d4659b7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remnote/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/remnote/package.nix b/pkgs/by-name/re/remnote/package.nix
index 2a9f5d1593a4..278920573557 100644
--- a/pkgs/by-name/re/remnote/package.nix
+++ b/pkgs/by-name/re/remnote/package.nix
@@ -8,11 +8,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "remnote";
-  version = "1.29.7";
+  version = "1.30.4";
 
   src = fetchurl {
     url = "https://download2.remnote.io/remnote-desktop2/RemNote-${finalAttrs.version}.AppImage";
-    hash = "sha256-ix98EzIq7GEz78FnC2e3uoJHuw3GtwvNhHeacfVtZKg=";
+    hash = "sha256-yJ/awldEV1asz2Xr0BVrSwqiVRoi5dvWmC4R+uIFJ0o=";
   };
 
   nativeBuildInputs = [ makeWrapper ];

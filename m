From: "Catzilla" <11861208+Catzilla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blst: fix incorrect pkg-config flag
Date: Sun, 05 Apr 2026 14:34:59 +0000
Message-ID: <506965.patch.78b7c9497df0@nixpkgs.nixlore.dev>
In-Reply-To: <506965@nixpkgs.nixlore.dev>
References: <506965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506965/commits/78b7c9497df06ce5d6dcc3f91497985d8f355829
X-GitHub-Login: Catzilla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blst/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blst/package.nix b/pkgs/by-name/bl/blst/package.nix
index 95b505c47143..a5a4252d57d3 100644
--- a/pkgs/by-name/bl/blst/package.nix
+++ b/pkgs/by-name/bl/blst/package.nix
@@ -53,8 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
     URL: ${finalAttrs.meta.homepage}
     Version: ${finalAttrs.version}
 
-    Cflags: -I \''${includedir}
-    Libs: -L \''${libdir} -lblst
+    Cflags: -I\''${includedir}
+    Libs: -L\''${libdir} -lblst
     Libs.private:
     EOF
 

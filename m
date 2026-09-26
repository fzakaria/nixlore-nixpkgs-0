From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] clutter: fix homepage
Date: Sat, 26 Sep 2026 10:26:30 +0000
Message-ID: <567139.patch.0d58383cb3d1@nixpkgs.nixlore.dev>
In-Reply-To: <567139@nixpkgs.nixlore.dev>
References: <567139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567139/commits/0d58383cb3d1b2b92a7a9e9013a00e6b0f4e857c
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clutter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/clutter/package.nix b/pkgs/by-name/cl/clutter/package.nix
index 1c2c1ed2876f..b76a8d078031 100644
--- a/pkgs/by-name/cl/clutter/package.nix
+++ b/pkgs/by-name/cl/clutter/package.nix
@@ -109,7 +109,7 @@ stdenv.mkDerivation {
     '';
 
     license = lib.licenses.lgpl2Plus;
-    homepage = "http://www.clutter-project.org/";
+    homepage = "https://gitlab.gnome.org/Archive/clutter";
 
     maintainers = [ ];
     platforms = lib.platforms.unix;

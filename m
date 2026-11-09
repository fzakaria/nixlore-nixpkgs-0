From: "Philipp Middendorf" <philipp.middendorf@desy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystfel: fix hash value for darwin-aarch64
Date: Mon, 09 Nov 2026 13:22:32 +0000
Message-ID: <585453.patch.b1bb79cae619@nixpkgs.nixlore.dev>
In-Reply-To: <585453@nixpkgs.nixlore.dev>
References: <585453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585453/commits/b1bb79cae619721b7589e630f70fbfd9f1a7424d
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crystfel/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/crystfel/package.nix b/pkgs/by-name/cr/crystfel/package.nix
index d6581ae4b8cb..527cfd27fa17 100644
--- a/pkgs/by-name/cr/crystfel/package.nix
+++ b/pkgs/by-name/cr/crystfel/package.nix
@@ -89,7 +89,7 @@ let
             url = "https://www.mrc-lmb.cam.ac.uk/harry/imosflm/ver${
               builtins.replaceStrings [ "." ] [ "" ] version
             }/downloads/imosflm-${version}-osx-64.zip";
-            hash = "sha256-0sXgA3zSIjhy9+zTiv+K/51yZsIgGorMtKVjdRjW+AM=";
+            hash = "sha256-+FxiBmIj7Uzed0lGIkPQdiDfefTnM+ZALaZyASydYP8=";
           }
         else
           fetchurl {

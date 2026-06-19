From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ycm-cmake-modules: 0.18.4 -> 0.18.5
Date: Fri, 19 Jun 2026 20:33:58 +0000
Message-ID: <533418.patch.a0269c6eb19e@nixpkgs.nixlore.dev>
In-Reply-To: <533418@nixpkgs.nixlore.dev>
References: <533418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533418/commits/a0269c6eb19ef10b60f0e01bfd98affd6353ac78
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yc/ycm-cmake-modules/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yc/ycm-cmake-modules/package.nix b/pkgs/by-name/yc/ycm-cmake-modules/package.nix
index db57dbeb40a3..e2da4e96c4f8 100644
--- a/pkgs/by-name/yc/ycm-cmake-modules/package.nix
+++ b/pkgs/by-name/yc/ycm-cmake-modules/package.nix
@@ -8,12 +8,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ycm-cmake-modules";
-  version = "0.18.4";
+  version = "0.18.5";
   src = fetchFromGitHub {
     owner = "robotology";
     repo = "ycm-cmake-modules";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Xmc23r3hmwg9v620KGfUV/s7feJUVVZD1OaT3TAQBBY=";
+    hash = "sha256-ZizhvKKTOpkpjgIbh0JJSBwCh46UZxccjrqg3J1ObTg=";
   };
 
   nativeBuildInputs = [ cmake ];

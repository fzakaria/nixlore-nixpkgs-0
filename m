From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ycm-cmake-modules: 0.18.5 -> 0.18.6
Date: Sat, 25 Jul 2026 04:40:32 +0000
Message-ID: <545495.patch.8b01f0eebc0f@nixpkgs.nixlore.dev>
In-Reply-To: <545495@nixpkgs.nixlore.dev>
References: <545495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545495/commits/8b01f0eebc0fe8527008c7dcdf99c22ff7c79b06
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yc/ycm-cmake-modules/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yc/ycm-cmake-modules/package.nix b/pkgs/by-name/yc/ycm-cmake-modules/package.nix
index e2da4e96c4f8..2d6b861a6b77 100644
--- a/pkgs/by-name/yc/ycm-cmake-modules/package.nix
+++ b/pkgs/by-name/yc/ycm-cmake-modules/package.nix
@@ -8,12 +8,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ycm-cmake-modules";
-  version = "0.18.5";
+  version = "0.18.6";
   src = fetchFromGitHub {
     owner = "robotology";
     repo = "ycm-cmake-modules";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ZizhvKKTOpkpjgIbh0JJSBwCh46UZxccjrqg3J1ObTg=";
+    hash = "sha256-fU9MreKdyWySfBVqiVw0sY1XjpaCuygQE0k/LWPGU7g=";
   };
 
   nativeBuildInputs = [ cmake ];

From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] vapoursynth: remove obsolete darwinMinVersionHook
Date: Sat, 15 Nov 2025 19:34:26 +0000
Message-ID: <462019.patch.b5774e27d5a2@nixpkgs.nixlore.dev>
In-Reply-To: <462019@nixpkgs.nixlore.dev>
References: <462019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462019/commits/b5774e27d5a224d1a851737193473ad1205e8d15
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vapoursynth/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/va/vapoursynth/package.nix b/pkgs/by-name/va/vapoursynth/package.nix
index 1396767e3f7b..b16a2a12cafe 100644
--- a/pkgs/by-name/va/vapoursynth/package.nix
+++ b/pkgs/by-name/va/vapoursynth/package.nix
@@ -13,7 +13,6 @@
   libass,
   python3,
   testers,
-  darwinMinVersionHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -41,9 +40,6 @@ stdenv.mkDerivation rec {
         cython
       ]
     ))
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    (darwinMinVersionHook "13.3")
   ];
 
   enableParallelBuilding = true;

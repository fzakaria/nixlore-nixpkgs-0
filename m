From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mighty-mike: 3.0.2-unstable-2024-04-01 -> 3.0.2-unstable-2025-12-07
Date: Mon, 30 Nov 2026 17:17:57 +0000
Message-ID: <595676.patch.8c65f5594281@nixpkgs.nixlore.dev>
In-Reply-To: <595676@nixpkgs.nixlore.dev>
References: <595676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595676/commits/8c65f55942812fc3b3ab74f01251a695e2a944d1
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/mi/mighty-mike/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mi/mighty-mike/package.nix b/pkgs/by-name/mi/mighty-mike/package.nix
index 7a9dde75e34b..d6d9d9a2873e 100644
--- a/pkgs/by-name/mi/mighty-mike/package.nix
+++ b/pkgs/by-name/mi/mighty-mike/package.nix
@@ -2,34 +2,33 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  SDL2,
   cmake,
   libGL,
   makeWrapper,
+  sdl3,
   unstableGitUpdater,
 }:
 
 stdenv.mkDerivation {
   pname = "mighty-mike";
-  version = "3.0.2-unstable-2024-04-01";
+  version = "3.0.2-unstable-2025-12-07";
 
   src = fetchFromGitHub {
     owner = "jorio";
     repo = "MightyMike";
-    rev = "0a1d6c4c80a90ed6e333651cd0a438ec003cfbe5";
-    hash = "sha256-c7o0Q9KTbJhYOZ2c/V1EdV4ibdR3AnHTCZBManJQzrw=";
+    rev = "fd98a629f7c795b20a6f79b8cf843d8a96a4ebbe";
+    hash = "sha256-ITtKmxZA0i+4xk/Ux1cZtwLRIBjwwBxq259SomDgtzY=";
     fetchSubmodules = true;
   };
 
   nativeBuildInputs = [
-    SDL2
     cmake
     makeWrapper
   ];
 
   buildInputs = [
-    SDL2
     libGL
+    sdl3
   ];
 
   strictDeps = true;

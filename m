From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/25] pulse-visualizer: remove superfluous definition of CMAKE_BUILD_TYPE
Date: Fri, 28 Aug 2026 02:32:39 +0000
Message-ID: <557230.patch.efaa8bb020b3@nixpkgs.nixlore.dev>
In-Reply-To: <557230@nixpkgs.nixlore.dev>
References: <557230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557230/commits/efaa8bb020b30b614b6325c1eb18924de7c20706
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulse-visualizer/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pu/pulse-visualizer/package.nix b/pkgs/by-name/pu/pulse-visualizer/package.nix
index 837ffe06f4df..d82e5c60c723 100644
--- a/pkgs/by-name/pu/pulse-visualizer/package.nix
+++ b/pkgs/by-name/pu/pulse-visualizer/package.nix
@@ -67,7 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-G Ninja"
     "-DCMAKE_CXX_COMPILER=clang++"
     "-DCMAKE_C_COMPILER=clang"
-    "-DCMAKE_BUILD_TYPE=Release"
   ];
 
   meta = {

From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/25] ipu6-camera-hal: remove superfluous definition of CMAKE_BUILD_TYPE
Date: Fri, 28 Aug 2026 02:32:47 +0000
Message-ID: <557230.patch.72619a247c1c@nixpkgs.nixlore.dev>
In-Reply-To: <557230@nixpkgs.nixlore.dev>
References: <557230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557230/commits/72619a247c1c8650cf42ed0691db9358ccbd1108
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipu6-camera-hal/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ip/ipu6-camera-hal/package.nix b/pkgs/by-name/ip/ipu6-camera-hal/package.nix
index a3f379b092ea..a6dd7954f4f1 100644
--- a/pkgs/by-name/ip/ipu6-camera-hal/package.nix
+++ b/pkgs/by-name/ip/ipu6-camera-hal/package.nix
@@ -46,7 +46,6 @@ stdenv.mkDerivation {
   ];
 
   cmakeFlags = [
-    "-DCMAKE_BUILD_TYPE=Release"
     "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"
     "-DCMAKE_INSTALL_LIBDIR=lib"
     "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"

From: "aware70" <7832566+aware70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s2geometry: fix build with abseil-cpp_202407 pin
Date: Fri, 21 Nov 2025 17:37:42 +0000
Message-ID: <463818.patch.8d882e002f30@nixpkgs.nixlore.dev>
In-Reply-To: <463818@nixpkgs.nixlore.dev>
References: <463818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463818/commits/8d882e002f30190219c8a3d44161bb9bce1cf756
X-GitHub-Login: aware70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s2/s2geometry/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/s2/s2geometry/package.nix b/pkgs/by-name/s2/s2geometry/package.nix
index bf3d1ea673f9..1a3c0b2bd395 100644
--- a/pkgs/by-name/s2/s2geometry/package.nix
+++ b/pkgs/by-name/s2/s2geometry/package.nix
@@ -1,5 +1,5 @@
 {
-  abseil-cpp,
+  abseil-cpp_202407,
   cmake,
   fetchFromGitHub,
   stdenv,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   propagatedBuildInputs = [
-    (abseil-cpp.override { inherit cxxStandard; })
+    (abseil-cpp_202407.override { inherit cxxStandard; })
   ];
 
   meta = with lib; {

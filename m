From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/25] orthanc-plugin-dicomweb: remove superfluous definition of CMAKE_BUILD_TYPE
Date: Fri, 28 Aug 2026 02:32:38 +0000
Message-ID: <557230.patch.b014aab32c42@nixpkgs.nixlore.dev>
In-Reply-To: <557230@nixpkgs.nixlore.dev>
References: <557230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557230/commits/b014aab32c4242fb1ed1e223473c56524a87592d
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orthanc-plugin-dicomweb/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/or/orthanc-plugin-dicomweb/package.nix b/pkgs/by-name/or/orthanc-plugin-dicomweb/package.nix
index 65c09c277967..c5705abae3fb 100644
--- a/pkgs/by-name/or/orthanc-plugin-dicomweb/package.nix
+++ b/pkgs/by-name/or/orthanc-plugin-dicomweb/package.nix
@@ -84,7 +84,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    "-DCMAKE_BUILD_TYPE=Release"
     "-DSTATIC_BUILD=OFF"
     "-DORTHANC_FRAMEWORK_SOURCE=system"
     "-DORTHANC_FRAMEWORK_ROOT=${orthanc.framework}/include/orthanc-framework"

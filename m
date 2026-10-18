From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nodtool: 2.0.0-alpha.9 -> 2.0.0-alpha.12
Date: Sun, 18 Oct 2026 14:48:00 +0000
Message-ID: <575629.patch.ca308321ef26@nixpkgs.nixlore.dev>
In-Reply-To: <575629@nixpkgs.nixlore.dev>
References: <575629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575629/commits/ca308321ef26da3ef8f5e17737f77d6dd0ee728f
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nodtool/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/no/nodtool/package.nix b/pkgs/by-name/no/nodtool/package.nix
index 939531f14dd0..7dfea5d441e9 100644
--- a/pkgs/by-name/no/nodtool/package.nix
+++ b/pkgs/by-name/no/nodtool/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nodtool";
-  version = "2.0.0-alpha.9";
+  version = "2.0.0-alpha.12";
 
   src = fetchFromGitHub {
     owner = "encounter";
     repo = "nod";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-beWw+OgF4zCepv/7NQiwXOA8qMwMb8Z3C6icywT+Jr0=";
+    hash = "sha256-15gAlOCYgT7sNKG0FQHh/YnFLi/7YA5wtXGagh/5i/Y=";
   };
 
-  cargoHash = "sha256-+B7mjiCtuxPQ/zSMy8Lw6r5aGB+PVxhRES6zJhD5NAE=";
+  cargoHash = "sha256-AxjCefkC+EQf0WM7bKF7Hn7ToCBTROsowoffxIzLREE=";
 
   nativeBuildInputs = [
     cmake
@@ -56,7 +56,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     set(CMAKE_INSTALL_LIBDIR lib)
     set(CMAKE_INSTALL_INCLUDEDIR include)
     set(CMAKE_INSTALL_BINDIR bin)
-    configure_package_config_file("''${NOD_SOURCE_DIR}/cmake/nodConfig.cmake.in" "''${CMAKE_INSTALL_PREFIX}/lib/cmake/nod/nodConfig.cmake" INSTALL_DESTINATION lib/cmake/nod)
+    configure_package_config_file("''${NOD_SOURCE_DIR}/cmake/nodConfig.cmake.in" "''${CMAKE_INSTALL_PREFIX}/lib/cmake/nod/nodConfig.cmake" INSTALL_DESTINATION lib/cmake/nod PATH_VARS CMAKE_INSTALL_LIBDIR CMAKE_INSTALL_INCLUDEDIR CMAKE_INSTALL_BINDIR)
     write_basic_package_version_file("''${CMAKE_INSTALL_PREFIX}/lib/cmake/nod/nodConfigVersion.cmake" VERSION "''${NOD_VERSION}" COMPATIBILITY AnyNewerVersion)
     EOF
 

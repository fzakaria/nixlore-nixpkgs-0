From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retroarch: upgrade from qt5 to qt6
Date: Thu, 28 Aug 2025 21:39:02 +0000
Message-ID: <438042.patch.cf706cc6fe51@nixpkgs.nixlore.dev>
In-Reply-To: <438042@nixpkgs.nixlore.dev>
References: <438042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438042/commits/cf706cc6fe5169a6ecf0135b6c15664730916ac4
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retroarch-bare/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/retroarch-bare/package.nix b/pkgs/by-name/re/retroarch-bare/package.nix
index 10f22acba898..82bd5f900f7a 100644
--- a/pkgs/by-name/re/retroarch-bare/package.nix
+++ b/pkgs/by-name/re/retroarch-bare/package.nix
@@ -29,7 +29,7 @@
   pipewire,
   pkg-config,
   python3,
-  qt5,
+  qt6,
   SDL2,
   spirv-tools,
   udev,
@@ -69,7 +69,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
-    qt5.wrapQtAppsHook
+    qt6.wrapQtAppsHook
   ]
   ++ lib.optional withWayland wayland
   ++ lib.optional (runtimeLibs != [ ]) makeBinaryWrapper;
@@ -83,7 +83,7 @@ stdenv.mkDerivation rec {
     libxml2
     mbedtls_2
     python3
-    qt5.qtbase
+    qt6.qtbase
     SDL2
     spirv-tools
     zlib

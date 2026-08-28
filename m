From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/25] sview: remove superfluous definition of CMAKE_BUILD_TYPE
Date: Fri, 28 Aug 2026 02:32:26 +0000
Message-ID: <557230.patch.01d76c401a97@nixpkgs.nixlore.dev>
In-Reply-To: <557230@nixpkgs.nixlore.dev>
References: <557230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557230/commits/01d76c401a976ca3224144af7d6b294cc0917c64
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/sview/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sv/sview/package.nix b/pkgs/by-name/sv/sview/package.nix
index 5b5ca6de1f33..e2a83a4014ca 100644
--- a/pkgs/by-name/sv/sview/package.nix
+++ b/pkgs/by-name/sv/sview/package.nix
@@ -46,7 +46,6 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DUSE_UPDATER=OFF"
-    "-DCMAKE_BUILD_TYPE=Release"
     "-DCMAKE_INSTALL_LIBDIR=/lib"
     "-DCMAKE_INSTALL_BINDIR=/bin"
     "-DCMAKE_INSTALL_DATAROOTDIR=/share"

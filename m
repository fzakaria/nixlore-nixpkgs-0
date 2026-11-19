From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmake: 4.5.0 -> 4.5.1
Date: Thu, 19 Nov 2026 21:18:01 +0000
Message-ID: <590607.patch.a5f53329bd7a@nixpkgs.nixlore.dev>
In-Reply-To: <590607@nixpkgs.nixlore.dev>
References: <590607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590607/commits/a5f53329bd7a80eecbf7ad2b2a2d7d93b75b3f89
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://cmake.org/cmake/help/v4.5/release/4.5.html#id1

diff: https://github.com/Kitware/CMake/compare/v4.5.0...v4.5.1
---
 pkgs/by-name/cm/cmake/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index c57e4297060f..a6a3d9a4b359 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -52,11 +52,11 @@ stdenv.mkDerivation (finalAttrs: {
     + lib.optionalString isMinimalBuild "-minimal"
     + lib.optionalString cursesUI "-cursesUI"
     + lib.optionalString qt5UI "-qt5UI";
-  version = "4.5.0";
+  version = "4.5.1";
 
   src = fetchurl {
     url = "https://cmake.org/files/v${lib.versions.majorMinor finalAttrs.version}/cmake-${finalAttrs.version}.tar.gz";
-    hash = "sha256-QkNS1hM+hFXgINp4cAjo3GersYggrzUyVyqzVlfkkhM=";
+    hash = "sha256-p5vzPL4FaG/fecK7vP5ejmKtFtPVQPpzfL7f7tQftp4=";
   };
 
   patches = [

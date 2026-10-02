From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmake: 4.4.3 -> 4.4.4
Date: Fri, 02 Oct 2026 20:00:28 +0000
Message-ID: <569563.patch.a3d396075051@nixpkgs.nixlore.dev>
In-Reply-To: <569563@nixpkgs.nixlore.dev>
References: <569563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569563/commits/a3d396075051a2720b56d416912f05150341f3ce
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://cmake.org/cmake/help/v4.4/release/4.4.html#id4

diff: https://github.com/Kitware/CMake/compare/v4.4.3...v4.4.4
---
 pkgs/by-name/cm/cmake/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index 8d5908b8f5b8..a1c9d0035368 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -52,11 +52,11 @@ stdenv.mkDerivation (finalAttrs: {
     + lib.optionalString isMinimalBuild "-minimal"
     + lib.optionalString cursesUI "-cursesUI"
     + lib.optionalString qt5UI "-qt5UI";
-  version = "4.4.3";
+  version = "4.4.4";
 
   src = fetchurl {
     url = "https://cmake.org/files/v${lib.versions.majorMinor finalAttrs.version}/cmake-${finalAttrs.version}.tar.gz";
-    hash = "sha256-xGQAYYtPHytDUH8k+yLzroMMNBbPI7d24W4dQTqokvA=";
+    hash = "sha256-vSTDDYCndEroS4Rf8IDMhFOwbGIu8BBmVkEI6c78RM8=";
   };
 
   patches = [

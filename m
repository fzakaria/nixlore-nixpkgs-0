From: "Jennifer Graul" <jgraul@relaix.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fastnetmon-advanced: 2.0.380 -> 2.0.383
Date: Fri, 07 Aug 2026 08:03:21 +0000
Message-ID: <550109.patch.391eca805fa0@nixpkgs.nixlore.dev>
In-Reply-To: <550109@nixpkgs.nixlore.dev>
References: <550109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550109/commits/391eca805fa0088f867771355cda23c38904ef15
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7cc1fda1f6007cdfc2cc76c6659cd9b53cd7ba5b)
---
 pkgs/by-name/fa/fastnetmon-advanced/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fa/fastnetmon-advanced/package.nix b/pkgs/by-name/fa/fastnetmon-advanced/package.nix
index e19e5820bc3b..6e625f567ade 100644
--- a/pkgs/by-name/fa/fastnetmon-advanced/package.nix
+++ b/pkgs/by-name/fa/fastnetmon-advanced/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation rec {
   pname = "fastnetmon-advanced";
-  version = "2.0.380";
+  version = "2.0.383";
 
   src = fetchurl {
-    url = "https://repo.fastnetmon.com/fastnetmon_ubuntu_noble/pool/fastnetmon/f/fastnetmon/fastnetmon_${version}_amd64.deb";
-    hash = "sha256-4hCrDaFat0kEbyzKg6nHdV+LlqCBYYJEojyvXyPYKD0=";
+    url = "https://noble.ubuntu.repo.fastnetmon.com/pool/stable/f/fa/fastnetmon_${version}_amd64.deb";
+    hash = "sha256-n43LDnkk5cMvnfbHc8MtR+zmQok7DEbUwR0ZeHOq2UY=";
   };
 
   nativeBuildInputs = [
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     tar xf data.tar.xz
 
     # unused libraries, which have additional dependencies
-    rm opt/fastnetmon/libraries/gcc1210/lib/libgccjit.so*
+    rm opt/fastnetmon/libraries/gcc1610/lib/libgccjit.so*
   '';
 
   installPhase = ''

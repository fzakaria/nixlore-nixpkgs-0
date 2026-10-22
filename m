From: "Jennifer Graul" <jgraul@relaix.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastnetmon-advanced: 2.0.383 -> 2.0.284
Date: Thu, 22 Oct 2026 15:15:14 +0000
Message-ID: <577418.patch.9a711070a3db@nixpkgs.nixlore.dev>
In-Reply-To: <577418@nixpkgs.nixlore.dev>
References: <577418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577418/commits/9a711070a3dbb0d654f6892c9ad495a97b01ddc3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e6b8f7787d3ff1675a6a6717acac073db2d7958c)
---
 pkgs/by-name/fa/fastnetmon-advanced/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fastnetmon-advanced/package.nix b/pkgs/by-name/fa/fastnetmon-advanced/package.nix
index 720ff4c03852..d44aef813ca3 100644
--- a/pkgs/by-name/fa/fastnetmon-advanced/package.nix
+++ b/pkgs/by-name/fa/fastnetmon-advanced/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation rec {
   pname = "fastnetmon-advanced";
-  version = "2.0.383";
+  version = "2.0.384";
 
   src = fetchurl {
     url = "https://noble.ubuntu.repo.fastnetmon.com/pool/stable/f/fa/fastnetmon_${version}_amd64.deb";
-    hash = "sha256-n43LDnkk5cMvnfbHc8MtR+zmQok7DEbUwR0ZeHOq2UY=";
+    hash = "sha256-UiV1kUuYD2gynYqMQXTYFuY0IILAYl5FA0DNAxMUFbQ=";
   };
 
   nativeBuildInputs = [

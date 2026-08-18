From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libevdev: 1.13.6 -> 1.14.0
Date: Tue, 18 Aug 2026 12:27:20 +0000
Message-ID: <553901.patch.301dabb2bd9b@nixpkgs.nixlore.dev>
In-Reply-To: <553901@nixpkgs.nixlore.dev>
References: <553901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553901/commits/301dabb2bd9bdb291eb90850f2c74c42830eb8c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libevdev/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libevdev/package.nix b/pkgs/by-name/li/libevdev/package.nix
index d2d0e082eba3..9efc1401a52c 100644
--- a/pkgs/by-name/li/libevdev/package.nix
+++ b/pkgs/by-name/li/libevdev/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libevdev";
-  version = "1.13.6";
+  version = "1.14.0";
 
   src = fetchurl {
     url = "https://www.freedesktop.org/software/libevdev/libevdev-${finalAttrs.version}.tar.xz";
-    hash = "sha256-c/IV7MvYIz9BRzesBryiaH5nxEuX0tdXYJGqlxhVERA=";
+    hash = "sha256-WglmxxEGSGZZg4SLrWlsesumFKIWDShl1TU5cQEAczI=";
   };
 
   nativeBuildInputs = [

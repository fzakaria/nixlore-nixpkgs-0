From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcursor-viewer: 0-unstable-2026-01-27 -> 0-unstable-2026-07-26
Date: Tue, 04 Aug 2026 03:57:28 +0000
Message-ID: <549015.patch.61905ff31003@nixpkgs.nixlore.dev>
In-Reply-To: <549015@nixpkgs.nixlore.dev>
References: <549015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549015/commits/61905ff31003701ea017939e2fc824a1ed204e3c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcursor-viewer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xc/xcursor-viewer/package.nix b/pkgs/by-name/xc/xcursor-viewer/package.nix
index c19863380f03..e57d39d76a6e 100644
--- a/pkgs/by-name/xc/xcursor-viewer/package.nix
+++ b/pkgs/by-name/xc/xcursor-viewer/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "xcursor-viewer";
-  version = "0-unstable-2026-01-27";
+  version = "0-unstable-2026-07-26";
 
   src = fetchFromGitHub {
     owner = "drizt";
     repo = "xcursor-viewer";
-    rev = "f53e1d261458e84b0f76fb587af560841c413087";
-    hash = "sha256-fWkjcXmtU51AQOTK1nLx7Kw9kQtQhUz9EVtAAVX0WEg=";
+    rev = "7ce7c1bbcfbc5543f4965e59e6ce496098319aeb";
+    hash = "sha256-e0FOkbPqkgZMxNHAosiORQv90sktQWIhMl96gZZrLoA=";
   };
 
   nativeBuildInputs = [

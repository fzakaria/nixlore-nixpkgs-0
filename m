From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] log4cxx: 1.6.1 -> 1.7.0
Date: Sun, 12 Apr 2026 19:57:18 +0000
Message-ID: <509357.patch.375e8057598f@nixpkgs.nixlore.dev>
In-Reply-To: <509357@nixpkgs.nixlore.dev>
References: <509357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509357/commits/375e8057598f4512b10d0435c7399a90e39b6f73
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3576826ca1b68f4c04d2bace5ae06bba85e2f696)
---
 pkgs/by-name/lo/log4cxx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/log4cxx/package.nix b/pkgs/by-name/lo/log4cxx/package.nix
index c124850eaa9b..5d5dbd12683a 100644
--- a/pkgs/by-name/lo/log4cxx/package.nix
+++ b/pkgs/by-name/lo/log4cxx/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation rec {
   pname = "log4cxx";
-  version = "1.6.1";
+  version = "1.7.0";
 
   src = fetchurl {
     url = "mirror://apache/logging/log4cxx/${version}/apache-log4cxx-${version}.tar.gz";
-    hash = "sha256-GHyFg29bLyf7Ho13x/Hyk5cl8fZJi3QrDdVpujCWX9I=";
+    hash = "sha256-uUP/FwOT5M44GrTEkUOWEnv01E+4vR8OXvhFPzxNNkw=";
   };
 
   postPatch = ''

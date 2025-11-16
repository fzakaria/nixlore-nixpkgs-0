From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openloco: pin fmt version
Date: Sun, 16 Nov 2025 19:31:26 +0000
Message-ID: <462336.patch.73ebb186c4ba@nixpkgs.nixlore.dev>
In-Reply-To: <462336@nixpkgs.nixlore.dev>
References: <462336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462336/commits/73ebb186c4ba8c9cb20a4bba2e83af7f151ceb0e
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build with latest (fmt_12); pinning to fmt_11.
---
 pkgs/games/openloco/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/openloco/default.nix b/pkgs/games/openloco/default.nix
index c8a15981ff85..613ccd32269f 100644
--- a/pkgs/games/openloco/default.nix
+++ b/pkgs/games/openloco/default.nix
@@ -10,7 +10,7 @@
   openal,
   pkg-config,
   yaml-cpp,
-  fmt,
+  fmt_11,
   xorg,
 }:
 let
@@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
     libzip
     openal
     yaml-cpp
-    fmt
+    fmt_11
     xorg.libX11
   ];
 

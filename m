From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentrack: 2026.1.0-unstable-2026-06-08 -> 2026.1.0-unstable-2026-06-18
Date: Sun, 21 Jun 2026 04:18:51 +0000
Message-ID: <533817.patch.13e5d6a829ef@nixpkgs.nixlore.dev>
In-Reply-To: <533817@nixpkgs.nixlore.dev>
References: <533817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533817/commits/13e5d6a829ef1280319bcbf2687a9fdfcacf2efa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentrack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
index 806e08afb4d3..82c30a621bb4 100644
--- a/pkgs/by-name/op/opentrack/package.nix
+++ b/pkgs/by-name/op/opentrack/package.nix
@@ -23,13 +23,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentrack";
-  version = "2026.1.0-unstable-2026-06-08";
+  version = "2026.1.0-unstable-2026-06-18";
 
   src = fetchFromGitHub {
     owner = "opentrack";
     repo = "opentrack";
-    rev = "2a6f10fec50940125d2409b151cf05eeb58cebfe";
-    hash = "sha256-p3Sy/JVa8LFNyF/SUVLrUsPebaOMZe0cSC8Lo6R/kMQ=";
+    rev = "3661aa28bb9489a798d9c42eb1c0ccf30876c848";
+    hash = "sha256-CClUz8g/fSL+NZzikKZuZx4pZsGhIdH70ax6clSG2xk=";
   };
 
   aruco = callPackage ./aruco.nix { };

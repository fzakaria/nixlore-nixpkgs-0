From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentrack: 2026.1.0-unstable-2026-03-05 -> 2026.1.0-unstable-2026-03-16
Date: Wed, 18 Mar 2026 02:38:40 +0000
Message-ID: <500905.patch.543eba37e5be@nixpkgs.nixlore.dev>
In-Reply-To: <500905@nixpkgs.nixlore.dev>
References: <500905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500905/commits/543eba37e5bea20803006b377322a064c96a8d19
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentrack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
index 69114e570ae3..0b42ecc0d5c4 100644
--- a/pkgs/by-name/op/opentrack/package.nix
+++ b/pkgs/by-name/op/opentrack/package.nix
@@ -23,13 +23,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentrack";
-  version = "2026.1.0-unstable-2026-03-05";
+  version = "2026.1.0-unstable-2026-03-16";
 
   src = fetchFromGitHub {
     owner = "opentrack";
     repo = "opentrack";
-    rev = "0c6cb21e2eb59739791e9e6f59f9eabc64085181";
-    hash = "sha256-U2kCZl7jpg2srsp82nNGhdeVA6sfwU5jZS9TPG5wE/U=";
+    rev = "1432fee95d7c7f7b44384d2cd007dae96ea8df56";
+    hash = "sha256-/EhKoApMOS0+G/TDO9r7tfPVd7pKXLGZxdAGZUIcSTw=";
   };
 
   aruco = callPackage ./aruco.nix { };

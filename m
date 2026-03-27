From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentrack: 2026.1.0-unstable-2026-03-16 -> 2026.1.0-unstable-2026-03-25
Date: Fri, 27 Mar 2026 01:51:21 +0000
Message-ID: <503921.patch.3611f04f447a@nixpkgs.nixlore.dev>
In-Reply-To: <503921@nixpkgs.nixlore.dev>
References: <503921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503921/commits/3611f04f447ae66912ecc010e3b6e959b77dcdc8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentrack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
index 0b42ecc0d5c4..1f96d2de2acc 100644
--- a/pkgs/by-name/op/opentrack/package.nix
+++ b/pkgs/by-name/op/opentrack/package.nix
@@ -23,13 +23,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentrack";
-  version = "2026.1.0-unstable-2026-03-16";
+  version = "2026.1.0-unstable-2026-03-25";
 
   src = fetchFromGitHub {
     owner = "opentrack";
     repo = "opentrack";
-    rev = "1432fee95d7c7f7b44384d2cd007dae96ea8df56";
-    hash = "sha256-/EhKoApMOS0+G/TDO9r7tfPVd7pKXLGZxdAGZUIcSTw=";
+    rev = "ffd7eb0fab60b9c0b9998fb84e3c8653afdd573f";
+    hash = "sha256-ABvggZ53l8PNunFFOYLgpRliM0naz2o+YqKYbA1vd3s=";
   };
 
   aruco = callPackage ./aruco.nix { };

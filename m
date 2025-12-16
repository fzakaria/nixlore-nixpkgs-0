From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentrack: 2024.1.1-unstable-2025-12-07 -> 2024.1.1-unstable-2025-12-16
Date: Tue, 16 Dec 2025 21:18:38 +0000
Message-ID: <471462.patch.27fa2ed595b9@nixpkgs.nixlore.dev>
In-Reply-To: <471462@nixpkgs.nixlore.dev>
References: <471462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471462/commits/27fa2ed595b9f52300aa05769deda9e335da1b0a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentrack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
index 20f36938940b..0c2505e5dfbe 100644
--- a/pkgs/by-name/op/opentrack/package.nix
+++ b/pkgs/by-name/op/opentrack/package.nix
@@ -22,13 +22,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentrack";
-  version = "2024.1.1-unstable-2025-12-07";
+  version = "2024.1.1-unstable-2025-12-16";
 
   src = fetchFromGitHub {
     owner = "opentrack";
     repo = "opentrack";
-    rev = "c21375c5bbe2cb562cc3232ace8bcf068e70fedf";
-    hash = "sha256-KEdFMDic/C1JgDP0UYODi7FD3bxgj5h3OaWwp8rQp7E=";
+    rev = "32273718b42b80973671ed1883ff74645cf83ca0";
+    hash = "sha256-bNhMtxPL0VxpSP7/rYs5dCAAR1EKuBwfDggHo0OZOnA=";
   };
 
   aruco = callPackage ./aruco.nix { };

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentrack: 2024.1.1-unstable-2025-12-16 -> 2026.1.0-unstable-2026-01-03
Date: Mon, 05 Jan 2026 02:25:51 +0000
Message-ID: <477017.patch.c1e21470a9eb@nixpkgs.nixlore.dev>
In-Reply-To: <477017@nixpkgs.nixlore.dev>
References: <477017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477017/commits/c1e21470a9eba6a6d9ed317644d970707e81d6a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentrack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
index 0c2505e5dfbe..ff563f2c97bb 100644
--- a/pkgs/by-name/op/opentrack/package.nix
+++ b/pkgs/by-name/op/opentrack/package.nix
@@ -22,13 +22,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentrack";
-  version = "2024.1.1-unstable-2025-12-16";
+  version = "2026.1.0-unstable-2026-01-03";
 
   src = fetchFromGitHub {
     owner = "opentrack";
     repo = "opentrack";
-    rev = "32273718b42b80973671ed1883ff74645cf83ca0";
-    hash = "sha256-bNhMtxPL0VxpSP7/rYs5dCAAR1EKuBwfDggHo0OZOnA=";
+    rev = "0779d3ce9da19d46919e909d0a1a252d67122db9";
+    hash = "sha256-n7XCNNXgfwU4q27Q7ss9tgc2Z/tmzcRxUP4chwpPN38=";
   };
 
   aruco = callPackage ./aruco.nix { };

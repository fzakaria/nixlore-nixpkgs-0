From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jsonplaceholder: 0-unstable-2021-06-14 -> 0.3.3-unstable-2021-06-14
Date: Thu, 06 Nov 2025 12:44:54 +0000
Message-ID: <459136.patch.2c12d231fd5a@nixpkgs.nixlore.dev>
In-Reply-To: <459136@nixpkgs.nixlore.dev>
References: <459136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459136/commits/2c12d231fd5a6a3ac7f1991cf0f28c3849f7e1f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsonplaceholder/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/js/jsonplaceholder/package.nix b/pkgs/by-name/js/jsonplaceholder/package.nix
index 5036c9006bd9..63b034436f34 100644
--- a/pkgs/by-name/js/jsonplaceholder/package.nix
+++ b/pkgs/by-name/js/jsonplaceholder/package.nix
@@ -9,13 +9,13 @@
 
 buildNpmPackage {
   pname = "jsonplaceholder";
-  version = "0-unstable-2021-06-14";
+  version = "0.3.3-unstable-2021-06-14";
 
   src = fetchFromGitHub {
     owner = "typicode";
     repo = "jsonplaceholder";
     rev = "7ae4432ac3f60e7226a899c25e04826207d07098";
-    hash = "sha256-b+p1bByq0oRj3zqVsFFoXFR2ydrbZqWwJdVIaXEmQwQ";
+    hash = "sha256-b+p1bByq0oRj3zqVsFFoXFR2ydrbZqWwJdVIaXEmQwQ=";
   };
 
   npmDepsHash = "sha256-x+EN33CQE4ga9T0V4oJRPkELT8x4WbNIsQmvyW+hHi8=";

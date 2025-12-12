From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyglet: 2.1.16 -> 3.0.dev13
Date: Fri, 12 Dec 2025 13:10:27 +0000
Message-ID: <470144.patch.98ee8aa7f73e@nixpkgs.nixlore.dev>
In-Reply-To: <470144@nixpkgs.nixlore.dev>
References: <470144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470144/commits/98ee8aa7f73e7192195cf1062b5802e2e41921e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyglet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyglet/default.nix b/pkgs/development/python-modules/pyglet/default.nix
index 1abfb430ad53..cf2d851154f3 100644
--- a/pkgs/development/python-modules/pyglet/default.nix
+++ b/pkgs/development/python-modules/pyglet/default.nix
@@ -28,7 +28,7 @@
 }:
 
 buildPythonPackage rec {
-  version = "2.1.16";
+  version = "3.0.dev13";
   pname = "pyglet";
   pyproject = true;
 
@@ -36,7 +36,7 @@ buildPythonPackage rec {
     owner = "pyglet";
     repo = "pyglet";
     tag = "v${version}";
-    hash = "sha256-Wnpl2sqaK4AX6v70OjA10B9vMXQoC5QU1BP0UkYnJmU=";
+    hash = "sha256-yIXuq5sbcKrX6nC+MafGCWPDMjwIYKiryn1AHwodWrU=";
   };
 
   # find_library doesn't reliably work with nix (https://github.com/NixOS/nixpkgs/issues/7307).

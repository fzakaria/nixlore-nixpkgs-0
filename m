From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.graph-tool: unpin boost
Date: Mon, 05 Oct 2026 21:17:32 +0000
Message-ID: <570634.patch.07f7a09697f9@nixpkgs.nixlore.dev>
In-Reply-To: <570634@nixpkgs.nixlore.dev>
References: <570634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570634/commits/07f7a09697f9ed23b290fd498512f5f638adac00
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/graph-tool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/graph-tool/default.nix b/pkgs/development/python-modules/graph-tool/default.nix
index bda4326bfab5..a8339334d7b9 100644
--- a/pkgs/development/python-modules/graph-tool/default.nix
+++ b/pkgs/development/python-modules/graph-tool/default.nix
@@ -4,7 +4,7 @@
   fetchurl,
   stdenv,
 
-  boost191,
+  boost,
   cairomm_1_16,
   cgal,
   expat,
@@ -28,7 +28,7 @@
 }:
 
 let
-  boost' = boost191.override {
+  boost' = boost.override {
     enablePython = true;
     inherit python;
   };

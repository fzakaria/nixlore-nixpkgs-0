From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: 0-unstable-2026-01-04 -> 0-unstable-2026-01-11
Date: Sun, 11 Jan 2026 06:50:01 +0000
Message-ID: <478943.patch.8fb5d4424828@nixpkgs.nixlore.dev>
In-Reply-To: <478943@nixpkgs.nixlore.dev>
References: <478943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478943/commits/8fb5d4424828bdd31d4bfdd0aa207d3fd9cfdda4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index 14113989e9ee..19f547dacb4f 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -9,12 +9,12 @@
 }:
 let
   pname = "models-dev";
-  version = "0-unstable-2026-01-04";
+  version = "0-unstable-2026-01-11";
   src = fetchFromGitHub {
     owner = "anomalyco";
     repo = "models.dev";
-    rev = "65b43b44c1aefb37483a03f1859f10f6718b7b31";
-    hash = "sha256-yh1OeKZ1JBR6Z1+ebCvdssjy2bBGgo1KNQFmVkycM7E=";
+    rev = "5771ec68d0d780820d7bdf94671db72bb78a29e2";
+    hash = "sha256-+S7TqNGSS4cZ3b8NEt+2o34cw8sCTXcHlL3d5vsuOWU=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {

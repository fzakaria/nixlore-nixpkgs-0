From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinyalsa: 2.0.0-unstable-2026-10-14 -> 2.0.0-unstable-2026-10-23
Date: Fri, 30 Oct 2026 12:02:30 +0000
Message-ID: <580954.patch.e1a5c7ae90f0@nixpkgs.nixlore.dev>
In-Reply-To: <580954@nixpkgs.nixlore.dev>
References: <580954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580954/commits/e1a5c7ae90f093ee3d8c5ab902ef6258ffb10e52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinyalsa/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/tinyalsa/package.nix b/pkgs/by-name/ti/tinyalsa/package.nix
index fc4a2c64aa37..cad209986b4b 100644
--- a/pkgs/by-name/ti/tinyalsa/package.nix
+++ b/pkgs/by-name/ti/tinyalsa/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tinyalsa";
-  version = "2.0.0-unstable-2026-10-14";
+  version = "2.0.0-unstable-2026-10-23";
 
   src = fetchFromGitHub {
     owner = "tinyalsa";
     repo = "tinyalsa";
-    rev = "bbdba1e208f402c5b7d5cb3d42307a3db9f6bb1c";
-    hash = "sha256-WREUx5QCNsY0ovuwVDrJzuNWQFYzKP6n7+QTTiGlLLY=";
+    rev = "a7cd26a17fe2add2ff38d2f281ed0b919187a068";
+    hash = "sha256-B2u9xjH3oHb5zrQyyKVUK86hx1Voq+AxdVP4n9ZYerg=";
   };
 
   separateDebugInfo = true;

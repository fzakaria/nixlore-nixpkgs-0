From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/32] python3Packages.tmodbus: 0.6.1 -> 0.6.2
Date: Sun, 06 Sep 2026 01:28:46 +0000
Message-ID: <560380.patch.2545ff45c6b5@nixpkgs.nixlore.dev>
In-Reply-To: <560380@nixpkgs.nixlore.dev>
References: <560380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560380/commits/2545ff45c6b595502d578526f0dfed3ed46e366a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wlcrs/tmodbus/compare/v0.6.1...v0.6.2

Changelog: https://github.com/wlcrs/tmodbus/releases/tag/v0.6.2
---
 pkgs/development/python-modules/tmodbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tmodbus/default.nix b/pkgs/development/python-modules/tmodbus/default.nix
index d9a9a90b5712..39252874b342 100644
--- a/pkgs/development/python-modules/tmodbus/default.nix
+++ b/pkgs/development/python-modules/tmodbus/default.nix
@@ -15,13 +15,13 @@
 }:
 
 let
-  version = "0.6.1";
+  version = "0.6.2";
 
   src = fetchFromGitHub {
     owner = "wlcrs";
     repo = "tmodbus";
     tag = "v${version}";
-    hash = "sha256-j1Nv2YI4q7HL3SHCCPfDPF+CC3NFZ0RCSI9p3bwJoN0=";
+    hash = "sha256-VqIke5S7x5Qm9dsk7/e8jqNYA1PQ7akdJVbXt0lcIC8=";
   };
 
   rmodbus-server = rustPlatform.buildRustPackage (finalAttrs: {

From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/93] python3Packages.tmodbus: 0.5.1 -> 0.6.1
Date: Wed, 02 Sep 2026 20:39:59 +0000
Message-ID: <559280.patch.bc3e14ae92e4@nixpkgs.nixlore.dev>
In-Reply-To: <559280@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280/commits/bc3e14ae92e4ab79e3a218471240b8e7917f9d3d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wlcrs/tmodbus/compare/v0.5.1...v0.6.1

Changelog: https://github.com/wlcrs/tmodbus/releases/tag/v0.6.1
---
 pkgs/development/python-modules/tmodbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tmodbus/default.nix b/pkgs/development/python-modules/tmodbus/default.nix
index c9ec718ee8c5..d9a9a90b5712 100644
--- a/pkgs/development/python-modules/tmodbus/default.nix
+++ b/pkgs/development/python-modules/tmodbus/default.nix
@@ -15,13 +15,13 @@
 }:
 
 let
-  version = "0.5.1";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "wlcrs";
     repo = "tmodbus";
     tag = "v${version}";
-    hash = "sha256-wBFIEgwzIC7eCzZpMXxwQY384XImTKL16qJ89OgEobc=";
+    hash = "sha256-j1Nv2YI4q7HL3SHCCPfDPF+CC3NFZ0RCSI9p3bwJoN0=";
   };
 
   rmodbus-server = rustPlatform.buildRustPackage (finalAttrs: {

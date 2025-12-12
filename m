From: "Sebastian Neubauer" <Sebastian.Neubauer@amd.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rgp: 2.6 -> 2.6.1
Date: Fri, 12 Dec 2025 12:06:40 +0000
Message-ID: <470127.patch.6727c7b1a956@nixpkgs.nixlore.dev>
In-Reply-To: <470127@nixpkgs.nixlore.dev>
References: <470127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470127/commits/6727c7b1a9560c94cfe80c7143c40eba1258fa56
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rgp/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rgp/default.nix b/pkgs/development/tools/rgp/default.nix
index 2f73ea910a23..3c63a8ace6fc 100644
--- a/pkgs/development/tools/rgp/default.nix
+++ b/pkgs/development/tools/rgp/default.nix
@@ -24,18 +24,19 @@
   wayland,
   xcbutil,
   zlib,
+  zstd,
 }:
 
 let
-  buildNum = "2025-10-29-1732";
+  buildNum = "2025-12-08-1746";
 in
 stdenv.mkDerivation {
   pname = "rgp";
-  version = "2.6";
+  version = "2.6.1";
 
   src = fetchurl {
     url = "https://gpuopen.com/download/RadeonDeveloperToolSuite-${buildNum}.tgz";
-    hash = "sha256-iqdfVAG0ARPfjkJEtX7v2hpDnf3k60nAvQ+AZzcFnBM=";
+    hash = "sha256-rfFZPA8DzgP5axSHToEBvhRTgWAejn/z0WlLMectya0=";
   };
 
   nativeBuildInputs = [
@@ -64,6 +65,7 @@ stdenv.mkDerivation {
     wayland
     xcbutil
     zlib
+    zstd
   ];
 
   installPhase = ''

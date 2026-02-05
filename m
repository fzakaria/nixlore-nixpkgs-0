From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/31] various: rename references from libXvMC to libxvmc
Date: Thu, 05 Feb 2026 21:16:19 +0000
Message-ID: <487427.patch.da8719990043@nixpkgs.nixlore.dev>
In-Reply-To: <487427@nixpkgs.nixlore.dev>
References: <487427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487427/commits/da871999004309b4d75ace8d7553ffe9ca257bfc
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/video/mythtv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/mythtv/default.nix b/pkgs/applications/video/mythtv/default.nix
index 60e2d05ecbd9..34bdd488251b 100644
--- a/pkgs/applications/video/mythtv/default.nix
+++ b/pkgs/applications/video/mythtv/default.nix
@@ -22,7 +22,7 @@
   libx11,
   libXv,
   libxrandr,
-  libXvMC,
+  libxvmc,
   libxinerama,
   libXxf86vm,
   libxmu,
@@ -78,7 +78,7 @@ stdenv.mkDerivation rec {
     libx11
     libXv
     libxrandr
-    libXvMC
+    libxvmc
     libxmu
     libxinerama
     libXxf86vm

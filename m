From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] plakar: buildGo125Module -> buildGoModule
Date: Thu, 27 Aug 2026 19:19:17 +0000
Message-ID: <557134.patch.5a029715b5b5@nixpkgs.nixlore.dev>
In-Reply-To: <557134@nixpkgs.nixlore.dev>
References: <557134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557134/commits/5a029715b5b5046aa910ce3d316f3c73b4a0e433
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

plakar appears to build fine with this unpinned. originally pinned in
eef498afbdc4e59247ae5978e67763d6ea2aae51.
---
 pkgs/by-name/pl/plakar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plakar/package.nix b/pkgs/by-name/pl/plakar/package.nix
index ff0ac14ed80b..ff77dff12911 100644
--- a/pkgs/by-name/pl/plakar/package.nix
+++ b/pkgs/by-name/pl/plakar/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  buildGo125Module,
+  buildGoModule,
   fetchFromGitHub,
   fetchpatch,
   installShellFiles,
@@ -9,7 +9,7 @@
   fuse3,
 }:
 
-buildGo125Module (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "plakar";
   version = "1.1.4";
 

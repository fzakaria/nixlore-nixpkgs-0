From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphite: 0-unstable-2026-10-05 -> 0-unstable-2026-10-17
Date: Sat, 17 Oct 2026 17:13:59 +0000
Message-ID: <575335.patch.6a6874f813a3@nixpkgs.nixlore.dev>
In-Reply-To: <575335@nixpkgs.nixlore.dev>
References: <575335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575335/commits/6a6874f813a365780fa3f1aa8cfc7070ae1f91e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphite/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gr/graphite/package.nix b/pkgs/by-name/gr/graphite/package.nix
index 827fa7c4e7f0..38dcc61ad444 100644
--- a/pkgs/by-name/gr/graphite/package.nix
+++ b/pkgs/by-name/gr/graphite/package.nix
@@ -29,16 +29,16 @@
 }:
 
 let
-  version = "0-unstable-2026-10-05";
-  rev = "e38fab22455c45068fcd1eb976afb0c088fa222d";
+  version = "0-unstable-2026-10-17";
+  rev = "74a361aafcda2a00376294f88d43db088f25f1e4";
 
-  srcHash = "sha256-lKNJwRJRrtLh/0cQNFnBss2DYZp8UkoP0pkI1pQEB0Y=";
-  shaderHash = "sha256-SBJt5iEBvHM4cirnrBVUHtC0bnw8ZUQW9oEs6P02AKc=";
-  cargoHash = "sha256-5WhnrB+8eZSQ1dPJlG+pFffR3VF12NUkCn0AAoDByYM=";
+  srcHash = "sha256-ZGP0UD+udhdKIYmxbVUcL1RjMWJHF6wDtwpDXpcx7hc=";
+  shaderHash = "sha256-fnHLPm4pQU7d0D01xq8cxbvdHDGNDf/60Ux4kphu1uQ=";
+  cargoHash = "sha256-DTkFjE4cIpIi+C4PWoUbKMxB5/Vstjb86Ms3QK7DzN0=";
   npmHash = "sha256-VUNW+YfBvJc3EyigULBdv4Uqb+vKgTjrDMOAVk1DCvI=";
 
-  brandingRev = "6687dc6d3d8552948458d00d35e2bee3a40ab66b";
-  brandingHash = "sha256-yD4O50gz2mtby1h4o+9PqjMfYmTbBOX6XDc5Ez5fgnY=";
+  brandingRev = "ca7dd793caba8999ec33fde99bb721a69c3d221f";
+  brandingHash = "sha256-1ZqvXpN0fnYAdMuAX2PmT34FCZV8qQLklAYe3JJifX8=";
 
   src = fetchFromGitHub {
     owner = "GraphiteEditor";

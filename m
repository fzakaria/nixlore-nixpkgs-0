From: "Samiser" <github@me.samiser.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/21] noctalia: fix nvidia gpu support
Date: Fri, 04 Sep 2026 15:39:49 +0000
Message-ID: <559940.patch.c8020eb7c3bc@nixpkgs.nixlore.dev>
In-Reply-To: <559940@nixpkgs.nixlore.dev>
References: <559940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559940/commits/c8020eb7c3bc6a9cd47bbe546d135d3ff6b4af9e
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 13585e73f9a8bf539584d55bc2952fea2eb8e5ae)
---
 pkgs/by-name/no/noctalia/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/no/noctalia/package.nix b/pkgs/by-name/no/noctalia/package.nix
index 60ae7e47d635..7d7ac5be87a9 100644
--- a/pkgs/by-name/no/noctalia/package.nix
+++ b/pkgs/by-name/no/noctalia/package.nix
@@ -10,6 +10,7 @@
   pkg-config,
   wayland-scanner,
   makeBinaryWrapper,
+  autoAddDriverRunpath,
 
   # libraries
   cairo,
@@ -79,6 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     wayland-scanner
     makeBinaryWrapper
+    autoAddDriverRunpath
   ];
 
   buildInputs = [

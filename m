From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alvr: use system deps
Date: Mon, 09 Nov 2026 09:56:57 +0000
Message-ID: <585357.patch.c36e7b076bde@nixpkgs.nixlore.dev>
In-Reply-To: <585357@nixpkgs.nixlore.dev>
References: <585357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585357/commits/c36e7b076bde2f0af88f946f1c50494558854bf0
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alvr/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/al/alvr/package.nix b/pkgs/by-name/al/alvr/package.nix
index d3ba6a6d1a68..c120e7a17394 100644
--- a/pkgs/by-name/al/alvr/package.nix
+++ b/pkgs/by-name/al/alvr/package.nix
@@ -41,6 +41,7 @@
   wayland,
   x264,
   xvidcore,
+  zstd,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "alvr";
@@ -132,6 +133,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     wayland
     x264
     xvidcore
+    zstd
   ];
 
   postBuild = ''

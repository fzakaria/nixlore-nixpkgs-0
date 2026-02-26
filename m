From: "david" <david@david.rip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add zlib dependency to daggerfall-unity package
Date: Thu, 26 Feb 2026 16:46:17 +0000
Message-ID: <494426.patch.6abe158c97da@nixpkgs.nixlore.dev>
In-Reply-To: <494426@nixpkgs.nixlore.dev>
References: <494426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494426/commits/6abe158c97da4d0fc41750adc789893f9cd38014
X-GitHub-Login: keygenesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daggerfall-unity/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/da/daggerfall-unity/package.nix b/pkgs/by-name/da/daggerfall-unity/package.nix
index 637c37756931..96c438c078c1 100644
--- a/pkgs/by-name/da/daggerfall-unity/package.nix
+++ b/pkgs/by-name/da/daggerfall-unity/package.nix
@@ -18,6 +18,7 @@
   nix-update-script,
   stdenv,
   vulkan-loader,
+  zlib,
   pname ? "daggerfall-unity",
   includeUnfree ? false,
 }:
@@ -65,6 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpulseaudio
     libudev0-shim
     vulkan-loader
+    zlib
   ];
 
   strictDeps = true;

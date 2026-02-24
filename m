From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] daggerfall-unity: Add missing zlib build dependency
Date: Tue, 24 Feb 2026 18:23:26 +0000
Message-ID: <493743.patch.d9925343876d@nixpkgs.nixlore.dev>
In-Reply-To: <493743@nixpkgs.nixlore.dev>
References: <493743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493743/commits/d9925343876da2f05b46e5a5d86c37966902b69f
X-GitHub-Login: l0b0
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

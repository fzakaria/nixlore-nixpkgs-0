From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonshine: use system aws-lc and sqlite
Date: Thu, 29 Oct 2026 15:47:06 +0000
Message-ID: <580564.patch.df9bf6732392@nixpkgs.nixlore.dev>
In-Reply-To: <580564@nixpkgs.nixlore.dev>
References: <580564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580564/commits/df9bf67323929ecd8600cbd3614eb72a3c273b41
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moonshine/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/mo/moonshine/package.nix b/pkgs/by-name/mo/moonshine/package.nix
index a28ce0329bc4..fb725c41a852 100644
--- a/pkgs/by-name/mo/moonshine/package.nix
+++ b/pkgs/by-name/mo/moonshine/package.nix
@@ -15,6 +15,8 @@
   versionCheckHook,
   vulkan-loader,
   wayland,
+  aws-lc,
+  sqlite,
 }:
 
 let
@@ -62,6 +64,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libopus
     libxkbcommon
     wayland
+    aws-lc
+    sqlite
   ];
 
   # Patch build.rs from inputtino-sys with the C++ inputtino sources.

From: "Tatu Argillander" <tatu.argillander@kouralabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rusty-path-of-building: add X11 support
Date: Mon, 03 Nov 2025 20:42:59 +0000
Message-ID: <458236.patch.c74efd2ba0ac@nixpkgs.nixlore.dev>
In-Reply-To: <458236@nixpkgs.nixlore.dev>
References: <458236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458236/commits/c74efd2ba0acb274264a107d2872340f3c0f13fd
X-GitHub-Login: kuglimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rusty-path-of-building/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rusty-path-of-building/package.nix b/pkgs/by-name/ru/rusty-path-of-building/package.nix
index 4812537786fb..10b0184b3670 100644
--- a/pkgs/by-name/ru/rusty-path-of-building/package.nix
+++ b/pkgs/by-name/ru/rusty-path-of-building/package.nix
@@ -13,8 +13,8 @@
   libxkbcommon,
   vulkan-loader,
   wayland,
+  xorg,
 }:
-
 rustPlatform.buildRustPackage rec {
   pname = "rusty-path-of-building";
   version = "0.2.7";
@@ -66,6 +66,9 @@ rustPlatform.buildRustPackage rec {
           libxkbcommon
           vulkan-loader
           wayland
+          xorg.libX11
+          xorg.libXcursor
+          xorg.libXi
         ]
       }
 

From: "Orion" <contact@oriondev.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zedis: adjust wayland and libxkbcommon linking
Date: Sun, 25 Oct 2026 22:25:24 +0000
Message-ID: <579001.patch.9a01c9a2cd8e@nixpkgs.nixlore.dev>
In-Reply-To: <579001@nixpkgs.nixlore.dev>
References: <579001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579001/commits/9a01c9a2cd8e4f21db14781b9a516532c13a4f7f
X-GitHub-Login: oriionn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zedis/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ze/zedis/package.nix b/pkgs/by-name/ze/zedis/package.nix
index a9f89a026566..4e2de61616c2 100644
--- a/pkgs/by-name/ze/zedis/package.nix
+++ b/pkgs/by-name/ze/zedis/package.nix
@@ -40,7 +40,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zstd
     libxkbcommon
     libxcb
-    wayland
     fontconfig
     openssl
   ];
@@ -58,7 +57,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
         lib.makeLibraryPath [
           vulkan-loader
           wayland
-          libxkbcommon
         ]
       }
   '';

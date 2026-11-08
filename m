From: "Vitor Coimbra de Oliveira" <vitorcoliveira91@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rusty-path-of-building: fix build errors
Date: Sun, 08 Nov 2026 21:28:25 +0000
Message-ID: <585127.patch.1605db93f09c@nixpkgs.nixlore.dev>
In-Reply-To: <585127@nixpkgs.nixlore.dev>
References: <585127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585127/commits/1605db93f09c850de02d68509740858b7e25bbe8
X-GitHub-Login: VitorCBSB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rusty-path-of-building/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ru/rusty-path-of-building/package.nix b/pkgs/by-name/ru/rusty-path-of-building/package.nix
index 7956912adc85..f41965b14ffe 100644
--- a/pkgs/by-name/ru/rusty-path-of-building/package.nix
+++ b/pkgs/by-name/ru/rusty-path-of-building/package.nix
@@ -12,6 +12,8 @@
   libxkbcommon,
   vulkan-loader,
   wayland,
+  aws-lc,
+  zstd,
   libxi,
   libxcursor,
   libx11,
@@ -40,6 +42,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     luajit
     openssl
     wayland
+    aws-lc
+    zstd
   ];
 
   postInstall = ''

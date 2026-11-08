From: "Vitor Coimbra de Oliveira" <vitorcoliveira91@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix rusty-path-of-building build errors
Date: Sun, 08 Nov 2026 21:01:57 +0000
Message-ID: <585104.patch.19b93df73eac@nixpkgs.nixlore.dev>
In-Reply-To: <585104@nixpkgs.nixlore.dev>
References: <585104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585104/commits/19b93df73eac2993d4e241b2852982d33e51d59f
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

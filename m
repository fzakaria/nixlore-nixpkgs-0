From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] furtherance: fix build with system sqlite
Date: Tue, 10 Nov 2026 01:50:33 +0000
Message-ID: <585846.patch.73b1b35b7c5d@nixpkgs.nixlore.dev>
In-Reply-To: <585846@nixpkgs.nixlore.dev>
References: <585846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585846/commits/73b1b35b7c5d4bd29f9579260d9eeb12fd6c7fbb
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/furtherance/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fu/furtherance/package.nix b/pkgs/by-name/fu/furtherance/package.nix
index 40265eeddc54..82a4b4812493 100644
--- a/pkgs/by-name/fu/furtherance/package.nix
+++ b/pkgs/by-name/fu/furtherance/package.nix
@@ -11,6 +11,7 @@
   libxi,
   libxcursor,
   libx11,
+  sqlite,
   vulkan-loader,
   wayland,
 }:
@@ -39,6 +40,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libxscrnsaver
     libxcursor
     libxi
+    sqlite
     vulkan-loader
     wayland
   ];

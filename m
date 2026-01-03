From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-clangd: 0-unstable-2025-11-18 -> 0-unstable-2026-01-01
Date: Sat, 03 Jan 2026 17:08:47 +0000
Message-ID: <476653.patch.ca9c8c888afa@nixpkgs.nixlore.dev>
In-Reply-To: <476653@nixpkgs.nixlore.dev>
References: <476653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476653/commits/ca9c8c888afad5ad718a518e012bafaf19cbbf76
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-clangd/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/coc-clangd/package.nix b/pkgs/by-name/co/coc-clangd/package.nix
index d5659b86eb6a..0f8ced31a3e0 100644
--- a/pkgs/by-name/co/coc-clangd/package.nix
+++ b/pkgs/by-name/co/coc-clangd/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage {
   pname = "coc-clangd";
-  version = "0-unstable-2025-11-18";
+  version = "0-unstable-2026-01-01";
 
   src = fetchFromGitHub {
     owner = "clangd";
     repo = "coc-clangd";
-    rev = "72a4edc5ec39c6d7c4fd5a49aee7d9f3f84b8b6e";
-    hash = "sha256-uNCN3+8KovQ/Grrv7k5YZz6tTCNUX+6EN1Gkm867LMc=";
+    rev = "d4f246f326f066637653eafdf60e12e6b159827d";
+    hash = "sha256-+ydeReWxXp93PtU0zv8OEuSpIebqi1avGNzopyKXeD0=";
   };
 
-  npmDepsHash = "sha256-cLW5pY3LaumtE2qyxMMP9WirCMdWq+gsSO+dZNhCc1g=";
+  npmDepsHash = "sha256-1331Qaz9BXOeg6NsHuIokXI6VAjiRoslbLT3hXcjgak=";
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 

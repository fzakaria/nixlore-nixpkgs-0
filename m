From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.sg-nvim: 1.1.0-unstable-2025-01-21 -> 1.1.0-unstable-2026-11-11
Date: Sun, 10 May 2026 12:27:41 +0000
Message-ID: <518680.patch.1447859ee729@nixpkgs.nixlore.dev>
In-Reply-To: <518680@nixpkgs.nixlore.dev>
References: <518680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518680/commits/1447859ee729c5d0d04e5d2eb61959cf8b429230
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/sg-nvim/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/sg-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/sg-nvim/default.nix
index 4c156d3c2222..5226d01eda0b 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/sg-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/sg-nvim/default.nix
@@ -9,12 +9,12 @@
   vimUtils,
 }:
 let
-  version = "1.1.0-unstable-2025-01-21";
+  version = "1.1.0-unstable-2026-11-11";
   src = fetchFromGitHub {
     owner = "sourcegraph";
     repo = "sg.nvim";
-    rev = "775f22b75a9826eabf69b0094dd1d51d619fe552";
-    hash = "sha256-i5g+pzxB8pAORLbr1wlYWUTsrJJmVj9UwlCg8pU3Suw=";
+    rev = "ee5b5aaec0444ba2de057654b706208fca93f40e";
+    hash = "sha256-WrPrFBeM2e5akE6aOh/MVfYdBcVgfDPkRTDdOFmy9c4=";
   };
 
   sg-nvim-rust = rustPlatform.buildRustPackage {
@@ -59,7 +59,7 @@ vimUtils.buildVimPlugin {
     # Dependent on active fuzzy search state
     "sg.cody.fuzzy"
     # Invokes a request that fails in the check hook
-    # https://github.com/sourcegraph/sg.nvim/blob/775f22b75a9826eabf69b0094dd1d51d619fe552/lua/sg/health.lua#L2
+    # https://github.com/sourcegraph/sg.nvim/blob/ee5b5aaec0444ba2de057654b706208fca93f40e/lua/sg/health.lua#L2
     "sg.health"
   ];
 

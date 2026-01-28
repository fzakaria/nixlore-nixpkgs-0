From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.fff-nvim: 6b01f95-unstable-2026-01-24 -> 0523fe3-unstable-2026-01-25
Date: Wed, 28 Jan 2026 22:06:11 +0000
Message-ID: <484876.patch.de23cf34306a@nixpkgs.nixlore.dev>
In-Reply-To: <484876@nixpkgs.nixlore.dev>
References: <484876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484876/commits/de23cf34306a1f3b2362a74251ba1c680bd69156
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/fff-nvim/default.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
index bdce756a7ae0..09663744d933 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
@@ -10,12 +10,12 @@
   vimUtils,
 }:
 let
-  version = "6b01f95-unstable-2026-01-24";
+  version = "0523fe3-unstable-2026-01-25";
   src = fetchFromGitHub {
     owner = "dmtrKovalenko";
     repo = "fff.nvim";
-    rev = "6b01f95ca6305511ef28175c42b250925376f181";
-    hash = "sha256-vI1oOVzpTpYZ0ea6w0e2wyKa0TsyLFFauOZkhYbXLYM=";
+    rev = "0523fe39ffc59373de0648ba636705d35a6fdfc2";
+    hash = "sha256-7rP6C/zPhpTMcsewR9LZlB23Ot7W23E2WM7Fnj89rlA=";
   };
   fff-nvim-lib = rustPlatform.buildRustPackage {
     pname = "fff-nvim-lib";

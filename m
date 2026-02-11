From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.fff-nvim: 0523fe3-unstable-2026-01-25 -> 896355b-unstable-2026-02-07
Date: Wed, 11 Feb 2026 23:57:35 +0000
Message-ID: <489581.patch.cf5e25a91a49@nixpkgs.nixlore.dev>
In-Reply-To: <489581@nixpkgs.nixlore.dev>
References: <489581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489581/commits/cf5e25a91a49cc75aab88fd0e6e79dbe739fe617
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/fff-nvim/default.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
index 09663744d933..0e4596fe0d4e 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
@@ -10,12 +10,12 @@
   vimUtils,
 }:
 let
-  version = "0523fe3-unstable-2026-01-25";
+  version = "896355b-unstable-2026-02-07";
   src = fetchFromGitHub {
     owner = "dmtrKovalenko";
     repo = "fff.nvim";
-    rev = "0523fe39ffc59373de0648ba636705d35a6fdfc2";
-    hash = "sha256-7rP6C/zPhpTMcsewR9LZlB23Ot7W23E2WM7Fnj89rlA=";
+    rev = "d7bc72786d4362ca70aa05d397f8d08bbaf39604";
+    hash = "sha256-CqX2QoDO7InjXYMzvljufA0QYhvFbsht2auE0+nVktw=";
   };
   fff-nvim-lib = rustPlatform.buildRustPackage {
     pname = "fff-nvim-lib";

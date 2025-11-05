From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.fff-nvim: e8850c3-unstable-2025-10-20 -> 65aeacf-unstable-2025-11-03
Date: Wed, 05 Nov 2025 10:15:35 +0000
Message-ID: <458777.patch.191d006b9c30@nixpkgs.nixlore.dev>
In-Reply-To: <458777@nixpkgs.nixlore.dev>
References: <458777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458777/commits/191d006b9c3032ad628266a884f4e85a374b1342
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/fff-nvim/default.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
index ca3e0231ecd3..8f2f04b5ce86 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
@@ -9,12 +9,12 @@
   nix-update-script,
 }:
 let
-  version = "e8850c3-unstable-2025-10-20";
+  version = "65aeacf-unstable-2025-11-03";
   src = fetchFromGitHub {
     owner = "dmtrKovalenko";
     repo = "fff.nvim";
-    rev = "e8850c3c62a13e92f71233350962e842fcabf01b";
-    hash = "sha256-qyzM45FaXqLipnBW2zTao2SvY21qiFsdsX+Mn2Tu3xI=";
+    rev = "65aeacf9e2c663c9af2b1003727aa25acac96db4";
+    hash = "sha256-rGfV/BxSwvcNZXmVUk54gni8fKFyoTsQl+gBtYci4jE=";
   };
   fff-nvim-lib = rustPlatform.buildRustPackage {
     pname = "fff-nvim-lib";

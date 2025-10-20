From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.fff-nvim: 0-unstable-2025-10-18 -> e8850c3-unstable-2025-10-20
Date: Mon, 20 Oct 2025 12:48:41 +0000
Message-ID: <453853.patch.dca32142129f@nixpkgs.nixlore.dev>
In-Reply-To: <453853@nixpkgs.nixlore.dev>
References: <453853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453853/commits/dca32142129fe66077e13bbd7a6233c25e24aa10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/fff-nvim/default.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
index 45a1fd7bf1a2..ca3e0231ecd3 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
@@ -9,12 +9,12 @@
   nix-update-script,
 }:
 let
-  version = "0-unstable-2025-10-18";
+  version = "e8850c3-unstable-2025-10-20";
   src = fetchFromGitHub {
     owner = "dmtrKovalenko";
     repo = "fff.nvim";
-    rev = "ee8bd6e839ff3e70660e794d79d4ce26a33a8e1e";
-    hash = "sha256-Wj6YLTUqLzOngiSDkM3ci85WwdQgjoonwHbvXyvN9cE=";
+    rev = "e8850c3c62a13e92f71233350962e842fcabf01b";
+    hash = "sha256-qyzM45FaXqLipnBW2zTao2SvY21qiFsdsX+Mn2Tu3xI=";
   };
   fff-nvim-lib = rustPlatform.buildRustPackage {
     pname = "fff-nvim-lib";

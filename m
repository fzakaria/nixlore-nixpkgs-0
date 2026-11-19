From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] vimPlugins.nvim-scrollbar: 1.0.0 -> 2.0.0
Date: Thu, 19 Nov 2026 10:36:19 +0000
Message-ID: <590331.patch.fbe349e0a761@nixpkgs.nixlore.dev>
In-Reply-To: <590331@nixpkgs.nixlore.dev>
References: <590331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590331/commits/fbe349e0a7613624dc39e2761d1990257202a786
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 1f6a66dac28b..5549ee4e1687 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -13833,12 +13833,12 @@ final: prev: {
 
   nvim-scrollbar = buildVimPlugin {
     pname = "nvim-scrollbar";
-    version = "1.0.0";
+    version = "2.0.0";
     src = fetchFromGitHub {
       owner = "petertriho";
       repo = "nvim-scrollbar";
-      tag = "v1.0.0";
-      hash = "sha256-g+gJp7noNdLKfvp+QbnTFE++PI3FcJG7reDenkg15k0=";
+      tag = "v2.0.0";
+      hash = "sha256-im421cmziqiCrQteLbxeDFZOVZk8eN38cXHkA1DbR2U=";
     };
     meta.homepage = "https://github.com/petertriho/nvim-scrollbar/";
     meta.license = getLicenseFromSpdxId "MIT";

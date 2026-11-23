From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] vimPlugins.deepwhite-nvim: 0-unstable-2024-09-30 -> 0.2.0
Date: Mon, 23 Nov 2026 10:46:28 +0000
Message-ID: <592074.patch.84dba5d55b00@nixpkgs.nixlore.dev>
In-Reply-To: <592074@nixpkgs.nixlore.dev>
References: <592074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592074/commits/84dba5d55b0076037cd879b2f4fa28b1905a75f8
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Verf/deepwhite.nvim/releases/tag/v0.2.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index f29478ec5ba5..c32a6daab998 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -4802,12 +4802,12 @@ final: prev: {
 
   deepwhite-nvim = buildVimPlugin {
     pname = "deepwhite.nvim";
-    version = "0-unstable-2024-09-30";
+    version = "0.2.0";
     src = fetchFromGitHub {
       owner = "Verf";
       repo = "deepwhite.nvim";
-      rev = "ccad56bb5eb7d29258980cfc0a716eb87bcad69e";
-      hash = "sha256-3j1VSBVNKIlOzDMcvwN78we+sBus/bv5P/wj9eIYq3U=";
+      tag = "v0.2.0";
+      hash = "sha256-cOhObYSiFUb/sulUMfPTAt+OnUjc7FBGXLigMngN1Gk=";
     };
     meta.homepage = "https://github.com/Verf/deepwhite.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";

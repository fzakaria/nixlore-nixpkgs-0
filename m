From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/25] vimPlugins.nvim-lsp-file-operations: 1.6.0 -> 1.7.0
Date: Mon, 07 Dec 2026 17:51:42 +0000
Message-ID: <598848.patch.af428d67317d@nixpkgs.nixlore.dev>
In-Reply-To: <598848@nixpkgs.nixlore.dev>
References: <598848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598848/commits/af428d67317d52d1467c77b57c17d37fe794f4cd
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/antosha417/nvim-lsp-file-operations/releases/tag/v1.7.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 90bbc0b87ef3..862d104f3748 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -13427,12 +13427,12 @@ final: prev: {
 
   nvim-lsp-file-operations = buildVimPlugin {
     pname = "nvim-lsp-file-operations";
-    version = "1.6.0";
+    version = "1.7.0";
     src = fetchFromGitHub {
       owner = "antosha417";
       repo = "nvim-lsp-file-operations";
-      tag = "v1.6.0";
-      hash = "sha256-bCuZU6g9av8SKwKZtG2CyhtA2/fjkxEYGgav9lTGDWA=";
+      tag = "v1.7.0";
+      hash = "sha256-ZLdpBEQ8NMeQIyArBI8xHPxM5+jGk19OMxVdRsRHiS8=";
     };
     meta.homepage = "https://github.com/antosha417/nvim-lsp-file-operations/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";

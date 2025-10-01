From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.project-nvim: 2025-09-26 -> 2025-10-01
Date: Wed, 01 Oct 2025 17:04:17 +0000
Message-ID: <447784.patch.9cd057b6ab61@nixpkgs.nixlore.dev>
In-Reply-To: <447784@nixpkgs.nixlore.dev>
References: <447784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447784/commits/9cd057b6ab614312f051326f730b24c213c06635
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/DrKJeff16/project.nvim/compare/8010402e3b10264eb832f5ebbeb853decaa97433...7008545417848450c6dad83fcc6b3e58f0450990
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index a9f5e45ed759..90d1b9687846 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -12834,12 +12834,12 @@ final: prev: {
 
   project-nvim = buildVimPlugin {
     pname = "project.nvim";
-    version = "2025-09-26";
+    version = "2025-10-01";
     src = fetchFromGitHub {
       owner = "DrKJeff16";
       repo = "project.nvim";
-      rev = "8010402e3b10264eb832f5ebbeb853decaa97433";
-      sha256 = "0lfyv2hl453pxm3kkmb2d6gq2a7g5c5kycvhhnc1kkgznvr5872z";
+      rev = "7008545417848450c6dad83fcc6b3e58f0450990";
+      sha256 = "sha256-ZGKC/r+1/TcAqZvkzTHPtpcBC7eRfvuuMNTVeMR4qLQ=";
     };
     meta.homepage = "https://github.com/DrKJeff16/project.nvim/";
     meta.hydraPlatforms = [ ];

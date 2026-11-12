From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vimPlugins.herdr-splits-nvim: 0.5.3 -> 0.5.4
Date: Thu, 12 Nov 2026 10:10:46 +0000
Message-ID: <587108.patch.7b23f6fc07ee@nixpkgs.nixlore.dev>
In-Reply-To: <587108@nixpkgs.nixlore.dev>
References: <587108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587108/commits/7b23f6fc07ee6b134c10a471c2fd6d070f39bf7c
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use upstream POSIX shell helpers that reduce process launches during split navigation.
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 0ecb036e5b4e..e2fa2a2c2918 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -7578,12 +7578,12 @@ final: prev: {
 
   herdr-splits-nvim = buildVimPlugin {
     pname = "herdr-splits.nvim";
-    version = "0.5.3";
+    version = "0.5.4";
     src = fetchFromGitHub {
       owner = "lmilojevicc";
       repo = "herdr-splits.nvim";
-      tag = "v0.5.3";
-      hash = "sha256-3ej6CYPnOCXrcWs/jauo7zDtBS29YZQuxJsE6Mvzu7U=";
+      tag = "v0.5.4";
+      hash = "sha256-kwggnM1OhhxxfbqrCuUMm7psjowqtSsKd4986Lpyjak=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/lmilojevicc/herdr-splits.nvim/";

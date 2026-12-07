From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/25] vimPlugins.project-nvim: 6.5.0-1 -> 6.6.2-1
Date: Mon, 07 Dec 2026 17:51:47 +0000
Message-ID: <598848.patch.1b7da66c099d@nixpkgs.nixlore.dev>
In-Reply-To: <598848@nixpkgs.nixlore.dev>
References: <598848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598848/commits/1b7da66c099d1462ad7a6b7347deb78f6227b112
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/DrKJeff16/project.nvim/releases/tag/v6.6.2-1
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 41b87e8a424a..fb544aad1b6a 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -15501,12 +15501,12 @@ final: prev: {
 
   project-nvim = buildVimPlugin {
     pname = "project.nvim";
-    version = "6.5.0-1";
+    version = "6.6.2-1";
     src = fetchFromGitHub {
       owner = "DrKJeff16";
       repo = "project.nvim";
-      tag = "v6.5.0-1";
-      hash = "sha256-+wCZ8VTY3R8ONtYqmTqEf9LWm/P+m9DIdRaKZtbX1MA=";
+      tag = "v6.6.2-1";
+      hash = "sha256-BMcFGKtfs2zTAffmRiINRNscB4YdNUJpRcqYWqzMcqE=";
     };
     meta.homepage = "https://github.com/DrKJeff16/project.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";

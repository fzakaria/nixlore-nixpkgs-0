From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] vimPlugins.herdr-splits-nvim: 0.5.2 -> 0.5.3
Date: Mon, 17 Aug 2026 21:21:08 +0000
Message-ID: <553716.patch.20c6fb322694@nixpkgs.nixlore.dev>
In-Reply-To: <553716@nixpkgs.nixlore.dev>
References: <553716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553716/commits/20c6fb3226941b42e8c692e6187d71ff06594871
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 290938a88bee..f289aa45cdab 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -7466,12 +7466,12 @@ final: prev: {
 
   herdr-splits-nvim = buildVimPlugin {
     pname = "herdr-splits.nvim";
-    version = "0.5.2";
+    version = "0.5.3";
     src = fetchFromGitHub {
       owner = "lmilojevicc";
       repo = "herdr-splits.nvim";
-      tag = "v0.5.2";
-      hash = "sha256-2h9HGQcIwKIE5uKuRVwtIfKNn0urQttvg5b95kavzgo=";
+      tag = "v0.5.3";
+      hash = "sha256-3ej6CYPnOCXrcWs/jauo7zDtBS29YZQuxJsE6Mvzu7U=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/lmilojevicc/herdr-splits.nvim/";

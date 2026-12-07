From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/25] vimPlugins.auto-save-nvim: 1.2.1 -> 1.3.0
Date: Mon, 07 Dec 2026 17:51:35 +0000
Message-ID: <598848.patch.cfc951a29ab7@nixpkgs.nixlore.dev>
In-Reply-To: <598848@nixpkgs.nixlore.dev>
References: <598848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598848/commits/cfc951a29ab7e42793c92f06b7b0857a489eb2ba
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/okuuva/auto-save.nvim/tree/v1.3.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 449f8e805ce0..1d87631bec78 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -1415,12 +1415,12 @@ final: prev: {
 
   auto-save-nvim = buildVimPlugin {
     pname = "auto-save.nvim";
-    version = "1.2.1";
+    version = "1.3.0";
     src = fetchFromGitHub {
       owner = "okuuva";
       repo = "auto-save.nvim";
-      tag = "v1.2.1";
-      hash = "sha256-qXAZPLNdU41WiJHQRuYt1Wrsp6vBAu/mVloURz4y+Jc=";
+      tag = "v1.3.0";
+      hash = "sha256-ZmWP50dJ94Peo9sUXTAVXo9BYysYagKmR8sBZKeBNy4=";
     };
     meta.homepage = "https://github.com/okuuva/auto-save.nvim/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";

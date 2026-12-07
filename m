From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/25] vimPlugins.confetti-vim-syntax: 0.1.1 -> 0.2.0
Date: Mon, 07 Dec 2026 17:51:38 +0000
Message-ID: <598848.patch.6aa49fee2277@nixpkgs.nixlore.dev>
In-Reply-To: <598848@nixpkgs.nixlore.dev>
References: <598848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598848/commits/6aa49fee22772b8b8b7a1dfe5e4e15174ae715f4
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/unclechu/confetti-vim-syntax/tree/v0.2.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 5b900340f1c4..cb2a7dcb6313 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -4017,12 +4017,12 @@ final: prev: {
 
   confetti-vim-syntax = buildVimPlugin {
     pname = "confetti-vim-syntax";
-    version = "0.1.1";
+    version = "0.2.0";
     src = fetchFromGitHub {
       owner = "unclechu";
       repo = "confetti-vim-syntax";
-      tag = "v0.1.1";
-      hash = "sha256-WVciS1f8c1RYODH+EQQQcWDR/qSWJjJg6UwH3vuDIxg=";
+      tag = "v0.2.0";
+      hash = "sha256-IzBxk3maWB9Gx6Knm28ErX6NgS8jpZuAALlNwlw4gcI=";
     };
     meta.homepage = "https://github.com/unclechu/confetti-vim-syntax/";
     meta.license = getLicenseFromSpdxId "Unlicense";

From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vimPlugins.confetti-vim-syntax: 0.1.0 -> 0.1.1
Date: Thu, 12 Nov 2026 10:10:45 +0000
Message-ID: <587108.patch.8dc2d6a16e14@nixpkgs.nixlore.dev>
In-Reply-To: <587108@nixpkgs.nixlore.dev>
References: <587108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587108/commits/8dc2d6a16e1483c40b417f31b89ab26272666ea8
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to the upstream v0.1.1 tag.
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index c464b30e099b..0ecb036e5b4e 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -4017,12 +4017,12 @@ final: prev: {
 
   confetti-vim-syntax = buildVimPlugin {
     pname = "confetti-vim-syntax";
-    version = "0.1.0";
+    version = "0.1.1";
     src = fetchFromGitHub {
       owner = "unclechu";
       repo = "confetti-vim-syntax";
-      tag = "v0.1.0";
-      hash = "sha256-1aUmEG2x+WsrjL+6Tixoh4rzx1PeCBw2JxyWuh6qxjA=";
+      tag = "v0.1.1";
+      hash = "sha256-WVciS1f8c1RYODH+EQQQcWDR/qSWJjJg6UwH3vuDIxg=";
     };
     meta.homepage = "https://github.com/unclechu/confetti-vim-syntax/";
     meta.license = getLicenseFromSpdxId "Unlicense";

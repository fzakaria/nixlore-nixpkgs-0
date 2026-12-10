From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] vimPlugins.vim-test: 3.8.0 -> 3.9.0
Date: Thu, 10 Dec 2026 10:51:38 +0000
Message-ID: <600281.patch.b526dac89253@nixpkgs.nixlore.dev>
In-Reply-To: <600281@nixpkgs.nixlore.dev>
References: <600281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600281/commits/b526dac892537665ae40dd465da9e612881a5a5d
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/vim-test/vim-test/tree/v3.9.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 49425c106e3a..3933d2bfacba 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -24778,12 +24778,12 @@ final: prev: {
 
   vim-test = buildVimPlugin {
     pname = "vim-test";
-    version = "3.8.0";
+    version = "3.9.0";
     src = fetchFromGitHub {
       owner = "vim-test";
       repo = "vim-test";
-      tag = "v3.8.0";
-      hash = "sha256-5p3TQzElgqNxfflYP5TJGrnlUv7SrRNd+YojiXUjXXU=";
+      tag = "v3.9.0";
+      hash = "sha256-yFlEt58iQbi6Q+qCJC8VeSHJdbizkTxM1XcQdizQX3Q=";
     };
     meta.homepage = "https://github.com/vim-test/vim-test/";
     meta.license = getLicenseFromSpdxId "MIT";

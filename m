From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vimPlugins.vim-test: 3.7.0 -> 3.8.0
Date: Thu, 12 Nov 2026 10:10:47 +0000
Message-ID: <587108.patch.6bec648d814f@nixpkgs.nixlore.dev>
In-Reply-To: <587108@nixpkgs.nixlore.dev>
References: <587108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587108/commits/6bec648d814fd70b1ae131ba1d6352d6c07ad88d
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to the upstream v3.8.0 tag.
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index e2fa2a2c2918..0f94e7621cf2 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -24792,12 +24792,12 @@ final: prev: {
 
   vim-test = buildVimPlugin {
     pname = "vim-test";
-    version = "3.7.0";
+    version = "3.8.0";
     src = fetchFromGitHub {
       owner = "vim-test";
       repo = "vim-test";
-      tag = "v3.7.0";
-      hash = "sha256-EjFw3AveDV1CnodEs21ffsX5cArGGF2scJujEFCLDRk=";
+      tag = "v3.8.0";
+      hash = "sha256-5p3TQzElgqNxfflYP5TJGrnlUv7SrRNd+YojiXUjXXU=";
     };
     meta.homepage = "https://github.com/vim-test/vim-test/";
     meta.license = getLicenseFromSpdxId "MIT";

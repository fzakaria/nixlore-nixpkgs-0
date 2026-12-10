From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] vimPlugins.LazyVim: 16.0.2 -> 16.0.3
Date: Thu, 10 Dec 2026 10:51:31 +0000
Message-ID: <600281.patch.a247d08e6549@nixpkgs.nixlore.dev>
In-Reply-To: <600281@nixpkgs.nixlore.dev>
References: <600281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600281/commits/a247d08e6549bc534a13c916127305e9b1736efe
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/LazyVim/LazyVim/releases/tag/v16.0.3
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index ecc13e4ebf55..66af9b85e3f0 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -222,12 +222,12 @@ final: prev: {
 
   LazyVim = buildVimPlugin {
     pname = "LazyVim";
-    version = "16.0.2";
+    version = "16.0.3";
     src = fetchFromGitHub {
       owner = "LazyVim";
       repo = "LazyVim";
-      tag = "v16.0.2";
-      hash = "sha256-flV94qch1QSJ/Y3wlQgJn1IK+qNjoK8B1AttYK1Ds+Y=";
+      tag = "v16.0.3";
+      hash = "sha256-BjvLQfbcv3Pjxa0n+/vcKqus7b6c/dHpbZqKLFxIF0s=";
     };
     meta.homepage = "https://github.com/LazyVim/LazyVim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";

From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] vimPlugins.unison: 2.0.0 -> 2.0.2
Date: Mon, 23 Nov 2026 10:46:31 +0000
Message-ID: <592074.patch.9f870137c8f2@nixpkgs.nixlore.dev>
In-Reply-To: <592074@nixpkgs.nixlore.dev>
References: <592074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592074/commits/9f870137c8f2f0800d5fda1c67d968fa2e906759
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/unisonweb/unison/releases/tag/release/2.0.2
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index f034afaf8e9a..3b2e0cf7f5f2 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -19080,12 +19080,12 @@ final: prev: {
 
   unison = buildVimPlugin {
     pname = "unison";
-    version = "2.0.0";
+    version = "2.0.2";
     src = fetchFromGitHub {
       owner = "unisonweb";
       repo = "unison";
-      tag = "release/2.0.0";
-      hash = "sha256-xBebuvbuvC8XuxNwAwOOkMM7wXH+G3ogSNkf2/xx9D4=";
+      tag = "release/2.0.2";
+      hash = "sha256-vjZt/O2vXCryPAYBwLbD0su+jVxHFii4ghy464YFXAY=";
     };
     meta.homepage = "https://github.com/unisonweb/unison/";
     meta.license = unfree;

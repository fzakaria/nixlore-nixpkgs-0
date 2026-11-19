From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] vimPlugins.nvim-treesitter: update grammars
Date: Thu, 19 Nov 2026 10:36:23 +0000
Message-ID: <590331.patch.2df3b55b8c7e@nixpkgs.nixlore.dev>
In-Reply-To: <590331@nixpkgs.nixlore.dev>
References: <590331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590331/commits/2df3b55b8c7eaba7f1f76a739ee0a4f409720c30
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/nvim-treesitter/generated.nix  | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index d310caa53b9c..c3c2e9b5bf74 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -268,12 +268,12 @@
     };
     c_sharp = buildGrammar {
       language = "c_sharp";
-      version = "0.0.0+rev=v0.23.5";
+      version = "0.0.0+rev=v0.24.0";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-c-sharp";
-        tag = "v0.23.5";
-        hash = "sha256-N5AAlwQFGGi47cj0m7Te08bA486gwY6NBOx4Qcy4lpo=";
+        tag = "v0.24.0";
+        hash = "sha256-O1gIlpFNJOao/JsKgYkXxwkxLro0y5pPFIlEZhxfQyg=";
       };
       meta.homepage = "https://github.com/tree-sitter/tree-sitter-c-sharp";
     };
@@ -3052,12 +3052,12 @@
     };
     systemverilog = buildGrammar {
       language = "systemverilog";
-      version = "0.0.0+rev=73d7620";
+      version = "0.0.0+rev=140d0a1";
       src = fetchFromGitHub {
         owner = "gmlarumbe";
         repo = "tree-sitter-systemverilog";
-        rev = "73d7620ffdc467aab3c2089be9be5cbbc1be2eaa";
-        hash = "sha256-28+dDWi0LqAKJPUktLg21lUANLGnEAtW8ClFTfOpDs0=";
+        rev = "140d0a103c39423cf2e8647c6bb1ea096440ff8b";
+        hash = "sha256-NktY81nq0rY36CCQzUUCF0h7ETgDJSFWqO/lnEVPczA=";
       };
       meta.homepage = "https://github.com/gmlarumbe/tree-sitter-systemverilog";
     };
@@ -3632,12 +3632,12 @@
     };
     zsh = buildGrammar {
       language = "zsh";
-      version = "0.0.0+rev=7a59340";
+      version = "0.0.0+rev=77eee01";
       src = fetchFromGitHub {
         owner = "georgeharker";
         repo = "tree-sitter-zsh";
-        rev = "7a593401efb5418ffdedbe3c0e4c61c6d240166d";
-        hash = "sha256-KCvuyVWR09jlTk+za0FA/z89O5deToxvJ9zNQoBq/+E=";
+        rev = "77eee01fa3226133e7ae49c2297de558ebb75df0";
+        hash = "sha256-vWknWbm6AdMWEbL4+t479Pf0HAnX9tR1GGbYu8A/puo=";
       };
       meta.homepage = "https://github.com/georgeharker/tree-sitter-zsh";
     };

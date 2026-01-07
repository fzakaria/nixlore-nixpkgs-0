From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] vimPlugins.nvim-treesitter: update grammars
Date: Wed, 07 Jan 2026 17:22:12 +0000
Message-ID: <477806.patch.0e84a3995b5e@nixpkgs.nixlore.dev>
In-Reply-To: <477806@nixpkgs.nixlore.dev>
References: <477806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477806/commits/0e84a3995b5e6ef60b4d04035b7507612d84a9a5
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../vim/plugins/nvim-treesitter/generated.nix | 118 ++++++++++--------
 1 file changed, 66 insertions(+), 52 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index ae72ba377b59..10847d485c3d 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -145,12 +145,12 @@
     };
     beancount = buildGrammar {
       language = "beancount";
-      version = "0.0.0+rev=b7a2557";
+      version = "0.0.0+rev=653cce3";
       src = fetchFromGitHub {
         owner = "polarmutex";
         repo = "tree-sitter-beancount";
-        rev = "b7a2557e6c8cf1dc70a52cece1861522ad3903fc";
-        hash = "sha256-E8FPmskJr1OQ55w52FUi9zub7BTZ6neX3VHypjEyRek=";
+        rev = "653cce316fbff8d212a2488ae13df648efb542a4";
+        hash = "sha256-SHEGsVac8HMl/PpdZ4GyRHzEti8HXBJrXnx0hoFd9qU=";
       };
       meta.homepage = "https://github.com/polarmutex/tree-sitter-beancount";
     };
@@ -233,12 +233,12 @@
     };
     c3 = buildGrammar {
       language = "c3";
-      version = "0.0.0+rev=6b4e912";
+      version = "0.0.0+rev=805f776";
       src = fetchFromGitHub {
         owner = "c3lang";
         repo = "tree-sitter-c3";
-        rev = "6b4e9127f90fa35d39f5314211bc5f7e304304bb";
-        hash = "sha256-fkCW4RNyWaXuIy7SDGxqeUU2SLbJ+b5Jv/CY1RYiAsY=";
+        rev = "805f776dcfbfef5c9baf4270ec942b3e8dc7ff16";
+        hash = "sha256-XA0jEX4dxA6PmXMoLnaul1DKGn3NoeFm2J3qpkBuCXo=";
       };
       meta.homepage = "https://github.com/c3lang/tree-sitter-c3";
     };
@@ -476,12 +476,12 @@
     };
     desktop = buildGrammar {
       language = "desktop";
-      version = "0.0.0+rev=317de59";
+      version = "0.0.0+rev=c0279c1";
       src = fetchFromGitHub {
         owner = "ValdezFOmar";
         repo = "tree-sitter-desktop";
-        rev = "317de59070dd4f8bd0af03dd3dea5dda0e7a0449";
-        hash = "sha256-FX0uPZfefRLuFvBR3uVGAmBvukSjaN0/pN580edqxxs=";
+        rev = "c0279c1fb1e2e1f06f374437815d4abda02e30b2";
+        hash = "sha256-439O9Ef8BSUwHe7UL2/nPkJWZWwQtkmsacZbr3ylD+U=";
       };
       meta.homepage = "https://github.com/ValdezFOmar/tree-sitter-desktop";
     };
@@ -610,12 +610,12 @@
     };
     editorconfig = buildGrammar {
       language = "editorconfig";
-      version = "0.0.0+rev=3d49942";
+      version = "0.0.0+rev=f8e8a4c";
       src = fetchFromGitHub {
         owner = "ValdezFOmar";
         repo = "tree-sitter-editorconfig";
-        rev = "3d4994215125087ffea228ccec3654d313968579";
-        hash = "sha256-F1T5VzjtXNeV7fgX47xMXY1M4f6yh6oUOnZzaxuIGBs=";
+        rev = "f8e8a4cefe4de5d7e87bd129f3a69bdcdf73eebe";
+        hash = "sha256-y4lclfgqlYDFmpEFC1OhbUu6VQ6wDW1PEwF/BmtDvr0=";
       };
       meta.homepage = "https://github.com/ValdezFOmar/tree-sitter-editorconfig";
     };
@@ -1437,12 +1437,12 @@
     };
     javadoc = buildGrammar {
       language = "javadoc";
-      version = "0.0.0+rev=5c6157f";
+      version = "0.0.0+rev=373fbd8";
       src = fetchFromGitHub {
         owner = "rmuir";
         repo = "tree-sitter-javadoc";
-        rev = "5c6157fe1c44e843f739e11b41c48c5918ec8709";
-        hash = "sha256-mbTqYzTr78UIyx7Z/x4M4CU841BafvXVMzq678LtqGU=";
+        rev = "373fbd84f35aff70031426ed6edf3cdf52b93532";
+        hash = "sha256-T63QTS1ZdTWMcX8dxkhYDsHN6Kp5lUHX7nwJOCzjZMM=";
       };
       meta.homepage = "https://github.com/rmuir/tree-sitter-javadoc";
     };
@@ -1593,15 +1593,26 @@
     };
     kitty = buildGrammar {
       language = "kitty";
-      version = "0.0.0+rev=2e9b602";
+      version = "0.0.0+rev=f821c16";
       src = fetchFromGitHub {
         owner = "OXY2DEV";
         repo = "tree-sitter-kitty";
-        rev = "2e9b602ca676cac63887cca5a4535106f3475c82";
-        hash = "sha256-9knYf4/0G8zX2grWJi6U/1TQmUWQCjdMK3Vd/fw93C0=";
+        rev = "f821c16397ffab5b776d8781245215811438a624";
+        hash = "sha256-vjfKJng2AkVfnpQsJM86XrbVT3s0JXkwWEqEQS57n0M=";
       };
       meta.homepage = "https://github.com/OXY2DEV/tree-sitter-kitty";
     };
+    kos = buildGrammar {
+      language = "kos";
+      version = "0.0.0+rev=5f11d41";
+      src = fetchFromGitHub {
+        owner = "kos-lang";
+        repo = "tree-sitter-kos";
+        rev = "5f11d41b3150b0837e8b3964151ebb7fc4f367e9";
+        hash = "sha256-tdiNHUUTvUpH2JSPxxgx7aw5XTeUmk0hoM9gI/c/WOk=";
+      };
+      meta.homepage = "https://github.com/kos-lang/tree-sitter-kos";
+    };
     kotlin = buildGrammar {
       language = "kotlin";
       version = "0.0.0+rev=57fb456";
@@ -1726,12 +1737,12 @@
     };
     lua = buildGrammar {
       language = "lua";
-      version = "0.0.0+rev=97db867";
+      version = "0.0.0+rev=e284fce";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-lua";
-        rev = "97db86785105b198a760c82f146e4b52d889f386";
-        hash = "sha256-hfCpTx4P+EcvHQrXPoEuP9J0VbhtI0ZIG9hz4tvsno4=";
+        rev = "e284fcec45ead0d477e326fccd2cd4a68a89dae4";
+        hash = "sha256-GCdVwRvAHANeRFpHK1On3xb8ThYDo1wO1VQDNen+rAM=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-lua";
     };
@@ -1894,12 +1905,12 @@
     };
     nginx = buildGrammar {
       language = "nginx";
-      version = "0.0.0+rev=989da76";
+      version = "0.0.0+rev=47ade64";
       src = fetchFromGitHub {
         owner = "opa-oz";
         repo = "tree-sitter-nginx";
-        rev = "989da760be05a3334af3ec88705cbf57e6a9c41d";
-        hash = "sha256-tIbwsh7cnpm1jkIKaXQ7NI/LXWzEOsZyNLfe/qTNkkM=";
+        rev = "47ade644d754cce57974aac44d2c9450e823d4f4";
+        hash = "sha256-exbjYJouZYcxC3suV7byqSEwu2r8hHj/wehPpf5Aecc=";
       };
       meta.homepage = "https://github.com/opa-oz/tree-sitter-nginx";
     };
@@ -2397,12 +2408,12 @@
     };
     query = buildGrammar {
       language = "query";
-      version = "0.0.0+rev=a4e379d";
+      version = "0.0.0+rev=6350ad7";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-query";
-        rev = "a4e379d4a4b77a09e91c1c9e12d4b898214f990e";
-        hash = "sha256-fChdW/PAE9wfUAliGr8HXBNRvKqNExAr9aD8WYUWHVo=";
+        rev = "6350ad724e7b17a7eea712d4860b4d2ae892e0b6";
+        hash = "sha256-/nibZKIEeZFL0k5NkSnYVP0Eujojge5Hsw2jSoI6ncw=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-query";
     };
@@ -2571,14 +2582,14 @@
       };
       meta.homepage = "https://github.com/Hubro/tree-sitter-robot";
     };
-    robots = buildGrammar {
-      language = "robots";
-      version = "0.0.0+rev=8e3a420";
+    robots_txt = buildGrammar {
+      language = "robots_txt";
+      version = "0.0.0+rev=0c06610";
       src = fetchFromGitHub {
         owner = "opa-oz";
         repo = "tree-sitter-robots-txt";
-        rev = "8e3a4205b76236bb6dbebdbee5afc262ce38bb62";
-        hash = "sha256-OePLE85CWbl0hnre4Apq5Ix2GA8juGV2TE891Py4AME=";
+        rev = "0c066107e3548de79316a6a4ec771e2f7cf7c468";
+        hash = "sha256-fQq5agJ/xHsWxEJAydGxED4Z0bmREfXJ1t/EspBkYC8=";
       };
       meta.homepage = "https://github.com/opa-oz/tree-sitter-robots-txt";
     };
@@ -2973,12 +2984,12 @@
     };
     swift = buildGrammar {
       language = "swift";
-      version = "0.0.0+rev=78d84ef";
+      version = "0.0.0+rev=82a239e";
       src = fetchFromGitHub {
         owner = "alex-pinkus";
         repo = "tree-sitter-swift";
-        rev = "78d84ef82c387fceeb6094038da28717ea052e39";
-        hash = "sha256-ApR65kRt1j1K5yngBEH1SxDDXzZaUF4gqVieducvkHU=";
+        rev = "82a239e4c164b0567fb99b80b53f99ba661f2168";
+        hash = "sha256-R2fslIoQ1D3QrbbTm9i5t7UFjMmVrrol+ECHUHZM22E=";
       };
       generate = true;
       meta.homepage = "https://github.com/alex-pinkus/tree-sitter-swift";
@@ -3074,12 +3085,12 @@
     };
     templ = buildGrammar {
       language = "templ";
-      version = "0.0.0+rev=3057cd4";
+      version = "0.0.0+rev=1c6db04";
       src = fetchFromGitHub {
         owner = "vrischmann";
         repo = "tree-sitter-templ";
-        rev = "3057cd485f7f23a8ad24107c6adc604f8c5ce3db";
-        hash = "sha256-iv5Egh0CcBEsD86IGESI5Bn0NcGji3wruD8UR1JNlk0=";
+        rev = "1c6db04effbcd7773c826bded9783cbc3061bd55";
+        hash = "sha256-n+TJLNB6AoFOjkqpb8vkxXsXno/vE8M8yRzVflRUVd0=";
       };
       meta.homepage = "https://github.com/vrischmann/tree-sitter-templ";
     };
@@ -3243,12 +3254,12 @@
     };
     typespec = buildGrammar {
       language = "typespec";
-      version = "0.0.0+rev=814c982";
+      version = "0.0.0+rev=395bef1";
       src = fetchFromGitHub {
         owner = "happenslol";
         repo = "tree-sitter-typespec";
-        rev = "814c98283fd92a248ba9d49ebfe61bc672a35875";
-        hash = "sha256-3/zNoawx1DsKmG0KFvJD+o80IMBsJd2VV2ng+fSrV1c=";
+        rev = "395bef1e1eb4dd18365401642beb534e8a244056";
+        hash = "sha256-N+clb40CgGzjyvC9b/qMhbSUZ6VsLJzK7N1k5iq2seY=";
       };
       meta.homepage = "https://github.com/happenslol/tree-sitter-typespec";
     };
@@ -3332,12 +3343,12 @@
     };
     v = buildGrammar {
       language = "v";
-      version = "0.0.0+rev=5f6c9c4";
+      version = "0.0.0+rev=9cf6a37";
       src = fetchFromGitHub {
         owner = "vlang";
         repo = "v-analyzer";
-        rev = "5f6c9c414f6e1ca3b991830c2d32b4cb83bef383";
-        hash = "sha256-dyiAqfc6I1FG+C0pLzUaKqEWesLqvdYZ9gL5rgkikAU=";
+        rev = "9cf6a37689f06b17d170dec644ace81eb8eab280";
+        hash = "sha256-rHqWpUgWgfHXGJzTfXcftbol7IU0RPVaFSsne+qcUa4=";
       };
       location = "tree_sitter_v";
       meta.homepage = "https://github.com/vlang/v-analyzer";
@@ -3388,12 +3399,12 @@
     };
     vim = buildGrammar {
       language = "vim";
-      version = "0.0.0+rev=8b8db7d";
+      version = "0.0.0+rev=78866ca";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-vim";
-        rev = "8b8db7d8e4db799ab6b0db25a7990c2890133c1e";
-        hash = "sha256-fMeDDK0pdpZ37mSGvvcw9PjxqyOMF6TVDib71GaWqO4=";
+        rev = "78866caaacf123f4d9d227fe1ab521cc62167a88";
+        hash = "sha256-5eNRU85XnB4NxnTRdJMuPnYh5FPhrxkxZIatbKyWgCM=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-vim";
     };
@@ -3510,12 +3521,12 @@
     };
     xresources = buildGrammar {
       language = "xresources";
-      version = "0.0.0+rev=ff2b89e";
+      version = "0.0.0+rev=f60fb1e";
       src = fetchFromGitHub {
         owner = "ValdezFOmar";
         repo = "tree-sitter-xresources";
-        rev = "ff2b89e99d7760e77544b662125df84d7be1641d";
-        hash = "sha256-7vAW7ak7F21dkkKB58In4j8h0GGmNZBj3hoyTpNlSt8=";
+        rev = "f60fb1e661d85f35fb8e7b988a41d2a74f65bfd4";
+        hash = "sha256-+rwucV717Xn/S0VhPh4CxY8QfcqiRqZNBj0Vdd39ygs=";
       };
       meta.homepage = "https://github.com/ValdezFOmar/tree-sitter-xresources";
     };
@@ -4050,6 +4061,9 @@
     kitty = buildQueries {
       language = "kitty";
     };
+    kos = buildQueries {
+      language = "kos";
+    };
     kotlin = buildQueries {
       language = "kotlin";
     };
@@ -4311,8 +4325,8 @@
     robot = buildQueries {
       language = "robot";
     };
-    robots = buildQueries {
-      language = "robots";
+    robots_txt = buildQueries {
+      language = "robots_txt";
     };
     roc = buildQueries {
       language = "roc";

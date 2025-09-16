From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.nvim-treesitter: update grammars
Date: Tue, 16 Sep 2025 05:37:11 +0000
Message-ID: <443340.patch.263fc11c5b06@nixpkgs.nixlore.dev>
In-Reply-To: <443340@nixpkgs.nixlore.dev>
References: <443340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443340/commits/263fc11c5b06d43b829953fc846794ce9e379134
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../vim/plugins/nvim-treesitter/generated.nix | 131 ++++++++++--------
 1 file changed, 71 insertions(+), 60 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index 6b387bd73ca6..d3e0c7812699 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -99,12 +99,12 @@
   };
   authzed = buildGrammar {
     language = "authzed";
-    version = "0.0.0+rev=1dec7e1";
+    version = "0.0.0+rev=83e5c26";
     src = fetchFromGitHub {
       owner = "mleonidas";
       repo = "tree-sitter-authzed";
-      rev = "1dec7e1af96c56924e3322cd85fdce15d0a31d00";
-      hash = "sha256-qPSQF95DO7WByVy9YXEOus3q3U4QfWuUFbJGVXd4EtQ=";
+      rev = "83e5c26a8687eb4688fe91d690c735cc3d21ad81";
+      hash = "sha256-xJDueA0qydB2dsmnIKPBU6P+4mSDO3vAQehHuyZpq/I=";
     };
     meta.homepage = "https://github.com/mleonidas/tree-sitter-authzed";
   };
@@ -121,12 +121,12 @@
   };
   bash = buildGrammar {
     language = "bash";
-    version = "0.0.0+rev=b930fed";
+    version = "0.0.0+rev=cef0974";
     src = fetchFromGitHub {
       owner = "tree-sitter";
       repo = "tree-sitter-bash";
-      rev = "b930fed16910a74c230e09ea5b97f671448d2116";
-      hash = "sha256-7VZRkoQc6l+YWzdsnXM6FlTzJq/eCgH1/SWkh6WTjp8=";
+      rev = "cef0974919c6fc7647a24ed1d89b291264b5abca";
+      hash = "sha256-zy9H1HUofrURNmuS2d2N0Y+iQ8lDdsJdtocaS3PhuKQ=";
     };
     meta.homepage = "https://github.com/tree-sitter/tree-sitter-bash";
   };
@@ -396,12 +396,12 @@
   };
   cpp = buildGrammar {
     language = "cpp";
-    version = "0.0.0+rev=077f14f";
+    version = "0.0.0+rev=e89fbaf";
     src = fetchFromGitHub {
       owner = "tree-sitter";
       repo = "tree-sitter-cpp";
-      rev = "077f14ffd2de226ac95808596989c705f6dee289";
-      hash = "sha256-xOYuzYil5jieikb8Brt3mjtoOER2ZVO6zfSlWFn7ZbY=";
+      rev = "e89fbaf0a4d294526c58259c40d5b3c16401f4e9";
+      hash = "sha256-8yuTcbBEeEZisVgTZUEJb2p0AClvBZ4BuTfG1MKlYg8=";
     };
     meta.homepage = "https://github.com/tree-sitter/tree-sitter-cpp";
   };
@@ -452,12 +452,12 @@
   };
   cylc = buildGrammar {
     language = "cylc";
-    version = "0.0.0+rev=5517eca";
+    version = "0.0.0+rev=6d1d811";
     src = fetchFromGitHub {
       owner = "elliotfontaine";
       repo = "tree-sitter-cylc";
-      rev = "5517ecade85b1de85ed8e0cb742b81decc64183a";
-      hash = "sha256-nKlQ80s7JytMsvJdoIdGmWo3KRs9YDe3W3PBjcvSB1A=";
+      rev = "6d1d81137112299324b526477ce1db989ab58fb8";
+      hash = "sha256-jgQCTM36S8UwSyT4LAfcX4DUIl2OYVMeQdDg3zRrw00=";
     };
     meta.homepage = "https://github.com/elliotfontaine/tree-sitter-cylc";
   };
@@ -619,12 +619,12 @@
   };
   editorconfig = buildGrammar {
     language = "editorconfig";
-    version = "0.0.0+rev=17be0e8";
+    version = "0.0.0+rev=de41a82";
     src = fetchFromGitHub {
       owner = "ValdezFOmar";
       repo = "tree-sitter-editorconfig";
-      rev = "17be0e84ac012b6731626baf6920ff24e1865a03";
-      hash = "sha256-ktWPp0pH44FsddH744GpC1KnMDEe7smglBpspwApawU=";
+      rev = "de41a82984170f3c1c4ff20f2e8b906e5a860e1d";
+      hash = "sha256-VVxNdzbgvDhrJ/BCBHHGd8+p5PJc1ymxgzV112TgY8Y=";
     };
     meta.homepage = "https://github.com/ValdezFOmar/tree-sitter-editorconfig";
   };
@@ -795,12 +795,12 @@
   };
   foam = buildGrammar {
     language = "foam";
-    version = "0.0.0+rev=f08bb76";
+    version = "0.0.0+rev=472c24f";
     src = fetchFromGitHub {
       owner = "FoamScience";
       repo = "tree-sitter-foam";
-      rev = "f08bb76892b93e5b23c45ac3bd6b1eea5df323cc";
-      hash = "sha256-boH5WJNwJmZKN4JCcFvVdAU06ZRj6Zdsq3NibSWjAr8=";
+      rev = "472c24f11a547820327fb1be565bcfff98ea96a4";
+      hash = "sha256-CjCnMnsD3uZS0qEcnlLa6JrFyH88KbDITwBAdRTvVMY=";
     };
     meta.homepage = "https://github.com/FoamScience/tree-sitter-foam";
   };
@@ -1049,12 +1049,12 @@
   };
   go = buildGrammar {
     language = "go";
-    version = "0.0.0+rev=1547678";
+    version = "0.0.0+rev=9d78054";
     src = fetchFromGitHub {
       owner = "tree-sitter";
       repo = "tree-sitter-go";
-      rev = "1547678a9da59885853f5f5cc8a99cc203fa2e2c";
-      hash = "sha256-y7bTET8ypPczPnMVlCaiZuswcA7vFrDOc2jlbfVk5Sk=";
+      rev = "9d780544a2226ccd1a2a57299903d51d0d8c8951";
+      hash = "sha256-CXJTZfGCb0rcchFSjaxcq8Jz3t6FMMbmt0RlaDLI59k=";
     };
     meta.homepage = "https://github.com/tree-sitter/tree-sitter-go";
   };
@@ -1325,12 +1325,12 @@
   };
   html = buildGrammar {
     language = "html";
-    version = "0.0.0+rev=9fc04b9";
+    version = "0.0.0+rev=2817380";
     src = fetchFromGitHub {
       owner = "tree-sitter";
       repo = "tree-sitter-html";
-      rev = "9fc04b9ef21a92e3ea9258f5690e4461394d7811";
-      hash = "sha256-Fow2kIM9PHwYEgkEuGcS3e4wxlzETtQk0DcMUkjbcaA=";
+      rev = "281738071a38865c9c52b41cd3f42a626407ffa1";
+      hash = "sha256-KfeXWHSJWBjVqn5f3FMnl6W82twEJK4fSiA/cMooEMg=";
     };
     meta.homepage = "https://github.com/tree-sitter/tree-sitter-html";
   };
@@ -1358,12 +1358,12 @@
   };
   hurl = buildGrammar {
     language = "hurl";
-    version = "0.0.0+rev=1124058";
+    version = "0.0.0+rev=597efbd";
     src = fetchFromGitHub {
       owner = "pfeiferj";
       repo = "tree-sitter-hurl";
-      rev = "1124058cd192e80d80914652a5850a5b1887cc10";
-      hash = "sha256-6Hd4VEjhxlfO9ofPr9YeSU4ZVbGEU0okYYjaG+hTkn0=";
+      rev = "597efbd7ce9a814bb058f48eabd055b1d1e12145";
+      hash = "sha256-sQjjx3DGfi0l8/XNOIoyFYAcDpaQOkD4Ics3g6vkgjM=";
     };
     meta.homepage = "https://github.com/pfeiferj/tree-sitter-hurl";
   };
@@ -1380,12 +1380,12 @@
   };
   idl = buildGrammar {
     language = "idl";
-    version = "0.0.0+rev=6ab5582";
+    version = "0.0.0+rev=914f1f9";
     src = fetchFromGitHub {
       owner = "cathaysia";
       repo = "tree-sitter-idl";
-      rev = "6ab5582bd47b86df75afe90cdd8dc55d2d480ce1";
-      hash = "sha256-PvUJR9SwmMWDO8kT8naNVwxneHhZ/rbuuWFl0R9m7aU=";
+      rev = "914f1f9bea4458427351f20c25bf263288aaeb66";
+      hash = "sha256-wlGd2vqtnBT70j5CykywVnlqTTDFkRx5uPr0vH1EurE=";
     };
     meta.homepage = "https://github.com/cathaysia/tree-sitter-idl";
   };
@@ -1446,34 +1446,34 @@
   };
   java = buildGrammar {
     language = "java";
-    version = "0.0.0+rev=968afb3";
+    version = "0.0.0+rev=12c4848";
     src = fetchFromGitHub {
       owner = "tree-sitter";
       repo = "tree-sitter-java";
-      rev = "968afb3c9be2d4dba4cd36f3580ee0b1a9c1c537";
-      hash = "sha256-L4cfPDbuZEqjq/w3Rz8fraorTMV095b4uXIqkQbSA/s=";
+      rev = "12c4848bc6cf2660d80b435f8d8de1a9d4676d04";
+      hash = "sha256-69WeoB9+aTd2rhLVPs8CpI+ZgG7yQdAE0bT/V+a55+Q=";
     };
     meta.homepage = "https://github.com/tree-sitter/tree-sitter-java";
   };
   javadoc = buildGrammar {
     language = "javadoc";
-    version = "0.0.0+rev=fea74f5";
+    version = "0.0.0+rev=a1917ed";
     src = fetchFromGitHub {
       owner = "rmuir";
       repo = "tree-sitter-javadoc";
-      rev = "fea74f50f5a6dcef575687703b82a96f9e6d1312";
-      hash = "sha256-m0aqRV37o0/HypshZDvKDg8thv3ey32sMHmLkf7g7lw=";
+      rev = "a1917ed4cbf5c9438abbeb0a9d02b2d87bfebf7c";
+      hash = "sha256-QWOX8O56wHt9u2Y5d1SwdKgh5aX8grAoUjRFrd5He7c=";
     };
     meta.homepage = "https://github.com/rmuir/tree-sitter-javadoc";
   };
   javascript = buildGrammar {
     language = "javascript";
-    version = "0.0.0+rev=44c892e";
+    version = "0.0.0+rev=22da14e";
     src = fetchFromGitHub {
       owner = "tree-sitter";
       repo = "tree-sitter-javascript";
-      rev = "44c892e0be055ac465d5eeddae6d3e194424e7de";
-      hash = "sha256-2Jj/SUG+k8lHlGSuPZvHjJojvQFgDiZHZzH8xLu7suE=";
+      rev = "22da14e17db59c35aae2b9da2728337c301ce741";
+      hash = "sha256-zA7CTs8yAZQohRndS5iA7y9XEVT3VUorOAxoRnyoWxU=";
     };
     meta.homepage = "https://github.com/tree-sitter/tree-sitter-javascript";
   };
@@ -1514,23 +1514,23 @@
   };
   jsdoc = buildGrammar {
     language = "jsdoc";
-    version = "0.0.0+rev=a417db5";
+    version = "0.0.0+rev=658d18d";
     src = fetchFromGitHub {
       owner = "tree-sitter";
       repo = "tree-sitter-jsdoc";
-      rev = "a417db5dbdd869fccb6a8b75ec04459e1d4ccd2c";
-      hash = "sha256-MMLgza5H9NWYn9jtOumwg3cz3hqb8GQGFc/yRSvUIVI=";
+      rev = "658d18dcdddb75c760363faa4963427a7c6b52db";
+      hash = "sha256-xjLC56NiOwwb5BJ2DLiG3rknMR3rrcYrPuHI24NVL+M=";
     };
     meta.homepage = "https://github.com/tree-sitter/tree-sitter-jsdoc";
   };
   json = buildGrammar {
     language = "json";
-    version = "0.0.0+rev=fd38547";
+    version = "0.0.0+rev=532a34b";
     src = fetchFromGitHub {
       owner = "tree-sitter";
       repo = "tree-sitter-json";
-      rev = "fd38547e2fe5738e5b173e5f40a27df261224bba";
-      hash = "sha256-61X7gSL3SeJvvWokSvZmxyy1wmYhRZNLBX9x31XrIfY=";
+      rev = "532a34b9e5a64fdcd5a8748a917fd489aa06d6fb";
+      hash = "sha256-x56k56CkN4Xx0Lqnlumk/IW2bn7Y9LubSYs4/3o53q0=";
     };
     meta.homepage = "https://github.com/tree-sitter/tree-sitter-json";
   };
@@ -1880,12 +1880,12 @@
   };
   mlir = buildGrammar {
     language = "mlir";
-    version = "0.0.0+rev=1f3bc2f";
+    version = "0.0.0+rev=ef7a2ef";
     src = fetchFromGitHub {
       owner = "artagnon";
       repo = "tree-sitter-mlir";
-      rev = "1f3bc2fd4d4e28361d1ff75cf5763e1d0c2b6348";
-      hash = "sha256-EYi3LEezPRZXl+/TLSVHBlCjTjE4iRSwHhC3NSmxYgg=";
+      rev = "ef7a2efed65814aa394875e2b578ff6aeb272b41";
+      hash = "sha256-inaZkF2f13tT3kQvs/QLbr0iMUs7a6vqmguyw+/gEwg=";
     };
     generate = true;
     meta.homepage = "https://github.com/artagnon/tree-sitter-mlir";
@@ -2516,12 +2516,12 @@
   };
   regex = buildGrammar {
     language = "regex";
-    version = "0.0.0+rev=b638d29";
+    version = "0.0.0+rev=b2ac15e";
     src = fetchFromGitHub {
       owner = "tree-sitter";
       repo = "tree-sitter-regex";
-      rev = "b638d29335ef41215b86732dd51be34c701ef683";
-      hash = "sha256-KHPwvjqvgqLKGL/OeotF1djSSSrAsb2H3CNUmgiva18=";
+      rev = "b2ac15e27fce703d2f37a79ccd94a5c0cbe9720b";
+      hash = "sha256-bR0K6SR19QuQwDUic+CJ69VQTSGqry5a5IOpPTVJFlo=";
     };
     meta.homepage = "https://github.com/tree-sitter/tree-sitter-regex";
   };
@@ -2558,6 +2558,17 @@
     };
     meta.homepage = "https://github.com/rescript-lang/tree-sitter-rescript";
   };
+  rifleconf = buildGrammar {
+    language = "rifleconf";
+    version = "0.0.0+rev=b215640";
+    src = fetchFromGitHub {
+      owner = "purarue";
+      repo = "tree-sitter-rifleconf";
+      rev = "b215640ba72a9a8cac6f5d95dbc3d320cb546e13";
+      hash = "sha256-Bc/u9Zvkz2+hV6tEedjMH9Iw2hBGM3GGMd42700nudE=";
+    };
+    meta.homepage = "https://github.com/purarue/tree-sitter-rifleconf";
+  };
   rnoweb = buildGrammar {
     language = "rnoweb";
     version = "0.0.0+rev=1a74dc0";
@@ -2648,12 +2659,12 @@
   };
   rust = buildGrammar {
     language = "rust";
-    version = "0.0.0+rev=3bfef41";
+    version = "0.0.0+rev=2a58b00";
     src = fetchFromGitHub {
       owner = "tree-sitter";
       repo = "tree-sitter-rust";
-      rev = "3bfef41a01ab49a25ffdecf998823b4b82fcaf69";
-      hash = "sha256-oRBsIaNZDgBt1JSiGzgg+1JNbkDuGV2cxE1p0cZlFQc=";
+      rev = "2a58b00ed44829eebcbe6f932604093b9396a43b";
+      hash = "sha256-qvU0oHxfCeL4HyLb7QX9+UELk7CSUTvk03r3AU0bX98=";
     };
     meta.homepage = "https://github.com/tree-sitter/tree-sitter-rust";
   };
@@ -2916,12 +2927,12 @@
   };
   supercollider = buildGrammar {
     language = "supercollider";
-    version = "0.0.0+rev=c6145ca";
+    version = "0.0.0+rev=613bac2";
     src = fetchFromGitHub {
       owner = "madskjeldgaard";
       repo = "tree-sitter-supercollider";
-      rev = "c6145cad24e19485f6ceb86e0a1be479d6537fb0";
-      hash = "sha256-9t7yWtzuzY19M22q5Aiu+hVX2bkBTm3AmUi6ZSc4psQ=";
+      rev = "613bac2ddc30bff4f0a1d88b1aa7e5ec8ca37028";
+      hash = "sha256-ANbIC8Azbu9jXzXoWw5f3dHFh5FPZOW5zoubmCYGfZg=";
     };
     meta.homepage = "https://github.com/madskjeldgaard/tree-sitter-supercollider";
   };
@@ -3564,12 +3575,12 @@
   };
   zig = buildGrammar {
     language = "zig";
-    version = "0.0.0+rev=b71afff";
+    version = "0.0.0+rev=6479aa1";
     src = fetchFromGitHub {
       owner = "tree-sitter-grammars";
       repo = "tree-sitter-zig";
-      rev = "b71affffdb4222ff2d2dea6e164f76603b0be6bc";
-      hash = "sha256-QAlYyeIwIH2p51Rt4cVpKkcT+JQvWlw1AII4122oQa8=";
+      rev = "6479aa13f32f701c383083d8b28360ebd682fb7d";
+      hash = "sha256-T9Q6EhJ20tH5v1fUlnNA3UcdX52DMZE/PQjPWQtcHw0=";
     };
     meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-zig";
   };

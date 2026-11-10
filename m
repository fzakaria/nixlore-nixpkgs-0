From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] vimPlugins.nvim-treesitter: update grammars
Date: Tue, 10 Nov 2026 21:58:37 +0000
Message-ID: <586430.patch.24ffe0905b00@nixpkgs.nixlore.dev>
In-Reply-To: <586430@nixpkgs.nixlore.dev>
References: <586430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586430/commits/24ffe0905b00b5749d291e86066f3e99e6fcadde
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/nvim-treesitter/generated.nix | 262 +++++++++---------
 1 file changed, 124 insertions(+), 138 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index d10a0182e926..f582b384c6f3 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -27,12 +27,12 @@
   parsers = {
     ada = buildGrammar {
       language = "ada";
-      version = "0.0.0+rev=a45fd9c";
+      version = "0.0.0+rev=b1d2035";
       src = fetchFromGitHub {
         owner = "briot";
         repo = "tree-sitter-ada";
-        rev = "a45fd9c65a791cbe7d146e85a53fbe43a6d52a61";
-        hash = "sha256-3PC7gtVH2jZQDoSENT3i/lLt0PFoKyRnKua68mTt9s8=";
+        rev = "b1d2035a83c43c0c66bf249ef8188ddfd12b9ca0";
+        hash = "sha256-/LApgZi83buTd5mHiSv1nejk9yVA2dNtT5DB21g1LtQ=";
       };
       meta.homepage = "https://github.com/briot/tree-sitter-ada";
     };
@@ -63,12 +63,12 @@
     };
     apex = buildGrammar {
       language = "apex";
-      version = "0.0.0+rev=da568ee";
+      version = "0.0.0+rev=218083d";
       src = fetchFromGitHub {
         owner = "aheber";
         repo = "tree-sitter-sfapex";
-        rev = "da568eee10ce4724a40f368b2b7e795dacb4f1ba";
-        hash = "sha256-lnRmC8eGcoVIFpn9pB2XbvNSiHxR9h9Vup6aJUOevIQ=";
+        rev = "218083d5ddd8d8614e9e31a6c203807f61f43348";
+        hash = "sha256-oaQv9y5KaZYsxgQC8v9RCCfnDsEeEIF46+huuo3KU/I=";
       };
       location = "apex";
       meta.homepage = "https://github.com/aheber/tree-sitter-sfapex";
@@ -213,23 +213,23 @@
     };
     bp = buildGrammar {
       language = "bp";
-      version = "0.0.0+rev=ee641d1";
+      version = "0.0.0+rev=7fcdf70";
       src = fetchFromGitHub {
         owner = "ambroisie";
         repo = "tree-sitter-bp";
-        rev = "ee641d15390183d7535777947ce0f2f1fbcee69f";
-        hash = "sha256-sCvz8Bf0nffSyis9rhppD/iCrlTyTLPAeH6WXg0N6+Y=";
+        rev = "7fcdf705e70651ac4e767a88a6977f639ecad73a";
+        hash = "sha256-CGpYsbVkoG0MO9SPWn9Bf1okrpKZ1z1/wSqIzlAeKVI=";
       };
       meta.homepage = "https://github.com/ambroisie/tree-sitter-bp";
     };
     bpftrace = buildGrammar {
       language = "bpftrace";
-      version = "0.0.0+rev=8269e49";
+      version = "0.0.0+rev=75d72c2";
       src = fetchFromGitHub {
         owner = "sgruszka";
         repo = "tree-sitter-bpftrace";
-        rev = "8269e497af01ef26edea3283bc21ed71ada61f44";
-        hash = "sha256-ZaRyPsZ1JPmsGahSS2WYbRoiGWSM9psN1O5JrsBgH3U=";
+        rev = "75d72c276910304b19cd76a990fe6ba7beebb59b";
+        hash = "sha256-BcULyoFqcuG/5KI2MV80tz2qn2Ue+MWa/0IeZGu/PeM=";
       };
       meta.homepage = "https://github.com/sgruszka/tree-sitter-bpftrace";
     };
@@ -246,23 +246,23 @@
     };
     c = buildGrammar {
       language = "c";
-      version = "0.0.0+rev=b780e47";
+      version = "0.0.0+rev=f3202ac";
       src = fetchFromGitHub {
-        owner = "tree-sitter";
+        owner = "tree-sitter-grammars";
         repo = "tree-sitter-c";
-        rev = "b780e47fc780ddc8da13afa35a3f4ed5c157823d";
-        hash = "sha256-Juuf57GQI7OAP6O03KtSzyKJAoXtGKjyYJ+sTM1A4mU=";
+        rev = "f3202ac4f1041e0b0a2b908147d5dd0e951da7b1";
+        hash = "sha256-MKuStLNV7VQy1wZEBqECCRuBnzvVwmAaLTKFWG1AQkY=";
       };
-      meta.homepage = "https://github.com/tree-sitter/tree-sitter-c";
+      meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-c";
     };
     c3 = buildGrammar {
       language = "c3";
-      version = "0.0.0+rev=e4d3418";
+      version = "0.0.0+rev=3d673a3";
       src = fetchFromGitHub {
         owner = "c3lang";
         repo = "tree-sitter-c3";
-        rev = "e4d3418873ff9f36c71474b5b08c204289f46fb0";
-        hash = "sha256-wakeoXv/42fy7F7beYGNvqMANpzpC3jOsv6kK5NY+4Q=";
+        rev = "3d673a303116418866490ca2cb74551bd13f53d6";
+        hash = "sha256-qQgAMK2BmE2w1MgzJvLqJq0C22yEGWEF3E9D+kl60xU=";
       };
       meta.homepage = "https://github.com/c3lang/tree-sitter-c3";
     };
@@ -323,12 +323,12 @@
     };
     circom = buildGrammar {
       language = "circom";
-      version = "0.0.0+rev=0215052";
+      version = "0.0.0+rev=75f447f";
       src = fetchFromGitHub {
         owner = "Decurity";
         repo = "tree-sitter-circom";
-        rev = "02150524228b1e6afef96949f2d6b7cc0aaf999e";
-        hash = "sha256-wosqwiDkK1rytGWMJApz1M42Sme9OaWXC0rmj7vM4g8=";
+        rev = "75f447fd955ec59082103f7e12fa46953d3f9484";
+        hash = "sha256-aHPAC4dDh+HYeoQTxAGwuu3DxpBM8kab718X5lcsX/I=";
       };
       meta.homepage = "https://github.com/Decurity/tree-sitter-circom";
     };
@@ -345,12 +345,12 @@
     };
     cmake = buildGrammar {
       language = "cmake";
-      version = "0.0.0+rev=58993af";
+      version = "0.0.0+rev=a3ec2b2";
       src = fetchFromGitHub {
         owner = "uyha";
         repo = "tree-sitter-cmake";
-        rev = "58993af75218bc99a1f5a04c832a5937e7c422cb";
-        hash = "sha256-zfdjVYSiLoYH/Xj+kT8CdKNQ7f96UptG7Yy/4IxVkfQ=";
+        rev = "a3ec2b2144daf7132e7ee824d8cab9610523d10f";
+        hash = "sha256-bhxVq5Kc5aK9pQjx+zGlnBlXyJqASUrljOJjvEP3u20=";
       };
       meta.homepage = "https://github.com/uyha/tree-sitter-cmake";
     };
@@ -465,26 +465,15 @@
     };
     cue = buildGrammar {
       language = "cue";
-      version = "0.0.0+rev=ba43567";
+      version = "0.0.0+rev=eefee1c";
       src = fetchFromGitHub {
         owner = "eonpatapon";
         repo = "tree-sitter-cue";
-        rev = "ba4356732fcf8b203f7f98cfb6e70390d5dc1da8";
-        hash = "sha256-pi4q9j5DLp3Fi+jW10UKK667waoIU60FEZKfgJWtumI=";
+        rev = "eefee1c1ee76ccf0d7880814155b67c1738d5f89";
+        hash = "sha256-rLWR245VdbQmlQe6+4w+Hp425ph26r+jpJ/Rx4d/iGg=";
       };
       meta.homepage = "https://github.com/eonpatapon/tree-sitter-cue";
     };
-    cylc = buildGrammar {
-      language = "cylc";
-      version = "0.0.0+rev=6d1d811";
-      src = fetchFromGitHub {
-        owner = "elliotfontaine";
-        repo = "tree-sitter-cylc";
-        rev = "6d1d81137112299324b526477ce1db989ab58fb8";
-        hash = "sha256-jgQCTM36S8UwSyT4LAfcX4DUIl2OYVMeQdDg3zRrw00=";
-      };
-      meta.homepage = "https://github.com/elliotfontaine/tree-sitter-cylc";
-    };
     d = buildGrammar {
       language = "d";
       version = "0.0.0+rev=64f2793";
@@ -498,12 +487,12 @@
     };
     dart = buildGrammar {
       language = "dart";
-      version = "0.0.0+rev=3f0c7a8";
+      version = "0.0.0+rev=0038280";
       src = fetchFromGitHub {
         owner = "UserNobody14";
         repo = "tree-sitter-dart";
-        rev = "3f0c7a8309d89927e7cc6bef39569c815fddb2e5";
-        hash = "sha256-4LL6asiSdDLDXIPtGoXdDVqPMzK0BNshbMmNwebTCxA=";
+        rev = "0038280b774b65c1b89ba7fec50624d8baed9fe1";
+        hash = "sha256-JT5iEnWfw0s061sLqeqkMxs/EUfqkFmD3BIMMGSC7IU=";
       };
       meta.homepage = "https://github.com/UserNobody14/tree-sitter-dart";
     };
@@ -676,12 +665,12 @@
     };
     elixir = buildGrammar {
       language = "elixir";
-      version = "0.0.0+rev=4b0c711";
+      version = "0.0.0+rev=cb32ccb";
       src = fetchFromGitHub {
         owner = "elixir-lang";
         repo = "tree-sitter-elixir";
-        rev = "4b0c7118760af58a2e7081bbc8396e136f820b37";
-        hash = "sha256-FdYOWImh1mEJpAswxrnCcnGL9O4J0IWWqdXu1ndpQrg=";
+        rev = "cb32ccbe17c67037b09e31bf9beb22cdae6ed8e9";
+        hash = "sha256-r+B0y2OmvKz2nKIXHNmaAPlwaoOM7bJPGIFBTfhThRE=";
       };
       meta.homepage = "https://github.com/elixir-lang/tree-sitter-elixir";
     };
@@ -841,12 +830,12 @@
     };
     fortran = buildGrammar {
       language = "fortran";
-      version = "0.0.0+rev=2bc0220";
+      version = "0.0.0+rev=72f8759";
       src = fetchFromGitHub {
         owner = "stadelmanma";
         repo = "tree-sitter-fortran";
-        rev = "2bc0220f34ca660ec9571c54ea57ed5363338de1";
-        hash = "sha256-tkR/1Tj7jrH4XuJaWsH8joWU7XGptq2n4BJ38MCieCs=";
+        rev = "72f8759dea28ff6671e0868a9ed5ad4a18413917";
+        hash = "sha256-s6QfWAu7zDkQjn4H28BAaIEIOGd/0F0h/59OOtZKNw8=";
       };
       meta.homepage = "https://github.com/stadelmanma/tree-sitter-fortran";
     };
@@ -1375,12 +1364,12 @@
     };
     hurl = buildGrammar {
       language = "hurl";
-      version = "0.0.0+rev=3343774";
+      version = "0.0.0+rev=83defb6";
       src = fetchFromGitHub {
         owner = "pfeiferj";
         repo = "tree-sitter-hurl";
-        rev = "3343774c9dff87570dd5d5b90d5e92405678d1d5";
-        hash = "sha256-3CUxaokNyayxxZ8u2LVXBmaiVuzCJL5UarE/cKlYVZw=";
+        rev = "83defb6c6577442ffdf313f0e464e1524094ea01";
+        hash = "sha256-Iw7Wo/Er1YYlJj1C6lB4DoyAqk+OrMyxq5DbtmS91wk=";
       };
       meta.homepage = "https://github.com/pfeiferj/tree-sitter-hurl";
     };
@@ -1408,12 +1397,12 @@
     };
     idris = buildGrammar {
       language = "idris";
-      version = "0.0.0+rev=9fe334f";
+      version = "0.0.0+rev=5104c80";
       src = fetchFromGitHub {
         owner = "kayhide";
         repo = "tree-sitter-idris";
-        rev = "9fe334fb603fdce0e84349ed78f41ae3d2f7036b";
-        hash = "sha256-Y3UN9sldWw5MLvdi8bGTzid2p5h27pMICEb6tvZbC4w=";
+        rev = "5104c80fda9cb767f8d8000452c38ddf09ecb382";
+        hash = "sha256-U7mzr4w3rOMUkOT1+MYQ+MJZ09kBb3EoNcL1QndQS5I=";
       };
       meta.homepage = "https://github.com/kayhide/tree-sitter-idris";
     };
@@ -1477,12 +1466,12 @@
     };
     javadoc = buildGrammar {
       language = "javadoc";
-      version = "0.0.0+rev=c760949";
+      version = "0.0.0+rev=d2b4d37";
       src = fetchFromGitHub {
         owner = "rmuir";
         repo = "tree-sitter-javadoc";
-        rev = "c760949aa76745f9f6f7b023cccfe5f01679ae90";
-        hash = "sha256-do/WIKHj3s/5sVaoPnkECAyTAMDOU8ortglHJMtyIvY=";
+        rev = "d2b4d375f354aa70cd61fad28c62e80dd84e3ad2";
+        hash = "sha256-y+EuUUS1gdAde1YLl289d1INemAgSGZDtjTITDCY6ss=";
       };
       meta.homepage = "https://github.com/rmuir/tree-sitter-javadoc";
     };
@@ -1499,12 +1488,12 @@
     };
     jinja = buildGrammar {
       language = "jinja";
-      version = "0.0.0+rev=c213d37";
+      version = "0.0.0+rev=v0.13.1";
       src = fetchFromGitHub {
         owner = "cathaysia";
         repo = "tree-sitter-jinja";
-        rev = "c213d3745ccdcaaa858869181c7b1bf9557a025f";
-        hash = "sha256-DgHJ3pwLG6yLxzIaNSB+wpmt8Wl0CLdYcfOx+MDr39A=";
+        tag = "v0.13.1";
+        hash = "sha256-CnK5gFUWX9x6lXFpLURUP0hFY2iW/lEGewCpjNGqUUk=";
       };
       location = "tree-sitter-jinja";
       passthru.requires = [
@@ -1514,12 +1503,12 @@
     };
     jinja_inline = buildGrammar {
       language = "jinja_inline";
-      version = "0.0.0+rev=c213d37";
+      version = "0.0.0+rev=v0.13.1";
       src = fetchFromGitHub {
         owner = "cathaysia";
         repo = "tree-sitter-jinja";
-        rev = "c213d3745ccdcaaa858869181c7b1bf9557a025f";
-        hash = "sha256-DgHJ3pwLG6yLxzIaNSB+wpmt8Wl0CLdYcfOx+MDr39A=";
+        tag = "v0.13.1";
+        hash = "sha256-CnK5gFUWX9x6lXFpLURUP0hFY2iW/lEGewCpjNGqUUk=";
       };
       location = "tree-sitter-jinja_inline";
       meta.homepage = "https://github.com/cathaysia/tree-sitter-jinja";
@@ -1669,12 +1658,12 @@
     };
     kotlin = buildGrammar {
       language = "kotlin";
-      version = "0.0.0+rev=1852ea1";
+      version = "0.0.0+rev=d6af96d";
       src = fetchFromGitHub {
         owner = "fwcd";
         repo = "tree-sitter-kotlin";
-        rev = "1852ea17b7f60fb3f9d84e0b1555d56b46b39fb1";
-        hash = "sha256-7pFQyuRy2tJTL8g3zi6Q1W4AzaNpucu09lae4lmBEyE=";
+        rev = "d6af96d2e23ef0a8ff5ab512864378cf08fba311";
+        hash = "sha256-2tTfYl++2YheRTF5LP8vNKM2WSoW++q1GS+zBjX4tIw=";
       };
       meta.homepage = "https://github.com/fwcd/tree-sitter-kotlin";
     };
@@ -1769,12 +1758,12 @@
     };
     liquidsoap = buildGrammar {
       language = "liquidsoap";
-      version = "0.0.0+rev=a094345";
+      version = "0.0.0+rev=087fc44";
       src = fetchFromGitHub {
         owner = "savonet";
         repo = "tree-sitter-liquidsoap";
-        rev = "a094345ace46277b23dbcb81a5d8cd972df32183";
-        hash = "sha256-MtLdRTujZ/LOUkzcitgS0k8gIh08E14mWNFSFL61e/w=";
+        rev = "087fc44803a167ded3494ae2b38594dff18d4e50";
+        hash = "sha256-+lQYzOerHAChsjmzHKBIIG/X+KhMbcxFKFoQMcatgGY=";
       };
       meta.homepage = "https://github.com/savonet/tree-sitter-liquidsoap";
     };
@@ -1860,12 +1849,12 @@
     };
     markdown = buildGrammar {
       language = "markdown";
-      version = "0.0.0+rev=a0a00f8";
+      version = "0.0.0+rev=41ff24a";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-markdown";
-        rev = "a0a00f817d02412bd92c54d316f164d827b57b5c";
-        hash = "sha256-IusQiUs34Ge0Ui7kyLiNA/mHaYMmVJLaMdC0ILmT8Hg=";
+        rev = "41ff24a6c775492c543b09228aeb98d1cd2b3a0f";
+        hash = "sha256-8T5EiN8t6nMaKndAxff1hl2DIAhTQY/58oavD9ZrJ5c=";
       };
       location = "tree-sitter-markdown";
       passthru.requires = [
@@ -1875,24 +1864,24 @@
     };
     markdown_inline = buildGrammar {
       language = "markdown_inline";
-      version = "0.0.0+rev=a0a00f8";
+      version = "0.0.0+rev=41ff24a";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-markdown";
-        rev = "a0a00f817d02412bd92c54d316f164d827b57b5c";
-        hash = "sha256-IusQiUs34Ge0Ui7kyLiNA/mHaYMmVJLaMdC0ILmT8Hg=";
+        rev = "41ff24a6c775492c543b09228aeb98d1cd2b3a0f";
+        hash = "sha256-8T5EiN8t6nMaKndAxff1hl2DIAhTQY/58oavD9ZrJ5c=";
       };
       location = "tree-sitter-markdown-inline";
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-markdown";
     };
     matlab = buildGrammar {
       language = "matlab";
-      version = "0.0.0+rev=f03d034";
+      version = "0.0.0+rev=ff2f83d";
       src = fetchFromGitHub {
         owner = "acristoffers";
         repo = "tree-sitter-matlab";
-        rev = "f03d0347acd8bb05d4edd8c845ac1718729e1fad";
-        hash = "sha256-WfBh8/wWfpUFjH/VdGuVqWDGrvmvmFRW7lTbMCjWJ6U=";
+        rev = "ff2f83da49bb06128c4cfd055e7c95c05c77cded";
+        hash = "sha256-fgZmVL9tbU8woGD8XI6tWFe/DJ9DKRfCSgz+5ZeVYmQ=";
       };
       meta.homepage = "https://github.com/acristoffers/tree-sitter-matlab";
     };
@@ -1931,12 +1920,12 @@
     };
     mlir = buildGrammar {
       language = "mlir";
-      version = "0.0.0+rev=103d1d8";
+      version = "0.0.0+rev=a07be11";
       src = fetchFromGitHub {
         owner = "artagnon";
         repo = "tree-sitter-mlir";
-        rev = "103d1d89836cf07d986ad7c0aeca5f154e4574d7";
-        hash = "sha256-pLvXWLTFkWP7bdR1oafZE/GI8QorT8jkTQdtY+w947U=";
+        rev = "a07be11d7689880d6ad867c0dbe1d68e34ddc626";
+        hash = "sha256-9l7Sgl1rCgb4owWkJe9gdJyou/0PEX7xS0u8txhLZ3Y=";
       };
       generate = true;
       meta.homepage = "https://github.com/artagnon/tree-sitter-mlir";
@@ -2012,12 +2001,12 @@
     };
     nix = buildGrammar {
       language = "nix";
-      version = "0.0.0+rev=32c3ce9";
+      version = "0.0.0+rev=e9f1506";
       src = fetchFromGitHub {
         owner = "nix-community";
         repo = "tree-sitter-nix";
-        rev = "32c3ce98afdafc2ec9aedf0280a678750f76254c";
-        hash = "sha256-dYEMpf6vZEFcKCIEHYKsLisxm1kC/GRgDbsgEVo2q94=";
+        rev = "e9f150648a7e0015b77f4c9b315648b389d6364e";
+        hash = "sha256-3PzsXmRz+38ahV1oH8+JBkZnrb8Sjp1Rf7lyPQNrbTA=";
       };
       meta.homepage = "https://github.com/nix-community/tree-sitter-nix";
     };
@@ -2153,12 +2142,12 @@
     };
     perl = buildGrammar {
       language = "perl";
-      version = "0.0.0+rev=775e75a";
+      version = "0.0.0+rev=80781e3";
       src = fetchFromGitHub {
         owner = "tree-sitter-perl";
         repo = "tree-sitter-perl";
-        rev = "775e75a51c1230fccbde7d607cd6d424b0ce1016";
-        hash = "sha256-QAGsCqX8h7j97re9rUubnvcm+yilMKg+NfDdNl+74JE=";
+        rev = "80781e3dd98108199a3a1b5860f00fac22088b79";
+        hash = "sha256-Ihe28B0YGxWI/A43rIxDCb/66A/RMn1UjFRs2tZY//s=";
       };
       generate = true;
       meta.homepage = "https://github.com/tree-sitter-perl/tree-sitter-perl";
@@ -2214,12 +2203,12 @@
     };
     pkl = buildGrammar {
       language = "pkl";
-      version = "0.0.0+rev=c837eff";
+      version = "0.0.0+rev=438dc0d";
       src = fetchFromGitHub {
         owner = "apple";
         repo = "tree-sitter-pkl";
-        rev = "c837eff683d62f3cb5e6309b44c257640f202d4b";
-        hash = "sha256-wV0UzT1GB/sWlDTGK7Sij/eIBYIu4vM7O5zKf/Qde8g=";
+        rev = "438dc0ddd3785ffa4d173a91fa956e193957d022";
+        hash = "sha256-2quZj51vgNbqxWxEdwkqasPXUvz1+AXJOQI+byUU9q0=";
       };
       meta.homepage = "https://github.com/apple/tree-sitter-pkl";
     };
@@ -2270,12 +2259,12 @@
     };
     powershell = buildGrammar {
       language = "powershell";
-      version = "0.0.0+rev=e7bd348";
+      version = "0.0.0+rev=65ea691";
       src = fetchFromGitHub {
         owner = "airbus-cert";
         repo = "tree-sitter-powershell";
-        rev = "e7bd348c49fdfd5c853a146a670965ba516a6239";
-        hash = "sha256-jJq/x0jsXiV5VdYA+vspecTEiEy3vWLCdF0N4v0lZcs=";
+        rev = "65ea6919e816a7ac142acec7ee72757f89db8439";
+        hash = "sha256-MdOlNOK/PORBGs9QW8lNqzyDXa+qBjbCKRdjnH7wLwc=";
       };
       meta.homepage = "https://github.com/airbus-cert/tree-sitter-powershell";
     };
@@ -2582,12 +2571,12 @@
     };
     rescript = buildGrammar {
       language = "rescript";
-      version = "0.0.0+rev=90643a6";
+      version = "0.0.0+rev=cc6a15e";
       src = fetchFromGitHub {
         owner = "rescript-lang";
         repo = "tree-sitter-rescript";
-        rev = "90643a6302057b969c51e1bf235b8ecf1da49232";
-        hash = "sha256-k510+GOLhputcgoo3l8JyoaI9IAtDw+aEKoPjMjRyWI=";
+        rev = "cc6a15ee6297d493089134cb661a54fc7a13e376";
+        hash = "sha256-4ncL7Wogzd542A0o6ll67R334pCn1rhAjM7fjKR9BGc=";
       };
       meta.homepage = "https://github.com/rescript-lang/tree-sitter-rescript";
     };
@@ -2703,12 +2692,12 @@
     };
     scala = buildGrammar {
       language = "scala";
-      version = "0.0.0+rev=8ba1d41";
+      version = "0.0.0+rev=5de5a82";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-scala";
-        rev = "8ba1d41d3bf01bd1aa0609172b9486743c8c3ded";
-        hash = "sha256-QoXIewg9vn+r+bAe5kHgJfvc6+0ChxZPcYDvQGYuL6M=";
+        rev = "5de5a8221654cc548eabb72fea59b1765ba917fb";
+        hash = "sha256-XjqzLJ0JNF6akKRxIg+0TXgVB1uAUJ9kGyuscGKrKFw=";
       };
       meta.homepage = "https://github.com/tree-sitter/tree-sitter-scala";
     };
@@ -2750,12 +2739,12 @@
     };
     sflog = buildGrammar {
       language = "sflog";
-      version = "0.0.0+rev=da568ee";
+      version = "0.0.0+rev=218083d";
       src = fetchFromGitHub {
         owner = "aheber";
         repo = "tree-sitter-sfapex";
-        rev = "da568eee10ce4724a40f368b2b7e795dacb4f1ba";
-        hash = "sha256-lnRmC8eGcoVIFpn9pB2XbvNSiHxR9h9Vup6aJUOevIQ=";
+        rev = "218083d5ddd8d8614e9e31a6c203807f61f43348";
+        hash = "sha256-oaQv9y5KaZYsxgQC8v9RCCfnDsEeEIF46+huuo3KU/I=";
       };
       location = "sflog";
       meta.homepage = "https://github.com/aheber/tree-sitter-sfapex";
@@ -2850,24 +2839,24 @@
     };
     soql = buildGrammar {
       language = "soql";
-      version = "0.0.0+rev=da568ee";
+      version = "0.0.0+rev=218083d";
       src = fetchFromGitHub {
         owner = "aheber";
         repo = "tree-sitter-sfapex";
-        rev = "da568eee10ce4724a40f368b2b7e795dacb4f1ba";
-        hash = "sha256-lnRmC8eGcoVIFpn9pB2XbvNSiHxR9h9Vup6aJUOevIQ=";
+        rev = "218083d5ddd8d8614e9e31a6c203807f61f43348";
+        hash = "sha256-oaQv9y5KaZYsxgQC8v9RCCfnDsEeEIF46+huuo3KU/I=";
       };
       location = "soql";
       meta.homepage = "https://github.com/aheber/tree-sitter-sfapex";
     };
     sosl = buildGrammar {
       language = "sosl";
-      version = "0.0.0+rev=da568ee";
+      version = "0.0.0+rev=218083d";
       src = fetchFromGitHub {
         owner = "aheber";
         repo = "tree-sitter-sfapex";
-        rev = "da568eee10ce4724a40f368b2b7e795dacb4f1ba";
-        hash = "sha256-lnRmC8eGcoVIFpn9pB2XbvNSiHxR9h9Vup6aJUOevIQ=";
+        rev = "218083d5ddd8d8614e9e31a6c203807f61f43348";
+        hash = "sha256-oaQv9y5KaZYsxgQC8v9RCCfnDsEeEIF46+huuo3KU/I=";
       };
       location = "sosl";
       meta.homepage = "https://github.com/aheber/tree-sitter-sfapex";
@@ -2907,12 +2896,12 @@
     };
     sql = buildGrammar {
       language = "sql";
-      version = "0.0.0+rev=39fdb00";
+      version = "0.0.0+rev=174cebb";
       src = fetchFromGitHub {
         owner = "derekstride";
         repo = "tree-sitter-sql";
-        rev = "39fdb006403747241244326e8af3b3e96b85381c";
-        hash = "sha256-O8STRLlJLvIBzNvLKaCJyoqVVWCO0Vgw/nhDmE0Z+Mo=";
+        rev = "174cebb880f10bc7c5a24aa289431949d26d3c09";
+        hash = "sha256-EYGQteSMLFe0W2W/4DjeWKMb245VItdrwuiW77uZk+U=";
       };
       meta.homepage = "https://github.com/derekstride/tree-sitter-sql";
     };
@@ -2984,12 +2973,12 @@
     };
     superhtml = buildGrammar {
       language = "superhtml";
-      version = "0.0.0+rev=f0deee8";
+      version = "0.0.0+rev=b00f3d2";
       src = fetchFromGitHub {
         owner = "kristoff-it";
         repo = "superhtml";
-        rev = "f0deee80ae422938d5cdc43a5598c417670db38b";
-        hash = "sha256-xeM7uPqGVVuAHHwA94TOKrwpLbBH0Ruy2XnZsb35K54=";
+        rev = "b00f3d25e7e8103d18c08961ca39be7c282923ed";
+        hash = "sha256-m1a6lQ4UrXNHzAd8LTl9X53O1gEu4boYClrzCgmNV5w=";
       };
       location = "tree-sitter-superhtml";
       meta.homepage = "https://github.com/kristoff-it/superhtml";
@@ -3063,12 +3052,12 @@
     };
     systemverilog = buildGrammar {
       language = "systemverilog";
-      version = "0.0.0+rev=d6be611";
+      version = "0.0.0+rev=08c5e37";
       src = fetchFromGitHub {
         owner = "gmlarumbe";
         repo = "tree-sitter-systemverilog";
-        rev = "d6be6119fe4d04c65c567e7b79625aa6280fea34";
-        hash = "sha256-3g5hAh5r5YJ96bdtLS74OeIiSbDhiLRYGzRa3iUhPHg=";
+        rev = "08c5e379b9b6022d4c433a9249e6d54dedd051ba";
+        hash = "sha256-29YZV0qKakKxDJ2C0ej+pSdS9J3F3160zmIjk+8s8qw=";
       };
       meta.homepage = "https://github.com/gmlarumbe/tree-sitter-systemverilog";
     };
@@ -3130,23 +3119,23 @@
     };
     templ = buildGrammar {
       language = "templ";
-      version = "0.0.0+rev=2c0a72e";
+      version = "0.0.0+rev=a9f0190";
       src = fetchFromGitHub {
         owner = "vrischmann";
         repo = "tree-sitter-templ";
-        rev = "2c0a72e907d2a95a7b6dd29703e38c95818e956a";
+        rev = "a9f01903f715432c289065fd608806f53523ec3e";
         hash = "sha256-YcGOypjKHl3hhUGxxlOA9jQqpN0w67dpUKSonBjkhjI=";
       };
       meta.homepage = "https://github.com/vrischmann/tree-sitter-templ";
     };
     tera = buildGrammar {
       language = "tera";
-      version = "0.0.0+rev=54b3f8b";
+      version = "0.0.0+rev=5fff136";
       src = fetchFromGitHub {
         owner = "uncenter";
         repo = "tree-sitter-tera";
-        rev = "54b3f8b43aecdbcf12a7366920f0bc8274af1dd0";
-        hash = "sha256-lFNfLFLoRQwxzRfvnWaGSa1aUOgyIJcRBPkN60pZ8Kg=";
+        rev = "5fff1363a3e474765ee8dfd546630c2a8a7c6cc4";
+        hash = "sha256-44OU5GwnxV9ilUvVvb5XFAcLqh53jCxg2Dw7BP604zs=";
       };
       meta.homepage = "https://github.com/uncenter/tree-sitter-tera";
     };
@@ -3383,12 +3372,12 @@
     };
     v = buildGrammar {
       language = "v";
-      version = "0.0.0+rev=925d457";
+      version = "0.0.0+rev=7801a67";
       src = fetchFromGitHub {
         owner = "vlang";
         repo = "v-analyzer";
-        rev = "925d4570d1668746762a2cdf0ecb9a25be704a67";
-        hash = "sha256-MRkZTJkpqvdpuyOuk683ko5GPtIa4U7BozzssuAX+0M=";
+        rev = "7801a67d0583371265c2b50258ee3641c14dfdaf";
+        hash = "sha256-mTs3gzBUwFnIQUdRuNWRtmgX1MY5+reES78WVB/J9dY=";
       };
       location = "tree_sitter_v";
       meta.homepage = "https://github.com/vlang/v-analyzer";
@@ -3417,12 +3406,12 @@
     };
     vhdl = buildGrammar {
       language = "vhdl";
-      version = "0.0.0+rev=9be8e45";
+      version = "0.0.0+rev=0d5d60b";
       src = fetchFromGitHub {
         owner = "jpt13653903";
         repo = "tree-sitter-vhdl";
-        rev = "9be8e45c3ae7e7a4373a943a5c81ff92ce3656f8";
-        hash = "sha256-TU1dnMty8+OD24993bb7PB2M0RuzvKElWk4IkTCwGeg=";
+        rev = "0d5d60b269c7f9861c2bada7cef58fe62e6e7879";
+        hash = "sha256-wBmJlUFjK1E2nDdz3S+lm3QzVIStRfV2/LIXPiqsGFY=";
       };
       meta.homepage = "https://github.com/jpt13653903/tree-sitter-vhdl";
     };
@@ -3450,23 +3439,23 @@
     };
     vimdoc = buildGrammar {
       language = "vimdoc";
-      version = "0.0.0+rev=13add92";
+      version = "0.0.0+rev=a13c5c7";
       src = fetchFromGitHub {
         owner = "neovim";
         repo = "tree-sitter-vimdoc";
-        rev = "13add92d357b69646c080a8028b82ffb106faf7a";
-        hash = "sha256-rRH3RhZGuBTW7S4pzvvGlDl2YPc426/ZEbLlhZWkvtw=";
+        rev = "a13c5c7e09aa2ec2f724ac5c0fdb91a4a7eeabba";
+        hash = "sha256-NEFqR6Qg/JvxmLk27ClEcXkwzYBY7ZwxlEL/1uoLxBQ=";
       };
       meta.homepage = "https://github.com/neovim/tree-sitter-vimdoc";
     };
     vrl = buildGrammar {
       language = "vrl";
-      version = "0.0.0+rev=274b3ce";
+      version = "0.0.0+rev=8cf3be3";
       src = fetchFromGitHub {
         owner = "belltoy";
         repo = "tree-sitter-vrl";
-        rev = "274b3ce63f72aa8ffea18e7fc280d3062d28f0ba";
-        hash = "sha256-R+wuG8UkvGA11uTiiUAdzzgjRv1ik4W+qh3YwIREUd4=";
+        rev = "8cf3be35891e366087c01bef55d3fe96750997a5";
+        hash = "sha256-w6LT5efpJ98WlAiIaBAWAYbXZRqBSFT3QDx5bMlJJ8A=";
       };
       meta.homepage = "https://github.com/belltoy/tree-sitter-vrl";
     };
@@ -3792,9 +3781,6 @@
     cue = buildQueries {
       language = "cue";
     };
-    cylc = buildQueries {
-      language = "cylc";
-    };
     d = buildQueries {
       language = "d";
     };

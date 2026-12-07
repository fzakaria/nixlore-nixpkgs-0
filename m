From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/25] vimPlugins.nvim-treesitter: update grammars
Date: Mon, 07 Dec 2026 17:51:53 +0000
Message-ID: <598848.patch.d7aa2a6d6454@nixpkgs.nixlore.dev>
In-Reply-To: <598848@nixpkgs.nixlore.dev>
References: <598848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598848/commits/d7aa2a6d6454c4c78875bbf5d96c49be4f7ef37c
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/nvim-treesitter/generated.nix | 172 +++++++++---------
 1 file changed, 86 insertions(+), 86 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index f9bd4e55eec4..92667e801499 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -63,12 +63,12 @@
     };
     apex = buildGrammar {
       language = "apex";
-      version = "0.0.0+rev=1a4baf2";
+      version = "0.0.0+rev=06b8d2d";
       src = fetchFromGitHub {
         owner = "aheber";
         repo = "tree-sitter-sfapex";
-        rev = "1a4baf203f0bf1b8ab8bcaed3a6ce011a9c1837f";
-        hash = "sha256-I0fcoCJ0i64dtAnsIDWVorCgfVlE8a6oA6LNBDoCLnU=";
+        rev = "06b8d2dc9258066df4139592c876bf5c37ce9fe5";
+        hash = "sha256-36Qa5F/WDzu/hTx4k2jMOlWR2SSpiUD45RYHPHAA2dU=";
       };
       location = "apex";
       meta.homepage = "https://github.com/aheber/tree-sitter-sfapex";
@@ -191,12 +191,12 @@
     };
     bitbake = buildGrammar {
       language = "bitbake";
-      version = "0.0.0+rev=a5d04fd";
+      version = "0.0.0+rev=9e1af18";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-bitbake";
-        rev = "a5d04fdb5a69a02b8fa8eb5525a60dfb5309b73b";
-        hash = "sha256-SzHFNIeR6ukWXKkLd2Trg9zuKLMwNAolXGPIDBDaFRg=";
+        rev = "9e1af186266318c15899a35cb4f44feb3e1215dc";
+        hash = "sha256-kfEkUFm/A9ZysAMC1dPq9FlEC52mur4sSdJdnIwTOLs=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-bitbake";
     };
@@ -224,12 +224,12 @@
     };
     bpftrace = buildGrammar {
       language = "bpftrace";
-      version = "0.0.0+rev=75d72c2";
+      version = "0.0.0+rev=fbfd261";
       src = fetchFromGitHub {
         owner = "sgruszka";
         repo = "tree-sitter-bpftrace";
-        rev = "75d72c276910304b19cd76a990fe6ba7beebb59b";
-        hash = "sha256-BcULyoFqcuG/5KI2MV80tz2qn2Ue+MWa/0IeZGu/PeM=";
+        rev = "fbfd2612d3a8f56973672d978fe9facd7c33dbb4";
+        hash = "sha256-B0Zc/ALNFTdtcghxaQ1NgAzXObZihEyYUE1/ZFKaGM4=";
       };
       meta.homepage = "https://github.com/sgruszka/tree-sitter-bpftrace";
     };
@@ -257,12 +257,12 @@
     };
     c3 = buildGrammar {
       language = "c3";
-      version = "0.0.0+rev=3d673a3";
+      version = "0.0.0+rev=a279a2f";
       src = fetchFromGitHub {
         owner = "c3lang";
         repo = "tree-sitter-c3";
-        rev = "3d673a303116418866490ca2cb74551bd13f53d6";
-        hash = "sha256-qQgAMK2BmE2w1MgzJvLqJq0C22yEGWEF3E9D+kl60xU=";
+        rev = "a279a2fe3c3ed07b40ded315cf72de8a76236dae";
+        hash = "sha256-co4N9WsPwWBep0xcbqKC7KDCSP/xy9FZE+zze60t42Y=";
       };
       meta.homepage = "https://github.com/c3lang/tree-sitter-c3";
     };
@@ -323,23 +323,23 @@
     };
     circom = buildGrammar {
       language = "circom";
-      version = "0.0.0+rev=75f447f";
+      version = "0.0.0+rev=2b08e76";
       src = fetchFromGitHub {
         owner = "Decurity";
         repo = "tree-sitter-circom";
-        rev = "75f447fd955ec59082103f7e12fa46953d3f9484";
-        hash = "sha256-aHPAC4dDh+HYeoQTxAGwuu3DxpBM8kab718X5lcsX/I=";
+        rev = "2b08e767722ba5474f5ae1d10158f78956602e2a";
+        hash = "sha256-Q7Pcu+KZxdUmVkc7DXoac8ttbvRkLYK76p+nT46AT18=";
       };
       meta.homepage = "https://github.com/Decurity/tree-sitter-circom";
     };
     clojure = buildGrammar {
       language = "clojure";
-      version = "0.0.0+rev=e43eff8";
+      version = "0.0.0+rev=56a4c9d";
       src = fetchFromGitHub {
         owner = "sogaiu";
         repo = "tree-sitter-clojure";
-        rev = "e43eff80d17cf34852dcd92ca5e6986d23a7040f";
-        hash = "sha256-jokekIuuQLx5UtuPs4XAI+euispeFCwSQByVKVelrC4=";
+        rev = "56a4c9de7940d18bad086cce0815544e0ac2b7f6";
+        hash = "sha256-dGIGPuhrpsYFIXhWhwiMSJKx2Gtk1WLfyuQ0DefIeXI=";
       };
       meta.homepage = "https://github.com/sogaiu/tree-sitter-clojure";
     };
@@ -665,12 +665,12 @@
     };
     elixir = buildGrammar {
       language = "elixir";
-      version = "0.0.0+rev=cb32ccb";
+      version = "0.0.0+rev=549a016";
       src = fetchFromGitHub {
         owner = "elixir-lang";
         repo = "tree-sitter-elixir";
-        rev = "cb32ccbe17c67037b09e31bf9beb22cdae6ed8e9";
-        hash = "sha256-r+B0y2OmvKz2nKIXHNmaAPlwaoOM7bJPGIFBTfhThRE=";
+        rev = "549a016863d32733e3ec0e6d47a05d8f8076d2d6";
+        hash = "sha256-CHDk64JNhSefIMBOERKSM/nJ+234c/MUzIyyjwiQ4uU=";
       };
       meta.homepage = "https://github.com/elixir-lang/tree-sitter-elixir";
     };
@@ -753,23 +753,23 @@
     };
     faust = buildGrammar {
       language = "faust";
-      version = "0.0.0+rev=6074204";
+      version = "0.0.0+rev=v2.0.1";
       src = fetchFromGitHub {
         owner = "khiner";
         repo = "tree-sitter-faust";
-        rev = "6074204d3511392fd0b9c4fa1cef347ded65b246";
-        hash = "sha256-jzedhMP31Q17+UN6qi8k4nyqvoqVeYxflFIZcE8sf4g=";
+        tag = "v2.0.1";
+        hash = "sha256-MdhEwQcDXM1ss0BvS0mrJkBKRDVji1H5ZMYkYrqjxak=";
       };
       meta.homepage = "https://github.com/khiner/tree-sitter-faust";
     };
     fennel = buildGrammar {
       language = "fennel";
-      version = "0.0.0+rev=8c0d338";
+      version = "0.0.0+rev=7221fb4";
       src = fetchFromGitHub {
         owner = "alexmozaidze";
         repo = "tree-sitter-fennel";
-        rev = "8c0d338cdb95285eb5d59a70b513ddaae374786c";
-        hash = "sha256-c8PbRObVPxWbU/B1D6M3FARfL2h+jX3809FjqmunY7A=";
+        rev = "7221fb4f80dd74669e009c2094d6e03ab8c69836";
+        hash = "sha256-X7eolBziaVf0BOeD4lE5wIWTc+/trJ+RcjaFrWfHuJg=";
       };
       meta.homepage = "https://github.com/alexmozaidze/tree-sitter-fennel";
     };
@@ -852,12 +852,12 @@
     };
     fsharp = buildGrammar {
       language = "fsharp";
-      version = "0.0.0+rev=a194128";
+      version = "0.0.0+rev=2e040fe";
       src = fetchFromGitHub {
         owner = "ionide";
         repo = "tree-sitter-fsharp";
-        rev = "a19412828aec9150b8696cb6597396092b36336e";
-        hash = "sha256-0QVcjbjJ5pCC+z5wzmUxIrcSzuLs1ae0pr9t3VBBjhQ=";
+        rev = "2e040feeae1044d9b763b592d83f829de5b4ec82";
+        hash = "sha256-2lBG+NVgfs8W4ffWt+/lVefOQoCqQRQ7qH4WZNiPTl4=";
       };
       location = "fsharp";
       meta.homepage = "https://github.com/ionide/tree-sitter-fsharp";
@@ -944,12 +944,12 @@
     };
     gitattributes = buildGrammar {
       language = "gitattributes";
-      version = "0.0.0+rev=1b7af09";
+      version = "0.0.0+rev=8aa2846";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-gitattributes";
-        rev = "1b7af09d45b579f9f288453b95ad555f1f431645";
-        hash = "sha256-eHDcJgHpWemOYtKACVhl5Muri1W1Igrjm/p0rAbvrNY=";
+        rev = "8aa2846322d8d4f0711156418a51edcb149ff66a";
+        hash = "sha256-MwPXkHX489/L7IhRM5i7HzH00DhiTqb+OfYA9xWqHlI=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-gitattributes";
     };
@@ -1603,12 +1603,12 @@
     };
     kcl = buildGrammar {
       language = "kcl";
-      version = "0.0.0+rev=6a5cc92";
+      version = "0.0.0+rev=28e40b9";
       src = fetchFromGitHub {
         owner = "kcl-lang";
         repo = "tree-sitter-kcl";
-        rev = "6a5cc921928660cd6756cd6e0d636d9e24ea348e";
-        hash = "sha256-LWsix0V2gdKz5Ka59lueQzwGAd9qtQgaMgS//bmoeN4=";
+        rev = "28e40b9df67f0f463dacccb65d0d0ed3721a4de2";
+        hash = "sha256-yNG4S82R3HDIZkmPs11+2bwb9Fofcd1+/y8fqAyFvPM=";
       };
       meta.homepage = "https://github.com/kcl-lang/tree-sitter-kcl";
     };
@@ -1702,12 +1702,12 @@
     };
     latex = buildGrammar {
       language = "latex";
-      version = "0.0.0+rev=fa8df44";
+      version = "0.0.0+rev=1d82222";
       src = fetchFromGitHub {
         owner = "latex-lsp";
         repo = "tree-sitter-latex";
-        rev = "fa8df448fc2c0192a8c2f8cfc97de53cb2b4ecb9";
-        hash = "sha256-mJffnFVB6qNT1Me38/dmzit+Wp6+5MfMJB4QiJHJmCE=";
+        rev = "1d8222213289185a99ca1098c4cd67742e4d71e6";
+        hash = "sha256-nDp47nbiq444cFHg3847lwBxqQCu392Ocd0D448JaBw=";
       };
       generate = true;
       meta.homepage = "https://github.com/latex-lsp/tree-sitter-latex";
@@ -1758,12 +1758,12 @@
     };
     liquidsoap = buildGrammar {
       language = "liquidsoap";
-      version = "0.0.0+rev=91ac373";
+      version = "0.0.0+rev=270e01c";
       src = fetchFromGitHub {
         owner = "savonet";
         repo = "tree-sitter-liquidsoap";
-        rev = "91ac373040bf680ece3e2eea69735b3c38a3766c";
-        hash = "sha256-PnXIKRY8BNF3JLpij0DbJ2HgdjMFsEN+G86DvtjeMIM=";
+        rev = "270e01c2b590b79d48955df1e02b8431ae9d5356";
+        hash = "sha256-eEKw0g8dx85hZFDsJJ2PxbRslgCCa3DQ7dXJTiy+/xM=";
       };
       meta.homepage = "https://github.com/savonet/tree-sitter-liquidsoap";
     };
@@ -1887,14 +1887,14 @@
     };
     menhir = buildGrammar {
       language = "menhir";
-      version = "0.0.0+rev=be8866a";
+      version = "0.0.0+rev=c627248";
       src = fetchFromGitHub {
-        owner = "Kerl13";
+        owner = "tmcgilchrist";
         repo = "tree-sitter-menhir";
-        rev = "be8866a6bcc2b563ab0de895af69daeffa88fe70";
-        hash = "sha256-CQVEQurf8Ur5xnz+g7e1nck0a32o4oeMOT78thjx8MQ=";
+        rev = "c627248d76a61be0bd8114f0b11e6320eb83666e";
+        hash = "sha256-fM5YLdtHMqY49yctIizrGUJ7dyZeHuZJianJQGNdIWU=";
       };
-      meta.homepage = "https://github.com/Kerl13/tree-sitter-menhir";
+      meta.homepage = "https://github.com/tmcgilchrist/tree-sitter-menhir";
     };
     mermaid = buildGrammar {
       language = "mermaid";
@@ -1909,12 +1909,12 @@
     };
     meson = buildGrammar {
       language = "meson";
-      version = "0.0.0+rev=aa8d472";
+      version = "0.0.0+rev=3c4304d";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-meson";
-        rev = "aa8d472034956f94f51f2ef2cbfec4cc07efbfde";
-        hash = "sha256-UJREw7mQqJTKcD2owKJ4GZkkch/KGTIy9/+Fdl3W3ik=";
+        rev = "3c4304db4aca0498c5c6e238b5e1c0050bd986da";
+        hash = "sha256-VhJw0hPmYlLOAzJPWqOHEz/c6YpFnJvhZgaMF68LiM4=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-meson";
     };
@@ -2001,12 +2001,12 @@
     };
     nix = buildGrammar {
       language = "nix";
-      version = "0.0.0+rev=0645c95";
+      version = "0.0.0+rev=5c5a01a";
       src = fetchFromGitHub {
         owner = "nix-community";
         repo = "tree-sitter-nix";
-        rev = "0645c95c47b272f23d15c1e83446973401bd1a53";
-        hash = "sha256-xbApZkIzNf4jrdhgqZlq5V8IaqlC7WOAGpyMCABk290=";
+        rev = "5c5a01a977ff641f8a239fa543a0e1ef2b0c5511";
+        hash = "sha256-GDwc0Cj1iJaw5BuwGPW9G/z0fmnpy/eHGl5zEPbeXd0=";
       };
       meta.homepage = "https://github.com/nix-community/tree-sitter-nix";
     };
@@ -2023,12 +2023,12 @@
     };
     nu = buildGrammar {
       language = "nu";
-      version = "0.0.0+rev=0c3f6df";
+      version = "0.0.0+rev=5a5f9c2";
       src = fetchFromGitHub {
         owner = "nushell";
         repo = "tree-sitter-nu";
-        rev = "0c3f6dfbc30d7713dcbb15b10954f2dee86ef63c";
-        hash = "sha256-8y38dV2NbfCgkBY+CVGUFrKLYlhvg7aSIkI8FkbbbG0=";
+        rev = "5a5f9c25f9c356f703a637bb3658248a29713684";
+        hash = "sha256-7Yj4AypDPq8HpJ8iQWMicYZIKneB4AACzivPXLMJGiE=";
       };
       meta.homepage = "https://github.com/nushell/tree-sitter-nu";
     };
@@ -2109,12 +2109,12 @@
     };
     pascal = buildGrammar {
       language = "pascal";
-      version = "0.0.0+rev=042119e";
+      version = "0.0.0+rev=3a274dc";
       src = fetchFromGitHub {
         owner = "Isopod";
         repo = "tree-sitter-pascal";
-        rev = "042119eca2e18a60e56317fb06ee3ba5c32cb447";
-        hash = "sha256-jqpY3g19YzX5T2rD4EFUAs594XrUdmk5DjkgGO6MC2g=";
+        rev = "3a274dce7346b7d5e3238ff7450e0a45c0701d78";
+        hash = "sha256-+82l1XDu7uLlNBfjlvGmGN1lhmwbFYnsANVn90ZQpGw=";
       };
       meta.homepage = "https://github.com/Isopod/tree-sitter-pascal";
     };
@@ -2692,12 +2692,12 @@
     };
     scala = buildGrammar {
       language = "scala";
-      version = "0.0.0+rev=0d4f555";
+      version = "0.0.0+rev=5bcbc36";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-scala";
-        rev = "0d4f5551b6768fa46de1714e69b42f69f8a19cde";
-        hash = "sha256-jcUfc85JOrQEO43259Cae8hCue067A9Sr/JFBIw99Mo=";
+        rev = "5bcbc364dd22214a2b7266da7fb9f8150846845a";
+        hash = "sha256-mO9bXBa9bbwe10xSRxPt95RD5CLYuBY/cifiJPjqEw4=";
       };
       meta.homepage = "https://github.com/tree-sitter/tree-sitter-scala";
     };
@@ -2739,12 +2739,12 @@
     };
     sflog = buildGrammar {
       language = "sflog";
-      version = "0.0.0+rev=1a4baf2";
+      version = "0.0.0+rev=06b8d2d";
       src = fetchFromGitHub {
         owner = "aheber";
         repo = "tree-sitter-sfapex";
-        rev = "1a4baf203f0bf1b8ab8bcaed3a6ce011a9c1837f";
-        hash = "sha256-I0fcoCJ0i64dtAnsIDWVorCgfVlE8a6oA6LNBDoCLnU=";
+        rev = "06b8d2dc9258066df4139592c876bf5c37ce9fe5";
+        hash = "sha256-36Qa5F/WDzu/hTx4k2jMOlWR2SSpiUD45RYHPHAA2dU=";
       };
       location = "sflog";
       meta.homepage = "https://github.com/aheber/tree-sitter-sfapex";
@@ -2839,24 +2839,24 @@
     };
     soql = buildGrammar {
       language = "soql";
-      version = "0.0.0+rev=1a4baf2";
+      version = "0.0.0+rev=06b8d2d";
       src = fetchFromGitHub {
         owner = "aheber";
         repo = "tree-sitter-sfapex";
-        rev = "1a4baf203f0bf1b8ab8bcaed3a6ce011a9c1837f";
-        hash = "sha256-I0fcoCJ0i64dtAnsIDWVorCgfVlE8a6oA6LNBDoCLnU=";
+        rev = "06b8d2dc9258066df4139592c876bf5c37ce9fe5";
+        hash = "sha256-36Qa5F/WDzu/hTx4k2jMOlWR2SSpiUD45RYHPHAA2dU=";
       };
       location = "soql";
       meta.homepage = "https://github.com/aheber/tree-sitter-sfapex";
     };
     sosl = buildGrammar {
       language = "sosl";
-      version = "0.0.0+rev=1a4baf2";
+      version = "0.0.0+rev=06b8d2d";
       src = fetchFromGitHub {
         owner = "aheber";
         repo = "tree-sitter-sfapex";
-        rev = "1a4baf203f0bf1b8ab8bcaed3a6ce011a9c1837f";
-        hash = "sha256-I0fcoCJ0i64dtAnsIDWVorCgfVlE8a6oA6LNBDoCLnU=";
+        rev = "06b8d2dc9258066df4139592c876bf5c37ce9fe5";
+        hash = "sha256-36Qa5F/WDzu/hTx4k2jMOlWR2SSpiUD45RYHPHAA2dU=";
       };
       location = "sosl";
       meta.homepage = "https://github.com/aheber/tree-sitter-sfapex";
@@ -2929,12 +2929,12 @@
     };
     starlark = buildGrammar {
       language = "starlark";
-      version = "0.0.0+rev=a453dbf";
+      version = "0.0.0+rev=5654e45";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-starlark";
-        rev = "a453dbf3ba433db0e5ec621a38a7e59d72e4dc69";
-        hash = "sha256-iBchBq9NE4QqHc8MbWs4YgzUH6EB0W7RCIk07I6Zm+I=";
+        rev = "5654e4512e83f3a3f7dfab3de80715c1e2eea4a4";
+        hash = "sha256-rCKWnd1VDezdEhnCOoKE5cduLLSOXy0oxs/n5gVy7D8=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-starlark";
     };
@@ -3018,12 +3018,12 @@
     };
     swift = buildGrammar {
       language = "swift";
-      version = "0.0.0+rev=fef1236";
+      version = "0.0.0+rev=1522fed";
       src = fetchFromGitHub {
         owner = "alex-pinkus";
         repo = "tree-sitter-swift";
-        rev = "fef1236022ccde2d2bc5c32d4db8947c87a7f848";
-        hash = "sha256-+h6Gtuk48FIKC79hTpm5lcCee2nwmH2xxOQwGZ2+17M=";
+        rev = "1522fed823178386830423694566de6ec27afe22";
+        hash = "sha256-nv4CEDLRiUq68sHboOHr7lAaNJlVaZKCYVNGe/FClyw=";
       };
       generate = true;
       meta.homepage = "https://github.com/alex-pinkus/tree-sitter-swift";
@@ -3063,12 +3063,12 @@
     };
     t32 = buildGrammar {
       language = "t32";
-      version = "0.0.0+rev=ee52a02";
+      version = "0.0.0+rev=45b3830";
       src = fetchFromGitHub {
         owner = "xasc";
         repo = "tree-sitter-t32";
-        rev = "ee52a02aa28820bd01f448f056fa8a20a55ae254";
-        hash = "sha256-2hev+G+wDfrPlSjsgCKAg5/xvHF90ggWEnHICKl30e4=";
+        rev = "45b3830dfd4684e4764c1486bb966ab37ab869fe";
+        hash = "sha256-E8IQ5WaIRQFApzBmR2CabvAV/hXheeTVCJw34ekwxUc=";
       };
       meta.homepage = "https://github.com/xasc/tree-sitter-t32";
     };
@@ -3119,12 +3119,12 @@
     };
     templ = buildGrammar {
       language = "templ";
-      version = "0.0.0+rev=a9f0190";
+      version = "0.0.0+rev=825362e";
       src = fetchFromGitHub {
         owner = "vrischmann";
         repo = "tree-sitter-templ";
-        rev = "a9f01903f715432c289065fd608806f53523ec3e";
-        hash = "sha256-YcGOypjKHl3hhUGxxlOA9jQqpN0w67dpUKSonBjkhjI=";
+        rev = "825362ec1c6974e5403bf1a9f8773a6ad1ecd492";
+        hash = "sha256-q74eFEyV1nghyLNnHFMfFXaiMjtvx/E77etqIR3Mnw4=";
       };
       meta.homepage = "https://github.com/vrischmann/tree-sitter-templ";
     };
@@ -3372,12 +3372,12 @@
     };
     v = buildGrammar {
       language = "v";
-      version = "0.0.0+rev=7801a67";
+      version = "0.0.0+rev=1edcc6f";
       src = fetchFromGitHub {
         owner = "vlang";
         repo = "v-analyzer";
-        rev = "7801a67d0583371265c2b50258ee3641c14dfdaf";
-        hash = "sha256-mTs3gzBUwFnIQUdRuNWRtmgX1MY5+reES78WVB/J9dY=";
+        rev = "1edcc6f0a634c6943cbd9df748fb3c6d5b94c467";
+        hash = "sha256-B874ls05ttICZJEjlUgnW89xuvMCOO2XP6FB9pG8nlI=";
       };
       location = "tree_sitter_v";
       meta.homepage = "https://github.com/vlang/v-analyzer";

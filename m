From: "SaltedFishes" <main@saltedfishes.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rime-data: 0.38.20231116 -> 0-unstable-2026-10-08
Date: Sun, 27 Sep 2026 08:12:32 +0000
Message-ID: <567367.patch.a541b0feb7c3@nixpkgs.nixlore.dev>
In-Reply-To: <567367@nixpkgs.nixlore.dev>
References: <567367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567367/commits/a541b0feb7c375a85ebc37ccbd130df90c6c155f
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rime-data/fetchSchema.nix | 68 +++++++++++------------
 pkgs/by-name/ri/rime-data/package.nix     |  6 +-
 2 files changed, 37 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/ri/rime-data/fetchSchema.nix b/pkgs/by-name/ri/rime-data/fetchSchema.nix
index 2ea9d31cac42..d2526dac6617 100644
--- a/pkgs/by-name/ri/rime-data/fetchSchema.nix
+++ b/pkgs/by-name/ri/rime-data/fetchSchema.nix
@@ -5,64 +5,64 @@ fetchFromGitHub: ''
     fetchFromGitHub {
       owner = "rime";
       repo = "rime-array";
-      rev = "b37aad383ff6e71e457aa6d1d47d2040af8649b9";
-      sha256 = "0krvxnjr35r49wwi6bcjdnld6zbk791l7vm294wmdy36qfp2924y";
+      rev = "557dbe38381de174fe96e53e9bf8c863a275307c";
+      sha256 = "0lq8zfnwzi0fqsrjwlk0a8ivvrar5nfirhkk0g3d4b75rqwsird7";
     }
   } package/rime/array
   ln -sv ${
     fetchFromGitHub {
       owner = "rime";
       repo = "rime-bopomofo";
-      rev = "c7618f4f5728e1634417e9d02ea50d82b71956ab";
-      sha256 = "0g77nv0jrwqnbqqna0ib0kqcy6l5zl62kh49ny67d6bjwnwz9186";
+      rev = "6085c9a38a4a728047862b33d67eee18aa86f3b9";
+      sha256 = "1pfmn9gny42gvz5z7lw50gmbvarwyvgblnnn5p7iqidp520rk3v9";
     }
   } package/rime/bopomofo
   ln -sv ${
     fetchFromGitHub {
       owner = "rime";
       repo = "rime-cangjie";
-      rev = "8dfad9e537f18821b71ba28773315d9c670ae245";
-      sha256 = "029kw9nx6x0acg4f0m8wj1ziqffffhy9yyj51nlx17cnia0qcrby";
+      rev = "52d90a1b1312e74042b38c1cbc8142defbc53171";
+      sha256 = "1mmaddkwwdxq0hl2bp0a5jchprzfc452xn85fg1634pjx69hgv3l";
     }
   } package/rime/cangjie
   ln -sv ${
     fetchFromGitHub {
       owner = "rime";
       repo = "rime-cantonese";
-      rev = "e3c6b17e638ac8a9aeab4d5852e5909b049c5ab3";
-      sha256 = "171a64l17yb6isgiih2z0cp2vgzvdcn0vby3rk8556b0ir4j545q";
+      rev = "259f0e48bba840c3a2e0d117539e96937f3d89bc";
+      sha256 = "1y4c2shs2r8lzjnvl86hh16k8m1v4pz9i3waxsfd8xs20mjrip3j";
     }
   } package/rime/cantonese
   ln -sv ${
     fetchFromGitHub {
       owner = "rime";
       repo = "rime-combo-pinyin";
-      rev = "17b66079a23a00d3214639fee2b8ae97d3e620dc";
-      sha256 = "1izx29hawfryapfzadysjbb2zfw0yq6vwsw56khkf6gsaz1faamn";
+      rev = "25e07a1090ee2e9de59cd58a0b3b450dfa3bbc34";
+      sha256 = "0xjarvbdrhkb189gp032nfvxvx679nfzcayjj3b902gdp03f60bh";
     }
   } package/rime/combo-pinyin
   ln -sv ${
     fetchFromGitHub {
       owner = "rime";
       repo = "rime-double-pinyin";
-      rev = "69bf85d4dfe8bac139c36abbd68d530b8b6622ea";
-      sha256 = "093wif5avvvw45fqbwj5wkbxrychy4pagl4mwsmbrayc8jkp69ak";
+      rev = "01a13287cbd27819be1c34fa1ddc1b3643d5001b";
+      sha256 = "1qz92lhf4rdx61xpcj2hbr3x2i24y892bjmcaci2g1r6mhf8cxl8";
     }
   } package/rime/double-pinyin
   ln -sv ${
     fetchFromGitHub {
       owner = "rime";
       repo = "rime-emoji";
-      rev = "a18b09997e7c457066e4c92adf249a4b3e235f9c";
-      sha256 = "0gaa9r3yx1s135jlqxp85iyygcwqgz2k4n1bpvjr2n8xkn9297b6";
+      rev = "39d232996de79a95d7bf4b5e8533feed5326b075";
+      sha256 = "00mwpnc7gdvv3847ap9y9xqy5xx7zf8y8k31xh6wvwf8iyplwbvx";
     }
   } package/rime/emoji
   ln -sv ${
     fetchFromGitHub {
       owner = "rime";
       repo = "rime-essay";
-      rev = "e0519d0579722a0871efb68189272cba61a7350b";
-      sha256 = "1g7188vgklxindvm6p65b5jlm6z47fdmhmp0hqrrd6smg9pz4qpw";
+      rev = "054920de4f54c9e5994276a96a4fc2a35cb51aa3";
+      sha256 = "1k8pywgbc5hydc3bp0n0b0k3xl61v4s16xj625f8qhc5fk6ixprb";
     }
   } package/rime/essay
   ln -sv ${
@@ -77,16 +77,16 @@ fetchFromGitHub: ''
     fetchFromGitHub {
       owner = "rime";
       repo = "rime-jyutping";
-      rev = "50100769f645bf92afef5170e3bf42be5147b41b";
-      sha256 = "1dmw2ssbqxbs93iab0whjzncsvv66vyw3hwb30kly2v18bwkagq0";
+      rev = "ee5e72b2b50a6708162a0402b91f257323bf852b";
+      sha256 = "0cgpglwsdk999dlfwwjlipc05avfm86arbiyk9ljh5lsinvfbmgz";
     }
   } package/rime/jyutping
   ln -sv ${
     fetchFromGitHub {
       owner = "rime";
       repo = "rime-luna-pinyin";
-      rev = "79aeae200a7370720be98232844c0715f277e1c0";
-      sha256 = "06vff5hq85dkbmqch9d3w2rww2n8sk41c7say0pdlkfphyjs76ps";
+      rev = "56b934b099dfbeab842320f13aa8b461a6ab3e42";
+      sha256 = "1yx7nr8gns6mvjv2ajzpi361valywh0l3zdx6479vlbwzzchayf9";
     }
   } package/rime/luna-pinyin
   ln -sv ${
@@ -101,24 +101,24 @@ fetchFromGitHub: ''
     fetchFromGitHub {
       owner = "rime";
       repo = "rime-pinyin-simp";
-      rev = "52b9c75f085479799553f2499c4f4c611d618cdf";
-      sha256 = "1zi9yqgijb4r3q5ah89hdwbli5xhlmg19xj8sq1grnpfbw2hbdbj";
+      rev = "0c6861ef7420ee780270ca6d993d18d4101049d0";
+      sha256 = "1lcp6d54vpn7cjvn5dwn1mqvh53f6431fncqzldmn7wcp1spnmvr";
     }
   } package/rime/pinyin-simp
   ln -sv ${
     fetchFromGitHub {
       owner = "rime";
       repo = "rime-prelude";
-      rev = "dd84abecc33f0b05469f1d744e32d2b60b3529e3";
-      sha256 = "14wn86xqvb6r73pgksi51wgfc70pj95iqrl85m2i0fwl43zg2y5g";
+      rev = "082425ea0684bca36474415d4a0e8db9b016487e";
+      sha256 = "14h2hnc4n7fvihl1d19cdi0wahgy6f9vm91ykwh79chvl2jwz0df";
     }
   } package/rime/prelude
   ln -sv ${
     fetchFromGitHub {
       owner = "rime";
       repo = "rime-quick";
-      rev = "3fe5911ba608cb2df1b6301b76ad1573bd482a76";
-      sha256 = "08bh87ym5qvw55lyw20l3m7jd4c2z5rvil8h5q8790r7z6j6ijy9";
+      rev = "5dcdb9e353d314239e9c8cddc0f42d52da4837bb";
+      sha256 = "1y8zxln1yhqr2ha2bna86l6c80mlbzvdig5hgv9y8mznyyqmpr1v";
     }
   } package/rime/quick
   ln -sv ${
@@ -141,24 +141,24 @@ fetchFromGitHub: ''
     fetchFromGitHub {
       owner = "rime";
       repo = "rime-stenotype";
-      rev = "f3e9189d5ce33c55d3936cc58e39d0c88b3f0c88";
-      sha256 = "0dl6px7lrh3xa87knjzwzdcwjj1k1dg4l72q7lb48an4s9f1cy5d";
+      rev = "bef930831ffe97846fa484a81014ad3e465a25c1";
+      sha256 = "1cjikvfadjg5jcnw5dp6pr9kg464plpimix8cffv5hy6bygy3haa";
     }
   } package/rime/stenotype
   ln -sv ${
     fetchFromGitHub {
       owner = "rime";
       repo = "rime-stroke";
-      rev = "e6c7608925009636577ff7469eecc870f1de18f3";
-      sha256 = "1rzclksf09s9js6z9mjm4ibgybr6kg2c4xq4j6sg9b3pnjbjwv8g";
+      rev = "1e8fff9b9494ddec23b0cbc526bcfd8171a6fd48";
+      sha256 = "013y7dm5zpakkx0y3kzx91vds3ln7y55fpvg3821kf9qlcwh97af";
     }
   } package/rime/stroke
   ln -sv ${
     fetchFromGitHub {
       owner = "rime";
       repo = "rime-terra-pinyin";
-      rev = "9427853de91d645d9aca9ceace8fe9e9d8bc5b50";
-      sha256 = "0f1wiqasy41hp3kw3qc5zk6z0rgfrswdw91kc66v1w1a3skb6wpp";
+      rev = "723e51bc266cf9464530c1ddedb856aa18e3da34";
+      sha256 = "0wxpsjk5imfbqgnbn5r9pa1zvhgqsy7v3849f0jmivfynfx98brm";
     }
   } package/rime/terra-pinyin
   ln -sv ${
@@ -173,8 +173,8 @@ fetchFromGitHub: ''
     fetchFromGitHub {
       owner = "rime";
       repo = "rime-wugniu";
-      rev = "abd1ee98efbf170258fcf43875c21a4259e00b61";
-      sha256 = "0qn54d3cclny106ixdw08r5n6wn52ffs1hgrma3k0j4pv0kr9nlq";
+      rev = "2818f4812af3b6f11fc0248fa8918966a3312d2c";
+      sha256 = "06y06knqqf3dlp8pdqm5j94il9ihh4pd29dwy9jmxc1f8vkdvpfa";
     }
   } package/rime/wugniu
 ''
diff --git a/pkgs/by-name/ri/rime-data/package.nix b/pkgs/by-name/ri/rime-data/package.nix
index be4088f13434..89e18b6e5e04 100644
--- a/pkgs/by-name/ri/rime-data/package.nix
+++ b/pkgs/by-name/ri/rime-data/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation {
   pname = "rime-data";
-  version = "0.38.20231116";
+  version = "0-unstable-2026-10-08";
 
   src = fetchFromGitHub {
     owner = "rime";
     repo = "plum";
-    rev = "6f502ff6fa87789847fa18200415318e705bffa4";
-    sha256 = "sha256-DNSLP0dzzgJ6XzwvxGPeRqRrRIUV/GwD2+8cz9bYAwA=";
+    rev = "b1be1969f914cc005add4090631b855db00c2591";
+    sha256 = "sha256-o16OYMjYrLhoo0H9hw7s/VnXAs+vS0OIY29T1v96WDE=";
   };
 
   buildInputs = [ librime ];

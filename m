From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] vimPlugins.nvim-treesitter: update grammars
Date: Mon, 17 Aug 2026 21:21:00 +0000
Message-ID: <553716.patch.a07b01a86001@nixpkgs.nixlore.dev>
In-Reply-To: <553716@nixpkgs.nixlore.dev>
References: <553716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553716/commits/a07b01a86001a3211e0345235a7a39f4994135cd
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/nvim-treesitter/generated.nix | 156 +++++++++---------
 1 file changed, 78 insertions(+), 78 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index 7799e44fbbe3..23e52e19cfda 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -224,23 +224,23 @@
     };
     bpftrace = buildGrammar {
       language = "bpftrace";
-      version = "0.0.0+rev=11453f5";
+      version = "0.0.0+rev=ce507ff";
       src = fetchFromGitHub {
         owner = "sgruszka";
         repo = "tree-sitter-bpftrace";
-        rev = "11453f5e4be5026b2b18d4b53f893ded972011ce";
-        hash = "sha256-napHD2cgq5f0clZnQSSwQ8/Ltkkd0LdrOX0VKaofokI=";
+        rev = "ce507ff578efa222c694bb05399c76b3a8590454";
+        hash = "sha256-oF18plD9mjvalP+TLKh1r0L4zWmfRRwYn2RI7UdTcfY=";
       };
       meta.homepage = "https://github.com/sgruszka/tree-sitter-bpftrace";
     };
     brightscript = buildGrammar {
       language = "brightscript";
-      version = "0.0.0+rev=253fdfa";
+      version = "0.0.0+rev=0c534d5";
       src = fetchFromGitHub {
         owner = "ajdelcimmuto";
         repo = "tree-sitter-brightscript";
-        rev = "253fdfaa23814cb46c2d5fc19049fa0f2f62c6da";
-        hash = "sha256-aE8Of2shLliebuY9A/Sr4bjCm6At9fgDFyPaqMqpg/4=";
+        rev = "0c534d56bb04778d0a3510bed5e720d1fe15cb76";
+        hash = "sha256-L0oNh/iYMJ7MsUnRTNkLwGrO8V1vobXvOm9jHi7Mjqk=";
       };
       meta.homepage = "https://github.com/ajdelcimmuto/tree-sitter-brightscript";
     };
@@ -542,12 +542,12 @@
     };
     diff = buildGrammar {
       language = "diff";
-      version = "0.0.0+rev=0f8fe52";
+      version = "0.0.0+rev=ada384a";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-diff";
-        rev = "0f8fe525b2ff5fbd7f21d0dcfb756fbbe30ca844";
-        hash = "sha256-tdwWYn+DhU060bNiXn0Dl/E2pd2qgJDI1/+nlZtAv0I=";
+        rev = "ada384ac7bfc1307f32de474620120add29998fb";
+        hash = "sha256-5HCBFE/99DJ9AYWSk18WRF3RGQpgpYAYA37bT54F0DI=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-diff";
     };
@@ -597,12 +597,12 @@
     };
     doxygen = buildGrammar {
       language = "doxygen";
-      version = "0.0.0+rev=ccd998f";
+      version = "0.0.0+rev=6069b18";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-doxygen";
-        rev = "ccd998f378c3f9345ea4eeb223f56d7b84d16687";
-        hash = "sha256-Yh6FaRvWmeqnSnBgOojWbs1wJaeEoNJlvSEqgzjGh7o=";
+        rev = "6069b1815b139080d6c562b5ff9ae2296cbc6602";
+        hash = "sha256-nHxh54k0WXDAWkrRPEXUvf+74a0xQGL3/dYKAIM2N/8=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-doxygen";
     };
@@ -863,12 +863,12 @@
     };
     fsharp = buildGrammar {
       language = "fsharp";
-      version = "0.0.0+rev=789d8ea";
+      version = "0.0.0+rev=0d3ccbb";
       src = fetchFromGitHub {
         owner = "ionide";
         repo = "tree-sitter-fsharp";
-        rev = "789d8ea1481345d6f3bc1a06985dbf6a6b202744";
-        hash = "sha256-bLrzd1s2emzGbrESfZj/kNSEtbUtV5rQbYxCn33dvrY=";
+        rev = "0d3ccbb0573e29364cf91f7e68ed1fb2ae8a2b6f";
+        hash = "sha256-BPQEA59NZZeRO5JFmHZKCQGCRv5g4lc7e42eqqubQ5c=";
       };
       location = "fsharp";
       meta.homepage = "https://github.com/ionide/tree-sitter-fsharp";
@@ -1477,12 +1477,12 @@
     };
     javadoc = buildGrammar {
       language = "javadoc";
-      version = "0.0.0+rev=3c72691";
+      version = "0.0.0+rev=db5792c";
       src = fetchFromGitHub {
         owner = "rmuir";
         repo = "tree-sitter-javadoc";
-        rev = "3c72691166833f1722a0293be604fa2a73c8cafa";
-        hash = "sha256-uf0NuG/oa3db3jAKgPTvA3NiYi7tD8jNgWeEjbGT7CQ=";
+        rev = "db5792cf5371c48ae3fd99476e3f429270434ee7";
+        hash = "sha256-p/Ic6qPi4TGpNyHY9sLB9eXkPK4IrdUAzj0GgMpzAPU=";
       };
       meta.homepage = "https://github.com/rmuir/tree-sitter-javadoc";
     };
@@ -1592,12 +1592,12 @@
     };
     julia = buildGrammar {
       language = "julia";
-      version = "0.0.0+rev=60fc237";
+      version = "0.0.0+rev=e04970e";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-julia";
-        rev = "60fc2370605db09d9b39877c6f754ff345bcb7a5";
-        hash = "sha256-6ajPGZqZ96FCvLee1v4SDB61R/aO4ixRgqqU6CT0KHc=";
+        rev = "e04970eea7b8cc1a526191b37ab2113c3ebc374f";
+        hash = "sha256-GuCzs6d4Uhu0+rgJDrbKCfVjUUwbxRegFAVUYJoaa2w=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-julia";
     };
@@ -1669,12 +1669,12 @@
     };
     kotlin = buildGrammar {
       language = "kotlin";
-      version = "0.0.0+rev=c8ac3d2";
+      version = "0.0.0+rev=1852ea1";
       src = fetchFromGitHub {
         owner = "fwcd";
         repo = "tree-sitter-kotlin";
-        rev = "c8ac3d2627240160b999a2c100de3babbdb8f419";
-        hash = "sha256-hHiZNuiU05zT2JGG/60wX5XD6CY27QDChe4FlRB4j4E=";
+        rev = "1852ea17b7f60fb3f9d84e0b1555d56b46b39fb1";
+        hash = "sha256-7pFQyuRy2tJTL8g3zi6Q1W4AzaNpucu09lae4lmBEyE=";
       };
       meta.homepage = "https://github.com/fwcd/tree-sitter-kotlin";
     };
@@ -1713,12 +1713,12 @@
     };
     latex = buildGrammar {
       language = "latex";
-      version = "0.0.0+rev=7e0ecdc";
+      version = "0.0.0+rev=fa8df44";
       src = fetchFromGitHub {
         owner = "latex-lsp";
         repo = "tree-sitter-latex";
-        rev = "7e0ecdc02926c7b9b2e0c76003d4fe7b0944f957";
-        hash = "sha256-nb1pOSHawLIw7/gaepuq2EN0a/F7/un4Xt5VCnDzvWs=";
+        rev = "fa8df448fc2c0192a8c2f8cfc97de53cb2b4ecb9";
+        hash = "sha256-mJffnFVB6qNT1Me38/dmzit+Wp6+5MfMJB4QiJHJmCE=";
       };
       generate = true;
       meta.homepage = "https://github.com/latex-lsp/tree-sitter-latex";
@@ -1802,12 +1802,12 @@
     };
     luadoc = buildGrammar {
       language = "luadoc";
-      version = "0.0.0+rev=873612a";
+      version = "0.0.0+rev=4d04632";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-luadoc";
-        rev = "873612aadd3f684dd4e631bdf42ea8990c57634e";
-        hash = "sha256-ttGBB9sn+xd9jWzjNAzpo/lwYVYZGSUGEip4K3PfBP0=";
+        rev = "4d04632a3a398b78af52e83be074883e722f40be";
+        hash = "sha256-PgRCFFOqkNH63VZXr/0Kri3rXm2zmsq8nOEUlrlE1b4=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-luadoc";
     };
@@ -1931,12 +1931,12 @@
     };
     mlir = buildGrammar {
       language = "mlir";
-      version = "0.0.0+rev=8ed481a";
+      version = "0.0.0+rev=5085767";
       src = fetchFromGitHub {
         owner = "artagnon";
         repo = "tree-sitter-mlir";
-        rev = "8ed481a219b3e67b9b862676d84a7b2e1bc2ea8c";
-        hash = "sha256-Gp0ivSNJY7CueDxDrYa3KX18Ys9IBtisvZiR8zcFeV4=";
+        rev = "50857672166f6ba1efceb05c4ec82877d72b4043";
+        hash = "sha256-50APhoj6Q7wGxPO1r3EuuapRcFXg6FnUve6aOaArKy4=";
       };
       generate = true;
       meta.homepage = "https://github.com/artagnon/tree-sitter-mlir";
@@ -1954,12 +1954,12 @@
     };
     nginx = buildGrammar {
       language = "nginx";
-      version = "0.0.0+rev=47ade64";
+      version = "0.0.0+rev=fff03e9";
       src = fetchFromGitHub {
         owner = "opa-oz";
         repo = "tree-sitter-nginx";
-        rev = "47ade644d754cce57974aac44d2c9450e823d4f4";
-        hash = "sha256-exbjYJouZYcxC3suV7byqSEwu2r8hHj/wehPpf5Aecc=";
+        rev = "fff03e9cc1910124426331759df196ee0f46b478";
+        hash = "sha256-1bt65eu5eIZB/t8Pao0uZ4YHvbA9keBO8Fix5R1mfv8=";
       };
       meta.homepage = "https://github.com/opa-oz/tree-sitter-nginx";
     };
@@ -2034,12 +2034,12 @@
     };
     nu = buildGrammar {
       language = "nu";
-      version = "0.0.0+rev=9467420";
+      version = "0.0.0+rev=64613ef";
       src = fetchFromGitHub {
         owner = "nushell";
         repo = "tree-sitter-nu";
-        rev = "9467420d184bd2c510378f4cda624eca35dd4590";
-        hash = "sha256-qc1DGPGpGC9Y65hXFGLeuaNLTtWnlrvXF+o1OspvCvE=";
+        rev = "64613ef22f4116862d7997939c8d1794ceb1f856";
+        hash = "sha256-wHgmE4cJs3Kj55wNLAUdvuw3jllzXbjlN2cUrI58yHs=";
       };
       meta.homepage = "https://github.com/nushell/tree-sitter-nu";
     };
@@ -2070,24 +2070,24 @@
     };
     ocaml = buildGrammar {
       language = "ocaml";
-      version = "0.0.0+rev=527d62e";
+      version = "0.0.0+rev=b400285";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-ocaml";
-        rev = "527d62ef0f24ce0d97fbedf004921d75d0a7e086";
-        hash = "sha256-HvnMfxQ0Cxb5atSIyW518AM/Z/5JhjisvbUSYlPnwRw=";
+        rev = "b40028552b03e291ac43b59b51908d56effa597b";
+        hash = "sha256-l61O5Cl6JNgcOSXxPgvhcInmroe+X0CAzwNRrw9Tb5k=";
       };
       location = "grammars/ocaml";
       meta.homepage = "https://github.com/tree-sitter/tree-sitter-ocaml";
     };
     ocaml_interface = buildGrammar {
       language = "ocaml_interface";
-      version = "0.0.0+rev=527d62e";
+      version = "0.0.0+rev=b400285";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-ocaml";
-        rev = "527d62ef0f24ce0d97fbedf004921d75d0a7e086";
-        hash = "sha256-HvnMfxQ0Cxb5atSIyW518AM/Z/5JhjisvbUSYlPnwRw=";
+        rev = "b40028552b03e291ac43b59b51908d56effa597b";
+        hash = "sha256-l61O5Cl6JNgcOSXxPgvhcInmroe+X0CAzwNRrw9Tb5k=";
       };
       location = "grammars/interface";
       passthru.requires = [
@@ -2325,12 +2325,12 @@
     };
     proto = buildGrammar {
       language = "proto";
-      version = "0.0.0+rev=10653e6";
+      version = "0.0.0+rev=5a256fe";
       src = fetchFromGitHub {
         owner = "coder3101";
         repo = "tree-sitter-proto";
-        rev = "10653e646d6f435b723b294634a0e8eb188069e9";
-        hash = "sha256-7ND8YCldaEjttIowYYgxTCqR3S1IjBaQQuyUFu5KkRM=";
+        rev = "5a256fe3b6be3bd2ea4d03e1213d847c7093c2e1";
+        hash = "sha256-d1FU6NQs+9MPpeUBerXDghly4B9JfOTjK7Wc+ugypC0=";
       };
       meta.homepage = "https://github.com/coder3101/tree-sitter-proto";
     };
@@ -2703,12 +2703,12 @@
     };
     scala = buildGrammar {
       language = "scala";
-      version = "0.0.0+rev=5877eb9";
+      version = "0.0.0+rev=4799cfc";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-scala";
-        rev = "5877eb9f55dc396da0d9a3e890df01f5c4810233";
-        hash = "sha256-rfdfvPeSxNThv4COPehfTQtP5ER54NdJYwlNI94EdiA=";
+        rev = "4799cfc8543145b5ad79fdb81a6e6996cca97af2";
+        hash = "sha256-NJKAcvLDHwiejybDBgFOJOzTtCXgoVUbgIWmBX0eehk=";
       };
       meta.homepage = "https://github.com/tree-sitter/tree-sitter-scala";
     };
@@ -2874,12 +2874,12 @@
     };
     sourcepawn = buildGrammar {
       language = "sourcepawn";
-      version = "0.0.0+rev=5a8fdd4";
+      version = "0.0.0+rev=fdf3113";
       src = fetchFromGitHub {
         owner = "nilshelmig";
         repo = "tree-sitter-sourcepawn";
-        rev = "5a8fdd446b516c81e218245c12129c6ad4bccfa2";
-        hash = "sha256-TfLCG2Ro3QnGStyCNqHwO54HQMR2fEOV6FjBv+0LjJ0=";
+        rev = "fdf31136774c5d182344305e7f3605d77fa4084f";
+        hash = "sha256-3+NcSLxz16g80CY4PosyekiQk21p+Fj/+o8Xr3fIuqk=";
       };
       meta.homepage = "https://github.com/nilshelmig/tree-sitter-sourcepawn";
     };
@@ -2984,12 +2984,12 @@
     };
     superhtml = buildGrammar {
       language = "superhtml";
-      version = "0.0.0+rev=624a3ee";
+      version = "0.0.0+rev=23ef2f4";
       src = fetchFromGitHub {
         owner = "kristoff-it";
         repo = "superhtml";
-        rev = "624a3eeadaf8f0cbe2e7d9d64ff621bc2d1c5d69";
-        hash = "sha256-K6LnnH5LnQYY2+4byV3KR/Vq3Oz8w5E1wqV1DEOCAKo=";
+        rev = "23ef2f44ca0df2d2e05a0be3874370553c5b591d";
+        hash = "sha256-+M8eRsadeIQmW3pWTZ5WprJ1glQ18Pu8AgOeLvrLagY=";
       };
       location = "tree-sitter-superhtml";
       meta.homepage = "https://github.com/kristoff-it/superhtml";
@@ -3029,12 +3029,12 @@
     };
     swift = buildGrammar {
       language = "swift";
-      version = "0.0.0+rev=28fe3a8";
+      version = "0.0.0+rev=85d1773";
       src = fetchFromGitHub {
         owner = "alex-pinkus";
         repo = "tree-sitter-swift";
-        rev = "28fe3a8a85586aa297524fe6164140b9521dcaff";
-        hash = "sha256-uotg71UvLWd98jRe3YvQEBcZFJR2VXocjNWrXTNUW8g=";
+        rev = "85d1773baf6e53de3722f2035fd3a9e7b03bf8d9";
+        hash = "sha256-l7bIJ2YgRcQigv7RWCTe37LxbGpdro/+q0ScjrzL3iY=";
       };
       generate = true;
       meta.homepage = "https://github.com/alex-pinkus/tree-sitter-swift";
@@ -3107,35 +3107,35 @@
     };
     tcl = buildGrammar {
       language = "tcl";
-      version = "0.0.0+rev=8f11ac7";
+      version = "0.0.0+rev=850a72a";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-tcl";
-        rev = "8f11ac7206a54ed11210491cee1e0657e2962c47";
-        hash = "sha256-JrGSHGolf7OhInxotXslw1QXxJscl+bXCxZPYJeBfTY=";
+        rev = "850a72ab6436e06645b33b11cfa60cbdb04b1f01";
+        hash = "sha256-ay0MMCB4MRzS8eV+ZnpD37udkiL6GVDLgI90Q+2gjdM=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-tcl";
     };
     teal = buildGrammar {
       language = "teal";
-      version = "0.0.0+rev=05d276e";
+      version = "0.0.0+rev=ac6b42f";
       src = fetchFromGitHub {
         owner = "euclidianAce";
         repo = "tree-sitter-teal";
-        rev = "05d276e737055e6f77a21335b7573c9d3c091e2f";
-        hash = "sha256-JDqWr895Ob1Jn3Kf44xbkMJqyna0AiMBU5xJpA6ZP7w=";
+        rev = "ac6b42ffb23d5d52b582c02508dd3524ac0ba3df";
+        hash = "sha256-8vOZaboWyH52oS0ztBcgWXZl89ZFoH5W2u/cTvjOtpU=";
       };
       generate = true;
       meta.homepage = "https://github.com/euclidianAce/tree-sitter-teal";
     };
     templ = buildGrammar {
       language = "templ";
-      version = "0.0.0+rev=947404b";
+      version = "0.0.0+rev=94d4086";
       src = fetchFromGitHub {
         owner = "vrischmann";
         repo = "tree-sitter-templ";
-        rev = "947404be9598a11dbe606ba9cc06f101606c1e54";
-        hash = "sha256-2X5o9b4UvAkFGZtV7aceEOeQtcnV28EEQJe+SrqBgnQ=";
+        rev = "94d40865c15ebbaff9ed11dde5d6490b0f5de092";
+        hash = "sha256-WEDz1Z3iwh3X8DqwQpzf/dl0uOLlOmDsm5k7YhbBDow=";
       };
       meta.homepage = "https://github.com/vrischmann/tree-sitter-templ";
     };
@@ -3271,12 +3271,12 @@
     };
     twig = buildGrammar {
       language = "twig";
-      version = "0.0.0+rev=0afd9a6";
+      version = "0.0.0+rev=f9cb122";
       src = fetchFromGitHub {
         owner = "gbprod";
         repo = "tree-sitter-twig";
-        rev = "0afd9a6d808944e65a7be393e31868b85345735f";
-        hash = "sha256-QXwijdfVay4PH0yKmWuMUnqqInir2yjJZjHxZQTYRxE=";
+        rev = "f9cb122b42894a38bef0fb2783be1ad9885f2ed7";
+        hash = "sha256-R2pGScAV+smemwVNKgnSamNAM8otT/eaJ7LgQi+U22k=";
       };
       meta.homepage = "https://github.com/gbprod/tree-sitter-twig";
     };
@@ -3361,12 +3361,12 @@
     };
     usd = buildGrammar {
       language = "usd";
-      version = "0.0.0+rev=4e0875f";
+      version = "0.0.0+rev=7bbe1e8";
       src = fetchFromGitHub {
         owner = "ColinKennedy";
         repo = "tree-sitter-usd";
-        rev = "4e0875f724d94d0c2ff36f9b8cb0b12f8b20d216";
-        hash = "sha256-r6Sm8FiTgxdYc5cAG5JXVtA5/2jID5H/xmKbjSYn/zI=";
+        rev = "7bbe1e8dc991bd488e6a96f7931316f55a401589";
+        hash = "sha256-AEt0MpsiatyFfDXBVNkuykXXb38s1EZ4+XgJ30bWc7c=";
       };
       meta.homepage = "https://github.com/ColinKennedy/tree-sitter-usd";
     };
@@ -3417,12 +3417,12 @@
     };
     vhdl = buildGrammar {
       language = "vhdl";
-      version = "0.0.0+rev=ec2569d";
+      version = "0.0.0+rev=68dc07f";
       src = fetchFromGitHub {
         owner = "jpt13653903";
         repo = "tree-sitter-vhdl";
-        rev = "ec2569db2da2129f83d486240d2fa63a353c4616";
-        hash = "sha256-Elv/KVVb+Fez5GlUh+GdYCiPITcBwTaonb+/MFH3MYg=";
+        rev = "68dc07f69d9571c2ebea6b32f995925905d09741";
+        hash = "sha256-TWn6KXkn+FTIATpATrMTCWk8HknZCUEK0dllkljP/z4=";
       };
       meta.homepage = "https://github.com/jpt13653903/tree-sitter-vhdl";
     };

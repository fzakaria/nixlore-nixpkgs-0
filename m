From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] vimPlugins.nvim-treesitter: update grammars
Date: Thu, 10 Sep 2026 10:55:49 +0000
Message-ID: <561882.patch.19de6ba60cbf@nixpkgs.nixlore.dev>
In-Reply-To: <561882@nixpkgs.nixlore.dev>
References: <561882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561882/commits/19de6ba60cbf893e6ad835efd6997759177a7226
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/nvim-treesitter/generated.nix | 90 +++++++++----------
 1 file changed, 45 insertions(+), 45 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index d7818d6bbf39..c46f7622d78c 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -202,12 +202,12 @@
     };
     blade = buildGrammar {
       language = "blade";
-      version = "0.0.0+rev=5dbdcb0";
+      version = "0.0.0+rev=b5291d1";
       src = fetchFromGitHub {
         owner = "EmranMR";
         repo = "tree-sitter-blade";
-        rev = "5dbdcb0ccbe91e64b038b41545d3acc26c74907a";
-        hash = "sha256-NOyGw9jhy0r2zCsbkbew+VsHWx92flJOfaCgTjRQdX4=";
+        rev = "b5291d1ba207a8ebb8383b2ecb8a8a6535210a50";
+        hash = "sha256-rWqMN5UJXs0jiFwP2UuCvmg1EphzQqP8/gHj/kdqYpQ=";
       };
       meta.homepage = "https://github.com/EmranMR/tree-sitter-blade";
     };
@@ -257,12 +257,12 @@
     };
     c3 = buildGrammar {
       language = "c3";
-      version = "0.0.0+rev=1c6a952";
+      version = "0.0.0+rev=56d7388";
       src = fetchFromGitHub {
         owner = "c3lang";
         repo = "tree-sitter-c3";
-        rev = "1c6a95234c62130763ed1c479f958b74fdbfdb2a";
-        hash = "sha256-EADHh63Sf4VlffQX3gH/9kodiws4lQsG+cyMwg1dFp8=";
+        rev = "56d73880751a3f442296d7042e7f0a3d21967238";
+        hash = "sha256-zwzQpW1X86pdjE33UZUbyI+8LwoUVo8jprNfELGnn64=";
       };
       meta.homepage = "https://github.com/c3lang/tree-sitter-c3";
     };
@@ -451,12 +451,12 @@
     };
     cuda = buildGrammar {
       language = "cuda";
-      version = "0.0.0+rev=48b066f";
+      version = "0.0.0+rev=1ebcedd";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-cuda";
-        rev = "48b066f334f4cf2174e05a50218ce2ed98b6fd01";
-        hash = "sha256-sX9AOe8dJJsRbzGq20qakWBnLiwYQ90mQspAuYxQzoQ=";
+        rev = "1ebcedde2e36c4e7fecf79b3119ffeddf5e7a683";
+        hash = "sha256-mfcRR2Qlk1e6CL7gQAluKPhqvFzWIFFzAipvnJ5Mhq0=";
       };
       passthru.requires = [
         "cpp"
@@ -819,12 +819,12 @@
     };
     foam = buildGrammar {
       language = "foam";
-      version = "0.0.0+rev=472c24f";
+      version = "0.0.0+rev=f72e493";
       src = fetchFromGitHub {
         owner = "FoamScience";
         repo = "tree-sitter-foam";
-        rev = "472c24f11a547820327fb1be565bcfff98ea96a4";
-        hash = "sha256-CjCnMnsD3uZS0qEcnlLa6JrFyH88KbDITwBAdRTvVMY=";
+        rev = "f72e493dadcca6a334c113b4cbaf864460541de4";
+        hash = "sha256-UiTvFZtJg+pC4fGW7Gl6rZpAVvY2ONJ0sUsKLeoig7o=";
       };
       meta.homepage = "https://github.com/FoamScience/tree-sitter-foam";
     };
@@ -1477,12 +1477,12 @@
     };
     javadoc = buildGrammar {
       language = "javadoc";
-      version = "0.0.0+rev=db5792c";
+      version = "0.0.0+rev=2ba54a7";
       src = fetchFromGitHub {
         owner = "rmuir";
         repo = "tree-sitter-javadoc";
-        rev = "db5792cf5371c48ae3fd99476e3f429270434ee7";
-        hash = "sha256-p/Ic6qPi4TGpNyHY9sLB9eXkPK4IrdUAzj0GgMpzAPU=";
+        rev = "2ba54a791a31a8c1ed60045a755a86eb10c602e2";
+        hash = "sha256-VcAYKbB7V/gd35WQR51463IIx2QqaFn7drLbiiDcL2w=";
       };
       meta.homepage = "https://github.com/rmuir/tree-sitter-javadoc";
     };
@@ -1614,12 +1614,12 @@
     };
     kcl = buildGrammar {
       language = "kcl";
-      version = "0.0.0+rev=026f40f";
+      version = "0.0.0+rev=6a5cc92";
       src = fetchFromGitHub {
         owner = "kcl-lang";
         repo = "tree-sitter-kcl";
-        rev = "026f40fb0a59a35da75b9c8801d52f6c14feda24";
-        hash = "sha256-YfD4MpU5c73wNIAEG875cA00OOKs02jeUfn0+iau2E0=";
+        rev = "6a5cc921928660cd6756cd6e0d636d9e24ea348e";
+        hash = "sha256-LWsix0V2gdKz5Ka59lueQzwGAd9qtQgaMgS//bmoeN4=";
       };
       meta.homepage = "https://github.com/kcl-lang/tree-sitter-kcl";
     };
@@ -1931,12 +1931,12 @@
     };
     mlir = buildGrammar {
       language = "mlir";
-      version = "0.0.0+rev=7b122fe";
+      version = "0.0.0+rev=08c51d8";
       src = fetchFromGitHub {
         owner = "artagnon";
         repo = "tree-sitter-mlir";
-        rev = "7b122fe9c346bd5826c8a53e344435bd2036de44";
-        hash = "sha256-ZoFWPFuq2rbtTpo7CBUWzcfnNcowh7nAM2mgpsYGsOg=";
+        rev = "08c51d88284ada36a5c2847ebeb94297f032adec";
+        hash = "sha256-hILmftmejmVRvl5xvNNFJZQ5ZOff2q70zFz4GhSCkmA=";
       };
       generate = true;
       meta.homepage = "https://github.com/artagnon/tree-sitter-mlir";
@@ -1954,12 +1954,12 @@
     };
     nginx = buildGrammar {
       language = "nginx";
-      version = "0.0.0+rev=fff03e9";
+      version = "0.0.0+rev=7cdf006";
       src = fetchFromGitHub {
         owner = "opa-oz";
         repo = "tree-sitter-nginx";
-        rev = "fff03e9cc1910124426331759df196ee0f46b478";
-        hash = "sha256-1bt65eu5eIZB/t8Pao0uZ4YHvbA9keBO8Fix5R1mfv8=";
+        rev = "7cdf006ed1addef698fc680ae31721950f85e5e9";
+        hash = "sha256-Odo9YYQmM0eoi4nvfHwzBD0XxAl5fAQhcuOAjS9amm8=";
       };
       meta.homepage = "https://github.com/opa-oz/tree-sitter-nginx";
     };
@@ -2070,24 +2070,24 @@
     };
     ocaml = buildGrammar {
       language = "ocaml";
-      version = "0.0.0+rev=b400285";
+      version = "0.0.0+rev=a4ce49a";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-ocaml";
-        rev = "b40028552b03e291ac43b59b51908d56effa597b";
-        hash = "sha256-l61O5Cl6JNgcOSXxPgvhcInmroe+X0CAzwNRrw9Tb5k=";
+        rev = "a4ce49a6c17e88e7ca8350cfb666749d9a5c6630";
+        hash = "sha256-5W/odYc2B+0rFN1vngCBj2v8octd5qH4TiVlrtTv3cQ=";
       };
       location = "grammars/ocaml";
       meta.homepage = "https://github.com/tree-sitter/tree-sitter-ocaml";
     };
     ocaml_interface = buildGrammar {
       language = "ocaml_interface";
-      version = "0.0.0+rev=b400285";
+      version = "0.0.0+rev=a4ce49a";
       src = fetchFromGitHub {
         owner = "tree-sitter";
         repo = "tree-sitter-ocaml";
-        rev = "b40028552b03e291ac43b59b51908d56effa597b";
-        hash = "sha256-l61O5Cl6JNgcOSXxPgvhcInmroe+X0CAzwNRrw9Tb5k=";
+        rev = "a4ce49a6c17e88e7ca8350cfb666749d9a5c6630";
+        hash = "sha256-5W/odYc2B+0rFN1vngCBj2v8octd5qH4TiVlrtTv3cQ=";
       };
       location = "grammars/interface";
       passthru.requires = [
@@ -2325,12 +2325,12 @@
     };
     proto = buildGrammar {
       language = "proto";
-      version = "0.0.0+rev=176563b";
+      version = "0.0.0+rev=6c878d1";
       src = fetchFromGitHub {
         owner = "coder3101";
         repo = "tree-sitter-proto";
-        rev = "176563b253d83c4d64ae900fe0d34dfbeb735772";
-        hash = "sha256-18jVtg83xdNZIAOQm8w7WOGo2uMtM+sYgLd64Fwr7Kg=";
+        rev = "6c878d18628ebbff3474479d2fdd6d8ba1954c3e";
+        hash = "sha256-N7GpIolkFkmVs1wLtx22HZ1+CmeXDSI2J1FmohtnY7M=";
       };
       meta.homepage = "https://github.com/coder3101/tree-sitter-proto";
     };
@@ -2907,12 +2907,12 @@
     };
     sql = buildGrammar {
       language = "sql";
-      version = "0.0.0+rev=851e9cb";
+      version = "0.0.0+rev=b2bd686";
       src = fetchFromGitHub {
         owner = "derekstride";
         repo = "tree-sitter-sql";
-        rev = "851e9cb257ba7c66cc8c14214a31c44d2f1e954e";
-        hash = "sha256-VP9W8X+S51oEAc2MMl5ALf7aglYZ2Ai38MGSo/FOL98=";
+        rev = "b2bd686bb5f258506be69cddf76e49aa6b9de2c3";
+        hash = "sha256-kS65jw5jta4+hE6U+Kmg/GmgS2V8Kzo5TEhn7CxTomg=";
       };
       meta.homepage = "https://github.com/derekstride/tree-sitter-sql";
     };
@@ -3029,12 +3029,12 @@
     };
     swift = buildGrammar {
       language = "swift";
-      version = "0.0.0+rev=45e8dcd";
+      version = "0.0.0+rev=73c7923";
       src = fetchFromGitHub {
         owner = "alex-pinkus";
         repo = "tree-sitter-swift";
-        rev = "45e8dcdf09d67e63b6e1f7d47e9ac7d123a34269";
-        hash = "sha256-ihdy7NgJO8fpcVl3AToh2WnWkINM3lf4sAs0GqEYWzY=";
+        rev = "73c7923ac17ba6b9ebc0a2688bbddd0b75b725d6";
+        hash = "sha256-Kg3QcouSGKvKufBjIctwSc8h1gIwYnyPEJpw6xgOzL4=";
       };
       generate = true;
       meta.homepage = "https://github.com/alex-pinkus/tree-sitter-swift";
@@ -3271,12 +3271,12 @@
     };
     twig = buildGrammar {
       language = "twig";
-      version = "0.0.0+rev=123604a";
+      version = "0.0.0+rev=2208d2a";
       src = fetchFromGitHub {
         owner = "gbprod";
         repo = "tree-sitter-twig";
-        rev = "123604ae41362be81061ddf9dc984757a7b1bd38";
-        hash = "sha256-rNH9vUJ5OHD/LaXln+OraCb4w9IA0SJGnz95xfbJrMc=";
+        rev = "2208d2a3c3ee7ef378e97df2e51c18feb7ee9dfc";
+        hash = "sha256-hit7LWlrZJxhmyfCeHruGc4tocbJ6SDjcjAZoe3nZ+Y=";
       };
       meta.homepage = "https://github.com/gbprod/tree-sitter-twig";
     };
@@ -3417,12 +3417,12 @@
     };
     vhdl = buildGrammar {
       language = "vhdl";
-      version = "0.0.0+rev=645e856";
+      version = "0.0.0+rev=3fd99cd";
       src = fetchFromGitHub {
         owner = "jpt13653903";
         repo = "tree-sitter-vhdl";
-        rev = "645e85656bf3885311ba3b9b2498e50dee27886f";
-        hash = "sha256-H+kp1sWF51f6itAdZOzC/AXkwyhC5A0sa/lEhHAYkCc=";
+        rev = "3fd99cd6681d3f3be00d05171c0d24551073c0a6";
+        hash = "sha256-cH/ns/RSM41QVeI6U6DWbn8Gs4NsitNhWe4HjXwExn4=";
       };
       meta.homepage = "https://github.com/jpt13653903/tree-sitter-vhdl";
     };

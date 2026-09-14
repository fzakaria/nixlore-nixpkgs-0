From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] vimPlugins.nvim-treesitter: update grammars
Date: Mon, 14 Sep 2026 19:36:43 +0000
Message-ID: <563305.patch.0effb4fc6e37@nixpkgs.nixlore.dev>
In-Reply-To: <563305@nixpkgs.nixlore.dev>
References: <563305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563305/commits/0effb4fc6e3784b72df4bc9bbfd5baa1ab7d46f4
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/nvim-treesitter/generated.nix | 72 +++++++++----------
 1 file changed, 36 insertions(+), 36 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index c46f7622d78c..53f4ab24965b 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -451,12 +451,12 @@
     };
     cuda = buildGrammar {
       language = "cuda";
-      version = "0.0.0+rev=1ebcedd";
+      version = "0.0.0+rev=fbafd28";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-cuda";
-        rev = "1ebcedde2e36c4e7fecf79b3119ffeddf5e7a683";
-        hash = "sha256-mfcRR2Qlk1e6CL7gQAluKPhqvFzWIFFzAipvnJ5Mhq0=";
+        rev = "fbafd28773ef10cb498771e642575b47fb15abe9";
+        hash = "sha256-P/G0vUIP1YegpJkrZq8lDo0yy1NDInfJl8WsuRThOiM=";
       };
       passthru.requires = [
         "cpp"
@@ -966,12 +966,12 @@
     };
     gitcommit = buildGrammar {
       language = "gitcommit";
-      version = "0.0.0+rev=a87878a";
+      version = "0.0.0+rev=55a265c";
       src = fetchFromGitHub {
         owner = "gbprod";
         repo = "tree-sitter-gitcommit";
-        rev = "a87878a27b78f75ba59df5bb2fbe36ce88c319ab";
-        hash = "sha256-6kBoXBdXxTnoEiEAlKwop9qYbSST12H1AfiSftG4zwo=";
+        rev = "55a265cf763ec15d6e2d96bb206e3f5e30d82bae";
+        hash = "sha256-GaxjYAfDTxhwNA3cNLCNWmmz/H1OpuD6kodSD73684E=";
       };
       meta.homepage = "https://github.com/gbprod/tree-sitter-gitcommit";
     };
@@ -1408,12 +1408,12 @@
     };
     idris = buildGrammar {
       language = "idris";
-      version = "0.0.0+rev=c56a25c";
+      version = "0.0.0+rev=9fe334f";
       src = fetchFromGitHub {
         owner = "kayhide";
         repo = "tree-sitter-idris";
-        rev = "c56a25cf57c68ff929356db25505c1cc4c7820f6";
-        hash = "sha256-aOAxb0KjhSwlNX/IDvGwEysYvImgUEIDeNDOWRl1qNk=";
+        rev = "9fe334fb603fdce0e84349ed78f41ae3d2f7036b";
+        hash = "sha256-Y3UN9sldWw5MLvdi8bGTzid2p5h27pMICEb6tvZbC4w=";
       };
       meta.homepage = "https://github.com/kayhide/tree-sitter-idris";
     };
@@ -1477,12 +1477,12 @@
     };
     javadoc = buildGrammar {
       language = "javadoc";
-      version = "0.0.0+rev=2ba54a7";
+      version = "0.0.0+rev=4e9e1db";
       src = fetchFromGitHub {
         owner = "rmuir";
         repo = "tree-sitter-javadoc";
-        rev = "2ba54a791a31a8c1ed60045a755a86eb10c602e2";
-        hash = "sha256-VcAYKbB7V/gd35WQR51463IIx2QqaFn7drLbiiDcL2w=";
+        rev = "4e9e1db7a116244aaa248f0cf58ca058694a0de4";
+        hash = "sha256-PPq8SNVowtYYIsMGU1F6QvIPb7Ry56I7AHMeBU0sq+Q=";
       };
       meta.homepage = "https://github.com/rmuir/tree-sitter-javadoc";
     };
@@ -1636,12 +1636,12 @@
     };
     kdl = buildGrammar {
       language = "kdl";
-      version = "0.0.0+rev=b37e3d5";
+      version = "0.0.0+rev=v2.0.0";
       src = fetchFromGitHub {
         owner = "tree-sitter-grammars";
         repo = "tree-sitter-kdl";
-        rev = "b37e3d58e5c5cf8d739b315d6114e02d42e66664";
-        hash = "sha256-irx8aMEdZG2WcQVE2c7ahwLjqEoUAOOjvhDDk69a6lE=";
+        tag = "v2.0.0";
+        hash = "sha256-Ot1abHQPNFaXeWzOGNPNe4WTvdFGP8pNuc+tfGlpXEU=";
       };
       meta.homepage = "https://github.com/tree-sitter-grammars/tree-sitter-kdl";
     };
@@ -1769,12 +1769,12 @@
     };
     liquidsoap = buildGrammar {
       language = "liquidsoap";
-      version = "0.0.0+rev=fa565a3";
+      version = "0.0.0+rev=301f669";
       src = fetchFromGitHub {
         owner = "savonet";
         repo = "tree-sitter-liquidsoap";
-        rev = "fa565a337b673050ba4f1131d21a1d259153140b";
-        hash = "sha256-UjFgw3AUDvsFLBdAh/zbQDjpZL1qBlCFMyxx3VVmXfM=";
+        rev = "301f66950622949f630fef9fa758ba69f66cf97a";
+        hash = "sha256-BPRaHi/TqU7s/XsrVz9+1aSfelmesOKr98ynELBgWM0=";
       };
       meta.homepage = "https://github.com/savonet/tree-sitter-liquidsoap";
     };
@@ -2012,12 +2012,12 @@
     };
     nix = buildGrammar {
       language = "nix";
-      version = "0.0.0+rev=3d0173d";
+      version = "0.0.0+rev=5a64e75";
       src = fetchFromGitHub {
         owner = "nix-community";
         repo = "tree-sitter-nix";
-        rev = "3d0173d903e630b6e14d17f1cf79488791379ded";
-        hash = "sha256-DFmFRZ47TPr8mgmRyXuHLfkQRmO58m4QyN9OBISb7IE=";
+        rev = "5a64e75fc1ee54f9e14e3a23918e057d43b2de2b";
+        hash = "sha256-gwiOJzi+t3g4PXmh+i6P/k0DLqY/ALjJr1wCb0FpbDA=";
       };
       meta.homepage = "https://github.com/nix-community/tree-sitter-nix";
     };
@@ -2153,12 +2153,12 @@
     };
     perl = buildGrammar {
       language = "perl";
-      version = "0.0.0+rev=c3e17b3";
+      version = "0.0.0+rev=f678e35";
       src = fetchFromGitHub {
         owner = "tree-sitter-perl";
         repo = "tree-sitter-perl";
-        rev = "c3e17b31179bf8f658c9f37c7a3ea6a202212d5a";
-        hash = "sha256-i5T7jT0zi0TSt7eAvjvJRak8kpzxOEoPydU+yEosNgA=";
+        rev = "f678e356280566100e7eed21716d6f59abdf96b7";
+        hash = "sha256-teMMSUPOlxzA+0edCIbxyvf/zoO3HBgDcKsoBVaOL40=";
       };
       generate = true;
       meta.homepage = "https://github.com/tree-sitter-perl/tree-sitter-perl";
@@ -2907,12 +2907,12 @@
     };
     sql = buildGrammar {
       language = "sql";
-      version = "0.0.0+rev=b2bd686";
+      version = "0.0.0+rev=593a5ec";
       src = fetchFromGitHub {
         owner = "derekstride";
         repo = "tree-sitter-sql";
-        rev = "b2bd686bb5f258506be69cddf76e49aa6b9de2c3";
-        hash = "sha256-kS65jw5jta4+hE6U+Kmg/GmgS2V8Kzo5TEhn7CxTomg=";
+        rev = "593a5ecc5dc3889890d8b24ba8fa7487ee01bfe5";
+        hash = "sha256-b7MtDuyESBiKkH/60KwMdXoQ44ox/ia9ihYtcYMDB4s=";
       };
       meta.homepage = "https://github.com/derekstride/tree-sitter-sql";
     };
@@ -3029,12 +3029,12 @@
     };
     swift = buildGrammar {
       language = "swift";
-      version = "0.0.0+rev=73c7923";
+      version = "0.0.0+rev=00bbb0a";
       src = fetchFromGitHub {
         owner = "alex-pinkus";
         repo = "tree-sitter-swift";
-        rev = "73c7923ac17ba6b9ebc0a2688bbddd0b75b725d6";
-        hash = "sha256-Kg3QcouSGKvKufBjIctwSc8h1gIwYnyPEJpw6xgOzL4=";
+        rev = "00bbb0a2550f8bc0023a2a4992922d51ae045626";
+        hash = "sha256-1HZ6LNvBWUntNONR1aNxbN8zHsnLQisgh+k2Fp/XpXk=";
       };
       generate = true;
       meta.homepage = "https://github.com/alex-pinkus/tree-sitter-swift";
@@ -3074,12 +3074,12 @@
     };
     t32 = buildGrammar {
       language = "t32";
-      version = "0.0.0+rev=acc92b0";
+      version = "0.0.0+rev=11947ac";
       src = fetchFromGitHub {
         owner = "xasc";
         repo = "tree-sitter-t32";
-        rev = "acc92b00d8564421f9c9c05ececfd2c7c942fe47";
-        hash = "sha256-7qWKy5ZcAB2VptlVHIGf3qTPmDI7mRdvB8weRvH9mi0=";
+        rev = "11947ac01ba681fb6f62667cb1447354833f4a5b";
+        hash = "sha256-hs0JHC4SOC4LvBQTMv/kKDQnW590p6waPHuO58CUaUw=";
       };
       meta.homepage = "https://github.com/xasc/tree-sitter-t32";
     };
@@ -3417,12 +3417,12 @@
     };
     vhdl = buildGrammar {
       language = "vhdl";
-      version = "0.0.0+rev=3fd99cd";
+      version = "0.0.0+rev=a88fb78";
       src = fetchFromGitHub {
         owner = "jpt13653903";
         repo = "tree-sitter-vhdl";
-        rev = "3fd99cd6681d3f3be00d05171c0d24551073c0a6";
-        hash = "sha256-cH/ns/RSM41QVeI6U6DWbn8Gs4NsitNhWe4HjXwExn4=";
+        rev = "a88fb782d4ec5ffe9303c32d6e86009e7e94a04a";
+        hash = "sha256-75Xg2B48S7okhS9jKCTRZYdshSjLWVB6EXRFeuNHRuk=";
       };
       meta.homepage = "https://github.com/jpt13653903/tree-sitter-vhdl";
     };

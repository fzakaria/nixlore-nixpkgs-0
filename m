From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kryoptic: 1.5.3 -> 1.5.4
Date: Sun, 08 Nov 2026 08:10:56 +0000
Message-ID: <584857.patch.bf83f282f666@nixpkgs.nixlore.dev>
In-Reply-To: <584857@nixpkgs.nixlore.dev>
References: <584857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584857/commits/bf83f282f6661efcfab83d3d588b1754c2f9ab57
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kr/kryoptic/0001-Add-Cargo.lock.patch     | 126 +++++++++---------
 pkgs/by-name/kr/kryoptic/package.nix          |   6 +-
 2 files changed, 66 insertions(+), 66 deletions(-)

diff --git a/pkgs/by-name/kr/kryoptic/0001-Add-Cargo.lock.patch b/pkgs/by-name/kr/kryoptic/0001-Add-Cargo.lock.patch
index d4cfed76fab6..079780b8d373 100644
--- a/pkgs/by-name/kr/kryoptic/0001-Add-Cargo.lock.patch
+++ b/pkgs/by-name/kr/kryoptic/0001-Add-Cargo.lock.patch
@@ -1,6 +1,6 @@
-From 4a6662446ac7ce95891c9d3a007e4f5fb3af79b5 Mon Sep 17 00:00:00 2001
+From 5d972ec7b4076c687d2e519fdf01929ce76b76a7 Mon Sep 17 00:00:00 2001
 From: Morgan Jones <me@numin.it>
-Date: Thu, 8 Oct 2026 21:35:11 -0700
+Date: Sun, 8 Nov 2026 00:04:26 -0800
 Subject: [PATCH] Add Cargo.lock
 
 ---
@@ -10,7 +10,7 @@ Subject: [PATCH] Add Cargo.lock
 
 diff --git a/Cargo.lock b/Cargo.lock
 new file mode 100644
-index 0000000..a2e578e
+index 0000000..64776fb
 --- /dev/null
 +++ b/Cargo.lock
 @@ -0,0 +1,1232 @@
@@ -111,9 +111,9 @@ index 0000000..a2e578e
 +
 +[[package]]
 +name = "cc"
-+version = "1.6.0"
++version = "1.11.1"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "f74872d07caf508b30a21f6836e7d7016a2eaf7d9ff4f48deaa58cd8a0407630"
++checksum = "4ff2a8126fff0f8c839080d619675a585e61720bb12d2baceae45769fd66f155"
 +dependencies = [
 + "find-msvc-tools",
 + "shlex 2.0.1",
@@ -174,7 +174,7 @@ index 0000000..a2e578e
 + "heck",
 + "proc-macro2",
 + "quote",
-+ "syn 3.0.6",
++ "syn 3.0.9",
 +]
 +
 +[[package]]
@@ -219,9 +219,9 @@ index 0000000..a2e578e
 +
 +[[package]]
 +name = "deranged"
-+version = "0.5.8"
++version = "0.5.9"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "7cd812cc2bc1d69d4764bd80df88b4317eaef9e773c75226407d9bc0876b211c"
++checksum = "9e9de72ce2ad1f90dc62fa25f0f430ef85eb4b0d8fa0be4f30373bc40a21d28e"
 +
 +[[package]]
 +name = "either"
@@ -243,9 +243,9 @@ index 0000000..a2e578e
 +
 +[[package]]
 +name = "find-msvc-tools"
-+version = "0.1.14"
++version = "0.1.15"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "aedcfb3409746eddb02b9e19ebda1c3394f759a152e48ee875a0844d1b955484"
++checksum = "1c66915cc5391097de7a2b0b972e8505aa33c0df401fd3a6811dbdb32881ba48"
 +
 +[[package]]
 +name = "foldhash"
@@ -372,9 +372,9 @@ index 0000000..a2e578e
 +
 +[[package]]
 +name = "js-sys"
-+version = "0.3.106"
++version = "0.3.107"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "7883d941dae510fb2d978fc3fe018c71c9e2892fd38854de3e8b92c2e5ad9cc5"
++checksum = "8dc09d2154098bbf4ef54eab6b117a3c24cbbffe94046b16ee6d6d4510584d3a"
 +dependencies = [
 + "cfg-if",
 + "futures-util",
@@ -383,7 +383,7 @@ index 0000000..a2e578e
 +
 +[[package]]
 +name = "kryoptic"
-+version = "1.5.3"
++version = "1.5.4"
 +dependencies = [
 + "cryptoki",
 + "kryoptic-lib",
@@ -392,7 +392,7 @@ index 0000000..a2e578e
 +
 +[[package]]
 +name = "kryoptic-lib"
-+version = "1.5.3"
++version = "1.5.4"
 +dependencies = [
 + "asn1",
 + "bimap",
@@ -420,10 +420,11 @@ index 0000000..a2e578e
 +
 +[[package]]
 +name = "kryoptic-tools"
-+version = "1.5.3"
++version = "1.5.4"
 +dependencies = [
 + "clap",
 + "cryptoki",
++ "data-encoding",
 + "hex",
 + "kryoptic-lib",
 + "libc",
@@ -434,9 +435,9 @@ index 0000000..a2e578e
 +
 +[[package]]
 +name = "libc"
-+version = "0.2.190"
++version = "0.2.191"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "ce5d3ddc6d3fa000eb1536d85e147bfe31aacaba692ed6a876f95cb7c855be78"
++checksum = "65cd87c9a6d60536580b316ad985726104730a5151c99845f2490428ef91240a"
 +
 +[[package]]
 +name = "libloading"
@@ -470,9 +471,9 @@ index 0000000..a2e578e
 +
 +[[package]]
 +name = "log"
-+version = "0.4.34"
++version = "0.4.35"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "f9f8bd3e56ce4dfc153cf470fffbfa98c7620958b312ca5c3a4b8d5181fd13c6"
++checksum = "5d15f86d12da44cd8d4ec3c73984537eb7f4cadcb9776a575a0a8a05ca11005c"
 +
 +[[package]]
 +name = "memchr"
@@ -538,9 +539,9 @@ index 0000000..a2e578e
 +
 +[[package]]
 +name = "openssl-sys"
-+version = "0.9.117"
++version = "0.9.118"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "b47e7e6bb2c38cd930d25a23b40fa52e068c10e85f3e03a7f5ba5aaca5713695"
++checksum = "19c413d6ec9ebaf5e1c829d355cb3e9f783778d700f135be0921d52fce3c60ae"
 +dependencies = [
 + "bindgen",
 + "cc",
@@ -551,7 +552,7 @@ index 0000000..a2e578e
 +
 +[[package]]
 +name = "ossl"
-+version = "1.5.3"
++version = "1.5.4"
 +dependencies = [
 + "bindgen",
 + "cfg-if",
@@ -567,7 +568,7 @@ index 0000000..a2e578e
 +
 +[[package]]
 +name = "ossl-sys"
-+version = "1.5.3"
++version = "1.5.4"
 +dependencies = [
 + "bindgen",
 + "cfg-if",
@@ -637,9 +638,9 @@ index 0000000..a2e578e
 +
 +[[package]]
 +name = "quick-xml"
-+version = "0.41.0"
++version = "0.42.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "e660451e55124f798a69a5af3f49ccfbefbd41910eefd25caf2393e1f3473ec1"
++checksum = "41b1177fdf999d2321d3fb46ff47159d9c1fb9ad66a4879f8c50a0b504615e9b"
 +dependencies = [
 + "memchr",
 + "serde",
@@ -745,9 +746,9 @@ index 0000000..a2e578e
 +
 +[[package]]
 +name = "rustls"
-+version = "0.23.45"
++version = "0.23.46"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "0d41d731c7d2f962d1ccc364cec258de3c0e93b38c2fb3ba97ac74513048d634"
++checksum = "48e13bd8c0e9365c43cfa5c9e8f9ad49d3c8444926c9aac819e0e4dc503c8fdf"
 +dependencies = [
 + "once_cell",
 + "rustls-pki-types",
@@ -785,9 +786,9 @@ index 0000000..a2e578e
 +
 +[[package]]
 +name = "rustls-webpki"
-+version = "0.103.15"
++version = "0.103.16"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "f3c3cf1d8b1e7d4927e2d154c3fcb02979afb9939629c62cd9048d4f07b60ac2"
++checksum = "4443b1b6d39d7c663139942cc4558262562d2c84123bb6282ef177009ca8b281"
 +dependencies = [
 + "ring",
 + "rustls-pki-types",
@@ -842,14 +843,14 @@ index 0000000..a2e578e
 +dependencies = [
 + "proc-macro2",
 + "quote",
-+ "syn 3.0.6",
++ "syn 3.0.9",
 +]
 +
 +[[package]]
 +name = "serde_json"
-+version = "1.0.151"
++version = "1.0.154"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "c841b55ecdae098c80dcae9cf767f6f8a0c2cdb3416bbef72181df4d0fe73f14"
++checksum = "e7e9cc8b1b85264074fbcc02a88680c4096b1e47df8f739dceb03bf482f04bd6"
 +dependencies = [
 + "itoa",
 + "memchr",
@@ -860,9 +861,9 @@ index 0000000..a2e578e
 +
 +[[package]]
 +name = "serde_spanned"
-+version = "1.1.2"
++version = "1.1.3"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "4e7523beb55eece201a2356bee0bbca0d1ab466c14c07703b2e0ee6d42cb0c2c"
++checksum = "9c187e0a369471c550af028cba56d4f4fa2a489ad28151ae95a4d340a2a8b782"
 +dependencies = [
 + "serde_core",
 +]
@@ -922,9 +923,9 @@ index 0000000..a2e578e
 +
 +[[package]]
 +name = "smallvec"
-+version = "1.16.2"
++version = "1.16.5"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "f9395f0f0eee849a9b707b2f06bb92a6a422090e2123bb2ef8e87a0e61892a8e"
++checksum = "149309498a5f7334b12ddae0cad8aba81ce785fe91755068867e017cf98fee46"
 +
 +[[package]]
 +name = "sqlite-wasm-rs"
@@ -957,9 +958,9 @@ index 0000000..a2e578e
 +
 +[[package]]
 +name = "syn"
-+version = "3.0.6"
++version = "3.0.9"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "8593e8e72159ed2257d083c7a454a85cbf854f37a0966d8d483aff8c8a3ebcee"
++checksum = "d78c8dee4c7bf0e14673097256fed6142ce9d3b85a408189d07482442145823b"
 +dependencies = [
 + "proc-macro2",
 + "quote",
@@ -983,7 +984,7 @@ index 0000000..a2e578e
 +dependencies = [
 + "proc-macro2",
 + "quote",
-+ "syn 3.0.6",
++ "syn 3.0.9",
 +]
 +
 +[[package]]
@@ -1018,9 +1019,9 @@ index 0000000..a2e578e
 +
 +[[package]]
 +name = "toml"
-+version = "1.1.8+spec-1.1.0"
++version = "1.2.1+spec-1.1.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "20489e00e4d8741d6be680764cc12e270655e375a20d1011e844a9c3379e678d"
++checksum = "d5755c51863cdac711f1956baf8eb9588e060755f7d3c4c979e70ea1e1f32cd7"
 +dependencies = [
 + "serde_core",
 + "serde_spanned",
@@ -1032,9 +1033,9 @@ index 0000000..a2e578e
 +
 +[[package]]
 +name = "toml_datetime"
-+version = "1.1.2+spec-1.1.0"
++version = "1.1.3+spec-1.1.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "2b86d767906c6c42421dcba507eb9d203e779497710a47782a224bb871653053"
++checksum = "173f25c883cd2176a2d8212155638c0a60d484a9d84546d270866f40f56b6e49"
 +dependencies = [
 + "serde_core",
 +]
@@ -1050,21 +1051,21 @@ index 0000000..a2e578e
 +
 +[[package]]
 +name = "toml_writer"
-+version = "1.1.3+spec-1.1.0"
++version = "1.2.0+spec-1.1.0"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "06bdbd8cfc056b8d2e2e85f29b56a3bdbecb527cef81eb39e3e7b98af4652770"
++checksum = "009dbb7700f11c55ef83aebbe4c0e9cf1f1ac0844bd8d6f00dc38f302026e13a"
 +
 +[[package]]
 +name = "unicode-ident"
-+version = "1.0.26"
++version = "1.0.27"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "d245f478577f809a851594d02313b640fb437e0bb33866753cff937863096954"
++checksum = "a2c754d6c33795a1c324727428e5a7dedb5b06195f9890bdbcba760d3e246563"
 +
 +[[package]]
 +name = "unicode-width"
-+version = "0.2.2"
++version = "0.2.3"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "b4ac048d71ede7ee76d585517add45da530660ef4390e49b098733c6e897f254"
++checksum = "ca718471876992059f251e33aafc334346ada08042b7661dd1fe313a9bced557"
 +
 +[[package]]
 +name = "untrusted"
@@ -1074,9 +1075,9 @@ index 0000000..a2e578e
 +
 +[[package]]
 +name = "uuid"
-+version = "1.27.0"
++version = "1.29.1"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "97277d36b9c3ace13e58fa6e753f8b0bbbf302a18dd193240d70f9e29681059a"
++checksum = "4a06f08a856b009bc7bbaf7d3e79808595d032dd19074c0c2ef26e49e03e6bdc"
 +dependencies = [
 + "getrandom 0.4.3",
 + "js-sys",
@@ -1107,12 +1108,11 @@ index 0000000..a2e578e
 +
 +[[package]]
 +name = "wasm-bindgen"
-+version = "0.2.129"
++version = "0.2.130"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "9bb54f33acc68fd454578d9820b0bde1a1a3d17aa17bb7b6595806d02886d409"
++checksum = "a0181c14ddd6c7b8b0b0132a5f1ea2f32be0d893cd3ea97b6e3b28886b8a3d1c"
 +dependencies = [
 + "cfg-if",
-+ "once_cell",
 + "rustversion",
 + "wasm-bindgen-macro",
 + "wasm-bindgen-shared",
@@ -1120,9 +1120,9 @@ index 0000000..a2e578e
 +
 +[[package]]
 +name = "wasm-bindgen-macro"
-+version = "0.2.129"
++version = "0.2.130"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "2e29d0c35b16e224a7eeb5cd2d25e3e1968fbd65604117b44d3b789d00ee8535"
++checksum = "6e931a02a39abdbf66966fc35902b5ed58344750a70885bed4ebb3d8eaf28ed9"
 +dependencies = [
 + "quote",
 + "wasm-bindgen-macro-support",
@@ -1130,22 +1130,22 @@ index 0000000..a2e578e
 +
 +[[package]]
 +name = "wasm-bindgen-macro-support"
-+version = "0.2.129"
++version = "0.2.130"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "6f501a8bc3719dba86ef8ae4728879c08001bea749eb1333ac5b91e040e2a6b7"
++checksum = "2ca4b54280e455bd831e33a6b8e734baf432fe63fbc35c42ac14ce67a043a53a"
 +dependencies = [
 + "bumpalo",
 + "proc-macro2",
 + "quote",
-+ "syn 3.0.6",
++ "syn 3.0.9",
 + "wasm-bindgen-shared",
 +]
 +
 +[[package]]
 +name = "wasm-bindgen-shared"
-+version = "0.2.129"
++version = "0.2.130"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "23f0c9c52aa7cd7d77769a4cfe2a9adb1b331f489a41d912ce14513d5ab995c6"
++checksum = "3b1f9c3798725016c6ee5f2f57869ec0831e8bbc0ab0310a86e787e97f41389e"
 +dependencies = [
 + "unicode-ident",
 +]
@@ -1231,9 +1231,9 @@ index 0000000..a2e578e
 +
 +[[package]]
 +name = "winnow"
-+version = "1.0.4"
++version = "1.0.5"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "23b97319f7b8343df12cc98938e5c3eb436064524c8d2b4e30a1d3a36eecdf81"
++checksum = "8c3b93199df0ab874cdf0c6a94f0a0dc3423fe41f1cafb62b8bd7b1deb277aef"
 +
 +[[package]]
 +name = "zeroize"
diff --git a/pkgs/by-name/kr/kryoptic/package.nix b/pkgs/by-name/kr/kryoptic/package.nix
index 19d4f0f0e25e..347090f68d31 100644
--- a/pkgs/by-name/kr/kryoptic/package.nix
+++ b/pkgs/by-name/kr/kryoptic/package.nix
@@ -14,13 +14,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kryoptic";
-  version = "1.5.3";
+  version = "1.5.4";
 
   src = fetchFromGitHub {
     owner = "latchset";
     repo = "kryoptic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ta5PHvKma371rpoyjf8VBFX70v+DcQCxaGKG+Q9bcRg=";
+    hash = "sha256-hRVHi9HgfXQa026p5tLl0C3gs9x/t3HwVXjheizb1aU=";
   };
 
   env = {
@@ -41,7 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./0001-Add-Cargo.lock.patch
   ];
 
-  cargoHash = "sha256-c+FoWGS6Yx0lE1+rICcxtO7ztuPwi2XNN59GGJxICkY=";
+  cargoHash = "sha256-zhnyuOCa5A/Gdaa6LAvNm8Ei8c1A7vQEnl76bXCKpxc=";
 
   cargoBuildFlags = [
     "--no-default-features"

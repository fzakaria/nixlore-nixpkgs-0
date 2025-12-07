From: "Yash Garg" <me@yashgarg.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] actual-server: 25.11.0 -> 25.12.0
Date: Sun, 07 Dec 2025 05:12:09 +0000
Message-ID: <468618.patch.fddec2b27049@nixpkgs.nixlore.dev>
In-Reply-To: <468618@nixpkgs.nixlore.dev>
References: <468618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468618/commits/fddec2b27049791c86755cd87a5c53c99cd83955
X-GitHub-Login: yash-garg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ac/actual-server/missing-hashes.json      | 50 +++++++++++++++----
 pkgs/by-name/ac/actual-server/package.nix     |  8 +--
 2 files changed, 44 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ac/actual-server/missing-hashes.json b/pkgs/by-name/ac/actual-server/missing-hashes.json
index 9185933a2983..3197fefec9c6 100644
--- a/pkgs/by-name/ac/actual-server/missing-hashes.json
+++ b/pkgs/by-name/ac/actual-server/missing-hashes.json
@@ -25,6 +25,36 @@
   "@esbuild/win32-arm64@npm:0.25.10": "16fce99202539f6319f439a0db7b078b95ac4f18c1d9736a6fe0cbea1e88faf725e798af2f1a5ff3f39f9b47eb2fc70ec78b1b5dae35d06682748b245096a2e8",
   "@esbuild/win32-ia32@npm:0.25.10": "c6db22bb001c8da006ee83b622b2ae2403583f1bc8e11ae88190801fb19e1c16da6e2356a15b0534463aac1170d6208a230a5aa26cacad4e85fda9991b77a389",
   "@esbuild/win32-x64@npm:0.25.10": "ec3c325501843d502292cc36a6ddb08ce13fdf5accc5c73b3c2084e6862a757edc4f46677ae5c9c32a0087fcbff2a894181b7e1881137641cc91a2ca146d7cc2",
+  "@node-rs/jieba-android-arm-eabi@npm:1.10.4": "60a55caf33f914d1b6b2947c88ea5fa9a58a84d2bedfccb8639162991b9092ec86964b64979c0ca0cf0d5e5be2766236a612b67ea03b3b3c4ec4d608dde2475a",
+  "@node-rs/jieba-android-arm64@npm:1.10.4": "e54d5d1c8fab348ef86c1e0aaf4aea8e2e52924ac1c4bed6ef76588b7446122c332b593e4b471b3268eae4386ab991e9eb0337962b8f17bd2dafa1baf1b7c755",
+  "@node-rs/jieba-darwin-arm64@npm:1.10.4": "6ec6503fd063d03c0284210b869e31b8db306777ae7acca8be3a9fa979f57cb7729a35723eda3c76ed6366e7b4022c4b9c5f350ff65cd82925f381965640999c",
+  "@node-rs/jieba-darwin-x64@npm:1.10.4": "e3ef6ff89aa3f1777f57aeb3f8c18d2d4bfdaaafb6138883a10db8d6e42c2bc55a90320d5dfc54d0ebdd7398e0d8257dc97a9a7209a0d7a018be5c494c0f7f75",
+  "@node-rs/jieba-freebsd-x64@npm:1.10.4": "25c321b9dabc98fdae7c6671e058d58df4dcfd3d39452dde819217db5acec04f35de969b10f10c6700f94915c6be6fa1cc9f507c7cf5fa945a787b9b92033a81",
+  "@node-rs/jieba-linux-arm-gnueabihf@npm:1.10.4": "5594e56494f25080fccef4fe1e33165f90bcb8831f3a10f0619a9748800ea0ceb1d336bbdaefd021620756dbd5285f5c43cab7109413e3cbd568b106d5dc204a",
+  "@node-rs/jieba-linux-arm64-gnu@npm:1.10.4": "40d4ea4fd9fa3537e486b7be2e77fd0b9e82013e1e78541810918665417d91073d17349bde7bc9a3500afdc2bb62ef11d6de9f06542a7ca08874d6a09f535f9d",
+  "@node-rs/jieba-linux-arm64-musl@npm:1.10.4": "95a8cb8e2f09d7fdf44535b43c585a5b2342807aaee05997a324f3c0ccc0c4853b86e93cb35dc60797fe5a223446c18787e807d216e6785c09935d2e57d783c3",
+  "@node-rs/jieba-linux-x64-gnu@npm:1.10.4": "66f03554b9859b8428c59c8a4abf09b6e4c9e97173b6a6cdfa5adae7317ae38b8d9c333e83e4a34b211171c864c5ef8acdb37d763a5f781d55252c36408920ee",
+  "@node-rs/jieba-linux-x64-musl@npm:1.10.4": "adb8369606cf44c2e43841b2b9ee61214b00c3544bdd4b1606a8abdcf0bb4cb564c391d812ad99415f42310bd1ccba0a17db32b56684612bdb37924c7f82a309",
+  "@node-rs/jieba-wasm32-wasi@npm:1.10.4": "b23a4ec8bfc166f08e7f00b436f463ea272e424ac8d7080a5630e18e8ec560714392efe5c12b3a8377147c44770df5b4cb3f02f34d318c6e3b9d709589d6115d",
+  "@node-rs/jieba-win32-arm64-msvc@npm:1.10.4": "68146cf2b5324c461847da9fd36aa851aeb5655f94b0178a194630c80926e914b71f5fe60a6853c9197516e2b2680303bf28c405963f8655d0099d335c5178bd",
+  "@node-rs/jieba-win32-ia32-msvc@npm:1.10.4": "38deadbf93c6ffb410a880f8938034635e2ca755b956b7cf0b751f287dbfb4b5e58a492f532f23b30e77a7b3889467055c4d9be4d76df8c4416d97f96c242f93",
+  "@node-rs/jieba-win32-x64-msvc@npm:1.10.4": "073b499e19d211f416a604a791c7a29c99552b328d0565d8381258a49682f87014274eebdaafcc9477238a2fd555b0e18fedccb45a49715ad3332958c6f43905",
+  "@oxfmt/darwin-arm64@npm:0.15.0": "0cc16eba0aec797e4c743bb8509bb478357e47db1468889d19a1ff38ec81f7ad7df24cce4045db8d1464deea2a5968e33b383e82dd513bd430678a4e8ff913e5",
+  "@oxfmt/darwin-x64@npm:0.15.0": "1fe3c0b0656d05923e196e8cf54a3cc047dca6842120e44176c8961d4413270f3c6bf0e81721756c02911a510774595c483d4ae97acde400fd65876dd4e7af43",
+  "@oxfmt/linux-arm64-gnu@npm:0.15.0": "dc95cf57a9b3234dc8b652d7907da302c048ba8700f5aa29847cb3296610f84c48d2e1d0bf21c7af26ef77cd7cc3fd2cc100dce5571a7025d3ff1a31df7c65a5",
+  "@oxfmt/linux-arm64-musl@npm:0.15.0": "8df5acf1d6a24a84a8b73603786f184c5f1aedb72a1100b21ef3a7ed6c7d45820112d69d5733ccf7077117bdd5efc72f3e00c92385ecee1fffcb58a3c8e23876",
+  "@oxfmt/linux-x64-gnu@npm:0.15.0": "70837dd62e112573030eae27f834ab257509a7efce1e4591ed49498aca0b20abea3e874975cafbfb0c3b50765c6c1e57dc4e0292e99a3c55c27c1884a2545f09",
+  "@oxfmt/linux-x64-musl@npm:0.15.0": "a94d3ffc75a15aeaca8b9ee0c12916363281e0f3129f9378c6491f637b44d216d0993c25e6365ab04c2c47cd9278480dbb031d8374b6d7c2bff91b7944aa4bfb",
+  "@oxfmt/win32-arm64@npm:0.15.0": "aa9fd1076eb82bd564642d46a0138f579f202dc26fb67388f96757905193319546967a9375510080b0be23fcf5e2297c17c0624c9baebc3a6d260c33dea95693",
+  "@oxfmt/win32-x64@npm:0.15.0": "4fa924ca861c36abca1ac6acf825e6aa2f7d578bd65b05b4a96f3a176bdf4582320d9dc278a1af4b16cd703074bb789886d109496b50ffd6c1c4f675e5c9832a",
+  "@oxlint/darwin-arm64@npm:1.30.0": "8d6be0dc2fd2cdc7b20ccc1a2ee0714c9f88cd845370034d3bd1bd7991e6f646149bd390e6e76a474460b95b147d1e4ea4594817bd7ed191427c9eacab967c0d",
+  "@oxlint/darwin-x64@npm:1.30.0": "d7b67557b058f8a3f46ee85149b487515549830609fd8a4bc85e8dbe1c24597b41ff70c63ce9c329b7a3c6239581bdb131312cbb58b5045a50d2e75693bdf310",
+  "@oxlint/linux-arm64-gnu@npm:1.30.0": "27b562aee4ffa75dd819c59acf1f1ac78bbbaba76be3eac3dee37467a4feaf0579f83e4b180cde676a7d3711fc45402c8b6939bc56aa41aa9fcd6bdcb38d8755",
+  "@oxlint/linux-arm64-musl@npm:1.30.0": "b35bff7e42f6e6c1ac4602a5cfb3a0828440d5a2f7d9e8229fe1329cd866d9e9c25dda2d462e3d1c58ef0dcdf19e0415dcbab2839e97e0a62a5cc3e0c04d08d8",
+  "@oxlint/linux-x64-gnu@npm:1.30.0": "7ffd644380810c25e3c6290c3a132059e4ed91ff65ab4687cf037034e5e2c06d0aac0a3ec5e5c3bb628458c7e2896dd8290b5fe1b9b67a3a6e04f5ce5668b188",
+  "@oxlint/linux-x64-musl@npm:1.30.0": "d4f272c75fe72f7036a7b3715bb6e32d4057feed5d69c7b800b586b521a4547e14acb17637eb7823aa2ba6e484bdbe14436f5c6c9d85f0d614832cd93165f4ff",
+  "@oxlint/win32-arm64@npm:1.30.0": "76e2a891dedf7db052dad2b77fe12d4dbb86a30b4ee6f52cebf3145b652168fcee36c719e64c16865290a85b538be3eff550a22012ecc2b99d0bb863b53e8c1a",
+  "@oxlint/win32-x64@npm:1.30.0": "473d67f911e31db4000ff3cecb8da24cfd9f8e3bc6230c972ffc84611dc9b642bbb2ba2f64bfea52b5a67bf83c3e5a5e022ea723672b661443b4de752eb9a578",
   "@parcel/watcher-android-arm64@npm:2.5.1": "e9c94ede3bd5c5d999d117d22ac8032a17f8ebc72db3eff04ccb2b4e6718db19f24bf29a66a610e03f4ee95e2cd7b2d30c15b1845eb897b971fec75dbdd76141",
   "@parcel/watcher-darwin-arm64@npm:2.5.1": "0cab55a55c128ac5742388fc8dbfeb9877018509943801ce8a52b57bb6dca24189d025d38684b1e482cb7816368a52c6434dfe45d3997e2fd2509276f48774ea",
   "@parcel/watcher-darwin-x64@npm:2.5.1": "bf07b8ca9a435fb885fb0ca6565204d2f2098d7f632faf26a6478bb39f538c73b50afca17c193dc189a80a864d85e40f924ec7f21a0e7ad7d0de6f97f7154134",
@@ -58,16 +88,16 @@
   "@rollup/rollup-win32-arm64-msvc@npm:4.40.1": "d4c9002b95c4b6ee842faaa5087582a0772578c0969c9ee470697a6d3fd251845481285f5a4027bc8c0524bf277f3437844cae9936c5f96ca753dcca61e2f47f",
   "@rollup/rollup-win32-ia32-msvc@npm:4.40.1": "446e3ce5b037d1847af84e9a2b52734ae9f5425937fec2558d26ffb5c253dd8925dc35591abd78b0d43f7154222e47ee9aaeb3b167b3d69627805a97c5147185",
   "@rollup/rollup-win32-x64-msvc@npm:4.40.1": "39fe3c6b86ef880fb1d1261f6096d19707584c628271d6ae01f5a5f50d8a24ef62128b5929064c0aed4390c7c0c0b7cc9590e300fa5f10ed624816748da2fbb2",
-  "@swc/core-darwin-arm64@npm:1.13.20": "82a9547c1cfe78b2e5fc158758b668847df20b2e0c9c2e3689d0cf1208922fe220a834ebd657e1e9d8343c5db11fa5316a2c603246cbc096ae0a11ec8f4a2706",
-  "@swc/core-darwin-x64@npm:1.13.20": "12b1971afcc32afd0fe9dedb84e0123d2b5c14303420ff319230ab3a2a54423acd48f05ee2413e09b2df075cc5f629d59e2b1bb980e3128b0775355b4b578274",
-  "@swc/core-linux-arm-gnueabihf@npm:1.13.20": "516157572537e90f498c193076ef6beef0ecde443171fa272fdab894b4717c704133de4dc0df94cd3e82ea3bde8e68ae7a7d6ba9501082084de9b5b11bac721c",
-  "@swc/core-linux-arm64-gnu@npm:1.13.20": "337b956f1631d7dac49fc458ff3d707cca2d573e36cbd7ae50cff3267d239cfdcfe3900aaa90e5c96900d02e358de7ea5208cbfa76fdb59434aa7d331d1fc2f3",
-  "@swc/core-linux-arm64-musl@npm:1.13.20": "9fd86addf26398fe9efd3fb30faaebfd03ea0c285ed4c622716d2194e19b1886a28bdf52768cf3b5d58681cf700711af177da9bdc2e1a7631166cf7bb0cb4e3e",
-  "@swc/core-linux-x64-gnu@npm:1.13.20": "d1b3e867bae834188a0f6001c8cdc1539b627e7576d32a3a8c38fbe283d01cb2a3fae9a9c61fe7b128d4ce0a77783a490ff645c90b9c72a9d7dd26b3cf40d768",
-  "@swc/core-linux-x64-musl@npm:1.13.20": "8f442fa87c044167ddf48289f0abfd0c00f13e7dc0750fb0ea74c4a39b7a6536aad73b5fffa9629c36fab5d0ea797f560ff776b3d9e146288471528f10f58570",
-  "@swc/core-win32-arm64-msvc@npm:1.13.20": "2898da180055257f3f32ad311191afa1ebe605948781bee75850ff15d99f1798b118d351ff3ba6383423b3160a3ecba5e1fc8d677930c565e5127199df6e0634",
-  "@swc/core-win32-ia32-msvc@npm:1.13.20": "1f7746115c238af550709d9423784e158dd764d3d145cb4d1e77519861ed35ed4fbf666fed395212be455d6fe5c78bc7b6e62d317a2c806b0ff6fdf19ad56feb",
-  "@swc/core-win32-x64-msvc@npm:1.13.20": "4ce573935a62d4d037264052bae640174de28576adccaefde8f3b238540971f18b4a72c5d417477be39c0cbafe05675adbf67b40851f08964bdd19d7b07a57c7",
+  "@swc/core-darwin-arm64@npm:1.15.2": "811bb38ede1d92045c3c84169f7b2202bbf7caf2745d26cb9b141cb188465dd94a700733b0d9dc8a97590d9ebb1a92ef5ed40346d3fac7f88832365cca5d2678",
+  "@swc/core-darwin-x64@npm:1.15.2": "b0fce366539c7daae5aab6041f10e9e70a767b277fff0f6ad3fea09b46d95f0208961ce1c6a0a55486718a3997ffa8dc38bd03030faa09395f9261792a42752e",
+  "@swc/core-linux-arm-gnueabihf@npm:1.15.2": "b55975abf42d5af0db4a149ad5e8a4935619473517acfccba978d90a300f5d97c4b883f2c3fe95bce57be36b0f0d21ad889a681f492e9e1338a87751d9858602",
+  "@swc/core-linux-arm64-gnu@npm:1.15.2": "6345874a4385e8a1793a2c80b1e20e7883faed348e118619420c58cfcf6f7106ce76b179c10220f8fdccfa92bd5ca45c3749bc2e36075e8684b58df367a714df",
+  "@swc/core-linux-arm64-musl@npm:1.15.2": "7b1d51d7f566e42b178b49dd8dde9d630afc6e5d9cf89dcee1af39ad9c1016759e9cc5da37b58c52df50801c3a410edf0c00cc1a7f7ac93027a0628b5a5d05f4",
+  "@swc/core-linux-x64-gnu@npm:1.15.2": "5e888708763bbe3ddf4e7c4f6de75247ca3eede869fc7964999c7e950ffeace38e36f50ffd67e4644055913a0af5d18dab895c701cf94c83321a48c31044d26b",
+  "@swc/core-linux-x64-musl@npm:1.15.2": "aadabca760a39a4f4425b83557a836960998d250f7c0b5e3d8104bf4e9597cb00539d89461678dc592053d68dc0bfa4da64de215b5af74890cd1d455dec90728",
+  "@swc/core-win32-arm64-msvc@npm:1.15.2": "1c009bc927578943b5e08f43ef69dd6997545feeaedacc7fcd415e5a6e7d669186f0591f1e3617b0218a67567216dfa134d77c133a75f44c8f11f44d52c73532",
+  "@swc/core-win32-ia32-msvc@npm:1.15.2": "88e9beeafa768fb212a64b0652f66d2aa2f6728a0309ce6f8962200d65ff370638578f13b783a83d499e91ffafbfeb9160b3a5fb37521d1120b506e9ddf1e89e",
+  "@swc/core-win32-x64-msvc@npm:1.15.2": "df51454cdd0a5ea999d267a3230e9c51daef93f0fefec3c3aed5d3f8c8409f89514971edb99270fece2e3342bccf3c55a28a32a87e5cd250f25c2410218ddb8f",
   "@unrs/resolver-binding-android-arm-eabi@npm:1.11.1": "5c8769703d724915224711f718085f541d8558e95d8646c6cca5709f1f7dd00ce65d0e2d0bc03bb1c0c74d22d70d54cfc490176dbb7c6f5d06072365ec7ef6b6",
   "@unrs/resolver-binding-android-arm64@npm:1.11.1": "7ab93a01b7f4cbc99bfaf8cd35a1454f78826bb2840f0387a19491cb4835b16d81d30ca2b4b71a43643f58aaceb83a63cd89274a3f16637e35887e67a93ea21e",
   "@unrs/resolver-binding-darwin-arm64@npm:1.11.1": "f8bd59a69ca200f9590a94de5699a0cecbcba120f5b82b2295468d36f943be48d957a8ca466f3fb30466abafee4a9672831c382ff9dea4ccdaa0a92992bb41b1",
diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
index 7b2724ee50f3..c6b39ad793cf 100644
--- a/pkgs/by-name/ac/actual-server/package.nix
+++ b/pkgs/by-name/ac/actual-server/package.nix
@@ -12,13 +12,13 @@
 }:
 let
   yarn-berry = yarn-berry_4;
-  version = "25.11.0";
+  version = "25.12.0";
   src = fetchFromGitHub {
     name = "actualbudget-actual-source";
     owner = "actualbudget";
     repo = "actual";
     tag = "v${version}";
-    hash = "sha256-Skpfhhxd8MUoVpwPv4j8/bnFYYEAJkjKN2g1HVwWH/w=";
+    hash = "sha256-hu5Y67vomAJI1IJ1gLAdapRACDW/Q+cOAB+Bo4uQ9+w=";
   };
   translations = fetchFromGitHub {
     name = "actualbudget-translations-source";
@@ -26,8 +26,8 @@ let
     repo = "translations";
     # Note to updaters: this repo is not tagged, so just update this to the Git
     # tip at the time the update is performed.
-    rev = "8f6353763f28d1690c97c04f46a6479668130ec7";
-    hash = "sha256-E+RTa2OvT8fzwuscHhTY4Fd3LhWle9x5X+j9siHnUPM=";
+    rev = "570f8db9dd436810e014d587b4d27105bce7dfda";
+    hash = "sha256-fVyO4rMgbdI1Hm3J4ka9/72sNcwlfLS6Ef06YUvx4Gs=";
   };
 
 in

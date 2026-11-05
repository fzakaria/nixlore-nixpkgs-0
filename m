From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peacock: 8.9.0 -> 8.10.1
Date: Thu, 05 Nov 2026 16:34:03 +0000
Message-ID: <583679.patch.48f8b16b9d25@nixpkgs.nixlore.dev>
In-Reply-To: <583679@nixpkgs.nixlore.dev>
References: <583679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583679/commits/48f8b16b9d25090a2566bd5dfd0079eafbab498a
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/thepeacockproject/Peacock/compare/v8.9.0...v8.10.1

Changelog: https://github.com/thepeacockproject/Peacock/releases/tag/v8.10.1
---
 pkgs/by-name/pe/peacock/missing-hashes.json | 52 ++++++++++-----------
 pkgs/by-name/pe/peacock/package.nix         |  6 +--
 2 files changed, 29 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/pe/peacock/missing-hashes.json b/pkgs/by-name/pe/peacock/missing-hashes.json
index b311845972cf..7fdb4bf9244b 100644
--- a/pkgs/by-name/pe/peacock/missing-hashes.json
+++ b/pkgs/by-name/pe/peacock/missing-hashes.json
@@ -49,30 +49,30 @@
   "@oxfmt/binding-win32-arm64-msvc@npm:0.42.0": "d8f205779c9b58cbb5a5ba8105ebce093647ab643486b6f879555908219f5343d680250a1adb84b609e4933d3fa10dfda120e62430b76c9c9e63983c546181b1",
   "@oxfmt/binding-win32-ia32-msvc@npm:0.42.0": "b8761448bc3286a71e89419416507b15c7a6a935ab39e862ef5242c654c288155e540b9a9dddef1d55fb45ec485390bdd5ff5961f70d6fcd71154f336a2403bc",
   "@oxfmt/binding-win32-x64-msvc@npm:0.42.0": "7bdbcfb041739a6c655b8eb9acdafdb29925276c26c393da2325f0041658fc5306a9f274fbe50c18763a87c2878219db264b1c9cbc8ff5e63e77350d595a4cc8",
-  "@rolldown/binding-android-arm64@npm:1.0.0-rc.10": "d4cc5896e0fb0fe10a0bb374b53824dc73ffe672693e4151a1acef3a16861f08aa10dc5c22132aaf7533028d85eb0610d90bbac73d2d7da1a7c8c9d51f58cdde",
-  "@rolldown/binding-darwin-arm64@npm:1.0.0-rc.10": "81bb998e37f7ee6ad779a192240ee8c55c06539a2c5afc4a9a52afc4aac85340943cfa4a47d0156dcefeb57ba42d5cdfab3bd51a9ce76baa5e4b2876eee95751",
-  "@rolldown/binding-darwin-x64@npm:1.0.0-rc.10": "73f6a9a9c793d873fe5bd7c6602c8d3330bc6f960974c28df9e6b621503d962507b7e72d83541f4abd4af0d752998eaffbac66f07ee7b7450d5ffe0d908e0fee",
-  "@rolldown/binding-freebsd-x64@npm:1.0.0-rc.10": "900d53dfc0f0738a261137581e155527a9e25e5a50e38f211d6155d84a16a253d5b7ba56b6692bf674d7677e33499aeb2a622e66faadb3b673151bb809b4d0f3",
-  "@rolldown/binding-linux-arm-gnueabihf@npm:1.0.0-rc.10": "9b5375d3f1140a1e69bc64e281ac31fd5f801d33cc82f9cc4ad3ae1380f974425af54b151bac92d7729f103ba72a4c3565e04f98fda4aca905e3273605a4dfe0",
-  "@rolldown/binding-linux-arm64-gnu@npm:1.0.0-rc.10": "eed78ec8240558ab0e68c343fc5d29a8965e41eac0dcbd63ec63645af7fd69767cb7b25fb03d27a8e3f8b51ea880294451379d3e3fd75d7a2a17545cfd2fee69",
-  "@rolldown/binding-linux-arm64-musl@npm:1.0.0-rc.10": "1abf65bf031874306b1e5f6efd90eaccdf961e2341eeb285789596bfc9b870c6aca9e9fae57b1de51c1d5f27832cbc07208297e13dd516dc1f93ed26d0ca7d53",
-  "@rolldown/binding-linux-ppc64-gnu@npm:1.0.0-rc.10": "cce773d4e27c07e28ad619cf6af148927a8e737b29070af838ab2583262a66bceae93af902db92556c9794da79b738624a0ecef79d3a07649f529742bd8360f7",
-  "@rolldown/binding-linux-s390x-gnu@npm:1.0.0-rc.10": "68f34d542ab61a8fb7b485a611f0eabca4f87a8c37b888d373ebe439bf1243c9571a4962ec447a285629fd49a6aca48b26832354c16cb192a2099f3e2f223015",
-  "@rolldown/binding-linux-x64-gnu@npm:1.0.0-rc.10": "e7c10be739aa7b5e93818672055ee2ec6af9545057a0d9ef88aa28c7bf852ed72652bdf96be0fb9d06e17f2c0250f1823b7ec1a5bcbfd82d6ab9911bd00b446f",
-  "@rolldown/binding-linux-x64-musl@npm:1.0.0-rc.10": "a8ba6e75f7a96b5df7b9dbed53f2eb8193b31950754617906c6079c74ba7c557edcb1a32b1122acb53bd954b7aac1d574ebe887916d63ee71d6404ea812ee800",
-  "@rolldown/binding-openharmony-arm64@npm:1.0.0-rc.10": "4018ac89bd56c0ffa5e42b1e91f1b94a2c021aa967b2332c4289ca2032ed688819080527ad8876eb820f547e8e6a6b2e2ab0032ca022f208e135d54c691db3dd",
-  "@rolldown/binding-wasm32-wasi@npm:1.0.0-rc.10": "659214e120a40d4fdd2e3400f05957c75605737005f60e63aa1e6b3975f76ff8616a28621458c1b5c627c5b625aa87e1b383fb6ef3e1ce47b3bc83af97f3dc41",
-  "@rolldown/binding-win32-arm64-msvc@npm:1.0.0-rc.10": "4be61ac40624cdfa0b065ad40e9678f326a2d33c075b1f753386d9d1060ccade471146e476af3ae484cf1a2e58d58d87c3ab657b65c1d2d202b15fa537375145",
-  "@rolldown/binding-win32-x64-msvc@npm:1.0.0-rc.10": "dca5229af78dd34b1c7fcb753c9d3b580d9ebc03ee06d41c215c0ca3ab800fcf0ecfbe6c505446eeeb81cd5897e26532d9374e60ce9ecb5c8bd8c1e5476f0801",
-  "lightningcss-android-arm64@npm:1.32.0": "119b578a5ce59674c45fe8dc269fdb2770d678571e7fd3f7eca763807d15542689d01f75f2836e1aa49b9ddd0caa7ab3a5301bb23b39418eaeba1efab3e85975",
-  "lightningcss-darwin-arm64@npm:1.32.0": "55010ae8ee7aac61da41fbc81992e11b1ca386087bb8493deb1014ea90c2deeef1b4126621722aa5b8a1aeee039ec7e3b1b9f7779d128963d6e436743f5d23aa",
-  "lightningcss-darwin-x64@npm:1.32.0": "dd74c964c85c93842576f8caaf6c31ea273545e2f39f931716fed7700668f30d7ca92516197913ded19d836f6ff1876a91cca008125f097e254c98177e67bf86",
-  "lightningcss-freebsd-x64@npm:1.32.0": "29b43c1a450171da1dece9ba2a13a6dc0866178e46fa51a8cf050fe9562eb81b45f8580a3aeaf2ac97fb2fd381d8cb88d950e701774c8d012e72a355df7ac264",
-  "lightningcss-linux-arm-gnueabihf@npm:1.32.0": "783e6f8bba55ffd585f17229e97056c370ed834e0123d0002884b51a7fb54d6807e97076726fd0bfd949396134983e21a0aace0d4f69b916994db679a0d8a360",
-  "lightningcss-linux-arm64-gnu@npm:1.32.0": "d694a6148f86d20e23b0806e8c6366de3bfc6927925ad17d226cd86c2ff4f025b1c88ae3d214dea06b45af2aa2d356cf504b1057b2a0a7027b44bfac11dc1f4d",
-  "lightningcss-linux-arm64-musl@npm:1.32.0": "ad946ead9c3ff13b43818d94426940b50cf1ff3dacd07835b8c50f0d412f64574be3c467410786dfb3524e93bc98fb789ebb73e6de845ceb1729fceb5296fe6f",
-  "lightningcss-linux-x64-gnu@npm:1.32.0": "183d5cda546283523761f606032596d70383d6fd153cfca56ab348d551ef06394ee009fae7818b0732de10d9d0ee27db483cbc7e0d0899305a37a118504d609e",
-  "lightningcss-linux-x64-musl@npm:1.32.0": "67079567d13d5464a2556630dcbcbb8ccd0e3188d56b0a732c651930a823a708b91faa067256a15be6f289f07f1b57ca433d38ad397a9a102fbb85d0b85b5ea0",
-  "lightningcss-win32-arm64-msvc@npm:1.32.0": "6117fdfb4ef1c2d8054fb469659e406ae32adae9dc712e2e5ed3f813bf25a52f0954911e92a5d397aeeba7151bafb3370dfc50504b94e719f4018de7d3cc3687",
-  "lightningcss-win32-x64-msvc@npm:1.32.0": "f4a917eebae4f3718eaa4d3a16e268a42f117180e6bda101b380939f6738d2754dbb69bd454ee412bbc6e6290e2d8446c5f6ee3a63b144c9bd6f40a93109b7ab"
+  "@rolldown/binding-android-arm-eabi@npm:1.2.13": "42638f5056d8dc53be7f32d3ee0aea1516abf190a8b62b447b30e899a99789066930db5cbd4bb2e3fa1d5cfa6dae988832434c98ee61a0a1ef4cc6a76b2b0fc4",
+  "@rolldown/binding-android-arm64@npm:1.2.13": "3149e041f19920c94fc59a5169645a250283db7f90098bfb0c49d598bcddbd4d05c6e4d7efa8d9cdc47f2a5ff4cd93affc205c0824721fafd7b0ab286458df1e",
+  "@rolldown/binding-darwin-arm64@npm:1.2.13": "59f12445334b3cc93a736d135a18449e5b990101a3207cceca0cc93539bdc7b6f46103cd39327851917c965125036347d4f6deb6fd742937937a78972884686b",
+  "@rolldown/binding-darwin-x64@npm:1.2.13": "ac85abe9ffe0988a84e9f8f72596cbeaa9333ddff76e9a8db243fea3bbfdeb95671403ed30bfce54abdcc45cf03262e7020d9f1ef112457f350eb80dc8fdc056",
+  "@rolldown/binding-freebsd-x64@npm:1.2.13": "33576f4594e07d7d672439da3bea9b43bae8ecb0db1f61ec3883b55d5ad9f6cf57d45a22156d309439a295b86524d80de1fed2e8d05033d63a3d533827ce2636",
+  "@rolldown/binding-linux-arm-gnueabihf@npm:1.2.13": "c31e03c37039e969f1b385c3cce47b3d32b258ccaf8f6d39ce6b59fb2b9c7fa5e225ad99abca73f914a2286f602b841c39254a79c5d75f3866ef222c1edb7850",
+  "@rolldown/binding-linux-arm64-gnu@npm:1.2.13": "3b9be2931e405664fe39a568f9eede52e4311498fc46bad9b709b178f1dddc8f52fbce5b8b2c880d8993d0a0087219980f87d2dc1dfebb47f5db729133dc27fc",
+  "@rolldown/binding-linux-arm64-musl@npm:1.2.13": "74a4157d071c4452bb7c1f6984ed4cf00f448a350cffee3f771119e738051f3009b0b0deff0966ac384163dcfac8efce0385a21b88455e783ccfb09a10fc949a",
+  "@rolldown/binding-linux-ppc64-gnu@npm:1.2.13": "d11cc06d9001116f797e5e72209ecaa5b75e6cb36acce45edcfdb3b57f500fd077e99601ea4b6d357dfe3a8809085158497dc02483f4d888fa493bcd4da2f914",
+  "@rolldown/binding-linux-s390x-gnu@npm:1.2.13": "6c43c40b53f6467707705296da339bfaf07dee241194404b7248e0836181c0dad60beeadce62ee2958f3603f74c5942e2b02a4354056eb5c42bd955c50c60f74",
+  "@rolldown/binding-linux-x64-gnu@npm:1.2.13": "6a9cd1d990614c28804785460a9419d87b2e4d92bb293de41feb026bf54f5576078db4441acaba9fae3be42f79b1a48020353ca0aca68028c44f2fce78a950e3",
+  "@rolldown/binding-linux-x64-musl@npm:1.2.13": "1b82bc0159411852b87686668f80251c6bd9eb742755132c495a22cfcc1409813d51bc0b4edfd4df4cbf8a3a37dfbfba94be15b7fdffcf065709aaa6a2d8c9da",
+  "@rolldown/binding-openharmony-arm64@npm:1.2.13": "3f38b4f32f54f3ed083b3a305944c424d4abfe262e496172b2ae47510e740be9a6d2f6b0963bcbecf6dcab8ff3c44393b842bee61a5a541e1118569e55cc0015",
+  "@rolldown/binding-win32-arm64-msvc@npm:1.2.13": "f8ccb8caa2769cb5bd781bfd33ac896e00a5ee62bd547b19a38025ab6f9dc81aedc66516042fbab8ff7b2d53473233cd34c571d117f712580b2fc7d799a7a158",
+  "@rolldown/binding-win32-x64-msvc@npm:1.2.13": "2211411fb12c81d2e4854a96f5560a989db112563283cd8b7fa6444c2747287bde46525642866deabd708542b376bfe13e75153234002eeb5f94fcf22d8ce072",
+  "lightningcss-android-arm64@npm:1.33.0": "7baae810ecdacd21d342a7d9d19092642105393bc6eb900c765abfa30b6748633b95ff946a87c4a0da9b930f984361270cf6b4fa31bfcaa1642601fe98d00180",
+  "lightningcss-darwin-arm64@npm:1.33.0": "ebb96f2a2bfcb9ced6d0540f1311db375380b7ef6cff58168fff1ed2dbf82037e3bc3f3cb7b726c7f2e0b7ca24ad18ee3fac13f9184ba6b9fcfb4a394f6375d6",
+  "lightningcss-darwin-x64@npm:1.33.0": "824c7c6c56b0566b3f0b7629d0979f8e8d436ca6c6ce60072015901c28cdcd7edb6e2b59ab1806f3331c2874c1d5bc8919a81076bff80ba9676fb58b03b394fe",
+  "lightningcss-freebsd-x64@npm:1.33.0": "02363f991590d07587c4acb95982d16ffbaeadd09850eeab0383fc3a821f0173a0d241aebb44a84ad09e904b573e7dfe34d570ac8685cb1f9e8e91f854762212",
+  "lightningcss-linux-arm-gnueabihf@npm:1.33.0": "e0e193654a4b566a25c71a2c676003ad3572cbf418bbac3aa5969a6044823957818447844fec5f3d6d220ab19e450de01937234966fdd36dc49111d6b0f5490a",
+  "lightningcss-linux-arm64-gnu@npm:1.33.0": "e4a90b97ed1230b0a7782d8bb88c0f0fbd76f0083256d34347929ee84dbd49e7c672cd136a484a2ccf723efe8fd9c7b3e7a480f92a15c3810fb77dd26ea6a961",
+  "lightningcss-linux-arm64-musl@npm:1.33.0": "178d6a5c850a1d189f54846bae5ca2e5bfc65327088fed3a2710926d6605290a4d292d3a8a824633a1da010cd0b081ed97a4c9444ff59463794944070e969f48",
+  "lightningcss-linux-x64-gnu@npm:1.33.0": "f9388c8dda4b4ecbded0c7cf9db522d8d5c4b6b1a3c401648ca2353e302e8718e184f1989ec1fd4115a2d34649c4ab7dc1fbed4d6eff39669f16d1c3502ba514",
+  "lightningcss-linux-x64-musl@npm:1.33.0": "cf6d319780572dbeaaf4b20e91f03646da4f02aa685a608ef64947dfd484ff1e725d47b09d19276bd656a49f772a65cd1ac7b51be4ba138cf7d8945a9f65963c",
+  "lightningcss-win32-arm64-msvc@npm:1.33.0": "7b4b79ffdade793398df490683ae952293d332ab732cb778afa24a3bef1a44c4e71bc240c69da3fe5cf9a7d66dce1940358374a3677ad8656f30d89f2dd76349",
+  "lightningcss-win32-x64-msvc@npm:1.33.0": "8210ae52c54a72c2df4f7a4046d5db940a4424befb9de620a42732288f7b42c3873c5347427e814bf3826b9369d9d45fe2225ad42d9aea880f17432f723922d8"
 }
diff --git a/pkgs/by-name/pe/peacock/package.nix b/pkgs/by-name/pe/peacock/package.nix
index 7710b07f003b..c089313cd3c7 100644
--- a/pkgs/by-name/pe/peacock/package.nix
+++ b/pkgs/by-name/pe/peacock/package.nix
@@ -14,13 +14,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "peacock";
-  version = "8.9.0";
+  version = "8.10.1";
 
   src = fetchFromGitHub {
     owner = "thepeacockproject";
     repo = "Peacock";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8Z2UXz/4ecQruy20RykgSXBm3JjMqZH6KVBVCXRzAI4=";
+    hash = "sha256-FKYZHyIU1M6P4oktO7U59JSJHkf/Hzs8PttmfdWE/UU=";
 
     # Remove after upstream updates to Yarn 4.15
     # https://github.com/thepeacockproject/Peacock/blob/master/package.json#L107
@@ -93,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
   missingHashes = ./missing-hashes.json;
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-O1F/OaVipYyJOIIeNcOEghxTjGYNg8Ba0KMQMnW09EQ=";
+    hash = "sha256-z0na8mKK+gBgMLZ6QOCMeNZQQlFceVAhFqfuI9l1b9c=";
   };
 
   meta = {

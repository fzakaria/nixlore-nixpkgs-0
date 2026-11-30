From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] twenty: 2.60.0 -> 2.62.0
Date: Mon, 30 Nov 2026 20:10:47 +0000
Message-ID: <595770.patch.96de1661008a@nixpkgs.nixlore.dev>
In-Reply-To: <595770@nixpkgs.nixlore.dev>
References: <595770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595770/commits/96de1661008afe47ecad3c337cfe64ba2cee7eae
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d594dc811b9e79b86f5673aae0ecaf96bc55d4be)
---
 pkgs/by-name/tw/twenty/missing-hashes.json | 46 +++++++++++-----------
 pkgs/by-name/tw/twenty/package.nix         |  6 +--
 2 files changed, 26 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/tw/twenty/missing-hashes.json b/pkgs/by-name/tw/twenty/missing-hashes.json
index e93ef562de12..31829943a5e4 100644
--- a/pkgs/by-name/tw/twenty/missing-hashes.json
+++ b/pkgs/by-name/tw/twenty/missing-hashes.json
@@ -8,11 +8,11 @@
   "@ast-grep/napi-win32-arm64-msvc@npm:0.45.3": "0a5323e7a969e6fe2875ad9f824d699074dca8beadcef80767a898622c5d011b79e610032672ddee2bbd6ab868f3e83e60434847e7b92c73c5d8e55845ed1ff1",
   "@ast-grep/napi-win32-ia32-msvc@npm:0.45.3": "c0e25eeae7103022f9297d4ba0eee83265fce04eb8e20dcaf519ce025d85bd7741c72328a78ed9128cab2747017972ce9a643385668fa586d6289256c20bc290",
   "@ast-grep/napi-win32-x64-msvc@npm:0.45.3": "6755a31184017950176e706cb895720bd7b48ef6c947e9557ac9dac676a3d674cb9295d38ddb9dc9b23923932a11195f5439a011d71664292755671578bff1f1",
-  "@cloudflare/workerd-darwin-64@npm:1.20261012.1": "6c8f0ab5b617cc988f278cb6c229f8300d332f000c28ebd081c07b4ed8dd2fa4219139eedba93fcbd31da84bab48ec6b9dcf7bfb8067b970696d189f4ffe2cf8",
-  "@cloudflare/workerd-darwin-arm64@npm:1.20261012.1": "a58d394975bc2482bbbae077567f88f1250746a985dca1c1005f2059cf2acfb76e0c033e65fa58e086a2f7eab0b0618c516abe5bf79e888f89f69d7ab368bf51",
-  "@cloudflare/workerd-linux-64@npm:1.20261012.1": "2754a0e9c665601955cd1f5003f819c6a50f2c09ef9d41a645252514ec14af076e74b8841c8c4f3c08c7aec6a770c65fd199dcf33440e073b128fe6035735f56",
-  "@cloudflare/workerd-linux-arm64@npm:1.20261012.1": "e13ae4ec9304d75d079df639bc2c6d2134395dc7e6d91417cc579f112935a55887debe1e820f7c12a741e9ba086eda03fe86b024844da30e7f23bfd1177f890f",
-  "@cloudflare/workerd-windows-64@npm:1.20261012.1": "a3eb9c45810e02e2537776a0b405db9b5408dc91ef513eea59488b7960adfe7c555c2f49492387678d5de292dc2b370f42e3c23cb0f0dc718f6b01927c8188df",
+  "@cloudflare/workerd-darwin-64@npm:1.20261117.1": "565b9c9ec0577ba9acc0111209a4508f6383c1b1e85d29ebd410ea598661ce945c51c3eeb2f41e6dae9a8141308ab0fbc0a664b7bcc8ee23406c39df2156497d",
+  "@cloudflare/workerd-darwin-arm64@npm:1.20261117.1": "97e2b06189dc5a300979db837b5390ea40a8ab7efe59ec53acf0019c532149aa8ccc89c145b79c5ecc1d53862ae5e9742ad499b68be492ac0f8c155dcf2c1312",
+  "@cloudflare/workerd-linux-64@npm:1.20261117.1": "f18fb56375f83de4e9201eb7ab41c83dae6a40ec55bccf23c8e23d87afb9a9d457ea6be177d51b65888f63b1bf0ec8b5bef2dcd77d3ac18b60590397518aacd0",
+  "@cloudflare/workerd-linux-arm64@npm:1.20261117.1": "68b7705b3dfad2c04019fe29b5c25b70a696156770d57043549434d2efc226dd365a00d37e9bd944aa0bcb8673b664a4c2be7800bb9d8b52eb3841da1eed0756",
+  "@cloudflare/workerd-windows-64@npm:1.20261117.1": "5d46a2b835a88f3ba723e1bf93d816a54469bb217e91fb43ef8a5c29ffdbb93108a8a0bd37d553cf89f0070c5b5fe97c086d0ae0cfd108b14a6713f590d9005e",
   "@esbuild/aix-ppc64@npm:0.27.2": "78d13201fd4d048d19955fc510db508b14b5fc1a38f4ea506469eac65db770c65fc3727df15b087778178fc8e3304df88559a7441d227451efd8a0b1a688a729",
   "@esbuild/aix-ppc64@npm:0.28.1": "9b01eaa9c57542436436de762466b9a348b4596aa53dffa6e7034e4180691e1948d33fe34ec302239ab04c280e5166248880f24531011ff419fbec6986a265f3",
   "@esbuild/aix-ppc64@npm:0.28.2": "532f5b55262aef55e92cc60014f5dbb016122d84c85a5369d715035f1d18e47d916a292cb63673e52aca3c463b3829ad6adb257d5f7d7228a6fb55ed144fdf00",
@@ -140,24 +140,24 @@
   "@napi-rs/nice-win32-arm64-msvc@npm:1.1.1": "653a7b04d9caa311d793f12d2c2323830a0863737fa4e0cf4ceb5adbb85d30b29d02fb59e5d513e5375273054a965777c83732b25592e80a574f15114bdf96c2",
   "@napi-rs/nice-win32-ia32-msvc@npm:1.1.1": "f32fcebde27d2e8022e6ea2c8a4fad0676b59c24373c8f7e6fafe3711932a743798909122937278f94c42cba952f5403ed1dc1879544e508299af88ecbbbd68c",
   "@napi-rs/nice-win32-x64-msvc@npm:1.1.1": "657bf5caa5b07b16f39b3fca7d7f99a0609a01ffbb620ff167652145c0e5c3ee1bbc19f4ed09b9e4373da8a1f84870b58152bb6c44288a3e9cb46ca8a236cec8",
-  "@next/swc-darwin-arm64@npm:16.4.1": "1ec499cee35cf0f17286fb5fa03795a10c241a53e177fb735b2daff5e5bdbb777242d2451181eaf948a9391c16959b5575a5ea935eca9d98b49cb4d4d3435c77",
-  "@next/swc-darwin-x64@npm:16.4.1": "5dc333ecab2cc0e939e72e9c08073fa64eb6c7d62597ce8a85de03c60e8cd8fd83c865a0169a22f48b36533840ceacdfbf3f17b4fb8f77d5af8367778d19f115",
-  "@next/swc-linux-arm64-gnu@npm:16.4.1": "82af770324e64067616d7c978c856eb561335796bdd12c1254da8742bf31a890683496927ce14a04b43081af7f471001d1c87ed1ee88bcf746cb6d11e7c6fdbb",
-  "@next/swc-linux-arm64-musl@npm:16.4.1": "956489ffb52a8afb720702692e53f71c479145cfc9a57b14b096848dd1910fe8c162218cb9aa98cee87f1f56e9c660c4d99e2beef6d8ec375a7fb109851c8863",
-  "@next/swc-linux-x64-gnu@npm:16.4.1": "a5c37ef8406b6e627459b0e8e0e783aec70eb29645c4a5c016c805e5690e0eb9646dc42ce587d6d55f757f5f948fd1eb10d22efad40a9ec2f814b333047007ef",
-  "@next/swc-linux-x64-musl@npm:16.4.1": "7ceabb1f90f6d7733ed7289e62e55c766bcd64e1a3efd8da4de7ec0be51cd7a951fc9ef5cb4dd780f8bc9b4979ffff6ecc3b99672720122a1767706b8eab207b",
-  "@next/swc-win32-arm64-msvc@npm:16.4.1": "e0861f285d4cb56418f26db57009adb443886a2408d5c4b022c0fe1bc6a29e4d526f58205595076e0e6eab7492095f77ec093334fe8dd7782446ae1331f27e67",
-  "@next/swc-win32-x64-msvc@npm:16.4.1": "2b96c64fb19bc5dc274a3149f63b86cd727391d88e8c5f15d9d1968455f604528b106da4a5e9305e3cb57e7e3c117085af1a713409b1ea5f3f1e5a6516bb81ec",
-  "@nx/nx-darwin-arm64@npm:23.3.1": "0aa58b25f30a530d579b1d4644017baf1ffd56e75d65201a45146094b251de8ad9ba9c8fca6872d5083df3370b29e01cfce2ef27307ce23d7259781d3f2f120c",
-  "@nx/nx-darwin-x64@npm:23.3.1": "a52185be7787d79996aa172e58c5a1a5fee7c042161d49dd51d9043eb939c2424cf1f78755dd3aa4e89520f8b3fab58a30f3c209d9ff81cfafb4ba4157b7c702",
-  "@nx/nx-freebsd-x64@npm:23.3.1": "0af09026a3bb1df5b36d46836e38d2a834c1db70a8f3a3dd4bab726651499cbafea1fd5f3b1367ab3e200ccf86afed482cafabd8794bad7a16592a78cd044abf",
-  "@nx/nx-linux-arm-gnueabihf@npm:23.3.1": "2802e3dd8667ca9c0e1d77aa18eb790f48b98359443271f65a12dcfdec63603021396009fceca8ad65ea5695dbe6599828fc0fedcdc6b5f7c87004a0e685779d",
-  "@nx/nx-linux-arm64-gnu@npm:23.3.1": "853c4d3fbb82b87b5d810f5f9ab8372223e2380adaa632aebe1fee9cf6646a3929c92d205047d49558ead05a3a84cf89345ed9df850ecc846461f43c4f3745ae",
-  "@nx/nx-linux-arm64-musl@npm:23.3.1": "8f175ceefa9eee99c43580b56ac602bddc32f70ef3de21fca40e9acbf18b6c89091b78be38e206dc0427c4197b4c4758401a8e60f218d4c6dd71a53f9e3fc95d",
-  "@nx/nx-linux-x64-gnu@npm:23.3.1": "580fd0bbf8bd837ecb8b29c3447bf5acaa9a59fdd9d209cf157ca37453c94fbc9b7dcf63378a7dcfbbc1c4c526bd0801da2a42e175abffffa79c8cb84848a3e4",
-  "@nx/nx-linux-x64-musl@npm:23.3.1": "3245ec4034341128dcbc1809a9cd430bcbd9714bc269f0ff72906b9e4091e246c682341a72707d64b53a8e1e2b93177e7dc465dfd793b2752d39a1a368692202",
-  "@nx/nx-win32-arm64-msvc@npm:23.3.1": "c3ac8ee1f2b387b47f1b6315a6368e842b3a29fe37519fe0c9c0da251208f66ea78b4294dcb11a6cd60e0452bd13655917d2d0d06e8fc38a9dd37c73c8cbd4db",
-  "@nx/nx-win32-x64-msvc@npm:23.3.1": "1ae0d4cf53ad177a6627e846399f0498915669c09f4ce3e45ccf3df4e8d64a743b35fcc07f54ae37bf2c72b04f7a52f9b4800123ad5b28d0625231155c473974",
+  "@next/swc-darwin-arm64@npm:16.4.6": "ba32876a3b1a7d59e61fb60dfe0d395005cf44188667a7bd1363a0e84a219cba6534e3432f26cb5c83ee324a7b30a4b923d4144f8fb47d3c54990d9a2753e197",
+  "@next/swc-darwin-x64@npm:16.4.6": "0b6cf463334ccd700dd49acb54dad7cde5f7d00413e2cc6462868dca22257420c06adda1556a8c062f08e49e51e8e79c9e8a09d1ec4887de3627a9e8e3c56191",
+  "@next/swc-linux-arm64-gnu@npm:16.4.6": "b80cb8675fb6b0bce8b2c853653f2395f628efad28326c38193c29a4eba239b5304a6e2ddd37e447025a9176d6518b9099ce2092da1ca5db4e27e1f84e380c20",
+  "@next/swc-linux-arm64-musl@npm:16.4.6": "02f706b2d27e1231f3f9cfc499f87dad970316f408b6f6942a04d76879ddf1c404369eb1abf559790b6b0db6fb9fa057ebb69d56ba740c07e8b9b890cec34b33",
+  "@next/swc-linux-x64-gnu@npm:16.4.6": "f7f58c02c91ec43063c069003ec8f3775e09d406acdcf54206d70b8f851e998eb6c45d410103c741ce3f4f32d6097f38e5a03956713b71d5e3e14ece63531419",
+  "@next/swc-linux-x64-musl@npm:16.4.6": "5b0a2e15b71eddca50a1702a6ec198e2f1aa351bdc079ea0289a93ab4a54960523650c1280a5dfb733d83a7da2cb57393ab5656b4d6e840cc4c5a72ad99a625a",
+  "@next/swc-win32-arm64-msvc@npm:16.4.6": "61f1ad7496d2eee897ff1b5a7c558ffeb550c7d5c4e6c3ad12a347c50c96f296c419b4a296339a941b95d77fbc52ec619276184b0a17ab8418d9613cda2a07cf",
+  "@next/swc-win32-x64-msvc@npm:16.4.6": "b8b3574050cc9439672d048feb50e9a1d968a2a5416506784004d0b6a20570d62fd107cc12b0248fe82823a6ed53fa35fb096069114382612e3809b597b18e7f",
+  "@nx/nx-darwin-arm64@npm:24.0.6": "d4c6d0972ebf9fd073441586166badf78927f240df10df2bcf752b16d780508db7ee0a1c0382a180cd32f7270872157fda5cc979368dc5f309a8a4c433231c3d",
+  "@nx/nx-darwin-x64@npm:24.0.6": "2e25c4d0fe5f587ae68776629fc080699e0a2764e968e53d451a2b1092aa3104d4b61742c05d9757ed2b3d3eda69e996460533b167e50cba1c0de8da43bb8f95",
+  "@nx/nx-freebsd-x64@npm:24.0.6": "4db81147373bdcae49204316a0ff57220cd7b51bc6b1adc1f0eb494d7a159703d0d6e35b9a913a4767bc2c28a5397b6fa5b5907cd050fe4ece2ed08e914d7bd9",
+  "@nx/nx-linux-arm-gnueabihf@npm:24.0.6": "593ec6079d642c65568b2aa6fe28cb4d27f6827ea88ff25ad689dd49996972a6aa258d94e851a063818ed6b636bc7187bebc3ee879240f96b9d4b702f3bb1498",
+  "@nx/nx-linux-arm64-gnu@npm:24.0.6": "aefda67fa7999da4e2ceb3f21808975ecd9b2b65f63e5288cabb4576696066b5870849a20e77eafa6d9806bb71a347d1b49b7b6297483894a9e5ce4745120859",
+  "@nx/nx-linux-arm64-musl@npm:24.0.6": "99102f29fef4a345bd27bd9e0bdefdca7af309d294406d10bc9be0e5eb4ebe576858186c207229b5828e71e76ac52872d1f5d1da89910e574421b6adb7b756a4",
+  "@nx/nx-linux-x64-gnu@npm:24.0.6": "52e860d4974d3b09fbc3239e278f4860d8c829f48a24720e43ed320625e986aa3a976a157cb630c721f15c3b46d97843d9ca6f8968c81e1ec025cd1e3eda58c8",
+  "@nx/nx-linux-x64-musl@npm:24.0.6": "d713ff9da56713414d24180c05663459286efdaea6e13a510fcd4b5e205ed224649b1dc875781e5b3c171debf604fba27d313f441541e6879439a76cc83b8e5d",
+  "@nx/nx-win32-arm64-msvc@npm:24.0.6": "6c10ecdcf4866119b65015c8963c9f2004c6a01792b7e7af49675accc21d47ffbee0425d3d07ed191204f2f8d3c6991a8c898f9a7126b94cd9126b52c652853f",
+  "@nx/nx-win32-x64-msvc@npm:24.0.6": "022a56de3bc5424eddfe21998413651169de639fcd2f5bd9b37d92623d2523a37ef8e373b6384abb227bf0d5a443b6b6a396bdd2d1a7e79f35d8c72c72daf402",
   "@oxc-parser/binding-android-arm-eabi@npm:0.127.0": "945e01f64f415992639081a3dc19aa5919f45e69c38298e20cda23c1e8bba26f79bad55e6dd6190a43866f363dd275970b71843ecf8a51a360cc8768f5900da0",
   "@oxc-parser/binding-android-arm-eabi@npm:0.150.0": "73863947453369f2f9b7983986cda8d292dbaaa6881c216a3e2d3c12aa6e8b51df71371f32b81b748eecb31a0c81c513f8fbaacf2a268d143564d931a8b9a777",
   "@oxc-parser/binding-android-arm-eabi@npm:0.152.0": "e5eb46f35e6c0a51e51a42291416bfeac1c9d97038c17b0499e946dfbe99fe29a8a1a89da911c938349ca86f5eeb822f49a68dee03c5441de8a5ecf0bac2c72e",
diff --git a/pkgs/by-name/tw/twenty/package.nix b/pkgs/by-name/tw/twenty/package.nix
index e354331ab3b2..6afddbe43337 100644
--- a/pkgs/by-name/tw/twenty/package.nix
+++ b/pkgs/by-name/tw/twenty/package.nix
@@ -16,7 +16,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "twenty";
-  version = "2.60.0";
+  version = "2.62.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "twentyhq";
     repo = "twenty";
     tag = "twenty/v${finalAttrs.version}";
-    hash = "sha256-Ek50nLLoz1jTAZRksZXsf7Pcs+F7Ae+MbBmEcT9ppjc=";
+    hash = "sha256-XiX6grfzwj6FMdDPb9UnSyHXaYZko8FHylDLkfN4bYU=";
   };
 
   postPatch = ''
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-t0HcxyvmLtWSGb/ECIyniVCWsd5G3sRHGcERfmBQEuM=";
+    hash = "sha256-Yapq4leJ5H/krxFTjEsS/iHuJptcgSySKwAPOS71fyA=";
   };
 
   preBuild = ''

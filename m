From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] outline: 1.11.0 -> 1.12.0
Date: Mon, 26 Oct 2026 03:03:16 +0000
Message-ID: <579063.patch.699d505eb848@nixpkgs.nixlore.dev>
In-Reply-To: <579063@nixpkgs.nixlore.dev>
References: <579063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579063/commits/699d505eb848f6b531b4ed8207770163d1a096ed
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/outline/outline/releases/v1.12.0
---
 pkgs/by-name/ou/outline/missing-hashes.json | 39 +++++++++++----------
 pkgs/by-name/ou/outline/package.nix         | 13 +++----
 2 files changed, 27 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/ou/outline/missing-hashes.json b/pkgs/by-name/ou/outline/missing-hashes.json
index d9c5738a203a..accd412d867e 100644
--- a/pkgs/by-name/ou/outline/missing-hashes.json
+++ b/pkgs/by-name/ou/outline/missing-hashes.json
@@ -71,25 +71,25 @@
   "@oxc-parser/binding-win32-arm64-msvc@npm:0.132.0": "1c8db4cddad78adf0d5113047e7d85ca99ee6cf24db0b5cf143cc30461620e141cc42038928903c3d605e7dd449bb9a48030d15bfdcbccdd648c86e80f6316ce",
   "@oxc-parser/binding-win32-ia32-msvc@npm:0.132.0": "38d5fe8cd2c5c0d2b3761fcc33062945e030951507b2d434ae060f9363686f267560ddad79e693d56cc9a784d74f5721eae019b18b283ae4f3651215a0a64aca",
   "@oxc-parser/binding-win32-x64-msvc@npm:0.132.0": "3730b86c60ecc874a4c084cf7b020d7290996360bab49d669e2a931f999d53d9fecf9fda9b64fcfcaae34a08dbb41f6088ba10b03f1557f97dc8d91f67aa4074",
-  "@oxfmt/binding-android-arm-eabi@npm:0.66.0": "2c3cf886d9804c40ec08597e691449c5443fae6941715630bfa46fbb97009803e000cbb6df5d7ac6c27060d49cf075f9021731389b76f708969b27c70dcd518e",
-  "@oxfmt/binding-android-arm64@npm:0.66.0": "b64a82cc43b52a2b4cc78b9bd73155ba5399321a507ae13c58e7eae3093c240b6acf22887bd1436517682faedb90f0756916b7ebf28658d6d6022f0dab00f265",
-  "@oxfmt/binding-darwin-arm64@npm:0.66.0": "5678efcf1284315fd30062cf5ac34061214be4c065a22d1780b8d4e2a2b17366b29afbdca0af6a0d6f6cb53da85b93d12ffb19f93cc01d0f59dd26ed40a23008",
-  "@oxfmt/binding-darwin-x64@npm:0.66.0": "b0a2f5f859f501f902e7a8f1c3c5a598ade6f06719391cd7c3d4ebd9eabf6f49d75b586b3718c8a462dd8c5631697ccf8efc7508685f78802cb25c4aaf0a7fcb",
-  "@oxfmt/binding-freebsd-x64@npm:0.66.0": "d8527cd6c88dfd6b6b6bb1bd0768ff7d6010656fbd4dfc6fc7f66d5545314b0e43a975e57680698e7aaa548a4df06e20df795318203e4b3c88af976462d78d4b",
-  "@oxfmt/binding-linux-arm-gnueabihf@npm:0.66.0": "9b8713e3ddfb4c53410cc80d5b5bc8834602349d952df6ab822d2c354360a9895774a9d2a7d49e2060cb48ea73e54b02725cba8564b40dfb179f1b9087793a79",
-  "@oxfmt/binding-linux-arm-musleabihf@npm:0.66.0": "6b08920c5133c3c04bd1302d12eec0344cef0443d4f3b4c7c135aa381ab215d7c0c07069111d22c1715545863ddbefe5237bfffe5437464eb81ba4989435b0ab",
-  "@oxfmt/binding-linux-arm64-gnu@npm:0.66.0": "8a6021a44d386c6aac398c58f06ed61313fb1fbc7e59161209af4510dd86db19a4150c29fbef62f4ef134d56699a695bab5c2fac795a74c5db404d078aefe904",
-  "@oxfmt/binding-linux-arm64-musl@npm:0.66.0": "7a1ca274e728b17869cc33c8bfeee911b4a53144b3caa96ff3c2e8a5a34e6f428e92e2bff08ab1a9e4637e4489c8e9be230ac1f6887572b3ffec3bf25ee53257",
-  "@oxfmt/binding-linux-ppc64-gnu@npm:0.66.0": "1e2def5684b431c6cd8ccd091c4ddcfc0b098322956d689e7ac88297329c440f1eb02e44648fa88c836938775040e7a34d250c1c42b3e502e1f91706343f3411",
-  "@oxfmt/binding-linux-riscv64-gnu@npm:0.66.0": "6dfdce8bc10d7f445ba7dcf5243e1d1e2c446871df6aa1e34b0d1eca074d49a0a22e8dcb4d43be1598bc6d3d3153c41ef85869230ab07ebd6b12711db67a1925",
-  "@oxfmt/binding-linux-riscv64-musl@npm:0.66.0": "4b6fde2066509475a86b8027d646900c8946397f221e7c76760be21565cca51678c3b00d1f95ef119264728eda9d55551540bc2ab3a1f82769db84e2c902fbb2",
-  "@oxfmt/binding-linux-s390x-gnu@npm:0.66.0": "85fa723578c5a3ba856e5e40fdc5c37a8f9bcd4ea6d2261e22b561b371c9d0debc2decf814085541a1624c8def02a16d026b2782c253a9b994f63fcef0532abd",
-  "@oxfmt/binding-linux-x64-gnu@npm:0.66.0": "26802b2f2092b22aa32e0b18c9fccc19a8c9b0828c379f31f5251ccfef749e7ac3c4c9b8bfb4ce139bae2d83681a0db9cd13bc545a330bf6a90b455e9ff64191",
-  "@oxfmt/binding-linux-x64-musl@npm:0.66.0": "7dda71b3e6fcdc8778b23b4792a7c53574c05a788713b3b15d1c3a080a6fc097139d3313ca685fa36ec7130175c8f26da45507dc94eb4bdf222143a6d8cfa648",
-  "@oxfmt/binding-openharmony-arm64@npm:0.66.0": "67e5fff2138f821b84bee91efaa9f5d3f261d2cf950edcdb379aec684186187b290a3d68e6f0deb84ff3c037ed1fe7974a3f4f40a35001aaf8d9877973cce94a",
-  "@oxfmt/binding-win32-arm64-msvc@npm:0.66.0": "12b905504cc07e7b0a46689dd08ae23d99f4cec1fc5294b10f3fed647a47b70fb09b82b1b2725a5fefafc8be7c18712edc8f5b0a7355b0d24fb546ee2185fe17",
-  "@oxfmt/binding-win32-ia32-msvc@npm:0.66.0": "ff250dee4965210be9d31476b18a661faec2335bdfa0537f7223e71d51546035fced8e201aa6caab56e1d916fc269b81197868a97f4c800cba1fcf2834f9caab",
-  "@oxfmt/binding-win32-x64-msvc@npm:0.66.0": "208b66fe6730d7648518f0d4b499363bfad2108eddaee7db1eff7193baeaf8bd3fcc225b2d94b4bd8e3dd8b817a13b3c0b69cff386367587350be8ea48475e73",
+  "@oxfmt/binding-android-arm-eabi@npm:0.72.0": "5b8e919cdaf0da9943257f90c2db07c01559ba69166db174494900e67aa6cda6ff7d2a3b34ab5a4cda9ed4f144e31853d2008799713a9fd91031e25a7cbdc676",
+  "@oxfmt/binding-android-arm64@npm:0.72.0": "33bc99bed91006932e99bcd80d281524895fed08e33e4252c59ce778f2d9d63737d3424684e0e9b46d9182723c8a2a9681d60de9fe7def7b34cc6dee2f49c68e",
+  "@oxfmt/binding-darwin-arm64@npm:0.72.0": "80bd54dbc50dce1cb0432c840eef2c78ffdc9078269faf0902a9a34d4b04dde63f430a955899691fbf3f4cd488be15b28d643113dacf1d236e43fba158e776d8",
+  "@oxfmt/binding-darwin-x64@npm:0.72.0": "18b667c3a45c5b25bf82e5faf1c6a22d5b93a3aad816c566047eafd8881e8c28ec6136da5cf45b97a93179c444ade5918c5a63979b9ed993a4efcdefde50df14",
+  "@oxfmt/binding-freebsd-x64@npm:0.72.0": "43e4414f65276ca80a4b987fd7c320c246a11d7282bd587df1f34c09194eb3a3c5d8446e1a4799bdc09f3a1c991ed4e0e26758f7dc7ca6537fea9002eaddb36b",
+  "@oxfmt/binding-linux-arm-gnueabihf@npm:0.72.0": "49c9e926e20e59daf618d5844170f422e2a600548fe2f94d176c67f0f90a55e8a94bc544ddd085bd9b3daaccdc0ae3b25b17ad746e322dd2669dc2d90d0b6c1b",
+  "@oxfmt/binding-linux-arm-musleabihf@npm:0.72.0": "89a3f369c49a58b6b831a6376a9886c8717530a97b669299381f404f27b11e80e3fea73e63c9572f3a885a7ce367db95d34572cf31661d2fd8e0277efc2b42b6",
+  "@oxfmt/binding-linux-arm64-gnu@npm:0.72.0": "155b509b7f06d0228a17f786c9db8e38a2b3820ced38c0e7fc66ac061a31f67147e3df897875d21cc88dcc820e049977e19ed1dd65b6ec4a9dbb13d797ec7131",
+  "@oxfmt/binding-linux-arm64-musl@npm:0.72.0": "aa5025ed99b910998b35f3ff512cd0548f8a98f694a8935e6bc61b0f6de680acbf68a5d6e8c3fe119bb1037e3409f86e2d7988f39c906c9dbd91e2e933a98ab5",
+  "@oxfmt/binding-linux-ppc64-gnu@npm:0.72.0": "f3d11c5765a8d904aade972f3233a624c2d0485578858d0f31d211437dcccf6b91e1a2f3522fd46ad4da30bbc87d319c0974b23dbdc5c021c0b3cf6cbb6d471e",
+  "@oxfmt/binding-linux-riscv64-gnu@npm:0.72.0": "2cb82b366e1117114f7386052d2a1c350c048ec1a324045f113d2798ebfb83bb5b7d5da2f83acd3c6af9cb3d23aa3be6b88a514bb4b841509f32f19bde719176",
+  "@oxfmt/binding-linux-riscv64-musl@npm:0.72.0": "9c1d81393ba6db9cd94aa12c5101925eaf884c86f06c6a9fb16b5f8b3d95f61924614dfc732d7341ab5b30f164fc9434160c21dbdcf830f5ed65e2625d977e15",
+  "@oxfmt/binding-linux-s390x-gnu@npm:0.72.0": "9c03eeb67370dccec6679573f26fad4bdb72977bb80447b9443aa37ff3a3ff7943156dd994630a431d81660434450572deba2b49139b0cac13c2186531d9a93d",
+  "@oxfmt/binding-linux-x64-gnu@npm:0.72.0": "a267365eab8fad4d26596f4e212bd04e32abb0e5f844de7e8c6b0467953453fb3d06a54523da6d84614c1034979424f90f917b20e89d76446f4106808ab9b28f",
+  "@oxfmt/binding-linux-x64-musl@npm:0.72.0": "c945f172373e6ccf986bc12e82dc6a289a1577478967ba73c4488696c799bf428500613c87110d4caca8fc7b39d6126c81a7d621ac525b42920d7da70f6587ac",
+  "@oxfmt/binding-openharmony-arm64@npm:0.72.0": "ab9390f093d2e181405ba8f1530dc4115c4236842345f88447de86ac6344315d6e67b249bcab4b5a59fa7c92241b8f3465c2277703235107026e1f6c9e10ee6d",
+  "@oxfmt/binding-win32-arm64-msvc@npm:0.72.0": "17d7d5a72611cf029f91f03b42589914bc2fb627e4af36b67b5c0470d0f420a7e030fe09defab6e38d64fb25ec1b6dbbf44f20e9118edc4a5e581c8d471cd46d",
+  "@oxfmt/binding-win32-ia32-msvc@npm:0.72.0": "9b5ffbff22fc481a900769d57786e4de174f3701a5e11bca452073e1821cfbaada12023f3c7ebc43c3c6dc64515c7d1fe79379b56b7507aaf105131deb9cba3e",
+  "@oxfmt/binding-win32-x64-msvc@npm:0.72.0": "ed0a9bd4190e020dac7d6aa74b93b5dad5c3669daebc9d44a73f1c90651ff5aecbdbdac3145289fbc89f7458cb996928f158a78da0c6f33c421d31ff77444542",
   "@oxlint-tsgolint/darwin-arm64@npm:7.0.2001": "46fa5b830e9381d1d8d9fa25eebfe7c68503b989aed866ea8b459dbd83ee1338da37d9926f271ba635af840fadb4e06f8ca02b04fec920ef910a927098409aba",
   "@oxlint-tsgolint/darwin-x64@npm:7.0.2001": "c15f79484f8ac925f273a641490bb5dd1c59216b37ce4184763e65129c65258f5ef4a8e05f6d1071cf9826f39b96815c65e1836732b837f9b89306ffcd070f2a",
   "@oxlint-tsgolint/linux-arm64@npm:7.0.2001": "5dd3fe7183d7179ecb28d9c07666b0a4e838ec82211d4a5a4e8bf4c0c02595fb5f10cde241c61a62e77b9d11079a1bf4710413814f6f194a18abc04ffa0d1dbf",
@@ -148,6 +148,7 @@
   "@rollup/rollup-linux-riscv64-musl@npm:4.60.4": "335c4885b1a9c3c6683d620524fd3e2b040ecf8750bed5388785146b38b75c1830ea0b3ac7e31548222807c6a7bc9efa8edcc0d8a7cbf4e3ec0ecae1a6665a2d",
   "@rollup/rollup-linux-s390x-gnu@npm:4.60.4": "9723cae7bce63c3f8a6393c0be3eddbd0238fcb054130bde6443671f841b6a486b387b3267b9b3fa403b4cbb68518ccb217be52b543e2683aef0e2c015708e07",
   "@rollup/rollup-linux-x64-gnu@npm:4.60.4": "51795abf6da6bb100c021e9794d33e32e37ba06c38372e94266d0faba01855ae5ead10d71c7f5ab8d301d38335d8ef24b9a61e9210c9113f79e3b33116314116",
+  "@rollup/rollup-linux-x64-gnu@npm:4.64.6": "c2f7bf11ebba98b3a919c4eb3f6771001e1435d1a4531660d7c2c98294d901232419e156162b57a8ac9ad6a24615c98a632c54a2b495f54abea9b122ae1ebea8",
   "@rollup/rollup-linux-x64-musl@npm:4.60.4": "62b956c1459ec3b42bb9f77ddbdcb77e55be88fb03c612da2b7e47e2ccdb4834861c60f8c03a8c8c4c653d8b42d71bce314dd92b7208a8e344e86cc716197e79",
   "@rollup/rollup-openbsd-x64@npm:4.60.4": "381acb04f59e7fff8d42f982f72d558d2ab2bae0e081566f43a87eca92490e2ebb36f2d46288a9cd830135d95d66a9aceed2340d98274be1d829e17337b5e3a9",
   "@rollup/rollup-openharmony-arm64@npm:4.60.4": "dac62e868256917af940a3bec513a17311daec54fc56a728b55b01ed1039ce04a94b98c3e62d672d0501574ec0cb620d3e019ae2b2266cd09b8aa061f32fc459",
diff --git a/pkgs/by-name/ou/outline/package.nix b/pkgs/by-name/ou/outline/package.nix
index 45bf7146601e..356212ea80e4 100644
--- a/pkgs/by-name/ou/outline/package.nix
+++ b/pkgs/by-name/ou/outline/package.nix
@@ -3,33 +3,34 @@
   lib,
   fetchFromGitHub,
   makeWrapper,
-  nodejs,
+  nodejs-slim,
   nixosTests,
   yarn-berry_4,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "outline";
-  version = "1.11.0";
+  version = "1.12.0";
 
   src = fetchFromGitHub {
     owner = "outline";
     repo = "outline";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-CMjgYl1RL9N1P/xCM0/yVAU280pOF2S+4b+xfv4/2WU=";
+    hash = "sha256-7S6ZqTf7DMq3YCz7400FzDIazDQ+7NUrlAMTJuHhp9w=";
   };
 
   missingHashes = ./missing-hashes.json;
 
   nativeBuildInputs = [
     makeWrapper
+    nodejs-slim
     yarn-berry_4.yarnBerryConfigHook
     yarn-berry_4
   ];
 
   offlineCache = yarn-berry_4.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-d36+pdV/hq4YVWCNXWqWaoltQnTQm4NfrJIjtYTill4=";
+    hash = "sha256-i0NF1x3cLckb8SvoaQD46CXg1/KXYdmA+8mE1qrpQzE=";
   };
 
   buildPhase = ''
@@ -54,11 +55,11 @@ stdenv.mkDerivation (finalAttrs: {
     build=$out/share/outline/build
     server=$out/share/outline/server
 
-    makeWrapper ${nodejs}/bin/node $out/bin/outline-server \
+    makeWrapper ${nodejs-slim}/bin/node $out/bin/outline-server \
       --add-flags $build/server/index.js \
       --set NODE_ENV production \
       --set NODE_PATH $node_modules \
-      --prefix PATH : ${lib.makeBinPath [ nodejs ]} # required to run migrations
+      --prefix PATH : ${lib.makeBinPath [ nodejs-slim ]} # required to run migrations
 
     runHook postInstall
   '';

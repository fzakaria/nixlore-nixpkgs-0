From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] outline: 1.10.0 -> 1.10.1
Date: Sat, 05 Sep 2026 18:09:32 +0000
Message-ID: <560279.patch.b8769b6ac161@nixpkgs.nixlore.dev>
In-Reply-To: <560279@nixpkgs.nixlore.dev>
References: <560279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560279/commits/b8769b6ac161d0f076854163db1ba18af595e5c5
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/outline/outline/releases/v1.10.1
---
 pkgs/by-name/ou/outline/missing-hashes.json | 76 ++++++++++-----------
 pkgs/by-name/ou/outline/package.nix         |  6 +-
 2 files changed, 41 insertions(+), 41 deletions(-)

diff --git a/pkgs/by-name/ou/outline/missing-hashes.json b/pkgs/by-name/ou/outline/missing-hashes.json
index 0b1dca8f1bfb..00dfb2ddbe03 100644
--- a/pkgs/by-name/ou/outline/missing-hashes.json
+++ b/pkgs/by-name/ou/outline/missing-hashes.json
@@ -71,50 +71,50 @@
   "@oxc-parser/binding-win32-arm64-msvc@npm:0.132.0": "1c8db4cddad78adf0d5113047e7d85ca99ee6cf24db0b5cf143cc30461620e141cc42038928903c3d605e7dd449bb9a48030d15bfdcbccdd648c86e80f6316ce",
   "@oxc-parser/binding-win32-ia32-msvc@npm:0.132.0": "38d5fe8cd2c5c0d2b3761fcc33062945e030951507b2d434ae060f9363686f267560ddad79e693d56cc9a784d74f5721eae019b18b283ae4f3651215a0a64aca",
   "@oxc-parser/binding-win32-x64-msvc@npm:0.132.0": "3730b86c60ecc874a4c084cf7b020d7290996360bab49d669e2a931f999d53d9fecf9fda9b64fcfcaae34a08dbb41f6088ba10b03f1557f97dc8d91f67aa4074",
-  "@oxfmt/binding-android-arm-eabi@npm:0.55.0": "db8a91daa54aefc35d0df1514e1e62aa3e2c91e9de8aa8ed7405ca5c156265b99b07013b36739605283d4156a2aef76ef09d0958c4d81a3be54a0cbbfef4335d",
-  "@oxfmt/binding-android-arm64@npm:0.55.0": "8da5bc33f3e9a1ab77ff6e605b4f0a552caf0e1a25d01d0283751be241895aee803813a01b4f0afad0eefcec6617cbc22231907911d305f613f2af7ae0bc4b30",
-  "@oxfmt/binding-darwin-arm64@npm:0.55.0": "ecb275e4cecdab5a662b447f47e4543cfefa2a80fcca5866495059588e1b501ac9ca43d3dfedbc4c1c575c89bc28ceba861e6fbbd46b0a348e57a7a6e02267ab",
-  "@oxfmt/binding-darwin-x64@npm:0.55.0": "8f26b824c2e45346b3fdb2b3b9077a0a23248c30a0c658a4b7fdba96d241ff6dec9b5ae1cc194ccd237da6f0ff728cfd0c7a93536735d94f50ed6fbbeeeeb3a1",
-  "@oxfmt/binding-freebsd-x64@npm:0.55.0": "06893834ac0a8b260395124da57202a7064bd663b7cc573273e92695169f01c68250c4d6a6654e19ff59ae9cd47e56294da053a792a7433637174ade3db10430",
-  "@oxfmt/binding-linux-arm-gnueabihf@npm:0.55.0": "95b008c5eb6853a955ef3d12ed8def4be2527dd1b16bc27df739e6673f6eec4ffe5ce534bd5330b9211e85a6c12efa40c19d6676001dddf83aebc0c8edd28451",
-  "@oxfmt/binding-linux-arm-musleabihf@npm:0.55.0": "37ce178c61351907abafc8a7ca3502f884f9a01a07c89f0ab8b4fd7e585f7993beb391f7c334a59195b61c976fd3827896a8a6beb41302cde57f0d09991d1ee6",
-  "@oxfmt/binding-linux-arm64-gnu@npm:0.55.0": "bf70fd44e3b78e27dec4a9b8af1b5490131edee6e6a634a9eae5459dc57c23b05eb1b749777b640ea3f6a71841ad99e4528a5868ebe21afceea79e8dbf1c58a3",
-  "@oxfmt/binding-linux-arm64-musl@npm:0.55.0": "f86c290c3af1009cbf1961fd6069859a2611b3da7ce8ba445a30b981d561883f744b485be49b9aa9edb9b3da3e27cbf641ea55ecd8cb38e4693326e8b79a4aa8",
-  "@oxfmt/binding-linux-ppc64-gnu@npm:0.55.0": "dee16ab629f31db5f0158d2f444776373a8e27f8640b72e03286beb3b5ba250d1fcd0f10f2c3d14e81d2817fc48bf5a5ae67899ee372d76f9df62db997dff69a",
-  "@oxfmt/binding-linux-riscv64-gnu@npm:0.55.0": "2903deed7cd31924a98e40bf1ceec4607c95cfc5780264646b0e598fc26a1141febf2fdb154dfff9b49a7be7856bd4bd67a7c59a3f0e3e07903067e1d51373da",
-  "@oxfmt/binding-linux-riscv64-musl@npm:0.55.0": "5c64f07da7847c745872fe837e393222a1e8827f292dfffef4217e42cb8a0b41b81a0bede62173508528b3d8a0fb4dc4eedb319d9406c87d412589d4496a47da",
-  "@oxfmt/binding-linux-s390x-gnu@npm:0.55.0": "8e484ececcc25fbd5379c31f8599af97929e9a2baa46731e351b757df3b0df50cd7e04dd9a28317b2b148cb18c720409712f7b8c0f42b2fd5b18123e3c509369",
-  "@oxfmt/binding-linux-x64-gnu@npm:0.55.0": "4040e25bfa22475c2fefb47dafacaad9cb0c97845c0b541aa3730e4fcd83ef03da815d5116d04364cea111941670000423689b08b8dacb9fc3699d2cb55a2466",
-  "@oxfmt/binding-linux-x64-musl@npm:0.55.0": "85ea999af23c3b1e5ddf8f06aeb619895328475d1824eec599f6de408ef7ad9f917513329ed47e0867aa606b4718d451699a393a7f23f3c45950199a0bd20da5",
-  "@oxfmt/binding-openharmony-arm64@npm:0.55.0": "e23c4e65a7dfe5cae461972ac944e25a567b03a4e8ae04f19ffc79b6e97d222b4c52616cd66ae476f67e3837dfb53d8ff5e01ce96446875874a1a2f3a39004a2",
-  "@oxfmt/binding-win32-arm64-msvc@npm:0.55.0": "6b60e8f6d17b613fb4c0972562cc30fb52848f432d93053933e2b308a1ca6b278ef76512cb7f9fd6b1f91bd4d09f682fa30a84a04b6efeab18868b9d13c57f3d",
-  "@oxfmt/binding-win32-ia32-msvc@npm:0.55.0": "e62d050b0bd25ff69a0e05871748a0f1ecbab6422d316011dde1ee7282b3aa486b935b696c227f1974213cf694a2ddf990612d60397082be980e8baec4e91ef0",
-  "@oxfmt/binding-win32-x64-msvc@npm:0.55.0": "0253d8ba81515c47cb3f1e50a41f47b57c6bf8ec547f9c8a95195e109f9478beb37a69a304663499a610514c4f2f778f91be9b62a6bdb953e1b85a8430ceee9d",
+  "@oxfmt/binding-android-arm-eabi@npm:0.66.0": "2c3cf886d9804c40ec08597e691449c5443fae6941715630bfa46fbb97009803e000cbb6df5d7ac6c27060d49cf075f9021731389b76f708969b27c70dcd518e",
+  "@oxfmt/binding-android-arm64@npm:0.66.0": "b64a82cc43b52a2b4cc78b9bd73155ba5399321a507ae13c58e7eae3093c240b6acf22887bd1436517682faedb90f0756916b7ebf28658d6d6022f0dab00f265",
+  "@oxfmt/binding-darwin-arm64@npm:0.66.0": "5678efcf1284315fd30062cf5ac34061214be4c065a22d1780b8d4e2a2b17366b29afbdca0af6a0d6f6cb53da85b93d12ffb19f93cc01d0f59dd26ed40a23008",
+  "@oxfmt/binding-darwin-x64@npm:0.66.0": "b0a2f5f859f501f902e7a8f1c3c5a598ade6f06719391cd7c3d4ebd9eabf6f49d75b586b3718c8a462dd8c5631697ccf8efc7508685f78802cb25c4aaf0a7fcb",
+  "@oxfmt/binding-freebsd-x64@npm:0.66.0": "d8527cd6c88dfd6b6b6bb1bd0768ff7d6010656fbd4dfc6fc7f66d5545314b0e43a975e57680698e7aaa548a4df06e20df795318203e4b3c88af976462d78d4b",
+  "@oxfmt/binding-linux-arm-gnueabihf@npm:0.66.0": "9b8713e3ddfb4c53410cc80d5b5bc8834602349d952df6ab822d2c354360a9895774a9d2a7d49e2060cb48ea73e54b02725cba8564b40dfb179f1b9087793a79",
+  "@oxfmt/binding-linux-arm-musleabihf@npm:0.66.0": "6b08920c5133c3c04bd1302d12eec0344cef0443d4f3b4c7c135aa381ab215d7c0c07069111d22c1715545863ddbefe5237bfffe5437464eb81ba4989435b0ab",
+  "@oxfmt/binding-linux-arm64-gnu@npm:0.66.0": "8a6021a44d386c6aac398c58f06ed61313fb1fbc7e59161209af4510dd86db19a4150c29fbef62f4ef134d56699a695bab5c2fac795a74c5db404d078aefe904",
+  "@oxfmt/binding-linux-arm64-musl@npm:0.66.0": "7a1ca274e728b17869cc33c8bfeee911b4a53144b3caa96ff3c2e8a5a34e6f428e92e2bff08ab1a9e4637e4489c8e9be230ac1f6887572b3ffec3bf25ee53257",
+  "@oxfmt/binding-linux-ppc64-gnu@npm:0.66.0": "1e2def5684b431c6cd8ccd091c4ddcfc0b098322956d689e7ac88297329c440f1eb02e44648fa88c836938775040e7a34d250c1c42b3e502e1f91706343f3411",
+  "@oxfmt/binding-linux-riscv64-gnu@npm:0.66.0": "6dfdce8bc10d7f445ba7dcf5243e1d1e2c446871df6aa1e34b0d1eca074d49a0a22e8dcb4d43be1598bc6d3d3153c41ef85869230ab07ebd6b12711db67a1925",
+  "@oxfmt/binding-linux-riscv64-musl@npm:0.66.0": "4b6fde2066509475a86b8027d646900c8946397f221e7c76760be21565cca51678c3b00d1f95ef119264728eda9d55551540bc2ab3a1f82769db84e2c902fbb2",
+  "@oxfmt/binding-linux-s390x-gnu@npm:0.66.0": "85fa723578c5a3ba856e5e40fdc5c37a8f9bcd4ea6d2261e22b561b371c9d0debc2decf814085541a1624c8def02a16d026b2782c253a9b994f63fcef0532abd",
+  "@oxfmt/binding-linux-x64-gnu@npm:0.66.0": "26802b2f2092b22aa32e0b18c9fccc19a8c9b0828c379f31f5251ccfef749e7ac3c4c9b8bfb4ce139bae2d83681a0db9cd13bc545a330bf6a90b455e9ff64191",
+  "@oxfmt/binding-linux-x64-musl@npm:0.66.0": "7dda71b3e6fcdc8778b23b4792a7c53574c05a788713b3b15d1c3a080a6fc097139d3313ca685fa36ec7130175c8f26da45507dc94eb4bdf222143a6d8cfa648",
+  "@oxfmt/binding-openharmony-arm64@npm:0.66.0": "67e5fff2138f821b84bee91efaa9f5d3f261d2cf950edcdb379aec684186187b290a3d68e6f0deb84ff3c037ed1fe7974a3f4f40a35001aaf8d9877973cce94a",
+  "@oxfmt/binding-win32-arm64-msvc@npm:0.66.0": "12b905504cc07e7b0a46689dd08ae23d99f4cec1fc5294b10f3fed647a47b70fb09b82b1b2725a5fefafc8be7c18712edc8f5b0a7355b0d24fb546ee2185fe17",
+  "@oxfmt/binding-win32-ia32-msvc@npm:0.66.0": "ff250dee4965210be9d31476b18a661faec2335bdfa0537f7223e71d51546035fced8e201aa6caab56e1d916fc269b81197868a97f4c800cba1fcf2834f9caab",
+  "@oxfmt/binding-win32-x64-msvc@npm:0.66.0": "208b66fe6730d7648518f0d4b499363bfad2108eddaee7db1eff7193baeaf8bd3fcc225b2d94b4bd8e3dd8b817a13b3c0b69cff386367587350be8ea48475e73",
   "@oxlint-tsgolint/darwin-arm64@npm:7.0.2001": "46fa5b830e9381d1d8d9fa25eebfe7c68503b989aed866ea8b459dbd83ee1338da37d9926f271ba635af840fadb4e06f8ca02b04fec920ef910a927098409aba",
   "@oxlint-tsgolint/darwin-x64@npm:7.0.2001": "c15f79484f8ac925f273a641490bb5dd1c59216b37ce4184763e65129c65258f5ef4a8e05f6d1071cf9826f39b96815c65e1836732b837f9b89306ffcd070f2a",
   "@oxlint-tsgolint/linux-arm64@npm:7.0.2001": "5dd3fe7183d7179ecb28d9c07666b0a4e838ec82211d4a5a4e8bf4c0c02595fb5f10cde241c61a62e77b9d11079a1bf4710413814f6f194a18abc04ffa0d1dbf",
   "@oxlint-tsgolint/linux-x64@npm:7.0.2001": "2c104f32d3d027179921bd55761ffd558e2d9291622e8ef2e8b546a55df8f0c3df2fd0824eef55731dd8b6f2efa5860931256b309fd9cc641336df735df5fd98",
   "@oxlint-tsgolint/win32-arm64@npm:7.0.2001": "38288a3c3e2d982888f676bc0791bd7a6e74bc8647f5d32f1be20355e85996fd76541150f78e8a488aebd2bc01a125f1074c8472eedf0f59f611d759c643865b",
   "@oxlint-tsgolint/win32-x64@npm:7.0.2001": "1470427e30927f1d0e465d340fce71f0f655b309bb1fda13e096dc14c38e19a7ae85ce24613ddc0dfe42c3ddfffc1bdd5f66c9dc44ba0673480ae7a3f74d418d",
-  "@oxlint/binding-android-arm-eabi@npm:1.75.0": "3e065696bd8dfde9a76e99ea9e241b90a307058d63ce255757f6d45cea4ee91d6fbbc08a7c988a0d900f6e3da4c49da49e3987184cff8814aa77f96592a105fa",
-  "@oxlint/binding-android-arm64@npm:1.75.0": "ccc0f443aace87f49430e4e65a3b449fa44f082977c30e70027df3b4fdbdab6c5ba77caec9d148a35f968db056bcf3d450f0b58f371bd0b6e173c870c8f4d324",
-  "@oxlint/binding-darwin-arm64@npm:1.75.0": "f50ed77a6515f0234bd19379db548c27bdf3314b33fcd85afd40fb1dc1d295ae149a01f00e1752ffda16d6184c86e8a93731ade890405603fd6a54bd21023044",
-  "@oxlint/binding-darwin-x64@npm:1.75.0": "c64366e77a16342bb99ed6fee14bf618e9f1f2ecaf483faf8f55831abe0f32969e04596ca462e3a488ff316969e9e3cff2959c367211a9a5c3cdca0291a933c9",
-  "@oxlint/binding-freebsd-x64@npm:1.75.0": "a37de58473b41e2dcdf3c96c88e6decdc024edf6c3de010cb39ff6efcbb215dc0489d31923e2c3b2f8f2ce9c6a860cf5c2cb83e2a4d4180cfe2ee957073c5315",
-  "@oxlint/binding-linux-arm-gnueabihf@npm:1.75.0": "f9880267f5c87a6bbdb83c4eff6e7ea92e7c34c0ccf5340faf11aafac5e3b3ce7989d9866448906c9352693132465bb626d5017f765d0b6b757105726d2ab9b5",
-  "@oxlint/binding-linux-arm-musleabihf@npm:1.75.0": "56540340b59cf830eea1062f07a67965e569588fb410efbb8e6ac1e8176d0a78b4f39e4269b79edf1d320b64c1e5f2f31687161be05fdc518858e5337d78898c",
-  "@oxlint/binding-linux-arm64-gnu@npm:1.75.0": "2852f07b80b3f5ec1fd6ecdee02f78793f63d5ae7faa1e16912332eecdbc7cd463d2fca4f110cbfdbd49573d1480186203b3e0d31c808bd92d806ee9ae7641a1",
-  "@oxlint/binding-linux-arm64-musl@npm:1.75.0": "07b4b9e315d234cd892407750ab407ddd19ea3abf8f7bf379c94e677efcccd020c8a82c7fd04d2f0a1d862961e292672651d1952e715d40f502422379270c469",
-  "@oxlint/binding-linux-ppc64-gnu@npm:1.75.0": "193246d5709c256b96fa110dec7ac5587c9fc274caff769f15cc72c7142541fa8f8e754d701e2ea779959d2522b97ec2bf688a550c00ab0795fd488124c2ca01",
-  "@oxlint/binding-linux-riscv64-gnu@npm:1.75.0": "d2b74988c8cb206e3b73fce43e194241c58b83a70c18cac338db3882fe8bd3dd4726e28dec639b068e9157ed9191ca59d75735aa6c65749a45e2ba511c543397",
-  "@oxlint/binding-linux-riscv64-musl@npm:1.75.0": "e3cf36529fc5d852793daed200f055853110fc76b5ac4d00e00a816e5ee27f494c383d90251c5ec010e26921cb9be677702fc9070202e033dafdbed903a139e9",
-  "@oxlint/binding-linux-s390x-gnu@npm:1.75.0": "27738b93f6d2f7cfb1e549802b4a94d1f4d6ee7f5dabe4da80d02e9a9e3b802a14bae7b906d5d3c6d913b290df1e3d994026a9faefc67638952d259c504c2070",
-  "@oxlint/binding-linux-x64-gnu@npm:1.75.0": "0741b17121d8fd15fac3558859a36d956af384acf635e5009a7f8471d8d870a79ab13e69421d9db3a6b54a18884dd8fd9e75b0d4092c0c1a4998f06726cb4425",
-  "@oxlint/binding-linux-x64-musl@npm:1.75.0": "1e223a3bc323fa95561a50c761c0ee59108c29c4a7413a77bba44fe5cec6a783badc28a1913ae9819a1e2976470dcb173a87106d8c0feabd9b5a6e230309a77f",
-  "@oxlint/binding-openharmony-arm64@npm:1.75.0": "a6d5079e488fb6ff3d2c14019645751870c3747a146392d081b92b8aac59c3b638cb3ad6ec378d55ba2770cbfbb18848b93d84afd9f4228143b7aab03e8edfba",
-  "@oxlint/binding-win32-arm64-msvc@npm:1.75.0": "c51f797f0bb8e61bc57d9a30b2672b740e208ab2069790e4f52e912ecb78396b98d6abaf055d540b919459c4e8088d5640f2b73ef5b1abe2b756b5d8fe0e4fe5",
-  "@oxlint/binding-win32-ia32-msvc@npm:1.75.0": "8f8e97fbb7c4387cc7e1c57b68584dbfd3a42f2783b87b2dbb3237322f3344b932ba48f607594f74d3c98e770e85f95d333be5ca4a5a79d156b4d9fad49a9265",
-  "@oxlint/binding-win32-x64-msvc@npm:1.75.0": "86b0c33ed69bbbe2ed78147adef3dc0067cb1e17591df5c4f1a214f86271192774fe9d1a890f371cec4f727212dd18e407c1bc80cc5f8f03aac420fc5b47b123",
+  "@oxlint/binding-android-arm-eabi@npm:1.81.0": "1813cb9077c3962357d58ec23688c370f89cae26ed66cb46fc9a93ff84e08c0523599f2da16c95737e1e8bd0efb43e5cdf6191ddafd092ff018e80666386a8a3",
+  "@oxlint/binding-android-arm64@npm:1.81.0": "d079167c8f150b324657bcc16ed0a067ff85bd859bab0eae403e2b8aacfaeef0bd4bb2ab0addfe4869211d81ed98a85a9feb11021a95a6e9fb7bec7c67159e84",
+  "@oxlint/binding-darwin-arm64@npm:1.81.0": "092e052fdaab03423896dbad041d8f05862acb15f2b8363ccd059be572ff7fa2788034a4ded08561370ff77acbdcac23279e7ee4ac5b4bcd9aecaace5bbb3daa",
+  "@oxlint/binding-darwin-x64@npm:1.81.0": "13625f2c297bbe0d2014bb37e485c75089bb9ac8efa8831b05990020a7eab27dcaf939862a9cba6add444fa20a83747fe7d3ac2409f398a0976205bcfdd0c427",
+  "@oxlint/binding-freebsd-x64@npm:1.81.0": "43a853bd361151ced9d168d5ebb2b5a4af0d7bb9dec8f6158af53114f7bb73abe2abc99709d2b686dea89c1d4c3f597d714991847d2e483d0661bd3516ba0fd1",
+  "@oxlint/binding-linux-arm-gnueabihf@npm:1.81.0": "37f5e1bf5166c047b5fd53cb80de3a642dd5e82b35d656680fe834c2481bbec73bcc85020125d42c0a2c1ce5f31b6111a30f3994fd0f0e5aa6419352465bae70",
+  "@oxlint/binding-linux-arm-musleabihf@npm:1.81.0": "14748e74cf1e71f611713ffd42a441ca74671a4baadcffdd310484a44343932305b094faf6cd2d9bfab9860da6cc4414dbaf423d93f2d442d271fcef3070f73a",
+  "@oxlint/binding-linux-arm64-gnu@npm:1.81.0": "c53813b0c0b3d2a615c32c9cf94b3cde23adcb554ef4d57bab063ec01aa192abc9f8073e5c8cc8f2a9904cf3a0812de7d2da14bc700be08610f16cbb08b116a1",
+  "@oxlint/binding-linux-arm64-musl@npm:1.81.0": "411405fa712bba5efff0c535ecaa4c254db5de154b37bb8c84f3686c0dbed88d3146bd640b4f3647bada368b23a2051d57e06ec00a2d1b00b1624a534da7ff5a",
+  "@oxlint/binding-linux-ppc64-gnu@npm:1.81.0": "40246456a478cb03608886e68ae49c80f605a4ea5630b1efd56e4ece31af1f6e0ceb5cce2f480f41796381068b347594e96564151d032385d7fb5b75acebedef",
+  "@oxlint/binding-linux-riscv64-gnu@npm:1.81.0": "f69234d704b3a98943ba532a3680dd51a6f64be8b3cbdb4a057574b64080d47eea523ced69e9406b3748a54b5c8cbf7805b4327ef19920d622f6d75aa4a28488",
+  "@oxlint/binding-linux-riscv64-musl@npm:1.81.0": "a9599229f10bd25d2249be65db50950799cf18ed772a8d545defa30676ebbb9ba79bffc422bb9678c0bdb688251dac6f6a1d7d2f5426b3dc17708ce607121b4b",
+  "@oxlint/binding-linux-s390x-gnu@npm:1.81.0": "b844e23fd8b0a31233814060217a1a7657006c87a431f3f60957f15b5c85494e4926bbdad41bcc75b6136bed0c589173657cb63cd0b94deda214c5a5df280be1",
+  "@oxlint/binding-linux-x64-gnu@npm:1.81.0": "f9a9eff717b5f2638c6b28d71a21e6f2bc50d1b2708a23a67b6ad20a98ee3189b40b68235eb03f97a18d44c931730504074b03530f84e713abd97cf44fff5412",
+  "@oxlint/binding-linux-x64-musl@npm:1.81.0": "823d8e4212fef7b84d807c9df09d25fccaffc65778ab5c4c93f0af131a0f6b6551a1a8c684e896742048ed1e9f37fc30d78bbb6c94d97063e69baefd7a3af21f",
+  "@oxlint/binding-openharmony-arm64@npm:1.81.0": "d233a6525012163ef7e7bb293ec210816015a8e04cecf723e955db0ab7394be3a16178aec2801a2992982e8ed2174dd6167b215f753f2dab8064c0f3ed50afc8",
+  "@oxlint/binding-win32-arm64-msvc@npm:1.81.0": "8070d998bbb9470ad8a65c729a353a7a00d470d4d04e761f6a15a1b84aecb02be5a3aad231aa08b96e720edbf0f5d241554b061ebd9f6e7b1bbe69fb4c367c06",
+  "@oxlint/binding-win32-ia32-msvc@npm:1.81.0": "ad6905b544f89de550cacb45857a4d6d0ccb769f0a24b83091ba53189c72531e0d3c9dc6a266a5c89e7368a95193cad9d703315c6f8fc4ccb89e8dfd8f0c711b",
+  "@oxlint/binding-win32-x64-msvc@npm:1.81.0": "dd41cbaee3def7a379d950cc48362e7c2b31d68607d1f62af5f7b61450c95bd5d39b0f9e548c5af0d20d7ac81dc2581f2f70a3fc1eaad501af1ba845274e0e61",
   "@rolldown/binding-android-arm64@npm:1.1.5": "c94d067b3c923a79e59334cbdf0ee6ab67257beb4357619fd6366233fe5e8ef2764b298824209cacc0a42084ded1a76e19c9cf64bd8c7896e38066c2dc586b22",
   "@rolldown/binding-darwin-arm64@npm:1.1.5": "f397d75fe0a37c4c2f6251002e5d569119b2f5d3e103a65263c58d8c1565952a4f024cafa1847dc57e59a4b0adfca00124660e6bc1782c3f239d0c7f9bb993af",
   "@rolldown/binding-darwin-x64@npm:1.1.5": "86b35e4c3f66677bf27f7c122cae56620b2f738c4e25790094b6887e0d516f26633583198741269374f516ca9b1a677b1ab2ff5d1ba1af7b422a5c37c4e5c548",
diff --git a/pkgs/by-name/ou/outline/package.nix b/pkgs/by-name/ou/outline/package.nix
index 37e6d16ad05f..d34c69959652 100644
--- a/pkgs/by-name/ou/outline/package.nix
+++ b/pkgs/by-name/ou/outline/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "outline";
-  version = "1.10.0";
+  version = "1.10.1";
 
   src = fetchFromGitHub {
     owner = "outline";
     repo = "outline";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-2uKfO2vUSDEOmoLPpKUQBzeU1co8JqsDr59YvUvi2qo=";
+    hash = "sha256-IKkk9jerGkSEJXl5DU/Lel/7BUjmW4VFLCfC6zIxWhk=";
   };
 
   patches = [
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   offlineCache = yarn-berry_4.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes patches;
-    hash = "sha256-YvB0vcbaqN8xF2KVl/vkSSMqOpSfikh2z+miw8SeWqw=";
+    hash = "sha256-QRdoS5fpbr9eYFAYgoH2s8Lsu8FYppNrKcAFBhWrbV0=";
   };
 
   buildPhase = ''

From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] actual-server: 26.11.0 -> 26.12.0
Date: Tue, 01 Dec 2026 19:30:01 +0000
Message-ID: <596229.patch.41dc3251712f@nixpkgs.nixlore.dev>
In-Reply-To: <596229@nixpkgs.nixlore.dev>
References: <596229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596229/commits/41dc3251712f24c8fb49b2535689099b0e111de3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/actualbudget/actual/compare/v26.11.0...v26.12.0

Changelog: https://actualbudget.org/blog/release-26.12.0/
---
 .../ac/actual-server/missing-hashes.json      | 54 +++++++++----------
 pkgs/by-name/ac/actual-server/package.nix     | 13 +++--
 2 files changed, 33 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/ac/actual-server/missing-hashes.json b/pkgs/by-name/ac/actual-server/missing-hashes.json
index 4d303533cd65..d77c24c392c4 100644
--- a/pkgs/by-name/ac/actual-server/missing-hashes.json
+++ b/pkgs/by-name/ac/actual-server/missing-hashes.json
@@ -161,31 +161,25 @@
   "@oxfmt/binding-win32-arm64-msvc@npm:0.73.0": "e29d1a2272fadb31b921eda1cd1de4a6d443e7efe8008a7d78743bcb551798ad60853939c3bb18fae63528eb6958fedab1ef9852c7dfb5bdfdfa98832190672f",
   "@oxfmt/binding-win32-ia32-msvc@npm:0.73.0": "83647467fb8f98bc7b2a6ee95ee631fbef44abd6a2d64f71f0040f3b4c1447f7d299bfdf2cdfe0f9f9b4911e630feab1d171c673e3a52aa240189397ee6d935e",
   "@oxfmt/binding-win32-x64-msvc@npm:0.73.0": "8f5aac3dec3f65891ec388a1411130859ea2ea195cbc6238e04d8425375e5a7523acca3f882e06b4939d29cd4ebcdf860c42fb910ca7c604f49f4b57b348d94d",
-  "@oxlint-tsgolint/darwin-arm64@npm:7.0.2004": "07796685f37bff273e14be57748c040ea37339eed9715884bbf3572555ac658ca38c7f252c1dfefe68a6bcc0f7de2603cc01c3a9cfe187fdf54e00c2723cc352",
-  "@oxlint-tsgolint/darwin-x64@npm:7.0.2004": "6d788b09b1d86cd1e1c981ceaaaad343b71cb2d43c8afef0a7ca0fd60902c141f8117be22602787971463883c3eb36a6963a56f2f70b9980c84ec5170f545b67",
-  "@oxlint-tsgolint/linux-arm64@npm:7.0.2004": "0e8ffd9dff6b01da37b979654ea17809a017fd35165856fb9eace9909f498a93c1c6e25d5474f05af1376c531044face0cb2bd9977b337e81ec69b7f1e5b07c0",
-  "@oxlint-tsgolint/linux-x64@npm:7.0.2004": "643f22e98b2d9b2071161e412791476d76af6f92bbd1eba6e3d5019a866634d2336b5c432fe7d7f62fbc9b36dd200b5a7d45725394e43b736461bad2ca6e3cdb",
-  "@oxlint-tsgolint/win32-arm64@npm:7.0.2004": "babdcf53fe652cf26f2e6ff8a257e2e896d0d2296a167f9d0ce8e88ff25adf1589781caadae5254e4356974b80af0549858a26c57afc0b0c967bfaf0c11135ec",
-  "@oxlint-tsgolint/win32-x64@npm:7.0.2004": "c1f58e3b1ae38de0c24d69c2b9cefeb02769350436be77ff7906677ede2ada54b2215980b516252b18b2fbe8cf3875c9c06eec98899d4d21202b093ca9dfa58b",
-  "@oxlint/binding-android-arm-eabi@npm:1.88.0": "c6d43c663d2b3c6fdafdf78097f071192109b44844c9aec597f7b89224d547217e3fae571ce602ddc2310d2133bb3f5bd7afa0db17806f2b5b8440fc98aedb9d",
-  "@oxlint/binding-android-arm64@npm:1.88.0": "01c83421daf605f69642260ff68a74642baebb1fcd476a661e90827183a32d116485157d9397742d30743815fa60487460ca1d813ae003149a06b70c10656318",
-  "@oxlint/binding-darwin-arm64@npm:1.88.0": "8a9c2e9e0daef7cbba748ed204edce69870f7bd6c953aa81665e710c842c9d9b9187b7d1fb5da6ccd789c7eac9a4e2aa74109f8135e9ecff8d3f7978202ce6c4",
-  "@oxlint/binding-darwin-x64@npm:1.88.0": "64542d081235aa244270e68338fa025c5dc5b3ef910f59457bfff3e9a93d5afd3c5ad212c2af84f2807feaf1c1892f5555ccdbd7a139c7f4124bc4942ec16948",
-  "@oxlint/binding-freebsd-x64@npm:1.88.0": "51c9a89393b15db5e2eaa37de992ecd1bf7a9c0fff3ee5db813df6c1d3cee550b99d8a3af1f91e22de51ea707fcd72a4ae2c71e63ffd31a355d7e84961e6f975",
-  "@oxlint/binding-linux-arm-gnueabihf@npm:1.88.0": "c94d41cd954b6474593c87d61f912279f47e8c537b9f79883a9b1258d838ba8ba115970002c3392492b1c27ff80f0713ed03845c9cae5066640fa055c8eed395",
-  "@oxlint/binding-linux-arm-musleabihf@npm:1.88.0": "94e284a974751716ba15117b0f7279b45cc3ad750cee8c0fc974e716e079823222c0bd12e546a50326aecfbf41c9c30f567bda5c98a7abfb26837997e6c5dcc1",
-  "@oxlint/binding-linux-arm64-gnu@npm:1.88.0": "26293bd55faea8a124975340d98738590705e5bc395d4e3239ac31a2c6dff48894f8985dbdb29e5b83aa39865f2e5ce073ddc5efeedb22217f6ab6a1d90a3c73",
-  "@oxlint/binding-linux-arm64-musl@npm:1.88.0": "0bb8990f8a8153ef2d395c0cb321e9d34f0eb24bca5718099d87976dff08f5cb49bad3edae070ec3e80aeec3b0941c331f1620e7b752492325f013560665d9a2",
-  "@oxlint/binding-linux-ppc64-gnu@npm:1.88.0": "940df95d767002e4908b53b94bb0ffffde91318f28372a3496667db9b2c5023fc7b3022d3d41890bd1f0cb6c35a9ab946ff7da5ae602a66c38da74c4ec6c8de4",
-  "@oxlint/binding-linux-riscv64-gnu@npm:1.88.0": "b2fed87cea9b3ed5789af59a69aa78227b24b7e65940bb14fec7b21a5dcaacb2a91cde9230885cd09dbf9210da8e596c71d5b99789935817a13fcf21ed0340c8",
-  "@oxlint/binding-linux-riscv64-musl@npm:1.88.0": "6b8e300937ffc695125633fdc60b453333a4df3f34fe002f712365c0d59d93aa214ea4e0515d99fe36bd715a13e190a23bca0b0df6d4e31b8758fc3de5e960a0",
-  "@oxlint/binding-linux-s390x-gnu@npm:1.88.0": "5e18c0f9a22a55b2752770ff8d0a98dc9874883963ab4684f3415e1d3407e69da4086ba0c2a2275c8e0c3979539b22b97050277f6bb5075e147d94a85d6234d9",
-  "@oxlint/binding-linux-x64-gnu@npm:1.88.0": "c132d812904694785642851d1bc4cb821f6d7b51026b3c31fc784ad2642db0e1936ef161e83f11a042406f8965ea6fb98f86e73c61252910d079dbb1420777e3",
-  "@oxlint/binding-linux-x64-musl@npm:1.88.0": "6461eea8071533e2a46bed865865b3248febd4c1653c0ce1f29863bacf697e8538e6f4e5ad156ba06dc3d07b91427b32e36590f4f4c88e3ec2069fd6479a1f33",
-  "@oxlint/binding-openharmony-arm64@npm:1.88.0": "62bdaff858546f702a3c374807d7a3a778c1b632f6068a67f10ff176fe58558ec921fa809d1bd5b7ae92a64c9bd9576d2c7d5a4a0c2e484912145bab4eadf9e7",
-  "@oxlint/binding-win32-arm64-msvc@npm:1.88.0": "2c2bcdbc1ca727eba334e9a3a1fb004fafbd910e779050028e622de9d2c22d5fc22955e9c0de3cb353429b4fec3fb24ea5c5d57b36c7e12c6e30b1dca5c815de",
-  "@oxlint/binding-win32-ia32-msvc@npm:1.88.0": "949daf03d88ad35385c7ac87b9c2ba96b16efe504ff3f252c870c871b7b8e961cebe1bba6370c8154d839a39fcac019268283fef1456c5ee6a2842b7038dcddb",
-  "@oxlint/binding-win32-x64-msvc@npm:1.88.0": "2beeedf97430c788ca87ef419bd3b77692411335c249ecabfe9e228974abb23d691444e667bc5b529ef06f2d10f7356c95160acc59722eb58626ac9960a86a21",
+  "@oxlint/binding-android-arm-eabi@npm:1.94.0": "d91f36228feea7688b5050f2ae388cab1742970e8252c589b04c234ced5a55f3894f59bcef77162f593808a74476f838b2f66ddef5c66dd6f6022a7cc061d220",
+  "@oxlint/binding-android-arm64@npm:1.94.0": "c9834b7b0faf737d71ffa510ab07bbb845f59034b52e22686acefb6de01fb280297994e95a4eb0dd43d7297b7b3429bb591a8a579dff945a3803dab82b60bc48",
+  "@oxlint/binding-darwin-arm64@npm:1.94.0": "81be62ca58e08b5506076369e7ed50381eba4198b8b6761415e876f739fbc5392ef32dbb7f75e50b7b3948cf596baa4becd11ff69e566038ce811fe7eb27f83c",
+  "@oxlint/binding-darwin-x64@npm:1.94.0": "7640502b9305ecf5a3dd5a8d4d7d6ff96d765eaeaabcee089bbd2e177644f25836c1f55b6da358e7ae6e6bc97a261076a44831320411d83278a90aaaeedbf81b",
+  "@oxlint/binding-freebsd-x64@npm:1.94.0": "9706845c55b06be965b25d0475bf8768ec38ecdd1ceddd9173a73035260256a5c2fd4017ab1a3642e2c85b22c763292df9223ffe41e65dd5634fa286e3847767",
+  "@oxlint/binding-linux-arm-gnueabihf@npm:1.94.0": "d5cd95184a7c566f6532672edb42ec16680888612f879996167330c63cbff5a3bf505cbfcd6b331acbc4bdd5850626da907dc3c276023c865748341be30e64fc",
+  "@oxlint/binding-linux-arm-musleabihf@npm:1.94.0": "75ff505b4d4ea2a4bb53531929a3820df5e0f9dbbef5fcf043f3c2d2ba352c7e880e48527444bc818826613599d28be2dbf2ca76ad0983b6076b33e0a1fd0b94",
+  "@oxlint/binding-linux-arm64-gnu@npm:1.94.0": "c57d6c89447acd4735495af37d08f513b718214de658ffd9c4b8adf0a5ec43a86d1eb4f7dbdc6920214a307aece69af87119fa2f8d87977eff2c086aecad2513",
+  "@oxlint/binding-linux-arm64-musl@npm:1.94.0": "7acfdc43295b1ac8cc92dc2ed7e347767ca876bf311477f86f885292f3b7854f8a8533e294f804fad6024da28eaa8942794f90692e6ff8fa2d4cf65587538057",
+  "@oxlint/binding-linux-ppc64-gnu@npm:1.94.0": "01897214793ea3b21a547ee54021f38d2108536d5f0fce923f4d99193bbac7ee7bf2756586af45fdafe73215d3df33ef4b457976b5ba1a6e76f7262b7539b0f4",
+  "@oxlint/binding-linux-riscv64-gnu@npm:1.94.0": "f519077d4a3a32f8945023d550561b44d850e3afc9b986e5f4691dd49343fea6e6f2d9f41767265f235057b43f93a8a53e23007487fa6cfbb7cac91dce7937e2",
+  "@oxlint/binding-linux-riscv64-musl@npm:1.94.0": "8dbe98471f88752d9e3444f27dbb0fa731a4c54761a11292e910310092302490ad17a8e52c3db48318ee3a3ea4721596d64598572de7f69970fbf69d2ac2fec9",
+  "@oxlint/binding-linux-s390x-gnu@npm:1.94.0": "5827aad694d1233c708d07f8938d3d84697b0bd90db9e5a726c732a7cb44a8c52575417a4e7e4e8517f73f05363d2ee560764659e1fb3a4539cac7b2c26bc125",
+  "@oxlint/binding-linux-x64-gnu@npm:1.94.0": "0f022f133bb8223404e51fdaa2fef006a8c0972193e962b0ebbd87c62736906eb97f6796127d0c4b3c0d79f3897196da9e2207df245ba03a749ce86d332ca93a",
+  "@oxlint/binding-linux-x64-musl@npm:1.94.0": "9631d028e852b5d9bbc206900bc1c8b17b32ad479470569d37288f30f989d796333904054a4ba764c7d63c0b2f3bffc4406c5bd0665fbc9263893ab3b4ccde53",
+  "@oxlint/binding-openharmony-arm64@npm:1.94.0": "f55f541f4cd0281140190a174314fbfd270bf58ce61ef7aaba462cfeccb80900398471cbd7326000cfc90db540c991d9da2ebf544de9fca6ca7d2791b36de207",
+  "@oxlint/binding-win32-arm64-msvc@npm:1.94.0": "eefcb82e33c630e0348ce585d1de810de5d79cc63b193ace5d371db3ca012ef79080b486a72dacebeda59c57a5d0b0202b636b5e011cae8595524f47eae61c71",
+  "@oxlint/binding-win32-ia32-msvc@npm:1.94.0": "074ad0e3a2fd2f4f2cb70b62a2882e3343751771d47fe15ee4f3a6733ade1724c99215e671e86b2cb81b2042f425daa7e53a81a566667a9151ae571a7ed36749",
+  "@oxlint/binding-win32-x64-msvc@npm:1.94.0": "aef0c30fd6a4333ab218287d7fff0a8075bfa14f7a04f8c20930aa528a04258fd3959e16942926f185f4a05df4217a6dc576462557e377f7d51f1119e9b987e5",
   "@parcel/watcher-android-arm64@npm:2.5.1": "e9c94ede3bd5c5d999d117d22ac8032a17f8ebc72db3eff04ccb2b4e6718db19f24bf29a66a610e03f4ee95e2cd7b2d30c15b1845eb897b971fec75dbdd76141",
   "@parcel/watcher-darwin-arm64@npm:2.5.1": "0cab55a55c128ac5742388fc8dbfeb9877018509943801ce8a52b57bb6dca24189d025d38684b1e482cb7816368a52c6434dfe45d3997e2fd2509276f48774ea",
   "@parcel/watcher-darwin-x64@npm:2.5.1": "bf07b8ca9a435fb885fb0ca6565204d2f2098d7f632faf26a6478bb39f538c73b50afca17c193dc189a80a864d85e40f924ec7f21a0e7ad7d0de6f97f7154134",
@@ -239,6 +233,14 @@
   "@rollup/rollup-win32-ia32-msvc@npm:4.61.1": "b74b7dce07f245137416d6cd90eec78e3bb6302d43e80cf970ec2193feccb729ce507f2120607d9696348a81cb704834396de62b13121b047e05b414bd4a55c9",
   "@rollup/rollup-win32-x64-gnu@npm:4.61.1": "b4313203bf739d6ad57ae9af9a339ad05b5e5419c26a935d66526e557e6203befe280e68e3b81adf817b923bc40133486ebcf092f5668a4ee05c1835c3a58a86",
   "@rollup/rollup-win32-x64-msvc@npm:4.61.1": "66cbe576533a7702b0ce88d0191980a631293d0a9f4a722a7e8d3df1efbd80a63a7a68fa512f4067a7685da075bd85af157b07c4108671a969e8d566662a64e2",
+  "@tsrs/darwin-arm64@npm:7.1.0-beta.tsrs3": "513aa95f7eda01d4a163a768c21a2e8156f7350573526c97c6dee906408fe6d3b4561554ed1015337606debd656c6c3197635c562655ab11ccb1d68bf594e141",
+  "@tsrs/darwin-x64@npm:7.1.0-beta.tsrs3": "bf835f9e9f89eb3e80336843b182e6cc0bcdc8770fbd4127572b54edab6f2e74d8b50631dec64d390e3874ca94f096634b8277563f9e41f1e29f8dead2d09f54",
+  "@tsrs/linux-arm64-gnu@npm:7.1.0-beta.tsrs3": "03c368badd2a5941557e39178db5c563c838c70c40bced789c97beb60f3b0bc1cbdda2add43dfb71a5aadd5b0fc90b88094895ea159c89d9c4340318de5eeb47",
+  "@tsrs/linux-arm64-musl@npm:7.1.0-beta.tsrs3": "5f92e5818c541f70a21b45cb40707b0ff7e07cef3b843203eedfda24a335976f153506d5bc4bad5c32342c41d35fe3b67faebc700f2c8357f40f56cf362a2d36",
+  "@tsrs/linux-x64-gnu@npm:7.1.0-beta.tsrs3": "55de62d0967046c97a621577dbd9fcb91517ae1c33a7c04d80b444319715df85737bae4f06dec06605cfc7e3a074de61e8fe6d2addb33d69978dc94e7b3f80db",
+  "@tsrs/linux-x64-musl@npm:7.1.0-beta.tsrs3": "52755cab98a289096f5e825fa13b0f695c6cf64fc762572d60c1a50ebe3587e892040d5ab912f03cbf26077b8e9567240a73358e7f740207695d99fdad7e6af0",
+  "@tsrs/win32-arm64@npm:7.1.0-beta.tsrs3": "1fbcc70e68990b8206857deb3bf34f5abe3fd1084f7a56d25e83ae3031a9374db2fd5ffabaac0d50b1459c5fea6488d0b8c01b7e13e4d782523dc78f0cd1cae1",
+  "@tsrs/win32-x64@npm:7.1.0-beta.tsrs3": "86071e0bbc3496b2c576e5e3ad94732d065946c74f5156fec352339354218b6610908ab659208226f8c659bbaf750e8829e23cd50e894966e3d11735e3ca443a",
   "@typescript/native-preview-darwin-arm64@npm:7.0.0-dev.20260421.2": "12273bab953bbacf429e4895db7ac5e40b05f3e1511b7053119eafad99af9241f893e975e29735403f7247a4a1a22f56a5eca0d84ec300dc705c77ebc4292b61",
   "@typescript/native-preview-darwin-x64@npm:7.0.0-dev.20260421.2": "711451bef67dbe18e0a7fdfd5915f74935d76c8d22ac1f0bc74df55af66d6a782f7b91f3cdc7ff4773f02c5c84fbd3c79061e3888707735089d45148dc262910",
   "@typescript/native-preview-linux-arm64@npm:7.0.0-dev.20260421.2": "b1ffbf30be075be6cf8ed9da314326ca4050a31ed33fde3daa90fddc37518d62695abbbc1b1f212cbf160c22fff760fa2ee9b447a16fe6e14fcf36329df9bad5",
@@ -246,14 +248,12 @@
   "@typescript/native-preview-linux-x64@npm:7.0.0-dev.20260421.2": "73a130ffe78755e48254d12d82399a5c479998142e98273d4edda8f10806ac31a4e52ea4ee61dd52999930545b93471e8620746f8552ea275b2a2f32b1cf4c8e",
   "@typescript/native-preview-win32-arm64@npm:7.0.0-dev.20260421.2": "903319a110c6348185aaa508db50d48ce0c981c5a745cbc57c36271caf6f3b37b7a577e549594edd1b185cd45f7bb50c7c98ac1bbea7f800bfef5dbd6d3d42bf",
   "@typescript/native-preview-win32-x64@npm:7.0.0-dev.20260421.2": "a46bf36e4df25ac9bf60a39b4a4953d4cc43ec40c55bd1de9bb088ee4622d53955b39c07c8ed16b21c4bf841f22f997e17d9af50a376fd3c0349cf36e3857dfc",
-  "dmg-license@npm:1.0.11": "36c0a7b030801b91216affa9b2bb00caa345b2327f298accb2263a80a0320ca305f90b99da68007d187c830c543410d58a0a2bbc229e8d169b0e1d1652ff42aa",
   "glob-hasher-darwin-arm64@npm:1.4.2": "1abc74c6f6c6251b8bea6e412090eff4e4918f3489a371971840ee81534344b9f9e62a610efb98157970fc46561161bf23382c8572578da98a7e884d6fb6853e",
   "glob-hasher-darwin-x64@npm:1.4.2": "44110045f0b2e0b3abaf4f70f917a3c57b9b0c6ee56e5d02932e1772cc63a36b066fb3bc1e6a275c40978b3b2d2ad62752e899bcd966930d4df8884b1d554764",
   "glob-hasher-linux-arm64-gnu@npm:1.4.2": "095332b8a296d3bf2402451d18594a6be0cc0e921ea0e928a49c9678db61bc849a223c80ebd7ba11fb81a491218d994fb9ddab7ee838810b8321dfd9b24b9505",
   "glob-hasher-linux-x64-gnu@npm:1.4.2": "3c4a12ba68d400ab6a4552793530a631e0a1d5e089202d93cd561e967f2e0c6d1a18bae0ef7c571c2d4b40d6ba56c4573277ba1c37dc351efc582fa88703986b",
   "glob-hasher-win32-arm64-msvc@npm:1.4.2": "809cd80c3e3e6e7bb82e2fc2ba917ce3ca91287a83faaa7b63cf0a1fcb14c228e974baffb731fa82c34dd8a9236622ab2b5238e21b62f8b0267adaa2da7b4de6",
   "glob-hasher-win32-x64-msvc@npm:1.4.2": "1ab2a78b788b21754f656cae706fa2e1db34185ffef79a6b85d3f24e169bc01e1faadc6a2588eef5fde5a1fe6ced68acfb815c7b03024c0a746e7c5631b0959e",
-  "iconv-corefoundation@npm:1.1.7": "0189733ef51a9f481379202cb1919f2677efc44aa014ba662a6fd99e47993e350eab0ff724ed18cda8011c9b78c4702b2d374f732955f1def3fd2a14a29d25c0",
   "lightningcss-android-arm64@npm:1.33.0": "7baae810ecdacd21d342a7d9d19092642105393bc6eb900c765abfa30b6748633b95ff946a87c4a0da9b930f984361270cf6b4fa31bfcaa1642601fe98d00180",
   "lightningcss-darwin-arm64@npm:1.33.0": "ebb96f2a2bfcb9ced6d0540f1311db375380b7ef6cff58168fff1ed2dbf82037e3bc3f3cb7b726c7f2e0b7ca24ad18ee3fac13f9184ba6b9fcfb4a394f6375d6",
   "lightningcss-darwin-x64@npm:1.33.0": "824c7c6c56b0566b3f0b7629d0979f8e8d436ca6c6ce60072015901c28cdcd7edb6e2b59ab1806f3331c2874c1d5bc8919a81076bff80ba9676fb58b03b394fe",
diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
index d57251cc172c..d6b43351647f 100644
--- a/pkgs/by-name/ac/actual-server/package.nix
+++ b/pkgs/by-name/ac/actual-server/package.nix
@@ -6,22 +6,21 @@
   git,
   jq,
   makeBinaryWrapper,
-  nodejs_24,
+  nodejs,
   python3,
   xcbuild,
   yarn-berry_4,
   nixosTests,
 }:
 let
-  nodejs = nodejs_24;
   yarn-berry = yarn-berry_4.override { inherit nodejs; };
-  version = "26.11.0";
+  version = "26.12.0";
   src = fetchFromGitHub {
     name = "actualbudget-actual-source";
     owner = "actualbudget";
     repo = "actual";
     tag = "v${version}";
-    hash = "sha256-AjboUgo74ivnQL8BN72Iko9x+9FsggEXmzWar+Qy/vk=";
+    hash = "sha256-XOeHC5bw/Whwr8+l+GvbmjG++vnw0bsju1fmoGVhBUg=";
   };
   translations = fetchFromGitHub {
     name = "actualbudget-translations-source";
@@ -29,8 +28,8 @@ let
     repo = "translations";
     # Note to updaters: this repo is not tagged, so just update this to the Git
     # tip at the time the update is performed.
-    rev = "1061ae505e0c0dd6a1a6e1309b0084270136236e";
-    hash = "sha256-OH90MVqeiwyoUsbiRVp1q7osao3VIaA3tu1k24/cYvY=";
+    rev = "c3963706369c06cfa56af11f45dcd8e55d411571";
+    hash = "sha256-kZt7wdSIEH8X7aMvaCn7MtAkTD6LUGXn19GliuCT0vs=";
   };
 
 in
@@ -112,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
   missingHashes = ./missing-hashes.json;
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-fPL9qx4Y0nW7JhlhyA8P+3qNOE4cVWRgziA0Cs8fIEA=";
+    hash = "sha256-97qsKL3YIPN5x1+ncNAjPjk46MbK6OC6SS6wF3k804M=";
   };
 
   pname = "actual-server";

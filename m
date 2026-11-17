From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgadmin4: 9.18 -> 9.19
Date: Tue, 17 Nov 2026 17:29:55 +0000
Message-ID: <589594.patch.8a5126178878@nixpkgs.nixlore.dev>
In-Reply-To: <589594@nixpkgs.nixlore.dev>
References: <589594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589594/commits/8a5126178878fe38ae6bdb76fa6d0b749611cd39
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/pg/pgadmin4/missing-hashes.json | 50 ++++++++++----------
 pkgs/by-name/pg/pgadmin4/package.nix         |  7 ++-
 2 files changed, 28 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/pg/pgadmin4/missing-hashes.json b/pkgs/by-name/pg/pgadmin4/missing-hashes.json
index cc679eff65a3..20a1600e3430 100644
--- a/pkgs/by-name/pg/pgadmin4/missing-hashes.json
+++ b/pkgs/by-name/pg/pgadmin4/missing-hashes.json
@@ -1,29 +1,29 @@
 {
-  "@img/sharp-darwin-arm64@npm:0.35.4": "52c77ee47d7d6c32887e2f08d97a961c566971a34a25b5aecb30868cfecb1c18afbe3b8bd72e3a3935d985a4825b9cfac6632c8b53296925c67a571e175bb47c",
-  "@img/sharp-darwin-x64@npm:0.35.4": "108f9ed0b6b868a5fe508d6f845d025d99616ceadb514a05847257d0375c0cf7d533b8098173268ba09ec23d7d99c345c150926f988d7a06af7fbc3d535b3be5",
-  "@img/sharp-freebsd-wasm32@npm:0.35.4": "8e651dbae22298d1ae5cb9374e741ddc6f792f06712cff691a9242722baa338a52b2aa4d12b07d17e0cd108b5ddc0a5abe70d547b4cd6523f499a12ad019a2d4",
-  "@img/sharp-libvips-darwin-arm64@npm:1.3.3": "1738d859a9687a08f97b1bc6b6be243480bb4db206e21a0887e5370b82b5d87b9f84c74aae42eb5f8098594fc8ece81e484407beac2cdd43b8b99ddae0f9eadc",
-  "@img/sharp-libvips-darwin-x64@npm:1.3.3": "3f0b3afc919af1af195238690d7e15ce3887466ebaf1b03ffacd9bf3a65e5800ef9c81df920d44e9ff8a96e83d7e5a3a15a60659c503bc5eb26172a60f104f6d",
-  "@img/sharp-libvips-linux-arm64@npm:1.3.3": "54228100deec5c4b3ddf387bbffa6a0c2effe58ba0f11a818c46bd42969f451e8052b795cfda69b62165d5e84b58497d13ff740e5f6be9f04631ba306ec0641d",
-  "@img/sharp-libvips-linux-arm@npm:1.3.3": "e4befa02edfc5cb23eddc2694d9f93d7404accb525d28efca894dbd4b8507b1d3f33bc8b4f5b2b1b9440753140c38834521e2535e4d564bcaa546cac32ffc97b",
-  "@img/sharp-libvips-linux-ppc64@npm:1.3.3": "6553230fe68dccd4d130c5bc99fc3252e0cd3f6ae3738344d5e2a145c68cdbd381695f9e87bc2f6398a8fc02b7f0230010da62a3eca3a2c21713f0d0ed8772d2",
-  "@img/sharp-libvips-linux-riscv64@npm:1.3.3": "86e30f593f9d47407944f6f328d7a9db93dd2f5e7702b4395a9a86e145a8ab1fdc11593e80f69fbc4ebdd5b6f1e18b4973888d2d7f26ead3d75b7a80df39dcda",
-  "@img/sharp-libvips-linux-s390x@npm:1.3.3": "e50b60b5fbb0200ee2acc3dfcd83b0b02b4875f4a4ec793e1ae18180d7860c2210dde6a97d105c92606bbc25c27c46e94584cb64643ad8c107251bb8eb784fba",
-  "@img/sharp-libvips-linux-x64@npm:1.3.3": "28e96619467d9f6ab252a952abc0bcd3522ac3af37d29a090f548cfb4cfc7c4efb1a62a1018e07c65fcdb149ca56efda5ec65cf99ad018afd20caaef55684665",
-  "@img/sharp-libvips-linuxmusl-arm64@npm:1.3.3": "30c27cbfd2e67ece98b715dfd79d8ba62cb56de9673acb18f5cb8b91310479d873faf3d051c58e3d481ce23d54a64721e1141bbd57ca028d3a4dc8dca3505bb2",
-  "@img/sharp-libvips-linuxmusl-x64@npm:1.3.3": "591ac01c579666462391709d78661be3b39ffa502bbebf9f4d7781ce8f1685aec9d2663ea60ef1c46f4f9be040580967d7d1132ea1d5ee700122251bf8d6c4e3",
-  "@img/sharp-linux-arm64@npm:0.35.4": "dad40c7ed953db7852b4e133bd22c2d9fee6503b293a14ee944a4a76e7d5545d7753d1e2f310411ab909f8a01d8c47528c689271ee03bd038b1ff6d7de24c9ac",
-  "@img/sharp-linux-arm@npm:0.35.4": "0c60e583a494aee3f89c6b8962fa34f3f676261ae374989d6a743fff14e180a4c7003b1efd03086e96a33233daedbecea7eba34b3c094a450a5da82cd8c8aec3",
-  "@img/sharp-linux-ppc64@npm:0.35.4": "cfad9a381e33f7f77433313b1fc23e115c730704f6c1eb647665910097a804b0e2987e9ed8d8a98feed1ef152b5a1b9be3e3d26624ea7797ae8731815885a77d",
-  "@img/sharp-linux-riscv64@npm:0.35.4": "2483dae438bf234cee177aff840d9b3b5e7c5bde965c8dd23b2e730a9b9360c6498d9f3788707e0cd377f3f92fabe0588d1b8baf17035d5f0eb77b7542a56ba4",
-  "@img/sharp-linux-s390x@npm:0.35.4": "861d928ac80165a050c6044cb1cac2559c3e920e026cce0f794f1854c6fea665f5b5288aafea4afe204aec5fab33d91d1f59374259cbd04d4dc293853aa288f7",
-  "@img/sharp-linux-x64@npm:0.35.4": "ca5bfa4d7f7026e8e53bfbbb1755986814f06197ed2a1c8fd42641703e34d2468f666b3b88c75fe92f0177ae1710855b057cbd8c678622afc4a6a2773a524182",
-  "@img/sharp-linuxmusl-arm64@npm:0.35.4": "9bf961863816392afbb12563622329cd5ad9d1cc5c23d2a6b33beefda2d3c509ae494792b3cc2b9d66890715bc2d74e12a39b2ce52a04d7784b9a62710b46ff0",
-  "@img/sharp-linuxmusl-x64@npm:0.35.4": "02e5735d7c8c3fe3db1b48f484bec2f9e28d1de3cb33a9181a4bba4929c1069820bb7df8a7fdab6e6d801130394ff2bd91738cb8b6e21197c81c4480cc60f8a5",
-  "@img/sharp-webcontainers-wasm32@npm:0.35.4": "6a0f6c1ec2f1959ba87984555865466658f6c2dda5dbc5a5ec5bfe78e4d414c63dfe57dc037bed28b3099483851203cf2e2587fa402605aeb3e9fbb444f6f3e8",
-  "@img/sharp-win32-arm64@npm:0.35.4": "654c9077ede4fb9d257a0bcc4ad2c6c0b2460841aae73836582f95e3f8b76574765f6de5f724bbce681337f13d10d5de03a78d8a4a47825842f86dbfc3d72068",
-  "@img/sharp-win32-ia32@npm:0.35.4": "47189f310b171978aec60755a74cfef40b024721aeff69a04a56725eab700da7315ffbc1907cda020301423d6a4216ff2ec26fbb3344f8ff1983e12ddd29cd65",
-  "@img/sharp-win32-x64@npm:0.35.4": "234bc313e9778973a0dc1c3e848299f55e7ca05d3ec609335f10a5cee977a070ee2c8f7201abe0279b58c601fb5fc00dd946f0581994e7a6655c067723f71df9",
+  "@img/sharp-darwin-arm64@npm:0.35.5": "1c630af735a96c4169d151f732a4388a3c3ec39a995923281860c0e686a97c27d823a36857438abe502871bd93dd6388acae51e1a97be84a2d0b15d62ceb7d3e",
+  "@img/sharp-darwin-x64@npm:0.35.5": "21e707df0259a82bd041a9fc3f9670af61d9519624822eb3610ad831b1b73993c6f33119b83ce410753f8057266129929f0c61b80d1cb0ab4536b243bf542f84",
+  "@img/sharp-freebsd-wasm32@npm:0.35.5": "94f1b15f0eedea6be5321a622065928218a44357a13fb9fbe476d218cf47f1c38c54ffaf0aca56fd7aa78e78fc8f76a2ceb9039287a3ec4e5378c016bae9c595",
+  "@img/sharp-libvips-darwin-arm64@npm:1.3.4": "b3064cae2136907da8822536163862d270505891cc7387eafd0daabdb9215139a9b85efe367b43dbcd698ca2ed67337fdb3a49a251fa32d167e1b4e97486e12b",
+  "@img/sharp-libvips-darwin-x64@npm:1.3.4": "05bc332aa2005702a16239c2f0582fce594ee2e5dfd0447e26d50acac42649c94cd47abe1af72ec5a43384ec8e60c7979894efcc2b04a6cc6d88eb6d3d670fce",
+  "@img/sharp-libvips-linux-arm64@npm:1.3.4": "fadd97daee40bd0a02579c12d168271ec796d22fdf4bfc24ec0de6ee68f715bad43ef6dd910795185bc4a6b9a49d6b50f6b5c964cac692b7497635492d427099",
+  "@img/sharp-libvips-linux-arm@npm:1.3.4": "987e758b080c9552092f46a74d57e552ca263c610af939ab041337acccd13599b1fc4a6c6354db8eab2950bd1a55d8e59f914b5a09cb5a5122705de31cef7946",
+  "@img/sharp-libvips-linux-ppc64@npm:1.3.4": "7ebd627286f67c4d9ae376295767deb57d8e4fdeff0793dbc61799e984cbbd849d2ff81cdc878b63e87ca5464412fb9f1bb70a47162fac4cac527b763134673a",
+  "@img/sharp-libvips-linux-riscv64@npm:1.3.4": "dde0d5cde0c106a963deb077a1fe08830ff788e95a8c2e62822d8f9be1b7ba38d085883e854a7225d7967126abc10d072f09bd44ad42e10335a10c48e98828c6",
+  "@img/sharp-libvips-linux-s390x@npm:1.3.4": "593d21bd3207e28e3ba858de45f1eede86fcdca5bcfc25d9fab1ac3e90e59691bba2f3eda8209d3a1d1797a242df926b55f817b51eb6f3ba80c50e02f8acaa2a",
+  "@img/sharp-libvips-linux-x64@npm:1.3.4": "4d3b56abe6cdc0862c14b159d985e1d567b443d236a170f0b4429d7bc3a8dc6b0c3a32abb73c57d0b8268fe8430c0b0c3a64cf4697f680c014ebf92294a646dd",
+  "@img/sharp-libvips-linuxmusl-arm64@npm:1.3.4": "10014be43c5048df210bf03611fc5bcbe76963afaaacec4d0682912c668d73ae8497a1b3610d5d92cf0c1eb8a3e202fe6f37c640073964cac84960ca2272724b",
+  "@img/sharp-libvips-linuxmusl-x64@npm:1.3.4": "69b96c00c6bc7a944e3fb553e76af352baea4c49df036c6d34be10cbf06eb528450746ad35e96fb68d39dddad9d107b10f73f6546e3fc60e5cfcad5e13ddf9ae",
+  "@img/sharp-linux-arm64@npm:0.35.5": "8f1a8542cc8b7fc7d940da47d3080a9d19a826b1bdf41286e9dd4a4f8f7074c59056a3852fa942e961752aa156fe68667cc428b5e72e609b539de95216fbd904",
+  "@img/sharp-linux-arm@npm:0.35.5": "2541dd2d35a32e298fd11b685a0843108d2978d757faed507fb24e30f9a3bc49c43ebd644a50c7b5318c84e5b4c678af90aaab275e4de06f1a66e1ea49bc9ed2",
+  "@img/sharp-linux-ppc64@npm:0.35.5": "2a74c01e7058e2326da005962e1c2876fb01e546c5ec510c712fd5a87527469f60bf96511843c2fe873a0b5662c50b64b2a1df7ce6272101abd2c56f0a4ca096",
+  "@img/sharp-linux-riscv64@npm:0.35.5": "8fa4bfd0e2c339147bdc7a49df64be9d178eae75d4d26afaeb999105e965fc3768ea7bdcf5480f5e4f70e52429e4e5462dddc45b65f5708c6164902036726290",
+  "@img/sharp-linux-s390x@npm:0.35.5": "e1f0823f37569445ebaa07be16ed5e3ad301b0242db3b3159cfc4ccbf5e8ecc781287eabfa74e4bffbccd5c17b3df5c77c211bd20b5003ce3478a5227a675b1e",
+  "@img/sharp-linux-x64@npm:0.35.5": "0500c12e3af6443ad0341537bf674cec97ce3870835d21b88e1b9ff39ccf86fbe5185e6e6c8d1cb3498d0e6f82440ca728b2f27ec8ca7612757cdd0825e60354",
+  "@img/sharp-linuxmusl-arm64@npm:0.35.5": "6117d79979dae721889a5bdc51693a1861aafee36d83d1b076b928ae06f615894e274d85793798860ed735ec0c24e9652d8b90dd180d43adc3d2be21154a9b96",
+  "@img/sharp-linuxmusl-x64@npm:0.35.5": "360c7c444fa6c5eb0c0d1264b9950fe9290556cd8fc6d9a9ccc743aec568d31630bfa069e0a8ae1d530da8a947b9682c10b9e2030450f4dbed041aa4c4d05db6",
+  "@img/sharp-webcontainers-wasm32@npm:0.35.5": "a236d9f5ed150b0d5b282f8388aaa6096d610c146cfb84063e8d5bc831c43332d6b0da37590b8ef787c36d4b4d30784f5cf1f9568c8950b291c87813ba123ad8",
+  "@img/sharp-win32-arm64@npm:0.35.5": "d6ff7171fe25f0516fdb8d600f49a0ebf08861dbdd2fb6803af470486d9e1c0953cb1fa168defc7e581979548057bed7bc857c86ab7a88249507a97b209f1de6",
+  "@img/sharp-win32-ia32@npm:0.35.5": "3a3b3d50cd78de873ab253b899e0b68ef0e859faf922e40b8a169e81750d7be56a5b1430cdfccbee8b4b94bcf376b6f71b0777431e58ff569b697b85a6c41ea3",
+  "@img/sharp-win32-x64@npm:0.35.5": "bf5a05d79b7e04d0c742f6ce322f9e147919097d49f881d3a450358bc5c3d03ada859293c6756583dca5d7d81e9b73944df6ef0cd9c403a18aee0f4c466cf08c",
   "@parcel/watcher-android-arm64@npm:2.6.0": "0f640015f902d28cb333c52a7c0c0dde0fd77aeaa989ca1ddd3038f408f80ea9c2a21cf180ec044ae8599e6ec6c772f853b53d8ec952992f1ba281e7db05a5b6",
   "@parcel/watcher-darwin-arm64@npm:2.6.0": "8c18d0692f64c209d61a70f054cb8dd9502519ef698730b9aaf8dc975aacc5bbc6c47f84b6ba0da1fd140aa5446673b2cfcaf79a2395951cd7889d900a37fe56",
   "@parcel/watcher-darwin-x64@npm:2.6.0": "0de8694d4f2c4c99176bbc18f667ebf3971b628306ee62b68b11df00b9aacdf1ecc54ea8ed6b54278d6dc291f1585a416c6732e8f6e696d6a6590c266a5c3c16",
diff --git a/pkgs/by-name/pg/pgadmin4/package.nix b/pkgs/by-name/pg/pgadmin4/package.nix
index d020f47d4301..e35249d42385 100644
--- a/pkgs/by-name/pg/pgadmin4/package.nix
+++ b/pkgs/by-name/pg/pgadmin4/package.nix
@@ -3,7 +3,6 @@
   python3,
   fetchFromGitHub,
   fetchpatch,
-  substitute,
   zlib,
   nixosTests,
   postgresqlTestHook,
@@ -16,14 +15,14 @@
 
 let
   pname = "pgadmin";
-  version = "9.18";
-  yarnHash = "sha256-D9LN9+CsVTvfZKDsHrWUD1uvsa033tj34a52DNwYaDc=";
+  version = "9.19";
+  yarnHash = "sha256-Ij7NwZQIV8+cLveBnzuAx9K5TR3LBqwg3anVElydRGE=";
 
   src = fetchFromGitHub {
     owner = "pgadmin-org";
     repo = "pgadmin4";
     rev = "REL-${lib.versions.major version}_${lib.versions.minor version}";
-    hash = "sha256-oaNheNF4e1nL45fQM9/2ZIdLDwVvKWIRJnR93KmqR3M=";
+    hash = "sha256-yxKAqljXA7c8xlY3up8pV0m6SMdAXQl0ixZIGibFw58=";
   };
 
   # keep the scope, as it is used throughout the derivation and tests

From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] losslesscut: 3.69.0 -> 3.70.1
Date: Sun, 25 Oct 2026 13:36:37 +0000
Message-ID: <578801.patch.2fead446ab4b@nixpkgs.nixlore.dev>
In-Reply-To: <578801@nixpkgs.nixlore.dev>
References: <578801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578801/commits/2fead446ab4b6d7cf7e3985e9cdcd7f66438a68a
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lo/losslesscut/missing-hashes.json        | 51 +++++++++----------
 pkgs/by-name/lo/losslesscut/package.nix       |  6 +--
 2 files changed, 28 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/lo/losslesscut/missing-hashes.json b/pkgs/by-name/lo/losslesscut/missing-hashes.json
index 76d393121123..dd16b7cb5baa 100644
--- a/pkgs/by-name/lo/losslesscut/missing-hashes.json
+++ b/pkgs/by-name/lo/losslesscut/missing-hashes.json
@@ -51,30 +51,31 @@
   "@esbuild/win32-ia32@npm:0.27.7": "b6a44b5b6bf670cbe86de063335f03faa308d5b3eabbca1f5078bba9674ea42d3d6ad9fb9601fb0c7abba65d4b4a467f20473aedb856c9544c20166c75538029",
   "@esbuild/win32-x64@npm:0.25.12": "bbdc69d57d85a6b8af85731c0979186aba54eb34c8d1de5eab4aa1d8fd45e3b38b5426c287cedf43228bb0794a741d9b2c55284c7db7d79335bc33dc389e7bb3",
   "@esbuild/win32-x64@npm:0.27.7": "4b91237b01e7e1a5083d2df524bb2ddb13da334197681fd33ad05975c073ccc901ea6b9395453276557608e5858cc032ed12807cc156c29f4ce7d2c63e04d5a0",
-  "@img/sharp-darwin-arm64@npm:0.34.5": "0f872f02a49c87c1c844c9715a1c1e4449fab30c85711d948767d41ea1eba1cc7be8268b582d95513e66cff090ab520e4104dcf30cc6f598ee429b40e890eeec",
-  "@img/sharp-darwin-x64@npm:0.34.5": "a9c0b03ad1d1c3ce549770e0655a6ad87a6e80633d65f9a009a2e19d1f5fe7b79c3ec946412f16ce302db3dfe759a35007e60e1f7042cb3e2291b49ba8d58a6a",
-  "@img/sharp-libvips-darwin-arm64@npm:1.2.4": "5076747c32a07caaf86e026f84a07378bd34eec6a6bc8843e5c09fc99e22f89e383d88824c0f527070efc33fb04569fa3f867038138faf8d76af1e4ecc0fc962",
-  "@img/sharp-libvips-darwin-x64@npm:1.2.4": "607213511370a700fda3ece08eb0a061a09483b595b75ce5e115c9d95efb6793d1e8e90d79873a9f526378f06f5fe5f3a8f0006cf76f7c7907985c8d4539f376",
-  "@img/sharp-libvips-linux-arm64@npm:1.2.4": "e078ef44f936609cb2b5fc01433e6c8f3babd5ab69fcc5f006504eb4664efa791438ea61e44c8f236eef55ba6ddb7bc41dc9b8b264fe689ff35fac428ce356a0",
-  "@img/sharp-libvips-linux-arm@npm:1.2.4": "493a3d34f9ec5a2aa71cada3c2b0cc2428659cc2aaaf4d7b7f6065648da560cb62e1febd4d49fc48f814787dc431a2c7e94992a2e2334dc409b73ec658cd0c43",
-  "@img/sharp-libvips-linux-ppc64@npm:1.2.4": "d746268a804ff66f363823840ea84a91c2c24e0f28438812c66f659b29305efee2219f1bfd7569944e02b0783044c275000c13b4180c4b07af3786bd1991567c",
-  "@img/sharp-libvips-linux-riscv64@npm:1.2.4": "3bfb408d0e333593247aff9cbbcafa8bace4714a54a742d3b18a73dc506a1176c56fed63cc682c34ac27704e207e6a53a1c9c955395abcc4ef8af8ca12b4e09b",
-  "@img/sharp-libvips-linux-s390x@npm:1.2.4": "79cd9764df0e845779cbc80ebf8eb0571080bce69d935fa8cd9a28a3aa5c4601c0e762ac83b6b8df0050ab54048098f692087265f64b16efc61de0818c2eea1b",
-  "@img/sharp-libvips-linux-x64@npm:1.2.4": "da642063f7a8f7e2c26e0b5734c1a39e7f4ca0d4521d9c6c65d81112146c4ecb846e73602fa145cf2106cd8f426d84010bb3f0baf4a9cf41db1b7deb3b47f353",
-  "@img/sharp-libvips-linuxmusl-arm64@npm:1.2.4": "e0ca7280827d433d10655ea1491543be98994e75a7b33b158faa7b4f6c866462d2abed253378b2534b9fab351a0961f23baaf16b4e7441131df0e3d47068507c",
-  "@img/sharp-libvips-linuxmusl-x64@npm:1.2.4": "876e3bde360cc6966bc3a703dd316f570b031085722c9c8bf27bb31050e30c8a10ef4a8fe2e66fefa0f4482db62044c47a1df25874c6330467e12a6983bb32d2",
-  "@img/sharp-linux-arm64@npm:0.34.5": "933c217e432ae7280bee1ef2bc0b5f3225b5ff3cfed19c25607ed7ed909b16cfa4a59c14089dd020e9b789ffd544df09e9b471281a049c926cd337509fa35241",
-  "@img/sharp-linux-arm@npm:0.34.5": "c20e85339d0e4e2116094293d9c1171407faa7a7b60d579cdc4af06d7b2ad4ff4976374593a2e525a08df4fc9df0dd9e80822a38764f07bc8d63e8d988ffa165",
-  "@img/sharp-linux-ppc64@npm:0.34.5": "8ded427067577bdd686534a0db30833d43b0c232c17d232d6608f0635f364241a6078ccdbbf54f5a48b773c95a05906a5ba20cc589c86959eb0e6329902c7cb4",
-  "@img/sharp-linux-riscv64@npm:0.34.5": "764ff0baa4275a4fd9376012893ca64b6cde601a208be216d38e2c6db3977d6f3e91e12342c7cb1cd3038b7108f8778bcfba85afaf097689907a4b932e79dc7a",
-  "@img/sharp-linux-s390x@npm:0.34.5": "a4e7cae17ebf95dd53e9dd845ae3e73c783f6c7da4a5aeddf7922dda09822c55327e892d2c8888dba097e666b97254b04df3cca99aeb9eb9fc57d73b20cc6b86",
-  "@img/sharp-linux-x64@npm:0.34.5": "2f4fc06e1d3544bf41296f2776b531d5aa0ab618e129cd928514a803e4a01202b8453c0321f7999619033c687571a7f50da454ff5ca04d41f31a7796a38e9a8b",
-  "@img/sharp-linuxmusl-arm64@npm:0.34.5": "2bd993173f42ab72df423f968b28cbd037e82f78cd469c3b6a7f4317e164f41f04cb9b106e35337e392a1fc4848aece67f0a765b346691133d7ad71146ef97ea",
-  "@img/sharp-linuxmusl-x64@npm:0.34.5": "00a5c641a144ad177d3ece569da6c05d891ab6a5c6e0f0f7ef4f74ab132c72f20b07927e5ae9c9afe090d44cf36be2170b4dc1831d0976533c693091995bb486",
-  "@img/sharp-wasm32@npm:0.34.5": "7c1ed71bd821c1ddb2aac32f128d4b173af97a33274f9e386c49ccedc31bd273ae0bf564626f068a61c8bb0de1f84a4b9211c7fd79a62d8170479a1887bc935c",
-  "@img/sharp-win32-arm64@npm:0.34.5": "07146b037ae4cdc7592b983bcee7b1c0199fa0fe14f9e3430a8ec6c46c056ba9bca0ee89d18e1aac4f43331dcaf464fe82bebf34e08d5bd1541ebd2d6345e518",
-  "@img/sharp-win32-ia32@npm:0.34.5": "d5887234959a32c9072043e8f14589ceec867f9fb0b440a5849750c2f0e79614962f566c44763ce560c52cd1e0d086ffac6299f91711477f1316d83f8b2151c1",
-  "@img/sharp-win32-x64@npm:0.34.5": "e10ab4421a46eecab0af903761679f27f91dde01ed4d533af4d77101d17e4f16b28628e91bbbcae63ec051606103f3cde21fd5055330130217277cb13242e7af",
+  "@img/sharp-darwin-arm64@npm:0.35.5": "349a0cc91475321b659a45b22f84bd92eac741144aa668046f149f97cf6f4bfca2c2540444d7c5d0e8f60f1b4b233d99b0ff13c9b1d843604baad28d6050347e",
+  "@img/sharp-darwin-x64@npm:0.35.5": "902ad8df8a58c867348c872133374dfb2f097aa98edec8ac3b4d88f9f52deba22336fe8ba394e3eb214178a623293bdaf17101dff48fb287025a6a27b94951b9",
+  "@img/sharp-freebsd-wasm32@npm:0.35.5": "cd59c43e64b3ffd323bd6086594b87f72ebe585580985cac6fa043cefb386da8879cea061a8374e57fa58329afc012cf82f15ef17a0b35a0c102db4b8af23093",
+  "@img/sharp-libvips-darwin-arm64@npm:1.3.4": "7e60e8d9de50d5841391d4c6d4b359705826a66e3197243a9b69788b139c48fcd3bbe074b0ddbf628e871e37c4c5487b9d4e98c3195be7337a765de317578e4d",
+  "@img/sharp-libvips-darwin-x64@npm:1.3.4": "c0dbac629e61583912dff8430e247720bd6f2dd5c3d378e17aef75104b2917915a9469b822cab4062df1d0c9891470993102571d425c276881a79d95a294e381",
+  "@img/sharp-libvips-linux-arm64@npm:1.3.4": "5630c986cbc6ac8897cf1b5758972cd0dcbee311f420e68f0d0610e57c66713124c751560b4bcaf8881889aeb9caf4779c87f082f42c0f922edf87b6f94d169a",
+  "@img/sharp-libvips-linux-arm@npm:1.3.4": "b9d62aea23d3cc3cc6c6da8afdbfae684382c6fcf7143a2829a43ff8a46d7e0e992c611d1da524688815545ff43474ab26c449828322a160e917bf3bd494279f",
+  "@img/sharp-libvips-linux-ppc64@npm:1.3.4": "460a7b7ee1200ad08a9aede3c898b5092a3d8a7dd978a055585aa66cde054c063d210e6a91e841837cd94ec80e743f4c5f058c7e47cd9a639464b59c6b4b4289",
+  "@img/sharp-libvips-linux-riscv64@npm:1.3.4": "fabcf3eceaa1f1f75e6f2c425dcf930509509aa106a890855b260044572fcf8866722e7cbfc46bc2214e7637deaecd81da318f515eca864a2d923ba35d1b9510",
+  "@img/sharp-libvips-linux-s390x@npm:1.3.4": "8a9653111010952b0b570a1390cd25b484f9b593084d63678bf4fd47a6e59800d5daef8f50fe75bd741806762addf2dbf2d2eb4dc987b8e46d715d5d1b1dc2e7",
+  "@img/sharp-libvips-linux-x64@npm:1.3.4": "610fe389711423a6b24416aa2123d95b9ba742b899cb1409d4fde1de5997330cc7d525af3fb2d045f77ff9a3109dd8ee6fcfc5b6e6c6ac3208d942b43e6cc4a4",
+  "@img/sharp-libvips-linuxmusl-arm64@npm:1.3.4": "32c7f3fb703b5cb112522bc5d5dd9e7d3e955e5d9a54e45996694ce34507b51ad5a2afa4dbd79df548c8c68cfe903c7efc5d2c6f4bf5a16e6ba985e49d3966de",
+  "@img/sharp-libvips-linuxmusl-x64@npm:1.3.4": "709a7e3556135e9de6928729970cf4e55d7c792a8ec24f7fd25a95f155150af4224c5fc124fdd5fe05f9dcc931353735967286654c3b0fe6ebfd911dd0aac3f8",
+  "@img/sharp-linux-arm64@npm:0.35.5": "de096c9f57ac45ccf90148a810ca45275acea860f77fe8213708924dcf3fd13ba9d8ea4066e6af5b4023255632061561c1024300fc3473c2cd569730c8c8f12e",
+  "@img/sharp-linux-arm@npm:0.35.5": "c8766bd12912bc3bb96a369afbd9a1cc7f67106e23c7ead92c3792892890c60ccea646651d1e625a485ce36a2d1cfcc458c46c1ca4255891309f20efd6cb3737",
+  "@img/sharp-linux-ppc64@npm:0.35.5": "88f77dce209765e35d868ec642cdf223d48b2209854ec70ea1c52f63676d305cb928f43d351c8f2cc20fa4cf7b2ee3d2837ba90ffd142e6e739fa321fa057a9c",
+  "@img/sharp-linux-riscv64@npm:0.35.5": "d785662e606eef985da717c0d01fbcbe6ed59bc8c36bb867cbf8deb5ec3ee79d2c327e1ec11637ec29134d3ddcde53d16e05aa52c7e88cc85f16d2af4932b341",
+  "@img/sharp-linux-s390x@npm:0.35.5": "21f55305872f8d5ad23eb5c340ce63c9bdfc2d21dd8a453262b1d447003cf7b35a9664dea841fb274de75f14b602d5655d795526d6acb5880569877d06725433",
+  "@img/sharp-linux-x64@npm:0.35.5": "1642127a6d7e83857d379b88c3f53a4cc36c2b209b07ea188263ff5521eef1d72bd43a913c2aadf063164112d338fcc260ceeb5d0532fcbd1cf06e358dddb340",
+  "@img/sharp-linuxmusl-arm64@npm:0.35.5": "d5edf1d14220e1ef94a76a4f027de885723f806e3ce77e6cff37b57ebef152f43f44f07e37e4be5e9eb00dbedce95f503fe1c214a515a0f01be19c46a85a02e2",
+  "@img/sharp-linuxmusl-x64@npm:0.35.5": "97cb62206fda8b85829d5c370a47c9443676e67d2f1eedeb4807b87585f3a3401f9ff91dbc68e602b19034c44bd5dab3249d7ca73f0b378369d76b4febd143a4",
+  "@img/sharp-webcontainers-wasm32@npm:0.35.5": "d36dc961468c7527fb67f4417d75803c773efa90f3bd2abb4eed0042d2549aa9859805a42656270515b40e4bb0718eb6ffe679cde969529a2933779746a9ce3a",
+  "@img/sharp-win32-arm64@npm:0.35.5": "e7f1374ae11031ebb1972857c1250b3250210754f3b17a53be78e2be94d1ce16f086ec30b0939dff0c376b72104007a510309b724b7a855422a89b073ffadddd",
+  "@img/sharp-win32-ia32@npm:0.35.5": "92bf04e7c114ecca375e99692863459f86ca355d4d926143e5014cd7528d7a78cc028d8f01d4e23db9461f58556b39a0b78bdb34525dd10ce699de75e1f3f5db",
+  "@img/sharp-win32-x64@npm:0.35.5": "c39a935fcb63169f8ecfa3c0ca6e235b9f221850f3c1519293270479ee4c46ed8f1ab7f6e42708fb0a5cee13f99c4eb00965613697a93abf9713e96cffc6a111",
   "@parcel/watcher-android-arm64@npm:2.5.1": "e9c94ede3bd5c5d999d117d22ac8032a17f8ebc72db3eff04ccb2b4e6718db19f24bf29a66a610e03f4ee95e2cd7b2d30c15b1845eb897b971fec75dbdd76141",
   "@parcel/watcher-darwin-arm64@npm:2.5.1": "0cab55a55c128ac5742388fc8dbfeb9877018509943801ce8a52b57bb6dca24189d025d38684b1e482cb7816368a52c6434dfe45d3997e2fd2509276f48774ea",
   "@parcel/watcher-darwin-x64@npm:2.5.1": "bf07b8ca9a435fb885fb0ca6565204d2f2098d7f632faf26a6478bb39f538c73b50afca17c193dc189a80a864d85e40f924ec7f21a0e7ad7d0de6f97f7154134",
@@ -140,8 +141,6 @@
   "@swc/core-win32-arm64-msvc@npm:1.15.40": "99fabc56976a71f5a0500ea79ad9afd1b85b7e890573c613f602e64d841d47c5aa299aec3516e391754837d76cf942b67b8e848486cd3d92c9ef5657b19a79a8",
   "@swc/core-win32-ia32-msvc@npm:1.15.40": "3cf3c74b3351dc0fc301b73f80f9b3eecd2bbdd30fa5fd1af3b3003fc24d5aa42da3f3851ad4a36e0bab449085c8f31a26865bd934fd1848b5d970e512f1b539",
   "@swc/core-win32-x64-msvc@npm:1.15.40": "73ffc36b8ed8ceaf7c96b98f28625c1fc4f2e477aa6a4a8169f7e551844a25bdb9e972f4ee9c6f171e96774a5033d48dcdeec17cfabaac8070b7681c332af680",
-  "dmg-license@npm:1.0.11": "36c0a7b030801b91216affa9b2bb00caa345b2327f298accb2263a80a0320ca305f90b99da68007d187c830c543410d58a0a2bbc229e8d169b0e1d1652ff42aa",
-  "iconv-corefoundation@npm:1.1.7": "0189733ef51a9f481379202cb1919f2677efc44aa014ba662a6fd99e47993e350eab0ff724ed18cda8011c9b78c4702b2d374f732955f1def3fd2a14a29d25c0",
   "lightningcss-android-arm64@npm:1.32.0": "119b578a5ce59674c45fe8dc269fdb2770d678571e7fd3f7eca763807d15542689d01f75f2836e1aa49b9ddd0caa7ab3a5301bb23b39418eaeba1efab3e85975",
   "lightningcss-darwin-arm64@npm:1.32.0": "55010ae8ee7aac61da41fbc81992e11b1ca386087bb8493deb1014ea90c2deeef1b4126621722aa5b8a1aeee039ec7e3b1b9f7779d128963d6e436743f5d23aa",
   "lightningcss-darwin-x64@npm:1.32.0": "dd74c964c85c93842576f8caaf6c31ea273545e2f39f931716fed7700668f30d7ca92516197913ded19d836f6ff1876a91cca008125f097e254c98177e67bf86",
diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
index 816f3ef12d32..520f0f294907 100644
--- a/pkgs/by-name/lo/losslesscut/package.nix
+++ b/pkgs/by-name/lo/losslesscut/package.nix
@@ -19,13 +19,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "losslesscut";
-  version = "3.69.0";
+  version = "3.70.1";
 
   src = fetchFromGitHub {
     owner = "mifi";
     repo = "lossless-cut";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-N53B2qylJR163M5FEg8qLGazxTio3E7GTfGJXvvLQ9s=";
+    hash = "sha256-GT1oXlgg0uUdf171NRSXM5uZjetj7bRr3LgZQ8eLXK4=";
   };
 
   patches = [
@@ -172,7 +172,7 @@ stdenv.mkDerivation (finalAttrs: {
   missingHashes = ./missing-hashes.json;
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-Qa/m7diKJONy6BKc8InK5xqpUMqQXEMKT/sicBDPlco=";
+    hash = "sha256-VtmrYuRBvouzEDrp3CDIT1GWoHkU5dHp8Y93VwMk1oY=";
   };
 
   postConfigure = ''

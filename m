From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird-latest-bin-unwrapped: 161.0 -> 162.0
Date: Thu, 10 Dec 2026 00:57:08 +0000
Message-ID: <600112.patch.95e765cbd38a@nixpkgs.nixlore.dev>
In-Reply-To: <600112@nixpkgs.nixlore.dev>
References: <600112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600112/commits/95e765cbd38a088f2534f2d3ddc1e50241d5348b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ff40a932d0e8dab77e6fa55adc33f27913972135)
---
 .../thunderbird-bin/release_sources.nix       | 530 +++++++++---------
 1 file changed, 265 insertions(+), 265 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
index 68cb0132387e..4e84eec14cd4 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
@@ -1,797 +1,797 @@
 {
-  version = "161.0";
+  version = "162.0";
   sources = [
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/af/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/af/thunderbird-162.0.tar.xz";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "fea1ee17a9192933bf554951d9c148a16f364b1260fd266dcf975ba0969e9a20";
+      sha256 = "7f6fd664eca00927a4c34cff77fbfb19f345f857ba10c298ad341be7ace09cda";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/ar/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/ar/thunderbird-162.0.tar.xz";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "822ada5b29dd4b03ee582c6c7cf4f047f5ea6df8b0b8d9fca30a6f192dc1e1b7";
+      sha256 = "8a3e4b97c837da4e08fafbe8434c80102ba67fb50856ddaeced986b79d4c4a73";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/ast/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/ast/thunderbird-162.0.tar.xz";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "70caff15195a8dd4ee59047c5d94d6fb3274e333b615024aec3bdce6e4eb14fb";
+      sha256 = "2b5f1ea0b95cd137314061384922b5367c35cef4a4c75f23712b8e1f551a49ee";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/be/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/be/thunderbird-162.0.tar.xz";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "45e8fa42bcda1dd20f1359f25232ee0d4202e39a3037f7ca0df9193e21b73b1c";
+      sha256 = "e062c00e5e0c997e7d8dbf27042a44788717cc07bffeea61dc4537a4b29ad4c6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/bg/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/bg/thunderbird-162.0.tar.xz";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "21db4299e28853395e917869aef88c628f6264011d81bfefe73b875fc34b4972";
+      sha256 = "93fc94cd86e926a20a2969049b04c6443e75dc6c36a36212ba34181aaea30338";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/br/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/br/thunderbird-162.0.tar.xz";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "dfafcf4065d7666c3268d33049db28dc1216411b4ba3ee47ffc86516aff6cb4a";
+      sha256 = "d37de2c8a77a298c8b9b58dca26b1d4feea8bc19053c933ab7a94965e3b71a32";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/ca/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/ca/thunderbird-162.0.tar.xz";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "ed3b4d6fc4574b41c3511c19f910137c0a3dc7e767f0875e396a50928c26d77f";
+      sha256 = "f0b02502a176a98ce7529b3d2f555f29ec47f775fcab4fa9bcdc9831c874e951";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/cak/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/cak/thunderbird-162.0.tar.xz";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "2866f92deacdc122f1d4ab7c589fbd8be65b835de05793446d50af9fd36e3564";
+      sha256 = "40e7050a4a8b01fd92ec81581dd8ff40aa22e39e2fcff141fa88178d8c8fbd60";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/cs/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/cs/thunderbird-162.0.tar.xz";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "bd7d92103b48d7bd18340e3b71cae211decb3e192de6d6661d19d047adb51540";
+      sha256 = "28c496aac313692a84afe3e244772e089613c632caea38ab7da37750be155b53";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/cy/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/cy/thunderbird-162.0.tar.xz";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "effc7e7d3edb4a9a2e65aae3500e3374ab0c4a5ab46c60ddda374e8dc844a9d8";
+      sha256 = "82ac8240da5445c39614a0e007088fe44448c06c3d5196e5de403ce56ff8181c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/da/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/da/thunderbird-162.0.tar.xz";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "11fe99625bfe7811da8e7492a426baa4ab3386f3cb643a606867256ac117326e";
+      sha256 = "9c1e9710c582535b81f70b84dbe9fe5da1078e1ad1eebffd1363cc082e421bca";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/de/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/de/thunderbird-162.0.tar.xz";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "424b12f8e6c4231d8493cccca624e00ae3313af9a5198bc37d256fa5943fdb3b";
+      sha256 = "be891df835a5855501408ad8f6070025c504269ee03d9779c7f00b0e91d80ed9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/dsb/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/dsb/thunderbird-162.0.tar.xz";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "038fd90923ab464e211d9c98f7b499ab9fffdb022f50ed07f4eb3c1a51927ab7";
+      sha256 = "2b06f1c7cc616310f667bfc1f7584b346eacc6b9b66c2782b6b1f0b600700949";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/el/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/el/thunderbird-162.0.tar.xz";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "b1ffa6d66a4dfa69254a9c89a217c1160f5485af020111d60996a040deb85bbc";
+      sha256 = "a1f19a5251849729609c7c3867371f7cef2b6dc583de5d66b713ae935b53f37c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/en-CA/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/en-CA/thunderbird-162.0.tar.xz";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "40f8d42aed08df3fe6b2e0f4417d1be5ba770b5d04f0b9ab3e5b645e304d10dc";
+      sha256 = "01add6d04cd63e99087f047e8392ee5ac23bdad0e05d35ada5e7229d54cf43ec";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/en-GB/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/en-GB/thunderbird-162.0.tar.xz";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "e0849e5fb67d4a1177b66cea46f876281ea5a54540eb479d63fcacec10c63646";
+      sha256 = "d548863c94eefa60c6679cbf4ff50c277e967104f494a7162845a44af5d1dbcb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/en-US/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/en-US/thunderbird-162.0.tar.xz";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "dabba4ad768d14d3d840947ed966377a0978e3c16546fe429ac371ca2ae5c055";
+      sha256 = "aa0e884171621bd0ffc13d57214f41b51cf811ce412cadbc6b547dd0141872bf";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/es-AR/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/es-AR/thunderbird-162.0.tar.xz";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "b104d1569a0b1bffa226a88ad721ce87ea0791c07595ead585d887f16adbb806";
+      sha256 = "49a25f5b51fc45913b658d424a24b45fd26d087577795b8b9e3ad56c7fe41619";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/es-ES/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/es-ES/thunderbird-162.0.tar.xz";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "2f82c63dcfb7faa68f4cbd52c94b040d7bb0e46a48f7ab5bcbe80459acefd913";
+      sha256 = "3a151138a363101bf3ff2fac6772e2477afaaf57a78a2fd837bffff806a4809c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/es-MX/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/es-MX/thunderbird-162.0.tar.xz";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "85f8ed187011fc62d3ca1a4638b83d7729d0480153000b5292c8e34c9da1b8a9";
+      sha256 = "c47f8fdcfb8d762887b99380d22a422c8dbca77c69d0528f00f05631785d8ca2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/et/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/et/thunderbird-162.0.tar.xz";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "72f777b9128f2233f7eb2acd5de40bad0fa58b69d34c5aa55abc4ad7c3df4b84";
+      sha256 = "35ce059a1845829855b18ca8443197f6007f0fc8db944d2d1aebd35aae3f6f18";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/eu/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/eu/thunderbird-162.0.tar.xz";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "9ce78e1f5d5b34df591766678d16ac22d678cc3052369f0a7630d36dae5eb6d6";
+      sha256 = "f5c4c77e48f6e17648275502bea79f03fa122aa2e3d87101fc84c84a99c0b834";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/fi/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/fi/thunderbird-162.0.tar.xz";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "e74423cb381b3ca9b71500aab7afd7322f05a5585de63b0fe05c2f49c292bcd7";
+      sha256 = "1fef0086949604b6439b9d98b21941a75ce7213fc42ae27f0537c88a2fe4dd3e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/fr/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/fr/thunderbird-162.0.tar.xz";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "c0f9891fdfb506c5fdbd58ec26a56e2e5e230d6f1979e8549b100f2537e84b61";
+      sha256 = "885f12eb8637e3dc3368102752eae31239782ccf9c8d30d50bbe7bb1837dc5cb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/fy-NL/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/fy-NL/thunderbird-162.0.tar.xz";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "4a7db5965b5ad6d4aafb01014214575cfcafdb6ce1baa74f2e5a19230fc9d3a8";
+      sha256 = "d4e8a0791d3ce76e4068ff6c4d47e8d33a61af0dd81e4ee3bb38ecabc4315939";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/ga-IE/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/ga-IE/thunderbird-162.0.tar.xz";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "007017dc8f780dfdec174cf2be613f839d10e43287e0d6a407ed2b2cd8a691b6";
+      sha256 = "851fb7ad7d5e392c419142511ef6fb41be9f27fc1f8f82b3b19208e3855b9c96";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/gd/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/gd/thunderbird-162.0.tar.xz";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "0eea81eaea193e73598780c80a3d22abd2d238fcfe29a385c205b2ed1e215b52";
+      sha256 = "467d0c216092eb2d1b53af3531c7da1c69b4b33c9191f0cd8cdcacac9345af4d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/gl/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/gl/thunderbird-162.0.tar.xz";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "b3401375fded8e950f45e86f4cc7b362562984894e1f65c0e07fbd9349c02d91";
+      sha256 = "47372cb5ace3be7317084fdd09eadf161e3578cb6119ab2970df94a6b3c8b16d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/he/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/he/thunderbird-162.0.tar.xz";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "2d629f9ab7de69318d2796580551c5200d0024b4ea35819da2c60da0d7dced8a";
+      sha256 = "58f2c463820e7e47149db4629c5aca7c72ce0283d8f4e95f5d5b361821cef87e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/hr/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/hr/thunderbird-162.0.tar.xz";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "f1f1049c2ef9c2779b2bf631a73d648fa7437193a6f7bbfefba943f8bd962874";
+      sha256 = "9a9bd3c2a4c90112e562c50b85bfd733ac7206a3f7cc92eb52b58c30215217f0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/hsb/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/hsb/thunderbird-162.0.tar.xz";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "44cf57d4b8188c4512800bdde537eb6a0985870b6d67fe13c3db4b9a9a59e26a";
+      sha256 = "64473ec865ba2c5c0a8a677ce812fc91653e7fbb120066f3f6774010267023c6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/hu/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/hu/thunderbird-162.0.tar.xz";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "85af603a6e369755244b30ab634f859cae613df40fd060dc68e10c19d8fbfe10";
+      sha256 = "c76ce3e6733fb9af3b2c00dfaba0d57e17ad3ebab8782105eae41ac75330035f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/hy-AM/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/hy-AM/thunderbird-162.0.tar.xz";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "eb9153580e28235b9a03a70dbe0c1b01c3b315c8debfd700cd75a4eaf61d723c";
+      sha256 = "7cf38444f3debd966a5b1c72158eb481e46f00a357bc3f6f18f4113a3c65ec1f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/id/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/id/thunderbird-162.0.tar.xz";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "ed576f00f93fda0c60bb7792c2b7c81f71ac5bde16a5277cb7c26db69c34e039";
+      sha256 = "98d469448b7229a5987d6da097b06c3e9defd11f28c37b73e4dd26cc108db854";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/is/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/is/thunderbird-162.0.tar.xz";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "8295361b2818658a38552f505e1ea7dd142285f78e985c0cfa7d62f2e3ac147a";
+      sha256 = "9dbc862c0066f5646e5d63ebe84d1df6b35f6da4987ae648f8a552ea47b8a1d2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/it/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/it/thunderbird-162.0.tar.xz";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "d6aa0a3b39522342eab1db29bec63ed966790b37437a691d749fccb4853ba3b5";
+      sha256 = "90ab22299c466d72b557fb7b3431daa5021f2bc0552b64c2bdc40681f194aad6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/ja/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/ja/thunderbird-162.0.tar.xz";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "424f5c8ff0637612bf4ca76f0ff38db33ae80f49d3e3829666173156e1bcc15b";
+      sha256 = "9fef561616771afdf476ec39a3f382fcc1f8253c6604477091e30754b54492f9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/ka/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/ka/thunderbird-162.0.tar.xz";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "9e827a5686db35a25766cf713507016ad5c6a61d119e383fb56ae9fdaa6c72aa";
+      sha256 = "e8df0bada254512385730dd34c985eaad5f2969badbcb7d072e09d63ed5d35ce";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/kab/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/kab/thunderbird-162.0.tar.xz";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "272630f871f38c0df546a212fff457533d307bfe980c256f118a9e4f850d83de";
+      sha256 = "dc016b694cc3188c52a37252824c17157d17264513766ee412d1ce6e7c86d11c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/kk/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/kk/thunderbird-162.0.tar.xz";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "2c791c2e77041c2d82ba009f06dbd39f4a7e0de077818f10817f7abe3d0de6fc";
+      sha256 = "c5365c240ca0d4f9a7d18f571d2c0a2daffb05ef63527cb242e33138d10d9286";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/ko/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/ko/thunderbird-162.0.tar.xz";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "ab2f190b72cf97c34998ab1a2a4780da337db129bf95680126d3168423efb042";
+      sha256 = "b026d4ae84390c60e1d43ca09a30ebbf9dfb5dc1f09871c91b14422725562164";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/lt/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/lt/thunderbird-162.0.tar.xz";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "8501d09ebb0b4a7d340c0ca86434a7f4b66fd6d59363403c0d2216d5a54b97d6";
+      sha256 = "adc8b479387f224c51d6564c5e12c619ef6953a407990b67758c61ec8d399d6c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/lv/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/lv/thunderbird-162.0.tar.xz";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "774af67c0f6ae29020d12e20dbc2e7a3ff5663d683ae8eb459e47bc03f74cb53";
+      sha256 = "ed2fd78dff5ab3b44c64fab5ddf0ac6c33789535b12c465b4d1e1500ebaf15e3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/ms/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/ms/thunderbird-162.0.tar.xz";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "1fa275c148b708d67bc24600bcee850e8d0f7b8ffc0fe987c5048998c3b5c51b";
+      sha256 = "6c493348631f0354c76c5e771d03e936ea73df531cf6666edee0662034e0665f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/nb-NO/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/nb-NO/thunderbird-162.0.tar.xz";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "63367477b761f7fc218e13e477d14f13e789fa967eab420b7586108401d5e36c";
+      sha256 = "72d07a43abbf53dc4abb790edc0490f7092aab7071fb62a05432d296aa80ffc6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/nl/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/nl/thunderbird-162.0.tar.xz";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "55132df243b714f512f48c2d056ef08356017097a1e792de54f8ff8a12f4fb66";
+      sha256 = "cf71bcfde6b3edf305b72a0bf6305702bc50a9197f6b688b710be0599926cae2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/nn-NO/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/nn-NO/thunderbird-162.0.tar.xz";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "695e533f90d8c6a389d0fb04b8d60905497f31eeeb63b8ae0b9786808740cfa3";
+      sha256 = "ea06353981bb128ecb2c49252b3b0a0d423356b9f3e83e68b8e90493b5394de7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/pa-IN/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/pa-IN/thunderbird-162.0.tar.xz";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "97ff0fa6f34d933be371ccb72c26483ad7e617e0de4fa4eada4bf21d0cc27451";
+      sha256 = "cf2f1b4a24a577745a38efdc443671d61d0bea0b3ef7b55edd597b440344339f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/pl/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/pl/thunderbird-162.0.tar.xz";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "77a82aa0687510a9fb5b3f7d5b7e25b4fbc7cdaa4c92994ae0dae80be619ce9a";
+      sha256 = "8c125ed1140791cde7a89cc55dc2a517a5f8273bd45818f0612f6c129a18fd0c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/pt-BR/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/pt-BR/thunderbird-162.0.tar.xz";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "9a2779d649db0976b17ed66cebfb9691a93b7f0d5b78c5ce361650ef7ea388c8";
+      sha256 = "2523568fc09017094fe78ee724490fd61e2091f5b9a12df0f46deb7ca7078b72";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/pt-PT/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/pt-PT/thunderbird-162.0.tar.xz";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "29ae22d59db06742bb25fe9337acd9609ba461c4b68119fb41c37fdab2cc4ef5";
+      sha256 = "da6d144088bfaada93557440e3982bb01fd9df24a4657ab55d61b6a5a3a041f8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/rm/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/rm/thunderbird-162.0.tar.xz";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "8b35b7e53cac0502275e0b78f97af50249c76fad5452dd7d492953a93051a784";
+      sha256 = "0652a239c7eb4b736b1517e9b81f0daa08c2cb8fbde01b81957ac7bf71678989";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/ro/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/ro/thunderbird-162.0.tar.xz";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "3b7e8fef4e7d35751d52efae4d46a15946700ac321e3d34b42aaf30c3b76ec51";
+      sha256 = "fceceedb2d7eaa0fee12cedbacb8e4918b9d9cec6488bf620e1cf8caf66a0c19";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/ru/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/ru/thunderbird-162.0.tar.xz";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "54abb22606286e46b5e885ec6461f4621a08beda38962c8a55f97ca2b38f277d";
+      sha256 = "0617a99886bd6474a1557b5b4e4bdf978ae39f1482c201f230809a57275e4ad7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/sk/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/sk/thunderbird-162.0.tar.xz";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "de85fc41c2e86ea6e0043be226d4767de14613474a1c9301ea6e7c755cc296b9";
+      sha256 = "822737c085230b64597a479a2a1ebcdaa5262290fb4dcda625932cedbc7eee6c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/sl/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/sl/thunderbird-162.0.tar.xz";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "bdf1becfcbda990f0ca8e3865e0393f411a1353205ee0f9c1ca6550553c56f00";
+      sha256 = "ad8d2e56a0b24613d1cfb9154f52eb9dc550534dc748d97d0cb924338eb21731";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/sq/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/sq/thunderbird-162.0.tar.xz";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "61dcc5faa55469d4bc52ffbe70bd2795aae5165de92db01b082801fab75a202a";
+      sha256 = "f576bb924fa6eeae12cb932df2ed4772602141e41b572960d52f3740b83ef147";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/sr/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/sr/thunderbird-162.0.tar.xz";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "dae3f1de68a9e1ff7bf39cec52af71e217285d7bcabbd565f49ce797e4ea62ec";
+      sha256 = "cb8db7f25128edbc395acbc3eafb264ad33c88979f4129dd6666f2c580e72eb8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/sv-SE/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/sv-SE/thunderbird-162.0.tar.xz";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "e31a439b24bafc768dc8be87df23cfca9da64ca4382cf801740c6aa8c392a9c5";
+      sha256 = "b1a0ee822542affd884a7a289f6c623d5b9040c899855d05d82a6e7a51f4fd9a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/th/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/th/thunderbird-162.0.tar.xz";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "2e2e4afd067ba7d0fb2bb1540d1979e9bb12ca60ff2071ee26695174748ab826";
+      sha256 = "353120376d976a061a67375a23a4ff58717817881e24583b656238e024f79ecb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/tr/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/tr/thunderbird-162.0.tar.xz";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "bef655d21cfe2669fdfd78b3c33f170d7c580e9c917bde1cee760e1d956c5712";
+      sha256 = "1fad29d1cc278f6247f652881faef2c47fe42464e28b916bbd20275844f05d8f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/uk/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/uk/thunderbird-162.0.tar.xz";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "2f1aa05de798c3491f30b50a0b5cfa66c086c7cb01b11a5e45962ca1f536f82e";
+      sha256 = "305878e051792ba7b1714de3ad27112acaa7f4e899e608b721e46b5c1bf8b993";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/uz/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/uz/thunderbird-162.0.tar.xz";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "5d06f9d5df9fade700fe6c456366e08f83a1e256264bd2914e8356c2320d3f5a";
+      sha256 = "469937dfa8066f690a6da86545c637d0220c3a52faa2ea307902a82895f91ad9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/vi/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/vi/thunderbird-162.0.tar.xz";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "37d28524c4cdd338abcb939f8c2d291515234e6eb57702ecd41130201fd124ca";
+      sha256 = "21b8f1724affeee18451a7ebc01511bf3a5062343c3ce1b60b0b9c60f5735c83";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/zh-CN/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/zh-CN/thunderbird-162.0.tar.xz";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "a904acc6e327573f3010a0ae30a6e421b9184940f9b61cd26fa2e7a82f0bfa4b";
+      sha256 = "32a0905eab745f0e8487495cc9604a8e95548b500cca48b876c9815d1231da20";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/zh-TW/thunderbird-161.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/linux-x86_64/zh-TW/thunderbird-162.0.tar.xz";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "ae9573c877553840bb9a544bac7ecfe9910ebc9fb83c9b57a7ba35577dac78f6";
+      sha256 = "57e5b7df7657d0830eec73fd2384aa275017e6299a2134efdde10d1061c6a13e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/af/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/af/Thunderbird%20162.0.dmg";
       locale = "af";
       arch = "mac";
-      sha256 = "eb473becee9c125964837b0b8516c0f5eadd1414bfbb475019a9f9d7908a0df0";
+      sha256 = "c0c0369e8d7a2a282d8c546ca727dea2eaa3b2e651e482b35622df4a24bc581e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/ar/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/ar/Thunderbird%20162.0.dmg";
       locale = "ar";
       arch = "mac";
-      sha256 = "ceb124c234e59dad8dde39918464e0240fad3b177a840cf8487dcdb600de9be2";
+      sha256 = "c48362a788b0232390bd733dd81dc5c831e6f5158f5f707c954a926d7301a391";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/ast/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/ast/Thunderbird%20162.0.dmg";
       locale = "ast";
       arch = "mac";
-      sha256 = "a75ad017968c49c754a24c3de6d4d4555a56a7c08fd5f1e5d9904a68b088f117";
+      sha256 = "4794565ecd4ef227a2fce1e7d25c64bc42fa7b770d42db5815703288326f259b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/be/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/be/Thunderbird%20162.0.dmg";
       locale = "be";
       arch = "mac";
-      sha256 = "64ec06928a68879b175ddce994f6c901462161b31d551ee9d674765bc004dfce";
+      sha256 = "3c41925a740e9c7b268c30295b0ccef66339b73b07de1abfffa594a161e77a7b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/bg/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/bg/Thunderbird%20162.0.dmg";
       locale = "bg";
       arch = "mac";
-      sha256 = "d8bc1ed71e832d418b536c81f00c83f13d6da7fd6c97e241e06116cc93feaf25";
+      sha256 = "839c24e4179a67c704dac6da55d3a227b3dfd86eb69738fa04660f6afbef9a25";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/br/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/br/Thunderbird%20162.0.dmg";
       locale = "br";
       arch = "mac";
-      sha256 = "76f5e142a32a86aca79229b51d4dad50da0c64117d8f0b2e885f411c6f4c813f";
+      sha256 = "c50be8879cbe449e79bf45e7e00848239e9480aa4adf2aeb4f9f966045286abf";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/ca/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/ca/Thunderbird%20162.0.dmg";
       locale = "ca";
       arch = "mac";
-      sha256 = "4510dc692fe9b5f4c2573c85eb7cec2824c5e778195b1ee745e58156d093c57a";
+      sha256 = "2e0cbc043b077958b7a8a1016348360d04c49b78a07c67d59e286ac8b9fa4303";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/cak/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/cak/Thunderbird%20162.0.dmg";
       locale = "cak";
       arch = "mac";
-      sha256 = "33682dbb432ea0dcc20ef184080bf4a7a11e52924dd92d2b9c08a1fb099c523a";
+      sha256 = "13e45beced1e031260cb996b64f90a001df1aa0773d5abb9e5d6e511c5ed045b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/cs/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/cs/Thunderbird%20162.0.dmg";
       locale = "cs";
       arch = "mac";
-      sha256 = "79e9513b6acc2aba960fb3316db253891edb8085f8d109116991443cfbcc498f";
+      sha256 = "c45ed62576087c764f929bc0facf452187def6d2d20f9b137ebe47db734d712f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/cy/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/cy/Thunderbird%20162.0.dmg";
       locale = "cy";
       arch = "mac";
-      sha256 = "46e283970bceb7ae4f85b6255973ee09140e59fa310385ed4cc5d2a84fa61f3f";
+      sha256 = "a931dc3b928fe926d65cc526041495e74abad35b57cb831c02b0da2836bf99a2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/da/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/da/Thunderbird%20162.0.dmg";
       locale = "da";
       arch = "mac";
-      sha256 = "18d576cb000b6baaa5f3641bd4600119e93fb21ae0c914a1e698d6f57a04305e";
+      sha256 = "fc6093d72cda25f53ddccd570d2783dc124e51e9788663f2bc3227dd1b00b6c0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/de/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/de/Thunderbird%20162.0.dmg";
       locale = "de";
       arch = "mac";
-      sha256 = "77d5cbd482b2624371ae0e3d3c877fe055d27411a3b6a191cd3d5595ac9db10d";
+      sha256 = "8930b64169e5cb9a188e1d3be1f238e88676da4dee1361e432f970a14d7d569b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/dsb/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/dsb/Thunderbird%20162.0.dmg";
       locale = "dsb";
       arch = "mac";
-      sha256 = "c8f5565fea07a875086789eb57dfa4d189c7d4a366b1c57c9a69fce19abb3969";
+      sha256 = "49ce01a755f6970ecb3e67ba01390333aeb9892922cf8653a20b6fde1b5a9610";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/el/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/el/Thunderbird%20162.0.dmg";
       locale = "el";
       arch = "mac";
-      sha256 = "85114e832b54e48ee07f50e0cb3b3697fee9200f76848fa095773164f87add5e";
+      sha256 = "6904ae8134e925afe737e0d3faf6963350a7e9766b9dbaf1a3d06b5720cc8899";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/en-CA/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/en-CA/Thunderbird%20162.0.dmg";
       locale = "en-CA";
       arch = "mac";
-      sha256 = "4853234097ccd2895af172abffd42367ad60e128496f7c4d8a15f9e432d5a852";
+      sha256 = "b3a8536a0f000d133ef54ae7774d45f438da6808855d589e0ac2af4c44c6bcb5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/en-GB/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/en-GB/Thunderbird%20162.0.dmg";
       locale = "en-GB";
       arch = "mac";
-      sha256 = "7ae20786557d57495a367bd0c47c7a0b5d8cd20d08eeb2b647111aa3ab6a779a";
+      sha256 = "a4f29230b09d8040dcb0a4d0266e3cc56d0801ffc8b0f91eaf7621e407a96186";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/en-US/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/en-US/Thunderbird%20162.0.dmg";
       locale = "en-US";
       arch = "mac";
-      sha256 = "bbeb4b6682efcc8164c1f5d6795e9793839e106bdfd0a8d13ab4e8d8af9f98f4";
+      sha256 = "99a10e67ac44332e05f3a199965e1fc05e07b9584a251bc75b55b1c2b2a38832";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/es-AR/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/es-AR/Thunderbird%20162.0.dmg";
       locale = "es-AR";
       arch = "mac";
-      sha256 = "59300ba4391b1f2e819c6f0e3799748a194eba953fc57fdbbcdf2616e6c24966";
+      sha256 = "ba5bc9f4821acc486e8c57fea8398a1550f6d70fb30f27a9e43534a0ee303d9c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/es-ES/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/es-ES/Thunderbird%20162.0.dmg";
       locale = "es-ES";
       arch = "mac";
-      sha256 = "67bd59a671358ad4f690e89b0ac0a1f98fa3c024ad0a65fc74923679b58a576b";
+      sha256 = "91cd74396db21710d5bed220873d625069de524d4d3a10430f525c0ff47871aa";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/es-MX/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/es-MX/Thunderbird%20162.0.dmg";
       locale = "es-MX";
       arch = "mac";
-      sha256 = "bfc16e44830408d8f6a1c9ab4127f4c4c4f1b657a1be8fade09e6cd2e4cbfa34";
+      sha256 = "a1fdf5ea525836b159138b44ec6131e3d815436a25bc143612d4bd060b1c5ded";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/et/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/et/Thunderbird%20162.0.dmg";
       locale = "et";
       arch = "mac";
-      sha256 = "cfae33539d486b7a3993d6ff6da48cb09622bdf6c22d434c208ba0fe6aebe2ee";
+      sha256 = "e5015424427f8e1bb797a6191eeb6723db18aa883b38aa75bcef5f32bbaecc23";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/eu/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/eu/Thunderbird%20162.0.dmg";
       locale = "eu";
       arch = "mac";
-      sha256 = "c5185e1637bc1887f89f46ff611a1ae39572c8536f2ec488416b9e073540385a";
+      sha256 = "7bce6c6c0807889cb925841f5cd4f28699326de66d085fb3318959dcace4b5e5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/fi/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/fi/Thunderbird%20162.0.dmg";
       locale = "fi";
       arch = "mac";
-      sha256 = "026b8d11f3aaa2b2940e4573dd8a0040105eb713f1beeadd393a6a327c7b793f";
+      sha256 = "cf1a01fccc85faa78a17d05dd75dbf261e5ba0eda1e5ad731ca6f2931207d85c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/fr/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/fr/Thunderbird%20162.0.dmg";
       locale = "fr";
       arch = "mac";
-      sha256 = "9c37ca56afa29d14a9de865aca0033028b7c4b4cd341eac45d5a723adc4e5c71";
+      sha256 = "2a1a4ffc54cc3c1f51397c1d64a02649e34e8955c65d1e1791298898cf547e61";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/fy-NL/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/fy-NL/Thunderbird%20162.0.dmg";
       locale = "fy-NL";
       arch = "mac";
-      sha256 = "ff049d601092e40e7c5cd7e2122346ee0fbe46d14e8c2287ede038af7773fead";
+      sha256 = "9ab12b32b78344cc68779ca8893eb9654353f273963097c9d48a3208c0613595";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/ga-IE/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/ga-IE/Thunderbird%20162.0.dmg";
       locale = "ga-IE";
       arch = "mac";
-      sha256 = "246c160159f153c382dbe89e32d509c3ecd09539f136fb45154c13845533d8e6";
+      sha256 = "046a1d20c79dabad6bee181e9bc9f8433833ae17d633359d5ad58bb20bd2aa47";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/gd/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/gd/Thunderbird%20162.0.dmg";
       locale = "gd";
       arch = "mac";
-      sha256 = "5ad56ba8877ec1181998720875333c97728e7cf1f8a7e79afb6e5bcc9a02cdb5";
+      sha256 = "71f8c165b0be3f72b0addaf2586f212fba17625df932fa873fa54513bde96bca";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/gl/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/gl/Thunderbird%20162.0.dmg";
       locale = "gl";
       arch = "mac";
-      sha256 = "5be659d90b7e339aa8e649e73c5b1d1a2b26970e2ff689f313630b1d1c5947d7";
+      sha256 = "95e5d2ca4573da741aa4288935d5e8df6af1610deea0e9382bf4dba9741f5809";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/he/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/he/Thunderbird%20162.0.dmg";
       locale = "he";
       arch = "mac";
-      sha256 = "953289e953ed7ce31cd5d11d42f3af6152c03c718f1c3abf91913f44a0d77c8b";
+      sha256 = "1d71e4ad1c1f01b1b9f532a3154301ebe5e1376a13c8806a9da2cdc92bfa2367";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/hr/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/hr/Thunderbird%20162.0.dmg";
       locale = "hr";
       arch = "mac";
-      sha256 = "63888d77e4cb446a913fdd1a26115ede79f2a80cc1997321aedab261a8c18498";
+      sha256 = "7e7d429ffb34dadf245dc4c7a51c12900a563a31d38b678a44ed861dca4ac6f3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/hsb/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/hsb/Thunderbird%20162.0.dmg";
       locale = "hsb";
       arch = "mac";
-      sha256 = "8cc78d3da47bade5036dbd2c24e89922f2055ac219a9186364393d2c6ca90cf5";
+      sha256 = "93f05ce54750ac16a8adc648a6c72f6997e3abe43c4b69713abd7392269d71b5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/hu/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/hu/Thunderbird%20162.0.dmg";
       locale = "hu";
       arch = "mac";
-      sha256 = "abf97a3e69915916c8ac513425e5bcb4af15202028739f41ce1e391be0180650";
+      sha256 = "2a32d9f29b19ec502b3f8c4d4c261decb5a44639ae84f94fc1897b0f2c8a551f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/hy-AM/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/hy-AM/Thunderbird%20162.0.dmg";
       locale = "hy-AM";
       arch = "mac";
-      sha256 = "26caecf16bbcabb377b5f32be2df14ec911bda2a5bba6795e794ebe9dc9fe11f";
+      sha256 = "5babda7a783a97896a24c5937db68a4b478910f3d659d6267cf2a6f6c265abbf";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/id/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/id/Thunderbird%20162.0.dmg";
       locale = "id";
       arch = "mac";
-      sha256 = "9608e95c400e627864224e50cc6c8ab0cb642f8ebffcdb28c20a02b93910c97c";
+      sha256 = "e2a2aaa18b13830ae7c8d58514bcd74635f27b4486a6cb67c012f01e4a9a452d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/is/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/is/Thunderbird%20162.0.dmg";
       locale = "is";
       arch = "mac";
-      sha256 = "d884a6b5f5c3ccf810666e27a0cf2050b9c16634f9608d1098be19b25063ac18";
+      sha256 = "2df1914a965398947de5e1030d537f5b4fbfddd3b8d30f6c6886b6e45a87aca6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/it/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/it/Thunderbird%20162.0.dmg";
       locale = "it";
       arch = "mac";
-      sha256 = "d3fbb02262672615beabf859a00b799412d871fedab4189e196b8fceae1f9542";
+      sha256 = "291167e296e9e50cfea2e941323beb010921cb5f2768b3be9a5d25c4bd8090e7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/ja-JP-mac/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/ja-JP-mac/Thunderbird%20162.0.dmg";
       locale = "ja-JP-mac";
       arch = "mac";
-      sha256 = "cfca94f5db64c92dc18d2fbc1f8b68c9536c31a2629503ee8df6babfa9ba6dfb";
+      sha256 = "5bcd604c04fcb9007de6ef2dc21e6fbaf820def3d32e3ebb5a5237346307e946";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/ka/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/ka/Thunderbird%20162.0.dmg";
       locale = "ka";
       arch = "mac";
-      sha256 = "4416d56773f35059c90fe075c93c43b9a13d8a46fe3848e4c408c91d5272ccb4";
+      sha256 = "be7803cf4c91b4988d2f987dbe345ccd6bfba3d38753e86272b073885a3ca40e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/kab/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/kab/Thunderbird%20162.0.dmg";
       locale = "kab";
       arch = "mac";
-      sha256 = "f315f2c2f0aed90b25e5908a38d361c234262ae68c81ec2a9933b23e813c4f01";
+      sha256 = "f2e4fa1e609de94bcf21ad22191d90fd63ffd999fe6b92fee419a22e1127b9d5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/kk/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/kk/Thunderbird%20162.0.dmg";
       locale = "kk";
       arch = "mac";
-      sha256 = "b9905b8d946da91379c637565e8efb34c7aa7da27a3b78191c1e264dc3ebf8dc";
+      sha256 = "ccf55b8d99fd28cb3b9ef3bc0280a9addd139069f9cc544de92f5c20c0552576";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/ko/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/ko/Thunderbird%20162.0.dmg";
       locale = "ko";
       arch = "mac";
-      sha256 = "2a0dfd6fc55cff4384d7c8b08afb3895dc9bea11ad34710a4798c3c298338a9b";
+      sha256 = "78b43e1096b25665bd7c9ec09f10ad1b9d067662ac94f006aefd452bcfe830b0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/lt/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/lt/Thunderbird%20162.0.dmg";
       locale = "lt";
       arch = "mac";
-      sha256 = "a3b1a24f72ce6efe71d488519e1a518a892012133652ed4bfa0aa8da0099c21a";
+      sha256 = "d1d860722e5c65cce0a747522b9a926db2d05459414b845c855b140f3793b81a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/lv/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/lv/Thunderbird%20162.0.dmg";
       locale = "lv";
       arch = "mac";
-      sha256 = "13d98389b9d1310f1e57502e128c4f9a81fefa14e0835b276baa51a2fcc2b8f8";
+      sha256 = "722a330e5412b395ffc4923b31442910cd4f15e635db3bf4e79790fc05662008";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/ms/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/ms/Thunderbird%20162.0.dmg";
       locale = "ms";
       arch = "mac";
-      sha256 = "1c803cb0de52d9a1fa70acd6fac5e061bd6b662a0e25b61af2f012ee5bfbb8fc";
+      sha256 = "7d9d5489edad2cfbed8ce740b194dfffaa8f8b55b1aee694b60e21903f19010d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/nb-NO/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/nb-NO/Thunderbird%20162.0.dmg";
       locale = "nb-NO";
       arch = "mac";
-      sha256 = "9b9fec4faf9d41b244418c4a756d5a1972e887c333950f7ebc4a53ca82a6d9ca";
+      sha256 = "8c2e11a909a849ab9b514800910de9a7520968cad26e7101fda559dcbe2c8254";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/nl/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/nl/Thunderbird%20162.0.dmg";
       locale = "nl";
       arch = "mac";
-      sha256 = "83b2046c58891f5a9867f598da1ccfb2e4c62a74aa2aadfdbecb9338aa8e2674";
+      sha256 = "5ee28f21007b42c0a420941ab3fd8b2bb93979ffdd37115eb2c593fd8c01aca3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/nn-NO/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/nn-NO/Thunderbird%20162.0.dmg";
       locale = "nn-NO";
       arch = "mac";
-      sha256 = "cf7b93f85a00a7129408bb1f8d16242720dbb0c162c58e2c572d18a3d0713dc9";
+      sha256 = "207cef07d03f1dc681a50db672db73ca2bec77f8dc9e662f66796652a2090e2c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/pa-IN/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/pa-IN/Thunderbird%20162.0.dmg";
       locale = "pa-IN";
       arch = "mac";
-      sha256 = "c83fc790bc7c0e96828f1f5f47bbd3f22857b3f6edb780d7c05d95a8595f3e04";
+      sha256 = "5c3ec258d2b2e5f84a68cca12776ff0039a7a4ced914bec2763d42f722b54cbf";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/pl/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/pl/Thunderbird%20162.0.dmg";
       locale = "pl";
       arch = "mac";
-      sha256 = "9c746357b79df1bbe7919c17e130e456a427f1c4b15c11c6775e4e5b9d1eedc0";
+      sha256 = "dbf53fad2c458d781da8b3f3cbd3ac2b75135424a96d08ec5b64861efd3c1f51";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/pt-BR/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/pt-BR/Thunderbird%20162.0.dmg";
       locale = "pt-BR";
       arch = "mac";
-      sha256 = "7b3fa865efaccb5e1e00b4f11eeadfc78bd0450fc10db2626c113b9555f7f3d1";
+      sha256 = "134ddea8a0ecffdda31a4603269350370bedb6a9544d81bbf5ff1ef9f8e04762";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/pt-PT/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/pt-PT/Thunderbird%20162.0.dmg";
       locale = "pt-PT";
       arch = "mac";
-      sha256 = "443c9644e7f77077650aa2eb36945131bb3380d10bd17a4d103e1bb2b7cf51c8";
+      sha256 = "8194e4836f65d4a2ffa88008b2b6dee2650758de171f61a44d4567e63329fc83";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/rm/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/rm/Thunderbird%20162.0.dmg";
       locale = "rm";
       arch = "mac";
-      sha256 = "9398dc11a4c73788b929ee3bf865be0600f1ea7540915e322d10f695c5831683";
+      sha256 = "c61916aae22c1af6e8e76fe1047718221644ea457c27b9bfd093689185b9a1a0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/ro/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/ro/Thunderbird%20162.0.dmg";
       locale = "ro";
       arch = "mac";
-      sha256 = "d990dd540f539409be704d153ccf70b80b77b465e0a4fad66ffc0872efa47bdc";
+      sha256 = "ce99a74d79574ddd6684979849dbab9fb768cc5784c85daf3927eb31ab10ada1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/ru/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/ru/Thunderbird%20162.0.dmg";
       locale = "ru";
       arch = "mac";
-      sha256 = "72ae44209e61003e813abc81eb8f36e1de8e95034aab9aedb6f85f320cb7c91d";
+      sha256 = "480139995d181797383b66a929726bc06598363bdf81c3d716c185e696e09ffa";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/sk/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/sk/Thunderbird%20162.0.dmg";
       locale = "sk";
       arch = "mac";
-      sha256 = "dbb94ea032a89b495ca32ee712f81e860b5af83c4f096b6fcd72a396c703c26b";
+      sha256 = "916f2fe9b87a1c5444bb3c2d7f6879eb910bd3a0e93a57b9b29288a5c5d6f95e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/sl/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/sl/Thunderbird%20162.0.dmg";
       locale = "sl";
       arch = "mac";
-      sha256 = "a0fc77ba463ad5f0d288e254abe51bfc3b405a64dddcc8f649d2fc6554c938ad";
+      sha256 = "bbe1451c1a5aa028048bcd7e0c2ee48ea17c8e25ef1beb2aa1f526985ac3d728";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/sq/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/sq/Thunderbird%20162.0.dmg";
       locale = "sq";
       arch = "mac";
-      sha256 = "6c932a6c57cf3f4fd3b7239d64b97b1fb14a82fa0bba3222f04c689602839636";
+      sha256 = "e07b24f95ffffca92eb70ee4a0d67bc5cdd4000c1a4b4a5b335ea68a6d617661";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/sr/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/sr/Thunderbird%20162.0.dmg";
       locale = "sr";
       arch = "mac";
-      sha256 = "19506bfd49c7d379e61dd3db6bee9e16acf15b3dd51c4cae976598df0cad981c";
+      sha256 = "1fcad0a1e8285a009d50e66c04af12fa11f7e0c57a56af50724d9d18d017cce8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/sv-SE/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/sv-SE/Thunderbird%20162.0.dmg";
       locale = "sv-SE";
       arch = "mac";
-      sha256 = "14d7bb346e5799919099ee00ff12283b6448ed937a776f83cd5434c936b3a4b7";
+      sha256 = "c8261fa555ffa570bda021c11072bc302eacd242efd551a94e99dfa959a238c0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/th/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/th/Thunderbird%20162.0.dmg";
       locale = "th";
       arch = "mac";
-      sha256 = "a2e603c5a8f3c077053656a64a13be2e98f0ddeb0c9342213e36c637521af085";
+      sha256 = "1d9b792cd610efca0199690c2dd57ebbc13f5b00658d2f3828add2fce5adf793";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/tr/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/tr/Thunderbird%20162.0.dmg";
       locale = "tr";
       arch = "mac";
-      sha256 = "ca4df43a6541c661bdb707108761d17666e555a3fb7cc81aee85a760d8f641e6";
+      sha256 = "2a675a9c10b7b1ea20f5529251b04e01208a47fda36c5a53c4081425a2a783ac";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/uk/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/uk/Thunderbird%20162.0.dmg";
       locale = "uk";
       arch = "mac";
-      sha256 = "bc06bf818b9d810eb59c353b4dfeeee1e2734d57493d38a4100c9ec46b7d11da";
+      sha256 = "453b21a6c8fb36a4a7cfe5d7c0cdd56fdebb9c1f4019f862fc8c3f88a039c52d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/uz/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/uz/Thunderbird%20162.0.dmg";
       locale = "uz";
       arch = "mac";
-      sha256 = "988f76d697208f23b04e32ed706bb7fb1f6f991b111ca4e79e70de592d7e8b08";
+      sha256 = "40f080f0427c85c513e6fa9289e7f12145b6b4eab7548b67358ba8aef24cdfa2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/vi/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/vi/Thunderbird%20162.0.dmg";
       locale = "vi";
       arch = "mac";
-      sha256 = "6cd69b5627d7bba0b78349adf2b790610b9e4d97b7c2b60aea3d79773a2d05ca";
+      sha256 = "5607fc4f7a1bdf617f913e657add0551e0d0f565dd101af74ca77d1b95732db7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/zh-CN/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/zh-CN/Thunderbird%20162.0.dmg";
       locale = "zh-CN";
       arch = "mac";
-      sha256 = "b256543afe8a25a06f04553b2bb50776226e161f52d769c34b470acf8f9f10bd";
+      sha256 = "29ecc45eab8fb8441e4b58c2c9660a02bc0bc9631f129469bcf466b019712364";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/zh-TW/Thunderbird%20161.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/162.0/mac/zh-TW/Thunderbird%20162.0.dmg";
       locale = "zh-TW";
       arch = "mac";
-      sha256 = "81c8f3987108a88b4fc7f18ada232bf9b03b3734ef2b397f36eaf294713d2c77";
+      sha256 = "5459bd7ccd992a11cd0c89d1449bf5df531b8277b4687695901276773fd12e2d";
     }
   ];
 }

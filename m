From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird-latest-bin-unwrapped: 160.0 -> 161.0
Date: Mon, 30 Nov 2026 06:48:09 +0000
Message-ID: <595417.patch.935ec683596e@nixpkgs.nixlore.dev>
In-Reply-To: <595417@nixpkgs.nixlore.dev>
References: <595417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595417/commits/935ec683596e81f534066a54bf4d7fa521117b90
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7b03ae40d6b72cf77e1dad3e2545e79592115113)
---
 .../thunderbird-bin/release_sources.nix       | 530 +++++++++---------
 1 file changed, 265 insertions(+), 265 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
index 9bbda7b3002d..68cb0132387e 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
@@ -1,797 +1,797 @@
 {
-  version = "160.0";
+  version = "161.0";
   sources = [
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/af/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/af/thunderbird-161.0.tar.xz";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "12beca3c98622bf4ed05fabcc31c87316c8f06b9fc4b8d7655674eef3c803e91";
+      sha256 = "fea1ee17a9192933bf554951d9c148a16f364b1260fd266dcf975ba0969e9a20";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/ar/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/ar/thunderbird-161.0.tar.xz";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "42ccd84eab34f5c9a1cefc54717f0a9757628749602f96e1c36b6fa5ee1d8bd6";
+      sha256 = "822ada5b29dd4b03ee582c6c7cf4f047f5ea6df8b0b8d9fca30a6f192dc1e1b7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/ast/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/ast/thunderbird-161.0.tar.xz";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "10fa5000378194290628c44fb6adc9120c9a8de90264a3bd6466d1e9d520dbcd";
+      sha256 = "70caff15195a8dd4ee59047c5d94d6fb3274e333b615024aec3bdce6e4eb14fb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/be/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/be/thunderbird-161.0.tar.xz";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "0266e4dc832201f727e4cc5ae23898716055821f96eecaf413e3e4d2b574dbb2";
+      sha256 = "45e8fa42bcda1dd20f1359f25232ee0d4202e39a3037f7ca0df9193e21b73b1c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/bg/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/bg/thunderbird-161.0.tar.xz";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "5c8957d6590517131cf755546f14dde5c9d8ea3cfc55be3552653be35bb90723";
+      sha256 = "21db4299e28853395e917869aef88c628f6264011d81bfefe73b875fc34b4972";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/br/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/br/thunderbird-161.0.tar.xz";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "a85ef53d76528c98eb2d6788b1ea163dfd04a5fe5592fad14dfbeafc053ed79e";
+      sha256 = "dfafcf4065d7666c3268d33049db28dc1216411b4ba3ee47ffc86516aff6cb4a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/ca/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/ca/thunderbird-161.0.tar.xz";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "991cdfffe467d1206636f3e5874a2cebc4ca483a122ebe5579cf218c0dc275e6";
+      sha256 = "ed3b4d6fc4574b41c3511c19f910137c0a3dc7e767f0875e396a50928c26d77f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/cak/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/cak/thunderbird-161.0.tar.xz";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "3b4420ca1b8f351018a573e8b4b68732431fa453620da1d63141206f7dc41406";
+      sha256 = "2866f92deacdc122f1d4ab7c589fbd8be65b835de05793446d50af9fd36e3564";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/cs/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/cs/thunderbird-161.0.tar.xz";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "bdb3bd3919e920b33b888a9a54ed4e805131da4605214bfd251a3e1ce14b83ac";
+      sha256 = "bd7d92103b48d7bd18340e3b71cae211decb3e192de6d6661d19d047adb51540";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/cy/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/cy/thunderbird-161.0.tar.xz";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "89f44e069e389a9506801a1333b87132f74ff61666261025b34fc98379399156";
+      sha256 = "effc7e7d3edb4a9a2e65aae3500e3374ab0c4a5ab46c60ddda374e8dc844a9d8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/da/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/da/thunderbird-161.0.tar.xz";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "75668924a912c77525dfa6f5a84bf554874e9ef055c267a680c97b736a180b8c";
+      sha256 = "11fe99625bfe7811da8e7492a426baa4ab3386f3cb643a606867256ac117326e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/de/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/de/thunderbird-161.0.tar.xz";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "a2d9421758d2935b6c94a775611af588cae873a393d5f1bd5142e27ddbe52c79";
+      sha256 = "424b12f8e6c4231d8493cccca624e00ae3313af9a5198bc37d256fa5943fdb3b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/dsb/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/dsb/thunderbird-161.0.tar.xz";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "666a75d56bdaa87e1aa37461d50388a190c9df6d30703745f2a5c4ad6822a40c";
+      sha256 = "038fd90923ab464e211d9c98f7b499ab9fffdb022f50ed07f4eb3c1a51927ab7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/el/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/el/thunderbird-161.0.tar.xz";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "fe6088eb1f93ac9e5739a1faf317142b245792c4127df4335ac40144aed36786";
+      sha256 = "b1ffa6d66a4dfa69254a9c89a217c1160f5485af020111d60996a040deb85bbc";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/en-CA/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/en-CA/thunderbird-161.0.tar.xz";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "b69d785e1c235f842ff94aba793ac03295aa041c079af32d1fca8c66739b69c2";
+      sha256 = "40f8d42aed08df3fe6b2e0f4417d1be5ba770b5d04f0b9ab3e5b645e304d10dc";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/en-GB/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/en-GB/thunderbird-161.0.tar.xz";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "bcf543d3a3760780454a5689fd6502fb883ba229a6efeb5197120935b523c70b";
+      sha256 = "e0849e5fb67d4a1177b66cea46f876281ea5a54540eb479d63fcacec10c63646";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/en-US/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/en-US/thunderbird-161.0.tar.xz";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "41d15339d61a267328b81090e69417db6b65c05c8ebc7b9b721217102a6914ab";
+      sha256 = "dabba4ad768d14d3d840947ed966377a0978e3c16546fe429ac371ca2ae5c055";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/es-AR/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/es-AR/thunderbird-161.0.tar.xz";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "dc46a992839a9a13179ad423c5d7d5d96c90973443834a5838c1b8aba3bb23cd";
+      sha256 = "b104d1569a0b1bffa226a88ad721ce87ea0791c07595ead585d887f16adbb806";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/es-ES/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/es-ES/thunderbird-161.0.tar.xz";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "4c30f310689844cc428a7f981d0de7811bd7391a892a9f2126754b73d40efa53";
+      sha256 = "2f82c63dcfb7faa68f4cbd52c94b040d7bb0e46a48f7ab5bcbe80459acefd913";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/es-MX/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/es-MX/thunderbird-161.0.tar.xz";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "1525fc1424db8a15723272599cdd0b480d010a1709bbabdf4b08e940f9a74a95";
+      sha256 = "85f8ed187011fc62d3ca1a4638b83d7729d0480153000b5292c8e34c9da1b8a9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/et/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/et/thunderbird-161.0.tar.xz";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "ffbbaa7be775a62ef1b2d3b2c9b76a7e254d943d76de3c6afbe7ee58dadf7796";
+      sha256 = "72f777b9128f2233f7eb2acd5de40bad0fa58b69d34c5aa55abc4ad7c3df4b84";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/eu/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/eu/thunderbird-161.0.tar.xz";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "db6f0000cebb8a5e3a3047b73e802eb8b64c12b2eeeaa0375f262122a61f0e20";
+      sha256 = "9ce78e1f5d5b34df591766678d16ac22d678cc3052369f0a7630d36dae5eb6d6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/fi/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/fi/thunderbird-161.0.tar.xz";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "011ce0186d1b9b55b915e33a724be6f09a9230787988460e2b413a641bbbacbe";
+      sha256 = "e74423cb381b3ca9b71500aab7afd7322f05a5585de63b0fe05c2f49c292bcd7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/fr/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/fr/thunderbird-161.0.tar.xz";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "4aabcf395022ba01c735b9ea2992b7b95a6e269a344203223ce27d7b1c32b51f";
+      sha256 = "c0f9891fdfb506c5fdbd58ec26a56e2e5e230d6f1979e8549b100f2537e84b61";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/fy-NL/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/fy-NL/thunderbird-161.0.tar.xz";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "9409a5bdd0c53354817b1d7d85cbb115f8f93bd6a25ee79532d4d99c43b12f22";
+      sha256 = "4a7db5965b5ad6d4aafb01014214575cfcafdb6ce1baa74f2e5a19230fc9d3a8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/ga-IE/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/ga-IE/thunderbird-161.0.tar.xz";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "a066696a8a56c07389260e03d4d1a1fc7913871230329760d91c43aa22a2849b";
+      sha256 = "007017dc8f780dfdec174cf2be613f839d10e43287e0d6a407ed2b2cd8a691b6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/gd/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/gd/thunderbird-161.0.tar.xz";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "d9244f4704f0023518719d56fdb32da6874c6b411531b2a38ab82e786f7fb9a0";
+      sha256 = "0eea81eaea193e73598780c80a3d22abd2d238fcfe29a385c205b2ed1e215b52";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/gl/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/gl/thunderbird-161.0.tar.xz";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "7fde5d1b6464e8f2dd6820fee0b82d0bc620f84eeafdf0d12bf5597d12723db5";
+      sha256 = "b3401375fded8e950f45e86f4cc7b362562984894e1f65c0e07fbd9349c02d91";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/he/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/he/thunderbird-161.0.tar.xz";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "4bc3504f8ada71cd1020c622950698bd06c18749c4d1e543d630fa4a45b6d0be";
+      sha256 = "2d629f9ab7de69318d2796580551c5200d0024b4ea35819da2c60da0d7dced8a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/hr/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/hr/thunderbird-161.0.tar.xz";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "ea60a5d18559dab4bf396a4c4a767a70af3a2d2fda5bcee6dae09659df194c94";
+      sha256 = "f1f1049c2ef9c2779b2bf631a73d648fa7437193a6f7bbfefba943f8bd962874";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/hsb/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/hsb/thunderbird-161.0.tar.xz";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "90660fe597dfcd432800251d1d51e671829bcbae211e19aaceb4cc3af6142a8b";
+      sha256 = "44cf57d4b8188c4512800bdde537eb6a0985870b6d67fe13c3db4b9a9a59e26a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/hu/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/hu/thunderbird-161.0.tar.xz";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "8ad2345ee56c01f67378a7763cca498699985c5674374e33fcb31a2841333b59";
+      sha256 = "85af603a6e369755244b30ab634f859cae613df40fd060dc68e10c19d8fbfe10";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/hy-AM/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/hy-AM/thunderbird-161.0.tar.xz";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "faacc0acf5be5cd7966728b2b26d9248fae8f08d8e2e3566f34e6544c9751f2e";
+      sha256 = "eb9153580e28235b9a03a70dbe0c1b01c3b315c8debfd700cd75a4eaf61d723c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/id/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/id/thunderbird-161.0.tar.xz";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "7cf137c2fe93248c528a58003f1acf6d63ca831ffc050a3e0a87ba662ba53771";
+      sha256 = "ed576f00f93fda0c60bb7792c2b7c81f71ac5bde16a5277cb7c26db69c34e039";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/is/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/is/thunderbird-161.0.tar.xz";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "4293cbba5746cda1163ef5cc5650175be30c83b0dadb3d9e6ab722876173dac0";
+      sha256 = "8295361b2818658a38552f505e1ea7dd142285f78e985c0cfa7d62f2e3ac147a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/it/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/it/thunderbird-161.0.tar.xz";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "055477510e84db765f114586963f5efab4b03ac1365a38ba64a80faf929c69a6";
+      sha256 = "d6aa0a3b39522342eab1db29bec63ed966790b37437a691d749fccb4853ba3b5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/ja/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/ja/thunderbird-161.0.tar.xz";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "05f5a2010ec27f294432a2dda26e98503286bee17924219f2e926855b6933406";
+      sha256 = "424f5c8ff0637612bf4ca76f0ff38db33ae80f49d3e3829666173156e1bcc15b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/ka/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/ka/thunderbird-161.0.tar.xz";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "a3ecb318f339ee7910432107b51e2593aae7cf94df1a0733210f1781ae6ed592";
+      sha256 = "9e827a5686db35a25766cf713507016ad5c6a61d119e383fb56ae9fdaa6c72aa";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/kab/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/kab/thunderbird-161.0.tar.xz";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "013577cfde49016b7ba437fd74088beae11c63ce7f7c4cfc5fa625d628bb1e77";
+      sha256 = "272630f871f38c0df546a212fff457533d307bfe980c256f118a9e4f850d83de";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/kk/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/kk/thunderbird-161.0.tar.xz";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "f39e07612e1bb806bfee6963906c63605fcd0ddc510a1321059bcfa9f81c4328";
+      sha256 = "2c791c2e77041c2d82ba009f06dbd39f4a7e0de077818f10817f7abe3d0de6fc";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/ko/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/ko/thunderbird-161.0.tar.xz";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "94020476a8a9c5c5c573dc59d631d157df331d4cdda3ce4da2b8c30ba09c227a";
+      sha256 = "ab2f190b72cf97c34998ab1a2a4780da337db129bf95680126d3168423efb042";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/lt/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/lt/thunderbird-161.0.tar.xz";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "ae486d72067159125bb67dab6c5e5621f7cc9c80da761b0bdb2525ea0d63d3d0";
+      sha256 = "8501d09ebb0b4a7d340c0ca86434a7f4b66fd6d59363403c0d2216d5a54b97d6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/lv/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/lv/thunderbird-161.0.tar.xz";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "a1496ad2ce8c97eae1368bd45b1f21440f38d309d36ccb4551ab6edcaf70fb10";
+      sha256 = "774af67c0f6ae29020d12e20dbc2e7a3ff5663d683ae8eb459e47bc03f74cb53";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/ms/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/ms/thunderbird-161.0.tar.xz";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "cf035d2106e10c1083ddd242a06188d792d40dfd4341389b8602cebdce2fd993";
+      sha256 = "1fa275c148b708d67bc24600bcee850e8d0f7b8ffc0fe987c5048998c3b5c51b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/nb-NO/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/nb-NO/thunderbird-161.0.tar.xz";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "b2267c7522e8f684e7c62f8ea68aea7d961dbdb36134afd335c4581e23702ee1";
+      sha256 = "63367477b761f7fc218e13e477d14f13e789fa967eab420b7586108401d5e36c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/nl/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/nl/thunderbird-161.0.tar.xz";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "b6a868c2c3e1f7457d7ddbc83cac63128813680d5f56874010fdf03c60c1e019";
+      sha256 = "55132df243b714f512f48c2d056ef08356017097a1e792de54f8ff8a12f4fb66";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/nn-NO/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/nn-NO/thunderbird-161.0.tar.xz";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "4300e6bc6764b3f187ac26cf268d41a6b8ada7833039059e9db9ce15d286d8a8";
+      sha256 = "695e533f90d8c6a389d0fb04b8d60905497f31eeeb63b8ae0b9786808740cfa3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/pa-IN/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/pa-IN/thunderbird-161.0.tar.xz";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "fd50bd0240700d42da512e911f51d0fab1f8b858cce2df8355ffdb07191f3f6f";
+      sha256 = "97ff0fa6f34d933be371ccb72c26483ad7e617e0de4fa4eada4bf21d0cc27451";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/pl/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/pl/thunderbird-161.0.tar.xz";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "5eefdc691587133f8b99801a69d922238b16d169265f2fa9d438e49ec4ac8d67";
+      sha256 = "77a82aa0687510a9fb5b3f7d5b7e25b4fbc7cdaa4c92994ae0dae80be619ce9a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/pt-BR/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/pt-BR/thunderbird-161.0.tar.xz";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "242f1b825a075c24f6c4c6d016ddbf99f4cec953e3aec600a1e11fd23be7726c";
+      sha256 = "9a2779d649db0976b17ed66cebfb9691a93b7f0d5b78c5ce361650ef7ea388c8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/pt-PT/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/pt-PT/thunderbird-161.0.tar.xz";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "1a4867467947b750aee87229ef599ae8a2c66398715687c71f0fa50f300dc048";
+      sha256 = "29ae22d59db06742bb25fe9337acd9609ba461c4b68119fb41c37fdab2cc4ef5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/rm/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/rm/thunderbird-161.0.tar.xz";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "05dee38395d517e14eba22c71a25929ded792b58a30fc845586c9874af5bf5af";
+      sha256 = "8b35b7e53cac0502275e0b78f97af50249c76fad5452dd7d492953a93051a784";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/ro/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/ro/thunderbird-161.0.tar.xz";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "6290751fd3444b492328a4c81655c9c60160a4e57032baed40f87450a0bf25d7";
+      sha256 = "3b7e8fef4e7d35751d52efae4d46a15946700ac321e3d34b42aaf30c3b76ec51";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/ru/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/ru/thunderbird-161.0.tar.xz";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "0ff40a1f9f081133a7d7102ce49be7eff52a778c36f10672fb82f1bf48b713f3";
+      sha256 = "54abb22606286e46b5e885ec6461f4621a08beda38962c8a55f97ca2b38f277d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/sk/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/sk/thunderbird-161.0.tar.xz";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "962f1a8e00ce70b799505c50021ae70a606cce10ac00d6f8b957a46ec3be76d7";
+      sha256 = "de85fc41c2e86ea6e0043be226d4767de14613474a1c9301ea6e7c755cc296b9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/sl/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/sl/thunderbird-161.0.tar.xz";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "aee0a266da70fd26016221bbf032a9be833e06cca233823453688547011bfe93";
+      sha256 = "bdf1becfcbda990f0ca8e3865e0393f411a1353205ee0f9c1ca6550553c56f00";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/sq/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/sq/thunderbird-161.0.tar.xz";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "cb78157a09a902068c656f33e344342880c8f993abd98d173e7b8f4259f6c30e";
+      sha256 = "61dcc5faa55469d4bc52ffbe70bd2795aae5165de92db01b082801fab75a202a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/sr/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/sr/thunderbird-161.0.tar.xz";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "a3b3ed1de7ae0377f442b4e4862a47b19bf53157eb47949d6825b15c6343ef47";
+      sha256 = "dae3f1de68a9e1ff7bf39cec52af71e217285d7bcabbd565f49ce797e4ea62ec";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/sv-SE/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/sv-SE/thunderbird-161.0.tar.xz";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "15111502055e5a2ac9f788fcf1f229abf777a6507ca539f19e5161a862964f2d";
+      sha256 = "e31a439b24bafc768dc8be87df23cfca9da64ca4382cf801740c6aa8c392a9c5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/th/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/th/thunderbird-161.0.tar.xz";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "1dfe010839e2c6cb055213da003e58d10b3704f8080f23d417458eaed6f7b577";
+      sha256 = "2e2e4afd067ba7d0fb2bb1540d1979e9bb12ca60ff2071ee26695174748ab826";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/tr/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/tr/thunderbird-161.0.tar.xz";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "bd8015c17e71ebf8fb956498376c18b0c1cada4a761934da97779d79c78dcf96";
+      sha256 = "bef655d21cfe2669fdfd78b3c33f170d7c580e9c917bde1cee760e1d956c5712";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/uk/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/uk/thunderbird-161.0.tar.xz";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "c80d9e0e4cfd47d3df0da912e852d7df8d5067e1e54a90a4c21913a6201740b8";
+      sha256 = "2f1aa05de798c3491f30b50a0b5cfa66c086c7cb01b11a5e45962ca1f536f82e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/uz/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/uz/thunderbird-161.0.tar.xz";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "57ae53eaf1727a740ddbf75f085d8776e690d135b19830715dd42f20ed598d85";
+      sha256 = "5d06f9d5df9fade700fe6c456366e08f83a1e256264bd2914e8356c2320d3f5a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/vi/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/vi/thunderbird-161.0.tar.xz";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "a6bc3666d1827780bef7207da39bc1a4735704ad28e267b092997b63b3ec9300";
+      sha256 = "37d28524c4cdd338abcb939f8c2d291515234e6eb57702ecd41130201fd124ca";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/zh-CN/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/zh-CN/thunderbird-161.0.tar.xz";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "9eeb5c2807b1647fe0d304399f29fb671da12e0dc860c2d1d5bbf9aea4098f6e";
+      sha256 = "a904acc6e327573f3010a0ae30a6e421b9184940f9b61cd26fa2e7a82f0bfa4b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/zh-TW/thunderbird-160.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/linux-x86_64/zh-TW/thunderbird-161.0.tar.xz";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "c6551560ace42926c59f82ed742a4a1819eb1a60e279f1d87e58cf79e86c2027";
+      sha256 = "ae9573c877553840bb9a544bac7ecfe9910ebc9fb83c9b57a7ba35577dac78f6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/af/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/af/Thunderbird%20161.0.dmg";
       locale = "af";
       arch = "mac";
-      sha256 = "fb334252517f3e959989f4f9d4f46d4aa0898f783a13f72785b98f4251e30ef2";
+      sha256 = "eb473becee9c125964837b0b8516c0f5eadd1414bfbb475019a9f9d7908a0df0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/ar/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/ar/Thunderbird%20161.0.dmg";
       locale = "ar";
       arch = "mac";
-      sha256 = "0b58f26e9a2f24b4bd23f15a815703b6a475b60b8060dcd136394fa5cc71eb73";
+      sha256 = "ceb124c234e59dad8dde39918464e0240fad3b177a840cf8487dcdb600de9be2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/ast/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/ast/Thunderbird%20161.0.dmg";
       locale = "ast";
       arch = "mac";
-      sha256 = "3d27c3108bf381a8e73867ced8c88bb2c772b6b4714b63c0f6f66cbc22d46008";
+      sha256 = "a75ad017968c49c754a24c3de6d4d4555a56a7c08fd5f1e5d9904a68b088f117";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/be/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/be/Thunderbird%20161.0.dmg";
       locale = "be";
       arch = "mac";
-      sha256 = "b269e0aebcbfc80b9a2145d506e6c3b4e264eef63f619081e3f964efc9f7d422";
+      sha256 = "64ec06928a68879b175ddce994f6c901462161b31d551ee9d674765bc004dfce";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/bg/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/bg/Thunderbird%20161.0.dmg";
       locale = "bg";
       arch = "mac";
-      sha256 = "397412318af48d8e31766f93e5d09732e1f95beca3d1d61f2c2adb967da6be21";
+      sha256 = "d8bc1ed71e832d418b536c81f00c83f13d6da7fd6c97e241e06116cc93feaf25";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/br/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/br/Thunderbird%20161.0.dmg";
       locale = "br";
       arch = "mac";
-      sha256 = "07aa09c5c1bb49c419f4041dfc2627817c6986d5ffeae2e066be254219dd9348";
+      sha256 = "76f5e142a32a86aca79229b51d4dad50da0c64117d8f0b2e885f411c6f4c813f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/ca/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/ca/Thunderbird%20161.0.dmg";
       locale = "ca";
       arch = "mac";
-      sha256 = "65b2431ed7465e924b152a46ec3a9fe89a9e93a538e257d91154ede19cdf3a33";
+      sha256 = "4510dc692fe9b5f4c2573c85eb7cec2824c5e778195b1ee745e58156d093c57a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/cak/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/cak/Thunderbird%20161.0.dmg";
       locale = "cak";
       arch = "mac";
-      sha256 = "92bde2d24647fafe5ac3100775ed878f1f1675e7364d34adcf955420bf36a66d";
+      sha256 = "33682dbb432ea0dcc20ef184080bf4a7a11e52924dd92d2b9c08a1fb099c523a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/cs/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/cs/Thunderbird%20161.0.dmg";
       locale = "cs";
       arch = "mac";
-      sha256 = "2987be706f34390bb259b43ee75f2c66e10ee2db6024e6bebffda828b6a28200";
+      sha256 = "79e9513b6acc2aba960fb3316db253891edb8085f8d109116991443cfbcc498f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/cy/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/cy/Thunderbird%20161.0.dmg";
       locale = "cy";
       arch = "mac";
-      sha256 = "28b655b7ca13c2d02482407c0a1d70d6c6463d0df24ef010ad4000683a91b477";
+      sha256 = "46e283970bceb7ae4f85b6255973ee09140e59fa310385ed4cc5d2a84fa61f3f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/da/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/da/Thunderbird%20161.0.dmg";
       locale = "da";
       arch = "mac";
-      sha256 = "5ecae47cfd10358bce1f369681f428fb5306ea8d2032dffe344059e21f5204a9";
+      sha256 = "18d576cb000b6baaa5f3641bd4600119e93fb21ae0c914a1e698d6f57a04305e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/de/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/de/Thunderbird%20161.0.dmg";
       locale = "de";
       arch = "mac";
-      sha256 = "77133882ae9e85b86fa24af0c791ab56e3c461e2af2da0293aabeb7760828ffd";
+      sha256 = "77d5cbd482b2624371ae0e3d3c877fe055d27411a3b6a191cd3d5595ac9db10d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/dsb/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/dsb/Thunderbird%20161.0.dmg";
       locale = "dsb";
       arch = "mac";
-      sha256 = "18782eba1555ffaedf3ed7b299fdc7e619cdb06dc1ea0957d625b2a188e25487";
+      sha256 = "c8f5565fea07a875086789eb57dfa4d189c7d4a366b1c57c9a69fce19abb3969";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/el/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/el/Thunderbird%20161.0.dmg";
       locale = "el";
       arch = "mac";
-      sha256 = "a7470c123228dd59cbf8ec3266d8f9ac386564ba62f8b718b3186280a323598b";
+      sha256 = "85114e832b54e48ee07f50e0cb3b3697fee9200f76848fa095773164f87add5e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/en-CA/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/en-CA/Thunderbird%20161.0.dmg";
       locale = "en-CA";
       arch = "mac";
-      sha256 = "3714b9f767cd000f599a04ee43860bddbf31dcf76749c1b38f9088515b1a549c";
+      sha256 = "4853234097ccd2895af172abffd42367ad60e128496f7c4d8a15f9e432d5a852";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/en-GB/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/en-GB/Thunderbird%20161.0.dmg";
       locale = "en-GB";
       arch = "mac";
-      sha256 = "de3de60607096a5b01f21afa72cd5379eaf217b08795be95c7aae378ac8cd0ac";
+      sha256 = "7ae20786557d57495a367bd0c47c7a0b5d8cd20d08eeb2b647111aa3ab6a779a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/en-US/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/en-US/Thunderbird%20161.0.dmg";
       locale = "en-US";
       arch = "mac";
-      sha256 = "9741099ff0653382a3661bfb9fc9f588557e9a839dabda83b627a846fe85b215";
+      sha256 = "bbeb4b6682efcc8164c1f5d6795e9793839e106bdfd0a8d13ab4e8d8af9f98f4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/es-AR/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/es-AR/Thunderbird%20161.0.dmg";
       locale = "es-AR";
       arch = "mac";
-      sha256 = "d3b2bf3cf181b71731f7c960712cfeca2bb1b489b5cb314402a4d638ff8fcf5d";
+      sha256 = "59300ba4391b1f2e819c6f0e3799748a194eba953fc57fdbbcdf2616e6c24966";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/es-ES/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/es-ES/Thunderbird%20161.0.dmg";
       locale = "es-ES";
       arch = "mac";
-      sha256 = "71c927dc5436449fcd2d7223b301b1052302adc20b8a892b7a83474c2c5539a3";
+      sha256 = "67bd59a671358ad4f690e89b0ac0a1f98fa3c024ad0a65fc74923679b58a576b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/es-MX/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/es-MX/Thunderbird%20161.0.dmg";
       locale = "es-MX";
       arch = "mac";
-      sha256 = "5d6ce88e91ead96b5ca33cee8879163d9e59840991b617bcf1adb75bbc8df9a7";
+      sha256 = "bfc16e44830408d8f6a1c9ab4127f4c4c4f1b657a1be8fade09e6cd2e4cbfa34";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/et/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/et/Thunderbird%20161.0.dmg";
       locale = "et";
       arch = "mac";
-      sha256 = "8ffbc0b6455d5144e42b4ea3ff2a5af0559e9caad9667f2575ece9bfe98559a6";
+      sha256 = "cfae33539d486b7a3993d6ff6da48cb09622bdf6c22d434c208ba0fe6aebe2ee";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/eu/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/eu/Thunderbird%20161.0.dmg";
       locale = "eu";
       arch = "mac";
-      sha256 = "c4452f0f6cd7388f05b259cf17476d54e46f6d1f09e90be16828bb9dc37f6567";
+      sha256 = "c5185e1637bc1887f89f46ff611a1ae39572c8536f2ec488416b9e073540385a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/fi/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/fi/Thunderbird%20161.0.dmg";
       locale = "fi";
       arch = "mac";
-      sha256 = "eab85c1a091b5a066e6ac2aeda0b25014e1e341d9f5b593de1c11ddb7721d942";
+      sha256 = "026b8d11f3aaa2b2940e4573dd8a0040105eb713f1beeadd393a6a327c7b793f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/fr/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/fr/Thunderbird%20161.0.dmg";
       locale = "fr";
       arch = "mac";
-      sha256 = "20e68363caa1257dd7e05b5e99cb3f572f5dc0b2ae4070eb797884f26b05ecc3";
+      sha256 = "9c37ca56afa29d14a9de865aca0033028b7c4b4cd341eac45d5a723adc4e5c71";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/fy-NL/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/fy-NL/Thunderbird%20161.0.dmg";
       locale = "fy-NL";
       arch = "mac";
-      sha256 = "19c9098efbdaffd7fcc6ddc3abb179abb08f0614f415a69a77a7e050c875da19";
+      sha256 = "ff049d601092e40e7c5cd7e2122346ee0fbe46d14e8c2287ede038af7773fead";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/ga-IE/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/ga-IE/Thunderbird%20161.0.dmg";
       locale = "ga-IE";
       arch = "mac";
-      sha256 = "7829e1f6376c590a92878221563d258e2635b7b2c33385c99e6f104c4b76d177";
+      sha256 = "246c160159f153c382dbe89e32d509c3ecd09539f136fb45154c13845533d8e6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/gd/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/gd/Thunderbird%20161.0.dmg";
       locale = "gd";
       arch = "mac";
-      sha256 = "3f989b3cc5f3b6bac672b8f44fe47f37894e4d399f47c941b1fd10265403aa17";
+      sha256 = "5ad56ba8877ec1181998720875333c97728e7cf1f8a7e79afb6e5bcc9a02cdb5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/gl/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/gl/Thunderbird%20161.0.dmg";
       locale = "gl";
       arch = "mac";
-      sha256 = "b07513cd7c122fe9fec643ac6f2183bbb2f7fdda79096cc6908a34348c2ab214";
+      sha256 = "5be659d90b7e339aa8e649e73c5b1d1a2b26970e2ff689f313630b1d1c5947d7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/he/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/he/Thunderbird%20161.0.dmg";
       locale = "he";
       arch = "mac";
-      sha256 = "b97a6682fbd532f4c91414e42a661ffcec096212bb7460c628e18abf909facfb";
+      sha256 = "953289e953ed7ce31cd5d11d42f3af6152c03c718f1c3abf91913f44a0d77c8b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/hr/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/hr/Thunderbird%20161.0.dmg";
       locale = "hr";
       arch = "mac";
-      sha256 = "8f7526026aa9d8cf440e934a2a78c3d06e46059db17c121536370b45b60f0c03";
+      sha256 = "63888d77e4cb446a913fdd1a26115ede79f2a80cc1997321aedab261a8c18498";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/hsb/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/hsb/Thunderbird%20161.0.dmg";
       locale = "hsb";
       arch = "mac";
-      sha256 = "1535ade5a119033a7cc10844375e41637c3801fae69abd0febef3a3c8c317005";
+      sha256 = "8cc78d3da47bade5036dbd2c24e89922f2055ac219a9186364393d2c6ca90cf5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/hu/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/hu/Thunderbird%20161.0.dmg";
       locale = "hu";
       arch = "mac";
-      sha256 = "2a5374867a6d62cca01fdad85859fd5fb11255dd65604fd926fe9be7d0158112";
+      sha256 = "abf97a3e69915916c8ac513425e5bcb4af15202028739f41ce1e391be0180650";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/hy-AM/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/hy-AM/Thunderbird%20161.0.dmg";
       locale = "hy-AM";
       arch = "mac";
-      sha256 = "e985da870f35be493743c6a67a7f116c523e76e3be2e60ae8a97c57f6f11ff34";
+      sha256 = "26caecf16bbcabb377b5f32be2df14ec911bda2a5bba6795e794ebe9dc9fe11f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/id/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/id/Thunderbird%20161.0.dmg";
       locale = "id";
       arch = "mac";
-      sha256 = "7ce0df16818e9880b30c94f358cefc520d6c24d4ae21ef3d3a88f70762e21f68";
+      sha256 = "9608e95c400e627864224e50cc6c8ab0cb642f8ebffcdb28c20a02b93910c97c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/is/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/is/Thunderbird%20161.0.dmg";
       locale = "is";
       arch = "mac";
-      sha256 = "77868fd5fa792665d957bf3c1601798c46400cd819af8a9fe03c151fdc2e43bc";
+      sha256 = "d884a6b5f5c3ccf810666e27a0cf2050b9c16634f9608d1098be19b25063ac18";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/it/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/it/Thunderbird%20161.0.dmg";
       locale = "it";
       arch = "mac";
-      sha256 = "0d1882fa9bae804dbde00115e93ea1d068ad73cdca7d06d241a5f659d4e6d334";
+      sha256 = "d3fbb02262672615beabf859a00b799412d871fedab4189e196b8fceae1f9542";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/ja-JP-mac/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/ja-JP-mac/Thunderbird%20161.0.dmg";
       locale = "ja-JP-mac";
       arch = "mac";
-      sha256 = "f019194848a6587e5c3e54feb6f5db107b4b07cd5e8d1b2cfcc7d85c20683de8";
+      sha256 = "cfca94f5db64c92dc18d2fbc1f8b68c9536c31a2629503ee8df6babfa9ba6dfb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/ka/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/ka/Thunderbird%20161.0.dmg";
       locale = "ka";
       arch = "mac";
-      sha256 = "1c3220e1e2b92482e593f31c4a4d7e1fdcb89d07a8ebb63d5c1eb42f875a8d36";
+      sha256 = "4416d56773f35059c90fe075c93c43b9a13d8a46fe3848e4c408c91d5272ccb4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/kab/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/kab/Thunderbird%20161.0.dmg";
       locale = "kab";
       arch = "mac";
-      sha256 = "99582eb0124b8432fbb79c6f53945b8dabc1fe8f4a925b7b52f80a58fa3dff84";
+      sha256 = "f315f2c2f0aed90b25e5908a38d361c234262ae68c81ec2a9933b23e813c4f01";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/kk/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/kk/Thunderbird%20161.0.dmg";
       locale = "kk";
       arch = "mac";
-      sha256 = "ab87a5561d98058254bf373bd6ef3e20150cc315541c1c60888277de58728e9d";
+      sha256 = "b9905b8d946da91379c637565e8efb34c7aa7da27a3b78191c1e264dc3ebf8dc";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/ko/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/ko/Thunderbird%20161.0.dmg";
       locale = "ko";
       arch = "mac";
-      sha256 = "cee6b087fe2a28e93a441391b506320821be9e534214216958f31797186919e7";
+      sha256 = "2a0dfd6fc55cff4384d7c8b08afb3895dc9bea11ad34710a4798c3c298338a9b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/lt/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/lt/Thunderbird%20161.0.dmg";
       locale = "lt";
       arch = "mac";
-      sha256 = "644b78d563ed1ffb96849a599eb38c3c4b4e61d51d3b696d6b722be385599e6a";
+      sha256 = "a3b1a24f72ce6efe71d488519e1a518a892012133652ed4bfa0aa8da0099c21a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/lv/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/lv/Thunderbird%20161.0.dmg";
       locale = "lv";
       arch = "mac";
-      sha256 = "c0d1cc8f870734e3c06297f77a80f50d3ca17407e62db3977fd79a4625bf21f1";
+      sha256 = "13d98389b9d1310f1e57502e128c4f9a81fefa14e0835b276baa51a2fcc2b8f8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/ms/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/ms/Thunderbird%20161.0.dmg";
       locale = "ms";
       arch = "mac";
-      sha256 = "5bf9b438027b59a25b046e101a56bc4c2296bc8d257383440f7d11cdedf710b8";
+      sha256 = "1c803cb0de52d9a1fa70acd6fac5e061bd6b662a0e25b61af2f012ee5bfbb8fc";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/nb-NO/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/nb-NO/Thunderbird%20161.0.dmg";
       locale = "nb-NO";
       arch = "mac";
-      sha256 = "29a25d48345c534d7f10b6502db08f27c564d4cb269a8a65723ab15e09fd1962";
+      sha256 = "9b9fec4faf9d41b244418c4a756d5a1972e887c333950f7ebc4a53ca82a6d9ca";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/nl/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/nl/Thunderbird%20161.0.dmg";
       locale = "nl";
       arch = "mac";
-      sha256 = "53f9523abdfad6114b7a8b1cf213fd28834af76602469e0ef2c8a4bbf5a54c51";
+      sha256 = "83b2046c58891f5a9867f598da1ccfb2e4c62a74aa2aadfdbecb9338aa8e2674";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/nn-NO/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/nn-NO/Thunderbird%20161.0.dmg";
       locale = "nn-NO";
       arch = "mac";
-      sha256 = "13521f5141317d2713254582ec5adf1b16b07e1c1f66ffe373a96aeb4a8f0439";
+      sha256 = "cf7b93f85a00a7129408bb1f8d16242720dbb0c162c58e2c572d18a3d0713dc9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/pa-IN/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/pa-IN/Thunderbird%20161.0.dmg";
       locale = "pa-IN";
       arch = "mac";
-      sha256 = "eda43839fff0cfb7e07fd05d7014ef309a25d9aedaa841e3a4fb6bb9e9e566de";
+      sha256 = "c83fc790bc7c0e96828f1f5f47bbd3f22857b3f6edb780d7c05d95a8595f3e04";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/pl/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/pl/Thunderbird%20161.0.dmg";
       locale = "pl";
       arch = "mac";
-      sha256 = "50fe3f932a824944fcd1da65ecbd3a394c365e956ce4fb7a8f5e73a7202bdecf";
+      sha256 = "9c746357b79df1bbe7919c17e130e456a427f1c4b15c11c6775e4e5b9d1eedc0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/pt-BR/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/pt-BR/Thunderbird%20161.0.dmg";
       locale = "pt-BR";
       arch = "mac";
-      sha256 = "5451bb42a8c3101147a70819aebd0706e9f9b6196c3628f039dcbdf302b0c9ac";
+      sha256 = "7b3fa865efaccb5e1e00b4f11eeadfc78bd0450fc10db2626c113b9555f7f3d1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/pt-PT/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/pt-PT/Thunderbird%20161.0.dmg";
       locale = "pt-PT";
       arch = "mac";
-      sha256 = "95fb5c0b701f986a6ebef73c770544f9223eee729d92d645a62809538143a17c";
+      sha256 = "443c9644e7f77077650aa2eb36945131bb3380d10bd17a4d103e1bb2b7cf51c8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/rm/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/rm/Thunderbird%20161.0.dmg";
       locale = "rm";
       arch = "mac";
-      sha256 = "548e9493206f3919caa7b4b5581f1dea72e386155ebf1ec76828af5d8e070651";
+      sha256 = "9398dc11a4c73788b929ee3bf865be0600f1ea7540915e322d10f695c5831683";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/ro/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/ro/Thunderbird%20161.0.dmg";
       locale = "ro";
       arch = "mac";
-      sha256 = "64d88283184e451de66afdaf625314475a47e71b01b9918d6d2acee09194d316";
+      sha256 = "d990dd540f539409be704d153ccf70b80b77b465e0a4fad66ffc0872efa47bdc";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/ru/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/ru/Thunderbird%20161.0.dmg";
       locale = "ru";
       arch = "mac";
-      sha256 = "2eee1da8007f88b30d109f4c2468274a3ada3944ac4869eb7bf6e7c84d6d1065";
+      sha256 = "72ae44209e61003e813abc81eb8f36e1de8e95034aab9aedb6f85f320cb7c91d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/sk/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/sk/Thunderbird%20161.0.dmg";
       locale = "sk";
       arch = "mac";
-      sha256 = "2b499ae29e99e021c3386b918987ee6559a3d8310aad54d935a7b1b30f631983";
+      sha256 = "dbb94ea032a89b495ca32ee712f81e860b5af83c4f096b6fcd72a396c703c26b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/sl/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/sl/Thunderbird%20161.0.dmg";
       locale = "sl";
       arch = "mac";
-      sha256 = "0f78845204ffd2136b1dbb136d7c500b36bca0206d422464187e02fc5397de76";
+      sha256 = "a0fc77ba463ad5f0d288e254abe51bfc3b405a64dddcc8f649d2fc6554c938ad";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/sq/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/sq/Thunderbird%20161.0.dmg";
       locale = "sq";
       arch = "mac";
-      sha256 = "b28d09e6a5aa0f53f1f9753a012ba09c6e0e5c6e0cbfd33e2ea445ddd26a59ef";
+      sha256 = "6c932a6c57cf3f4fd3b7239d64b97b1fb14a82fa0bba3222f04c689602839636";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/sr/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/sr/Thunderbird%20161.0.dmg";
       locale = "sr";
       arch = "mac";
-      sha256 = "34a801a033a547b8ad78d3528d6592da3f7e3499c449268cee20f8d7beceefbd";
+      sha256 = "19506bfd49c7d379e61dd3db6bee9e16acf15b3dd51c4cae976598df0cad981c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/sv-SE/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/sv-SE/Thunderbird%20161.0.dmg";
       locale = "sv-SE";
       arch = "mac";
-      sha256 = "79d7458b0c8869c550edf2522651976807b6134b2d7165a79576e39bc2ba1c0a";
+      sha256 = "14d7bb346e5799919099ee00ff12283b6448ed937a776f83cd5434c936b3a4b7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/th/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/th/Thunderbird%20161.0.dmg";
       locale = "th";
       arch = "mac";
-      sha256 = "b741cb654d56e0796d9b230e16f259b4df9a4b323375f3e05e65212bf9993aa9";
+      sha256 = "a2e603c5a8f3c077053656a64a13be2e98f0ddeb0c9342213e36c637521af085";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/tr/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/tr/Thunderbird%20161.0.dmg";
       locale = "tr";
       arch = "mac";
-      sha256 = "e3efa20afd4736d8ec3df1de1f8ae1b6a17ff8c117072e6f261b693045968e9b";
+      sha256 = "ca4df43a6541c661bdb707108761d17666e555a3fb7cc81aee85a760d8f641e6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/uk/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/uk/Thunderbird%20161.0.dmg";
       locale = "uk";
       arch = "mac";
-      sha256 = "235e52c4183eaa11fc3fde352983e5b69a05a67343c23563f69654f082e46d8d";
+      sha256 = "bc06bf818b9d810eb59c353b4dfeeee1e2734d57493d38a4100c9ec46b7d11da";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/uz/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/uz/Thunderbird%20161.0.dmg";
       locale = "uz";
       arch = "mac";
-      sha256 = "29e91ffecc16889819c4f3dfe5efcbbe7b8c028a51192b558b7068cc00d78806";
+      sha256 = "988f76d697208f23b04e32ed706bb7fb1f6f991b111ca4e79e70de592d7e8b08";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/vi/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/vi/Thunderbird%20161.0.dmg";
       locale = "vi";
       arch = "mac";
-      sha256 = "2c397fe670931b72fd03a6db56b7d4d08edbf60e07e496e74e9d2bfbb104150e";
+      sha256 = "6cd69b5627d7bba0b78349adf2b790610b9e4d97b7c2b60aea3d79773a2d05ca";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/zh-CN/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/zh-CN/Thunderbird%20161.0.dmg";
       locale = "zh-CN";
       arch = "mac";
-      sha256 = "1b6f0b27004917e943b0ce55ea04d1280c3a33fe588117cc7f6e3a9819a00045";
+      sha256 = "b256543afe8a25a06f04553b2bb50776226e161f52d769c34b470acf8f9f10bd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/zh-TW/Thunderbird%20160.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/161.0/mac/zh-TW/Thunderbird%20161.0.dmg";
       locale = "zh-TW";
       arch = "mac";
-      sha256 = "e4a3902857a8195b9dc9b7eb485740d38e86ca5c31f10e1f3a5432391d0bf608";
+      sha256 = "81c8f3987108a88b4fc7f18ada232bf9b03b3734ef2b397f36eaf294713d2c77";
     }
   ];
 }

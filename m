From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird-latest-bin-unwrapped: 159.0 -> 160.0
Date: Wed, 18 Nov 2026 16:28:33 +0000
Message-ID: <589984.patch.f16ead9d1084@nixpkgs.nixlore.dev>
In-Reply-To: <589984@nixpkgs.nixlore.dev>
References: <589984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589984/commits/f16ead9d1084ac902e7107fd8a498f7a3affc507
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fe73689ecc84154a589a24b6d7e39129cd0128b1)
---
 .../thunderbird-bin/release_sources.nix       | 530 +++++++++---------
 1 file changed, 265 insertions(+), 265 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
index ac91484f7de9..9bbda7b3002d 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
@@ -1,797 +1,797 @@
 {
-  version = "159.0";
+  version = "160.0";
   sources = [
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/af/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/af/thunderbird-160.0.tar.xz";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "f3f181407c8cef93a1cc6c37358e0584691242cda9d55b8537a58bfde53bbbea";
+      sha256 = "12beca3c98622bf4ed05fabcc31c87316c8f06b9fc4b8d7655674eef3c803e91";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/ar/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/ar/thunderbird-160.0.tar.xz";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "d28ec3f111004a36baac57151295093e8772b58de6f87a00401fa91ba053f705";
+      sha256 = "42ccd84eab34f5c9a1cefc54717f0a9757628749602f96e1c36b6fa5ee1d8bd6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/ast/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/ast/thunderbird-160.0.tar.xz";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "e4e6081b7dec2f57cde98066a35f18e4c67791bd4e0f72c138a453aff3daadee";
+      sha256 = "10fa5000378194290628c44fb6adc9120c9a8de90264a3bd6466d1e9d520dbcd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/be/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/be/thunderbird-160.0.tar.xz";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "4857a7844b7635e7ff612c77f8b0a7db6edbcbd1e29cea3327f79ac45f5c25ed";
+      sha256 = "0266e4dc832201f727e4cc5ae23898716055821f96eecaf413e3e4d2b574dbb2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/bg/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/bg/thunderbird-160.0.tar.xz";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "d38feca1b259025ff74c47c2ce924c84a6214732c06ac128f948a532a742657e";
+      sha256 = "5c8957d6590517131cf755546f14dde5c9d8ea3cfc55be3552653be35bb90723";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/br/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/br/thunderbird-160.0.tar.xz";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "cb3a6852a4c065acc1b3ad0f87a0edcae5f4b65fa4f18e884e7a0e5316f7bfc6";
+      sha256 = "a85ef53d76528c98eb2d6788b1ea163dfd04a5fe5592fad14dfbeafc053ed79e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/ca/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/ca/thunderbird-160.0.tar.xz";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "0fee95dbd91770324ce1d1cfe040bf4e6777a120583a39a7e2a89806926a8a0b";
+      sha256 = "991cdfffe467d1206636f3e5874a2cebc4ca483a122ebe5579cf218c0dc275e6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/cak/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/cak/thunderbird-160.0.tar.xz";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "233cea2c0d70182fbe5dbc87075afa2d5f3ab715712d544bf009e108a954368f";
+      sha256 = "3b4420ca1b8f351018a573e8b4b68732431fa453620da1d63141206f7dc41406";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/cs/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/cs/thunderbird-160.0.tar.xz";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "425f8c226559953d8fe9580e56d7a7bef9af9ce4a46035f75cdb3ecacd747470";
+      sha256 = "bdb3bd3919e920b33b888a9a54ed4e805131da4605214bfd251a3e1ce14b83ac";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/cy/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/cy/thunderbird-160.0.tar.xz";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "b627f056f78595055965d4e5355dd5197dc0caeb4699965bce267c673e8cbc24";
+      sha256 = "89f44e069e389a9506801a1333b87132f74ff61666261025b34fc98379399156";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/da/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/da/thunderbird-160.0.tar.xz";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "69d40606aa6de4ab4719ac52fcabf0174af521d2a87ae1b2a9614508db512afa";
+      sha256 = "75668924a912c77525dfa6f5a84bf554874e9ef055c267a680c97b736a180b8c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/de/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/de/thunderbird-160.0.tar.xz";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "8b1f90274d58cea881d09bf7fc91158f1263c1c1525f560664ee3dbbd91aa00f";
+      sha256 = "a2d9421758d2935b6c94a775611af588cae873a393d5f1bd5142e27ddbe52c79";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/dsb/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/dsb/thunderbird-160.0.tar.xz";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "f6bdf3e650514347a4199de3bb976e69c9107e2e73043f895055cc80c06bd0bd";
+      sha256 = "666a75d56bdaa87e1aa37461d50388a190c9df6d30703745f2a5c4ad6822a40c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/el/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/el/thunderbird-160.0.tar.xz";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "9c588640045587f2559085662404a0bfe1d2a827248fefd5d71a9e48da8d4d2e";
+      sha256 = "fe6088eb1f93ac9e5739a1faf317142b245792c4127df4335ac40144aed36786";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/en-CA/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/en-CA/thunderbird-160.0.tar.xz";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "5bbe8290d66c69156de197806919c3352d0066207e659f91d1fd33f57690afb7";
+      sha256 = "b69d785e1c235f842ff94aba793ac03295aa041c079af32d1fca8c66739b69c2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/en-GB/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/en-GB/thunderbird-160.0.tar.xz";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "1ded2cef7bcba4b34eb592eecbbe112545f1fdf74f4419c30196447333096dfe";
+      sha256 = "bcf543d3a3760780454a5689fd6502fb883ba229a6efeb5197120935b523c70b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/en-US/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/en-US/thunderbird-160.0.tar.xz";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "a7cb57c4dfec66e566e1cbbdcf7e0aab67aad7262dd0ab38b4f4e8df2b771074";
+      sha256 = "41d15339d61a267328b81090e69417db6b65c05c8ebc7b9b721217102a6914ab";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/es-AR/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/es-AR/thunderbird-160.0.tar.xz";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "b3c9991b8b0be1dce6f0a87ed6750d054c88b49f5bad2c05a17914b4b940a68f";
+      sha256 = "dc46a992839a9a13179ad423c5d7d5d96c90973443834a5838c1b8aba3bb23cd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/es-ES/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/es-ES/thunderbird-160.0.tar.xz";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "0539bb70936f83a75b494424a2944ba5e400e38360f498db943cb13744e5530c";
+      sha256 = "4c30f310689844cc428a7f981d0de7811bd7391a892a9f2126754b73d40efa53";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/es-MX/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/es-MX/thunderbird-160.0.tar.xz";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "dd6e33c8d74b1a4653435035263f2bac0162f641b0976d839225b53b5ef9a942";
+      sha256 = "1525fc1424db8a15723272599cdd0b480d010a1709bbabdf4b08e940f9a74a95";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/et/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/et/thunderbird-160.0.tar.xz";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "46e4bf6b45489483a81ca30e43ec97790cc6cb1d540a15b6518a4b182b5beeaf";
+      sha256 = "ffbbaa7be775a62ef1b2d3b2c9b76a7e254d943d76de3c6afbe7ee58dadf7796";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/eu/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/eu/thunderbird-160.0.tar.xz";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "1cb0e003e2da2c411ccf7f99c456e477f83ee487bc4921fd1de04c842cd482bf";
+      sha256 = "db6f0000cebb8a5e3a3047b73e802eb8b64c12b2eeeaa0375f262122a61f0e20";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/fi/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/fi/thunderbird-160.0.tar.xz";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "6e7a44954e9d32afbde1f7669a2036f5efcdcfd1707b3987114cedf3f735699e";
+      sha256 = "011ce0186d1b9b55b915e33a724be6f09a9230787988460e2b413a641bbbacbe";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/fr/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/fr/thunderbird-160.0.tar.xz";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "1ea6544ae6e2e9996f1079b35a9ef0b23a2ba39a67f659d9b027b1c376dcf868";
+      sha256 = "4aabcf395022ba01c735b9ea2992b7b95a6e269a344203223ce27d7b1c32b51f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/fy-NL/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/fy-NL/thunderbird-160.0.tar.xz";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "fa99dc64e8656bfc34dcc80174c7c582ffb71c9a51701eea6b853757b467ffa4";
+      sha256 = "9409a5bdd0c53354817b1d7d85cbb115f8f93bd6a25ee79532d4d99c43b12f22";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/ga-IE/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/ga-IE/thunderbird-160.0.tar.xz";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "2cc62d669d7d926e82c1bd2f522c157f2f24abcfe4aa9acd3937f98e7536d505";
+      sha256 = "a066696a8a56c07389260e03d4d1a1fc7913871230329760d91c43aa22a2849b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/gd/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/gd/thunderbird-160.0.tar.xz";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "b8e3e2559b542a6fcfb25827ea1e47aabee5f81fa05c2e43bff1098a439c2a90";
+      sha256 = "d9244f4704f0023518719d56fdb32da6874c6b411531b2a38ab82e786f7fb9a0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/gl/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/gl/thunderbird-160.0.tar.xz";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "459da4c7a68ace9df596473f5c00d66084feabadb52d307c97bcc41c1e8f593f";
+      sha256 = "7fde5d1b6464e8f2dd6820fee0b82d0bc620f84eeafdf0d12bf5597d12723db5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/he/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/he/thunderbird-160.0.tar.xz";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "2869df83c298186a02f8c2dca5151c3815fa002cecee21649dad0e2a181319f6";
+      sha256 = "4bc3504f8ada71cd1020c622950698bd06c18749c4d1e543d630fa4a45b6d0be";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/hr/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/hr/thunderbird-160.0.tar.xz";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "dc8fbcbb510ef3824a342061259aa6b3800162166b790f88f5965c662f5e7ad5";
+      sha256 = "ea60a5d18559dab4bf396a4c4a767a70af3a2d2fda5bcee6dae09659df194c94";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/hsb/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/hsb/thunderbird-160.0.tar.xz";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "1c70657842df36ac0a7611d99cf90d253ba5bb6f424ad8ba229f812024892678";
+      sha256 = "90660fe597dfcd432800251d1d51e671829bcbae211e19aaceb4cc3af6142a8b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/hu/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/hu/thunderbird-160.0.tar.xz";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "0347bdaf4bbec580ebe76e9a64e116ba0dbb8f036b8e4bf290f1f64537e96407";
+      sha256 = "8ad2345ee56c01f67378a7763cca498699985c5674374e33fcb31a2841333b59";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/hy-AM/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/hy-AM/thunderbird-160.0.tar.xz";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "e00f631fac3892bca1e1d22d2cdec1cb2dea26a5ac66432c8e92a9856f83aac9";
+      sha256 = "faacc0acf5be5cd7966728b2b26d9248fae8f08d8e2e3566f34e6544c9751f2e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/id/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/id/thunderbird-160.0.tar.xz";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "1fd3a372e4dddf3bda3c9031ef264fd2a166ee9d2c411120561544d2bc76edee";
+      sha256 = "7cf137c2fe93248c528a58003f1acf6d63ca831ffc050a3e0a87ba662ba53771";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/is/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/is/thunderbird-160.0.tar.xz";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "f20e2650cbcd2b48e83d270f54c60e97da1d947c3b8316e2c8ca1f79344ff736";
+      sha256 = "4293cbba5746cda1163ef5cc5650175be30c83b0dadb3d9e6ab722876173dac0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/it/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/it/thunderbird-160.0.tar.xz";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "e2e8d80adf0d418ed16886e597c3f2eed7e56f6ab57ddd402da8a997ed7e8bed";
+      sha256 = "055477510e84db765f114586963f5efab4b03ac1365a38ba64a80faf929c69a6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/ja/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/ja/thunderbird-160.0.tar.xz";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "aa9338b266a40febaea7b1fd8aeee1f8e7bd49ee014de27f0afce3d16e7f46a7";
+      sha256 = "05f5a2010ec27f294432a2dda26e98503286bee17924219f2e926855b6933406";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/ka/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/ka/thunderbird-160.0.tar.xz";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "1f2124a7bea5b4277ce607c131e59dafe32353a3c78110ae59944381a9a3d75b";
+      sha256 = "a3ecb318f339ee7910432107b51e2593aae7cf94df1a0733210f1781ae6ed592";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/kab/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/kab/thunderbird-160.0.tar.xz";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "9f15fcaff45f2c0ccc7bb1ce8814403d932a05e8ead4f6c0a153339acb2ef155";
+      sha256 = "013577cfde49016b7ba437fd74088beae11c63ce7f7c4cfc5fa625d628bb1e77";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/kk/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/kk/thunderbird-160.0.tar.xz";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "8e8accc57beb896f081887c00671300310ac4082dad634d9e199f492dcd517cb";
+      sha256 = "f39e07612e1bb806bfee6963906c63605fcd0ddc510a1321059bcfa9f81c4328";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/ko/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/ko/thunderbird-160.0.tar.xz";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "dd4eb8adb9f2ba3f83b8d30f3d4d0a29392f406265c6876f7f618562f4462a51";
+      sha256 = "94020476a8a9c5c5c573dc59d631d157df331d4cdda3ce4da2b8c30ba09c227a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/lt/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/lt/thunderbird-160.0.tar.xz";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "054a5df78a437069cbdf1e8390ddf231fba1f762eabeb54677c5cc742c6776e8";
+      sha256 = "ae486d72067159125bb67dab6c5e5621f7cc9c80da761b0bdb2525ea0d63d3d0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/lv/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/lv/thunderbird-160.0.tar.xz";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "dd3bc72e1b26d612bdecc43bcaad4bf5c8be217db6dd5fa229f7376760cd5311";
+      sha256 = "a1496ad2ce8c97eae1368bd45b1f21440f38d309d36ccb4551ab6edcaf70fb10";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/ms/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/ms/thunderbird-160.0.tar.xz";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "a3ab669c15f3e6b04a652d1fc8c2d32fa934507d6f416e49f8f6061a1054f9c9";
+      sha256 = "cf035d2106e10c1083ddd242a06188d792d40dfd4341389b8602cebdce2fd993";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/nb-NO/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/nb-NO/thunderbird-160.0.tar.xz";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "bca201e4de799d6b2ddc82545b77b50a0feb464a2a4aa6d8529b99b908dba7bd";
+      sha256 = "b2267c7522e8f684e7c62f8ea68aea7d961dbdb36134afd335c4581e23702ee1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/nl/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/nl/thunderbird-160.0.tar.xz";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "57d35def08079e01901088902828bde2258ed7290f63f340eaf4b8b72fbe0b4d";
+      sha256 = "b6a868c2c3e1f7457d7ddbc83cac63128813680d5f56874010fdf03c60c1e019";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/nn-NO/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/nn-NO/thunderbird-160.0.tar.xz";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "2e4385ec394ec1b65291c0f64c429ed9050743fdb8a38dca909c58746cc1cdf8";
+      sha256 = "4300e6bc6764b3f187ac26cf268d41a6b8ada7833039059e9db9ce15d286d8a8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/pa-IN/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/pa-IN/thunderbird-160.0.tar.xz";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "ff73d38177206819c3d26c6e508d6afc103b050fe9f890ff1f80bf0a1ce03a09";
+      sha256 = "fd50bd0240700d42da512e911f51d0fab1f8b858cce2df8355ffdb07191f3f6f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/pl/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/pl/thunderbird-160.0.tar.xz";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "6700a415e62c9c42df26d8c006d941169e49ab38c4f0b6b1e98c26c6cf22e7b3";
+      sha256 = "5eefdc691587133f8b99801a69d922238b16d169265f2fa9d438e49ec4ac8d67";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/pt-BR/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/pt-BR/thunderbird-160.0.tar.xz";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "50d949a4dd7ef941a3d174d605caef4cdf9c62ba72563430614f284a34bef7dc";
+      sha256 = "242f1b825a075c24f6c4c6d016ddbf99f4cec953e3aec600a1e11fd23be7726c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/pt-PT/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/pt-PT/thunderbird-160.0.tar.xz";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "1d808abe6e4c9b3be43e0a220d328e8b8ea5a27b34f5dde8083d52f40cf40bed";
+      sha256 = "1a4867467947b750aee87229ef599ae8a2c66398715687c71f0fa50f300dc048";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/rm/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/rm/thunderbird-160.0.tar.xz";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "ce795d1e3095a5338fad20b6d7845ce8b46ef61bbd7f354ad0c84bc777826762";
+      sha256 = "05dee38395d517e14eba22c71a25929ded792b58a30fc845586c9874af5bf5af";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/ro/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/ro/thunderbird-160.0.tar.xz";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "bcf67607e7555a6a1caa55c7b5838e2a92157c87f0a0bc9fb29a3efd22df023b";
+      sha256 = "6290751fd3444b492328a4c81655c9c60160a4e57032baed40f87450a0bf25d7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/ru/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/ru/thunderbird-160.0.tar.xz";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "090fdb24c7a3f4a2836443c31fdd06be2a5722f708d2c622c9d0c627c65f3931";
+      sha256 = "0ff40a1f9f081133a7d7102ce49be7eff52a778c36f10672fb82f1bf48b713f3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/sk/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/sk/thunderbird-160.0.tar.xz";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "5066f4392a0ec60006fb4c2fba92d7499422a4051d078cdb072515581afee973";
+      sha256 = "962f1a8e00ce70b799505c50021ae70a606cce10ac00d6f8b957a46ec3be76d7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/sl/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/sl/thunderbird-160.0.tar.xz";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "396ff3cef5038a5c85583a902a181adf6f922a600414491093568cf877644eeb";
+      sha256 = "aee0a266da70fd26016221bbf032a9be833e06cca233823453688547011bfe93";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/sq/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/sq/thunderbird-160.0.tar.xz";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "814101c2c5a6436b49c727db5c5378eae0fe19c1606dc43d9ac7229d06517c27";
+      sha256 = "cb78157a09a902068c656f33e344342880c8f993abd98d173e7b8f4259f6c30e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/sr/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/sr/thunderbird-160.0.tar.xz";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "056629aa18045567af5cb0dc6e0cc1bf576f9b4474e1d245a321683763ee11aa";
+      sha256 = "a3b3ed1de7ae0377f442b4e4862a47b19bf53157eb47949d6825b15c6343ef47";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/sv-SE/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/sv-SE/thunderbird-160.0.tar.xz";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "fab51a1f831300694be57d0f59362dae5ff09f090a25d61c3308e9d1beb67a13";
+      sha256 = "15111502055e5a2ac9f788fcf1f229abf777a6507ca539f19e5161a862964f2d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/th/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/th/thunderbird-160.0.tar.xz";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "96341b05ba5f31e0c959ae763f83893bab98651dc69c536fdaa57a130a11c2c9";
+      sha256 = "1dfe010839e2c6cb055213da003e58d10b3704f8080f23d417458eaed6f7b577";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/tr/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/tr/thunderbird-160.0.tar.xz";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "28cb7fab516534deff0ccff77228c3bcaaacab4dd5739ae012e5c34f5a75efd3";
+      sha256 = "bd8015c17e71ebf8fb956498376c18b0c1cada4a761934da97779d79c78dcf96";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/uk/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/uk/thunderbird-160.0.tar.xz";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "22e12543702fc763d6f6ee7d8e0e424a22ed06c51b1ba075bd4263f280764ef7";
+      sha256 = "c80d9e0e4cfd47d3df0da912e852d7df8d5067e1e54a90a4c21913a6201740b8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/uz/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/uz/thunderbird-160.0.tar.xz";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "15fd9345c995346f3c8d0c565590799e31f2ea34dba118c8a25019a90e7edcb9";
+      sha256 = "57ae53eaf1727a740ddbf75f085d8776e690d135b19830715dd42f20ed598d85";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/vi/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/vi/thunderbird-160.0.tar.xz";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "dc3090977e55402747267a60a9b25e8b6ca047b68b3435304738c67c3e0a8c48";
+      sha256 = "a6bc3666d1827780bef7207da39bc1a4735704ad28e267b092997b63b3ec9300";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/zh-CN/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/zh-CN/thunderbird-160.0.tar.xz";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "3115f3ccad8a3f068462fa9ba0adeabf1bd6c6d360978cbcc7a374b8a4e21b9c";
+      sha256 = "9eeb5c2807b1647fe0d304399f29fb671da12e0dc860c2d1d5bbf9aea4098f6e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/linux-x86_64/zh-TW/thunderbird-159.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/linux-x86_64/zh-TW/thunderbird-160.0.tar.xz";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "4ac6c55d9dcf6b5c13b9e4cc107706467524cc17b9275bc7597e53d419821105";
+      sha256 = "c6551560ace42926c59f82ed742a4a1819eb1a60e279f1d87e58cf79e86c2027";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/af/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/af/Thunderbird%20160.0.dmg";
       locale = "af";
       arch = "mac";
-      sha256 = "ddf7f82ae986b118df2651652d62605c5b856d3fb63d57570eaf79cbe3d43934";
+      sha256 = "fb334252517f3e959989f4f9d4f46d4aa0898f783a13f72785b98f4251e30ef2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/ar/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/ar/Thunderbird%20160.0.dmg";
       locale = "ar";
       arch = "mac";
-      sha256 = "e99035549feea76b3b043eb8c49ea750c9734ad8e1526501b808907c38589c74";
+      sha256 = "0b58f26e9a2f24b4bd23f15a815703b6a475b60b8060dcd136394fa5cc71eb73";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/ast/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/ast/Thunderbird%20160.0.dmg";
       locale = "ast";
       arch = "mac";
-      sha256 = "79477773efbe4e3eec18313624ba0e6d453acf36ee0ba7601295571277a37fe7";
+      sha256 = "3d27c3108bf381a8e73867ced8c88bb2c772b6b4714b63c0f6f66cbc22d46008";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/be/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/be/Thunderbird%20160.0.dmg";
       locale = "be";
       arch = "mac";
-      sha256 = "297aa88110f15561700d67bfbe4e2870fec30d471b29760bb0efa30f7c24d702";
+      sha256 = "b269e0aebcbfc80b9a2145d506e6c3b4e264eef63f619081e3f964efc9f7d422";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/bg/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/bg/Thunderbird%20160.0.dmg";
       locale = "bg";
       arch = "mac";
-      sha256 = "9fbae7a28a48f714879b1d889005e2462f789e89fcf6281464670e3844686e7b";
+      sha256 = "397412318af48d8e31766f93e5d09732e1f95beca3d1d61f2c2adb967da6be21";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/br/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/br/Thunderbird%20160.0.dmg";
       locale = "br";
       arch = "mac";
-      sha256 = "8ee726d7efb1d852f300482ddc4f2daca64b53e7d4e609a2a14ea55030351ef9";
+      sha256 = "07aa09c5c1bb49c419f4041dfc2627817c6986d5ffeae2e066be254219dd9348";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/ca/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/ca/Thunderbird%20160.0.dmg";
       locale = "ca";
       arch = "mac";
-      sha256 = "fb448dd10e4f83189fbde4055e5d616603a6c16ea01b99d00f033c656ee7825a";
+      sha256 = "65b2431ed7465e924b152a46ec3a9fe89a9e93a538e257d91154ede19cdf3a33";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/cak/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/cak/Thunderbird%20160.0.dmg";
       locale = "cak";
       arch = "mac";
-      sha256 = "dfc1e4e3ca5d5a2d521dd9c60419ddce335f1b63cb118168f29160bb5190e64f";
+      sha256 = "92bde2d24647fafe5ac3100775ed878f1f1675e7364d34adcf955420bf36a66d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/cs/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/cs/Thunderbird%20160.0.dmg";
       locale = "cs";
       arch = "mac";
-      sha256 = "d308f86bd57da6d233a22c951e58db6b125619580ad6107b9f67cbd2ac206085";
+      sha256 = "2987be706f34390bb259b43ee75f2c66e10ee2db6024e6bebffda828b6a28200";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/cy/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/cy/Thunderbird%20160.0.dmg";
       locale = "cy";
       arch = "mac";
-      sha256 = "b678b0b792e11257c489d0e45e85aea459110a6b9e7fc957ff146b9700a990ea";
+      sha256 = "28b655b7ca13c2d02482407c0a1d70d6c6463d0df24ef010ad4000683a91b477";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/da/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/da/Thunderbird%20160.0.dmg";
       locale = "da";
       arch = "mac";
-      sha256 = "9750eb85731d92c466e128872698a8ef7e15afb5e2b535dabd72806798bbd938";
+      sha256 = "5ecae47cfd10358bce1f369681f428fb5306ea8d2032dffe344059e21f5204a9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/de/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/de/Thunderbird%20160.0.dmg";
       locale = "de";
       arch = "mac";
-      sha256 = "cf4c64398d153a3557856f69cae0b51078b6418df80cd1f2140f5e2a0b11cca7";
+      sha256 = "77133882ae9e85b86fa24af0c791ab56e3c461e2af2da0293aabeb7760828ffd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/dsb/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/dsb/Thunderbird%20160.0.dmg";
       locale = "dsb";
       arch = "mac";
-      sha256 = "847c84b65060ed569d69d83da720244f3b2eb6e8fd39737e2e1bccc1e75df8da";
+      sha256 = "18782eba1555ffaedf3ed7b299fdc7e619cdb06dc1ea0957d625b2a188e25487";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/el/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/el/Thunderbird%20160.0.dmg";
       locale = "el";
       arch = "mac";
-      sha256 = "c2bdcf5a405bff84ffd0c338a54ccd8a534af9f8ba832af67552f8c3ce626835";
+      sha256 = "a7470c123228dd59cbf8ec3266d8f9ac386564ba62f8b718b3186280a323598b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/en-CA/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/en-CA/Thunderbird%20160.0.dmg";
       locale = "en-CA";
       arch = "mac";
-      sha256 = "4c311807d5a37da6d9ab91037ae48aaff964ced9386937df3218fa903aa9bd0e";
+      sha256 = "3714b9f767cd000f599a04ee43860bddbf31dcf76749c1b38f9088515b1a549c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/en-GB/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/en-GB/Thunderbird%20160.0.dmg";
       locale = "en-GB";
       arch = "mac";
-      sha256 = "a0fee4de6afb0d56b1eab6824bd40a5f56abd86d643c525a204d4920c7c157d1";
+      sha256 = "de3de60607096a5b01f21afa72cd5379eaf217b08795be95c7aae378ac8cd0ac";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/en-US/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/en-US/Thunderbird%20160.0.dmg";
       locale = "en-US";
       arch = "mac";
-      sha256 = "b3cf8931c832ba69ba632675e1663bbc0bced77e61f2bf9424cc06a9170f3427";
+      sha256 = "9741099ff0653382a3661bfb9fc9f588557e9a839dabda83b627a846fe85b215";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/es-AR/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/es-AR/Thunderbird%20160.0.dmg";
       locale = "es-AR";
       arch = "mac";
-      sha256 = "060775d43c3d6179d7bd465fe26e048a5576b61028aa9e12d49a1cfb21a5b911";
+      sha256 = "d3b2bf3cf181b71731f7c960712cfeca2bb1b489b5cb314402a4d638ff8fcf5d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/es-ES/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/es-ES/Thunderbird%20160.0.dmg";
       locale = "es-ES";
       arch = "mac";
-      sha256 = "593639b199372a88adb21651cb774574e9adb9e0915a87138874dcc54dd28d5a";
+      sha256 = "71c927dc5436449fcd2d7223b301b1052302adc20b8a892b7a83474c2c5539a3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/es-MX/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/es-MX/Thunderbird%20160.0.dmg";
       locale = "es-MX";
       arch = "mac";
-      sha256 = "6d03e45015b0c96d7f6d956728e5aa1a6528267cf0cce8449ae9352a3e65989a";
+      sha256 = "5d6ce88e91ead96b5ca33cee8879163d9e59840991b617bcf1adb75bbc8df9a7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/et/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/et/Thunderbird%20160.0.dmg";
       locale = "et";
       arch = "mac";
-      sha256 = "b95de8d7545ced2d8249b578a9d9d7f485b11701c9160c961b68e380e1a06b9f";
+      sha256 = "8ffbc0b6455d5144e42b4ea3ff2a5af0559e9caad9667f2575ece9bfe98559a6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/eu/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/eu/Thunderbird%20160.0.dmg";
       locale = "eu";
       arch = "mac";
-      sha256 = "a87e26ed969545055b61df8258aee078ed23b3a7050e18894a4b0dea23b50544";
+      sha256 = "c4452f0f6cd7388f05b259cf17476d54e46f6d1f09e90be16828bb9dc37f6567";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/fi/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/fi/Thunderbird%20160.0.dmg";
       locale = "fi";
       arch = "mac";
-      sha256 = "8e33e0dbd2355e5da0a75e9891ba9dfea12d655d56e803c796cbc1521e520339";
+      sha256 = "eab85c1a091b5a066e6ac2aeda0b25014e1e341d9f5b593de1c11ddb7721d942";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/fr/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/fr/Thunderbird%20160.0.dmg";
       locale = "fr";
       arch = "mac";
-      sha256 = "eec0d43db02a8d2b7427da1c63a9c042d17cccb03324ec2918cbb0a90fbeffa9";
+      sha256 = "20e68363caa1257dd7e05b5e99cb3f572f5dc0b2ae4070eb797884f26b05ecc3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/fy-NL/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/fy-NL/Thunderbird%20160.0.dmg";
       locale = "fy-NL";
       arch = "mac";
-      sha256 = "1937018eee02e06f0505fb4e260ababd3d46a6963ad4cdb220a58a0fefc3a174";
+      sha256 = "19c9098efbdaffd7fcc6ddc3abb179abb08f0614f415a69a77a7e050c875da19";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/ga-IE/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/ga-IE/Thunderbird%20160.0.dmg";
       locale = "ga-IE";
       arch = "mac";
-      sha256 = "aef7f5b26c6169978aa7358b91f18aea1359846e69ae748cafe887589850f92e";
+      sha256 = "7829e1f6376c590a92878221563d258e2635b7b2c33385c99e6f104c4b76d177";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/gd/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/gd/Thunderbird%20160.0.dmg";
       locale = "gd";
       arch = "mac";
-      sha256 = "804e9cd7e10f710dfc3a7582ab741796b7e2eb441a3032d62b7756a278c90faa";
+      sha256 = "3f989b3cc5f3b6bac672b8f44fe47f37894e4d399f47c941b1fd10265403aa17";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/gl/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/gl/Thunderbird%20160.0.dmg";
       locale = "gl";
       arch = "mac";
-      sha256 = "c075637ccece8f6c0729183abc3f4354d70ebdf4cb33b93e64e73b02ae8d36b6";
+      sha256 = "b07513cd7c122fe9fec643ac6f2183bbb2f7fdda79096cc6908a34348c2ab214";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/he/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/he/Thunderbird%20160.0.dmg";
       locale = "he";
       arch = "mac";
-      sha256 = "6d48b733273b558345f48cfc27075c5a00138aa4fa6e210e1fa555def31205bf";
+      sha256 = "b97a6682fbd532f4c91414e42a661ffcec096212bb7460c628e18abf909facfb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/hr/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/hr/Thunderbird%20160.0.dmg";
       locale = "hr";
       arch = "mac";
-      sha256 = "e7fb6ccc7e0357b8ac54b06e942d4fe68deecbe2de7d4c46f37b372d09e2b07b";
+      sha256 = "8f7526026aa9d8cf440e934a2a78c3d06e46059db17c121536370b45b60f0c03";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/hsb/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/hsb/Thunderbird%20160.0.dmg";
       locale = "hsb";
       arch = "mac";
-      sha256 = "dedf38de6cb1307d9849072f8f341963085315090a5e5c4fde302a01bf427284";
+      sha256 = "1535ade5a119033a7cc10844375e41637c3801fae69abd0febef3a3c8c317005";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/hu/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/hu/Thunderbird%20160.0.dmg";
       locale = "hu";
       arch = "mac";
-      sha256 = "6e72ea513b0bfdfea3eda91fe6190f1a43dbd811ed079c3f1f1baa90835abe50";
+      sha256 = "2a5374867a6d62cca01fdad85859fd5fb11255dd65604fd926fe9be7d0158112";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/hy-AM/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/hy-AM/Thunderbird%20160.0.dmg";
       locale = "hy-AM";
       arch = "mac";
-      sha256 = "20921bb3c6cf70dbf158beaead116718f4040306cd34236685e1261a67023767";
+      sha256 = "e985da870f35be493743c6a67a7f116c523e76e3be2e60ae8a97c57f6f11ff34";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/id/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/id/Thunderbird%20160.0.dmg";
       locale = "id";
       arch = "mac";
-      sha256 = "a98372af4fcd1657f4e9bf46ba21ab6edad33eeac69c1b2fa8a383d6597220bd";
+      sha256 = "7ce0df16818e9880b30c94f358cefc520d6c24d4ae21ef3d3a88f70762e21f68";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/is/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/is/Thunderbird%20160.0.dmg";
       locale = "is";
       arch = "mac";
-      sha256 = "5ff17984dfe686fbf79adb60054cad8367ed04a873584d25dc6be67b65c46ecf";
+      sha256 = "77868fd5fa792665d957bf3c1601798c46400cd819af8a9fe03c151fdc2e43bc";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/it/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/it/Thunderbird%20160.0.dmg";
       locale = "it";
       arch = "mac";
-      sha256 = "c228c857fd976b4669f11e1222ffc3a0f9ac7909092bb89b815fc332caceb968";
+      sha256 = "0d1882fa9bae804dbde00115e93ea1d068ad73cdca7d06d241a5f659d4e6d334";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/ja-JP-mac/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/ja-JP-mac/Thunderbird%20160.0.dmg";
       locale = "ja-JP-mac";
       arch = "mac";
-      sha256 = "1f99b21e2367fb751bd1158e52cd5f6520382db9a8bf17577e603c5f604abf8a";
+      sha256 = "f019194848a6587e5c3e54feb6f5db107b4b07cd5e8d1b2cfcc7d85c20683de8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/ka/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/ka/Thunderbird%20160.0.dmg";
       locale = "ka";
       arch = "mac";
-      sha256 = "124a4e95638eb23bb240e2a2362c298f122e340842fccc018fee726495c64c05";
+      sha256 = "1c3220e1e2b92482e593f31c4a4d7e1fdcb89d07a8ebb63d5c1eb42f875a8d36";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/kab/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/kab/Thunderbird%20160.0.dmg";
       locale = "kab";
       arch = "mac";
-      sha256 = "7426a9cce292cee49597136709ccde468ff6733a9757bf59a8e8b4c68c5cfd47";
+      sha256 = "99582eb0124b8432fbb79c6f53945b8dabc1fe8f4a925b7b52f80a58fa3dff84";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/kk/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/kk/Thunderbird%20160.0.dmg";
       locale = "kk";
       arch = "mac";
-      sha256 = "a17bf523e6819fd9bc26be40c16bc78d061e22d1a7a8a1c0e563c166ee583114";
+      sha256 = "ab87a5561d98058254bf373bd6ef3e20150cc315541c1c60888277de58728e9d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/ko/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/ko/Thunderbird%20160.0.dmg";
       locale = "ko";
       arch = "mac";
-      sha256 = "c964e8636d362ec241f86c4460c9a7894d34a87416acdf0ece0a5c0c1aa6fdeb";
+      sha256 = "cee6b087fe2a28e93a441391b506320821be9e534214216958f31797186919e7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/lt/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/lt/Thunderbird%20160.0.dmg";
       locale = "lt";
       arch = "mac";
-      sha256 = "ef9b20bc1acb1e8b619d786add104741c35302a71444836e95be50299ce844a6";
+      sha256 = "644b78d563ed1ffb96849a599eb38c3c4b4e61d51d3b696d6b722be385599e6a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/lv/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/lv/Thunderbird%20160.0.dmg";
       locale = "lv";
       arch = "mac";
-      sha256 = "d49f62f84c0ebc1ade1e80fd50e2f5f9acbe305ee270e10d5f510a82c915d298";
+      sha256 = "c0d1cc8f870734e3c06297f77a80f50d3ca17407e62db3977fd79a4625bf21f1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/ms/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/ms/Thunderbird%20160.0.dmg";
       locale = "ms";
       arch = "mac";
-      sha256 = "73f5bdfb5aa2a76eda300c22331605a71834fdea710c7a52f7db4e627e31c72f";
+      sha256 = "5bf9b438027b59a25b046e101a56bc4c2296bc8d257383440f7d11cdedf710b8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/nb-NO/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/nb-NO/Thunderbird%20160.0.dmg";
       locale = "nb-NO";
       arch = "mac";
-      sha256 = "e8620b7cf13a09c3e6ae397d47ea3a5f3f2bea734d5e8545908a8d5298f88c7f";
+      sha256 = "29a25d48345c534d7f10b6502db08f27c564d4cb269a8a65723ab15e09fd1962";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/nl/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/nl/Thunderbird%20160.0.dmg";
       locale = "nl";
       arch = "mac";
-      sha256 = "d4458f2e2701cd94f4fd6d4b1442da80e48e5633ac28b5c621aee9310aa41de7";
+      sha256 = "53f9523abdfad6114b7a8b1cf213fd28834af76602469e0ef2c8a4bbf5a54c51";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/nn-NO/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/nn-NO/Thunderbird%20160.0.dmg";
       locale = "nn-NO";
       arch = "mac";
-      sha256 = "b6e8dfb9eaf60e9d0ca44d0441ffaeaad09fafbebb861e8d362450473a6251a5";
+      sha256 = "13521f5141317d2713254582ec5adf1b16b07e1c1f66ffe373a96aeb4a8f0439";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/pa-IN/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/pa-IN/Thunderbird%20160.0.dmg";
       locale = "pa-IN";
       arch = "mac";
-      sha256 = "29037545b1e12199fcaec01577d5ca893c7743452ecf3958e81e8003cee1a9ef";
+      sha256 = "eda43839fff0cfb7e07fd05d7014ef309a25d9aedaa841e3a4fb6bb9e9e566de";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/pl/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/pl/Thunderbird%20160.0.dmg";
       locale = "pl";
       arch = "mac";
-      sha256 = "3a6f93ad0b58f959d72c97a694d4dc1c1bb62cac5faebf2f9f8d377514739f52";
+      sha256 = "50fe3f932a824944fcd1da65ecbd3a394c365e956ce4fb7a8f5e73a7202bdecf";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/pt-BR/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/pt-BR/Thunderbird%20160.0.dmg";
       locale = "pt-BR";
       arch = "mac";
-      sha256 = "3312337e1143f9fa85136594264191e500f69ab14bbec70d3d81dd65357f9a09";
+      sha256 = "5451bb42a8c3101147a70819aebd0706e9f9b6196c3628f039dcbdf302b0c9ac";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/pt-PT/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/pt-PT/Thunderbird%20160.0.dmg";
       locale = "pt-PT";
       arch = "mac";
-      sha256 = "58cbda954e53a743ec96cb58a8f350ca0a502ebdd3f2f8c6a71a400d7579941c";
+      sha256 = "95fb5c0b701f986a6ebef73c770544f9223eee729d92d645a62809538143a17c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/rm/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/rm/Thunderbird%20160.0.dmg";
       locale = "rm";
       arch = "mac";
-      sha256 = "f04b0f0112d15a61536d3c682044ea89f6875c2ffa620e867d1680453c3684e4";
+      sha256 = "548e9493206f3919caa7b4b5581f1dea72e386155ebf1ec76828af5d8e070651";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/ro/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/ro/Thunderbird%20160.0.dmg";
       locale = "ro";
       arch = "mac";
-      sha256 = "c49b79b3f5df85be7b6446dbc75fc43f6cc6fcf79320db3bca88b4cbe9f8cc6d";
+      sha256 = "64d88283184e451de66afdaf625314475a47e71b01b9918d6d2acee09194d316";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/ru/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/ru/Thunderbird%20160.0.dmg";
       locale = "ru";
       arch = "mac";
-      sha256 = "670f765e6240fd8eae0dd4d1647b83ec7f18e3f652820768436bff989e7230c5";
+      sha256 = "2eee1da8007f88b30d109f4c2468274a3ada3944ac4869eb7bf6e7c84d6d1065";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/sk/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/sk/Thunderbird%20160.0.dmg";
       locale = "sk";
       arch = "mac";
-      sha256 = "9ec35e90db50d557d57926e0e0af08904077bd1f36cc83251ea1aa3e8979c11a";
+      sha256 = "2b499ae29e99e021c3386b918987ee6559a3d8310aad54d935a7b1b30f631983";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/sl/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/sl/Thunderbird%20160.0.dmg";
       locale = "sl";
       arch = "mac";
-      sha256 = "473860f6d59fb45b2a2707033c067736d3a685f1aa5ead800117dbf651b2c0fd";
+      sha256 = "0f78845204ffd2136b1dbb136d7c500b36bca0206d422464187e02fc5397de76";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/sq/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/sq/Thunderbird%20160.0.dmg";
       locale = "sq";
       arch = "mac";
-      sha256 = "e58a97b5fc553886c48f4d9efbc8c38a052dcce5a59661ac7bbeeda6bcb50df8";
+      sha256 = "b28d09e6a5aa0f53f1f9753a012ba09c6e0e5c6e0cbfd33e2ea445ddd26a59ef";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/sr/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/sr/Thunderbird%20160.0.dmg";
       locale = "sr";
       arch = "mac";
-      sha256 = "d4be00926b6d94cb41c2331fe023500ed48296c528f218d02819a02800c68171";
+      sha256 = "34a801a033a547b8ad78d3528d6592da3f7e3499c449268cee20f8d7beceefbd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/sv-SE/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/sv-SE/Thunderbird%20160.0.dmg";
       locale = "sv-SE";
       arch = "mac";
-      sha256 = "7906be0c1b4edeaad334590b210e21656fe266633fd493eaf8959b4ff8bbc9b2";
+      sha256 = "79d7458b0c8869c550edf2522651976807b6134b2d7165a79576e39bc2ba1c0a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/th/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/th/Thunderbird%20160.0.dmg";
       locale = "th";
       arch = "mac";
-      sha256 = "5795791e4de7582ec9d1628011a6597500dc1cbbda477fd8734460fbd21c86f5";
+      sha256 = "b741cb654d56e0796d9b230e16f259b4df9a4b323375f3e05e65212bf9993aa9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/tr/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/tr/Thunderbird%20160.0.dmg";
       locale = "tr";
       arch = "mac";
-      sha256 = "d050167a86fb81db543cdeceb5d0fa92122f7cd8098c5d7e3f97069ddbdd9e81";
+      sha256 = "e3efa20afd4736d8ec3df1de1f8ae1b6a17ff8c117072e6f261b693045968e9b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/uk/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/uk/Thunderbird%20160.0.dmg";
       locale = "uk";
       arch = "mac";
-      sha256 = "962f89a7fb35cfb03933692b340bd6e7b5044ce4859fda30d75eaf64c2b94b81";
+      sha256 = "235e52c4183eaa11fc3fde352983e5b69a05a67343c23563f69654f082e46d8d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/uz/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/uz/Thunderbird%20160.0.dmg";
       locale = "uz";
       arch = "mac";
-      sha256 = "71f7c615863de73f43dd1aafb3c1571fa8758a3a6c775a6231f0e6708cbabfa3";
+      sha256 = "29e91ffecc16889819c4f3dfe5efcbbe7b8c028a51192b558b7068cc00d78806";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/vi/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/vi/Thunderbird%20160.0.dmg";
       locale = "vi";
       arch = "mac";
-      sha256 = "edc700941589ab246914c4a71c1b9d031a392d3c9605cfca063dd1542ba0e5f2";
+      sha256 = "2c397fe670931b72fd03a6db56b7d4d08edbf60e07e496e74e9d2bfbb104150e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/zh-CN/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/zh-CN/Thunderbird%20160.0.dmg";
       locale = "zh-CN";
       arch = "mac";
-      sha256 = "e2da8125156cc944f68244af571e36f4ed891f305a52afad1dae06687415c42e";
+      sha256 = "1b6f0b27004917e943b0ce55ea04d1280c3a33fe588117cc7f6e3a9819a00045";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/159.0/mac/zh-TW/Thunderbird%20159.0.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/160.0/mac/zh-TW/Thunderbird%20160.0.dmg";
       locale = "zh-TW";
       arch = "mac";
-      sha256 = "a9c9dc1078e2680a22797d24ac6311ff7005bb24c551a0b6a9c1bbe78ec42ed0";
+      sha256 = "e4a3902857a8195b9dc9b7eb485740d38e86ca5c31f10e1f3a5432391d0bf608";
     }
   ];
 }

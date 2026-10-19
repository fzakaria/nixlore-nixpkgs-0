From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird-esr-bin-unwrapped: 153.4.0esr -> 153.5.0esr
Date: Mon, 19 Oct 2026 15:00:05 +0000
Message-ID: <576025.patch.c7d1d7391f8c@nixpkgs.nixlore.dev>
In-Reply-To: <576025@nixpkgs.nixlore.dev>
References: <576025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576025/commits/c7d1d7391f8c84ecbfda1dacf15989ab4c507fbe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 19021239bb1f8d7bae2a1142dbaceaa6c07cc134)
---
 .../thunderbird-bin/release_esr_sources.nix   | 530 +++++++++---------
 1 file changed, 265 insertions(+), 265 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix
index 27c74f00399d..6966e88a8a6a 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix
@@ -1,797 +1,797 @@
 {
-  version = "153.4.0esr";
+  version = "153.5.0esr";
   sources = [
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/af/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/af/thunderbird-153.5.0esr.tar.xz";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "c4274b0b81d010366471b53e66e741b78194d919357798acae8196b81f551403";
+      sha256 = "c177a379447df9790984391d7ae075c6243d68e127de37aa4f7be88eda92ce30";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/ar/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/ar/thunderbird-153.5.0esr.tar.xz";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "f95c195e3090f5d0b884596f01939ce35705e23e2cdb8dad686468963e8f307f";
+      sha256 = "298f265da4522a8fe73de63193af77fec996171422d0c0f7b4c561344b042aea";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/ast/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/ast/thunderbird-153.5.0esr.tar.xz";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "70dc1773a95ddff8b4bd6e1207e0c28dc7bd4672ce6fea290d72d41a15e8c314";
+      sha256 = "c26d6554d1b13398daa343b41f8c42532d47118d4200053fa5adad8dcbe8834c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/be/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/be/thunderbird-153.5.0esr.tar.xz";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "6a04e0e05d44d60d1dd3f06de7960b84a43ad73a9744461a63d39ac76372b224";
+      sha256 = "39d02136cf99babca04bde5104c407f58a5851ae0e75c9c98ee7d501e26ff510";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/bg/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/bg/thunderbird-153.5.0esr.tar.xz";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "dfdff59429cf6891f53ab0eb2f9baf75cff4bb937e9f725e7b2f5daf42be94e3";
+      sha256 = "94a31fc0ff416a7760b78c5a333fb09655106d68e11a582ac84d27df8fe58efc";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/br/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/br/thunderbird-153.5.0esr.tar.xz";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "3c18f0e1aca806a93e1891c7d3daefeb6588e569688bec7498030810ec51125f";
+      sha256 = "8ecefa37b7f536177e011cd88e0eedc9fdab1dfb106b748d35e4bba6836ce235";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/ca/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/ca/thunderbird-153.5.0esr.tar.xz";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "abb5a363d0d7942387b628369dca216fea0c0b9b6c545f219d0d5c0924b68837";
+      sha256 = "b6be44f9c451148cf261d72d1d4c4b6e55a7da82a50b48867961bc9919c12f59";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/cak/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/cak/thunderbird-153.5.0esr.tar.xz";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "e292f8328a1303ffe2b4393d6f538c0444a500d9217cc394d4be7bb7e270d2d1";
+      sha256 = "287adbefeef288fabe55ce62805c856c5b7051be770891b9063ef44d4f7a2801";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/cs/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/cs/thunderbird-153.5.0esr.tar.xz";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "7f0a3bb3a6a4be8364fcde58e136ffed67776e3f103255be2f9ef6d7a00e5ae9";
+      sha256 = "479e93b38f3f222eda4c076cc46c16aed9e5b68f6bd79added5ca5f64d61ab14";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/cy/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/cy/thunderbird-153.5.0esr.tar.xz";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "768e251d6980cac2a35927b235717771819568447f8cc89a1e66302de2cbdad0";
+      sha256 = "cad9cbc8cde30aa1097d6c2017e5d2d8f2272b07ad30c7cffe6e72039b7ed6db";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/da/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/da/thunderbird-153.5.0esr.tar.xz";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "cb7edef0f642ce113fa1583ad9159db10b238cb5e40ae6f8e255f3f34c125658";
+      sha256 = "e63247c580f9a98fc55d0dcc937ae4b729734319324f9efae67ed8efb539544d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/de/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/de/thunderbird-153.5.0esr.tar.xz";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "fd87458b93d310e7bb28f794feeae7acf16ce9857cb0657f2ac0cfcbcfa00522";
+      sha256 = "12db92990967330fdd68f12905d239ea522a7d5aa36bfefb439792cd7fd88bbb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/dsb/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/dsb/thunderbird-153.5.0esr.tar.xz";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "faab755ab06504893a0d0b7fbc1bd8d2b9368d50cca1bcb773b21b70a67bdbe7";
+      sha256 = "7f34d6e3880c845f77c5d17c54fd49daddc73c2985564fe295a519a6ba5a1c65";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/el/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/el/thunderbird-153.5.0esr.tar.xz";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "fca50948913d10d66d19a76349d638da67188195b809ae74841d2ae6ebb9c317";
+      sha256 = "abea4e661645dc14191c9ceb607dd438a43d3b00c3afb9e5f8d40bc7684600b7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/en-CA/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/en-CA/thunderbird-153.5.0esr.tar.xz";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "a14bbb292d682a6e84f84e8c519dc45229389b29031a08da7ca4f3ee84d9d573";
+      sha256 = "159b49464e82647bc9245dbbd958c0e41860184c8bc8f5b5f6771c74e3f9166d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/en-GB/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/en-GB/thunderbird-153.5.0esr.tar.xz";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "16b5834c1d13d99491be4d0dbd247ca6b9a50735692f54fdd7f916c442a050ac";
+      sha256 = "03d28525fba1054bd021667e2b9e2af3ce4829b591683e7ae51e1c5cd1e0bcec";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/en-US/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/en-US/thunderbird-153.5.0esr.tar.xz";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "fa5dc77f6dce0347a9672df86a13df23231a74f9ac5459b935e7e64f83d73428";
+      sha256 = "e99ca8c8f6cbf0d2f1d0126ea5514d3e7a4d1bd67e4393077f3be6517a997566";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/es-AR/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/es-AR/thunderbird-153.5.0esr.tar.xz";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "1509623847ceb8f0a8df720e22ca7d229baf9f64ed89aaa5fe58dcd2b7438656";
+      sha256 = "411e096ea0cc38f3fd5c6edb6905fb18090fc4f7e47e59fbbe6d6fbaa09b6e47";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/es-ES/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/es-ES/thunderbird-153.5.0esr.tar.xz";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "6afe9d904fcdf1c99eeef32c3dd528dce8053b079cc98060d0b7aa3570cbe3f1";
+      sha256 = "e459ba416e81f7f3b91a3d447fc219e37c5d79f2125b00d404a2fa1b89c3a9a2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/es-MX/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/es-MX/thunderbird-153.5.0esr.tar.xz";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "07e9759feac50b19c3966b941084f7f667fc9aeb23ccf7bdf84a8e3f51ec0a77";
+      sha256 = "fa428d4537e2d2653c39c034a30fedc77cd8ae16ae1093ac40db2226c9caa417";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/et/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/et/thunderbird-153.5.0esr.tar.xz";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "8075e1c06c1b980d6c619b9e7f2d901560921600baf6048a587622cc866db736";
+      sha256 = "76090f7e67e11b16bc7ff22cfaa87fa89842b82a9d2df77a5b9bd2876c4879aa";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/eu/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/eu/thunderbird-153.5.0esr.tar.xz";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "a5e405072891bb155efafefa2a4a04083a9ada0bf8ba0a8fb2d8183e4c1fbb3f";
+      sha256 = "2996da349e6c3517b4a89e09bed6dd92ebb4877cd47efddef64d6cf691c67c14";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/fi/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/fi/thunderbird-153.5.0esr.tar.xz";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "733d21445a67a5dfe24b5d6354435495b061a054d29344bfcbb5c1e97a48701e";
+      sha256 = "82466958f7e7c7a5f7397562db02ec3507c960d29daf2aea19f85fe330723d38";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/fr/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/fr/thunderbird-153.5.0esr.tar.xz";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "e553f73eaffc18174ee8c407b657ced7924681971718a38646b06ae0f9fc525c";
+      sha256 = "7e8c047bc7f02f89f1ef92e3fc23bb426d2d1ea3e69fa973e332fc4aca849386";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/fy-NL/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/fy-NL/thunderbird-153.5.0esr.tar.xz";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "b532ecefa91084974f2b091dd4edbed0d7da05195486c6f94319cdfdb649e111";
+      sha256 = "59dc225ce11d551f5fe9a87ad00705c07edcb0635d6c77d4ab9eab90bb9e7ed0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/ga-IE/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/ga-IE/thunderbird-153.5.0esr.tar.xz";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "1c7e8cc728b2e63ada2437951df880c5111d340cebf432a8efd0c7fd2205ef8d";
+      sha256 = "92e15c5c0e3a7ebbfe8022b7b0097bfb4cca8b63039e4570e78448cbce4d4b9e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/gd/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/gd/thunderbird-153.5.0esr.tar.xz";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "ddeb69cfc0061c0c303a99236258a11d32a3d9f85f7e14c4ba232d78eea102d5";
+      sha256 = "dbf8b4ce57b7c64f1e772e2182f4a8d3acb6bd5b331f0b2c7c252160b574d164";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/gl/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/gl/thunderbird-153.5.0esr.tar.xz";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "8dc23127a589465e28c47c5d52c14cca6b7b88474aa384894c2f5a380a1dae3e";
+      sha256 = "b9c2d82146088e6b2af4690d79c9988d2990ad0e932808aa28d209f3b3198ad2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/he/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/he/thunderbird-153.5.0esr.tar.xz";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "97ab446972d209850e13cdef395a732ad70b1b07eda341d5eb0b3cb2838bfb7a";
+      sha256 = "12a4ab3eb4dc3f6b1d40aa64b8827c6a6e30a85242a2475aceb4fb6d16202644";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/hr/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/hr/thunderbird-153.5.0esr.tar.xz";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "ceedc76c82535d5e0fd59611aa50f79ea6166f74d2211c21702ef36c36d17feb";
+      sha256 = "801837dfa92c0b41832b56059ba2667978d91842356fbd703f14c4da90bd80af";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/hsb/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/hsb/thunderbird-153.5.0esr.tar.xz";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "e4b581c6018765c0ec249ea08f488842e28ca443272c97a74b6cbfcfcc0865c2";
+      sha256 = "7703c656e735a47bcf35ff7b9623833bcc5a5727f8b60965c87fb6df64be1610";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/hu/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/hu/thunderbird-153.5.0esr.tar.xz";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "01e422b29fdb3a79f6e93b77150f32781bc0f8643dbcedb116cbd5a00e131fe3";
+      sha256 = "d9a29f16ed7b12aebc338dec35c8e1dc4d50c5f6ddb5184b5427242948882787";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/hy-AM/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/hy-AM/thunderbird-153.5.0esr.tar.xz";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "9844df84a81525885f86639448c90fcc816f5a59bd0c9b0c6cf4e7b1783da013";
+      sha256 = "3ca6b2a9690626420338081fb1e9654b42cd47b714df7116e0cb84d56c529841";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/id/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/id/thunderbird-153.5.0esr.tar.xz";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "aaad99056081e23b4aa47bb99e2cfbeae85ad9a0c912b35cb1dd36f0e6ba490e";
+      sha256 = "151c6dc19962544c259887400003d73444cd852ee4cabe6238f1cc6f53728ff0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/is/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/is/thunderbird-153.5.0esr.tar.xz";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "51990ff507a58275e09c220bc0732d317f1613291256332d82b3b55598333124";
+      sha256 = "8290e445e244fbab9ab9e3dc9f69dfc19c95057f9fb513976aa8d200dc7b5981";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/it/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/it/thunderbird-153.5.0esr.tar.xz";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "4d2b95c052a2b3a23a287e0782214040eef764abac23e25a04777d1b3f00f596";
+      sha256 = "39d967d0ebcda5253776f6ea6a582224a6b1f4c90f92bb16c3355e51829fb847";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/ja/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/ja/thunderbird-153.5.0esr.tar.xz";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "bf7d8aea2759ad9b0ae9240a72ea670b76f8ebf5440206eff1788ec6427bd03e";
+      sha256 = "cc54e5a3cc4c633194842ee2de0c2fd9007c18b56d13f4cd3a12d6d4df1a6936";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/ka/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/ka/thunderbird-153.5.0esr.tar.xz";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "87251a17b59c1ed2366bbf4421c68f92128e22c613a65aa5961ee2cb840ec2b8";
+      sha256 = "9477054107d23934aadae57b72b1e3cf2720eaf21ae844c87070a7837f5daa72";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/kab/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/kab/thunderbird-153.5.0esr.tar.xz";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "dfdf33846203cd9f6c5a3273209b79fd2d0dd7f8e9712f1243b44a1fe8ec51f1";
+      sha256 = "f8592948b042b58c246b87bca0b8be0fc6b096c8d2c0172dfc85af84f0fc607e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/kk/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/kk/thunderbird-153.5.0esr.tar.xz";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "2d06f6faf8170b1c5a4eaa1a72cc6953f77158c51f000a7e0bcc2579f73e1f92";
+      sha256 = "b7ee77ad74e655461275726355ac30ffa17f369ec58796df72983dd174b65989";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/ko/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/ko/thunderbird-153.5.0esr.tar.xz";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "c7b8e1eca6194f084f879eb63fe8dac4deea450928a968aef6028333ec62707c";
+      sha256 = "bf6e16355e60371d2559d6e46c8e9350cbc1e301e85086e9079183caeea2091e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/lt/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/lt/thunderbird-153.5.0esr.tar.xz";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "32f0b6e4bb04451c6dd00a7659d0a1ec26e32d20e53689d96a8e1edbcd7e92e8";
+      sha256 = "ea4761bd1911dccf025bf73bc48b4e2d09a5d029b16a9f59cb77837cea43579a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/lv/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/lv/thunderbird-153.5.0esr.tar.xz";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "79a1cd63df7e313b4d938f525fb60fab672535e95e2796621d3c2141f3853bf2";
+      sha256 = "338679014a5fd90944b20f606e6c69a61081c43a8a6f82114be782e592dab73f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/ms/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/ms/thunderbird-153.5.0esr.tar.xz";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "fd718603c12feb65297dc6e787099676c91d4a0b5292859dbf035b88a04b21b8";
+      sha256 = "6d3f1f38f00f501f663c8991081ae2b607d69bbde13550790dc628fb36de0df1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/nb-NO/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/nb-NO/thunderbird-153.5.0esr.tar.xz";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "a02f60b386c1a504544ad3c99045bf68ed4f5248ca63f7bf37d39c84c59f92f4";
+      sha256 = "c557b826c6091535f9b7c4bc1ca1b43defd3aadc6b732b2c4ad4f79459f6b959";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/nl/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/nl/thunderbird-153.5.0esr.tar.xz";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "71aba35178f8c818ad812dff3971c9d2f08b2a476b76a8653ae675a9ddd74d30";
+      sha256 = "cfacbc48f3f1afae7ec30e954fd8c85a157731e32d1d00e42cd4fe538687350b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/nn-NO/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/nn-NO/thunderbird-153.5.0esr.tar.xz";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "c3aace1071ae5ebb491f4d78b0488cfa15b389d58247b004665bdc50bd37e29d";
+      sha256 = "e764232a968b06e79bbbe59ca8c88e9b26a7aa8730af062ac44b48887ad17582";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/pa-IN/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/pa-IN/thunderbird-153.5.0esr.tar.xz";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "184272d9634ddc5f09ef18bbfdc4bd6426fe83929f7c2f9c04ddcf3558093c27";
+      sha256 = "71ac830b47e90bb972a6ad1143dc48522bb732cd6e747d77ed746b6cc899dab0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/pl/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/pl/thunderbird-153.5.0esr.tar.xz";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "77c212a2db3196592d90cd8d7bc02684cb7cc8974fe436a576deb09c8420bd36";
+      sha256 = "7e209238caddd8ca7ef381dc7d82b5ca68dd28c36e2c58b1c871b83f152933fb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/pt-BR/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/pt-BR/thunderbird-153.5.0esr.tar.xz";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "0351cd381073772f7d81375ff8a992bba53b6496c25299315196f5679a2840a8";
+      sha256 = "f36de779b565d138862a2ca183e20b423b2a406899f102a51d650e5e449b2724";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/pt-PT/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/pt-PT/thunderbird-153.5.0esr.tar.xz";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "e8098228f6d15a44bef6517934dad4d65885506dee719c9611df7548fdcdbf6a";
+      sha256 = "e23c9654758d17e8b5254c55276d80051695dc18b18a9a6aed322161f62503c7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/rm/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/rm/thunderbird-153.5.0esr.tar.xz";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "ab597b62d06f0fc31189f72bbc521503146dd6f1818f04c3613f100d913c9933";
+      sha256 = "3175fd690afa401d4cf39ebf2a8ad7c114b77d09b4319b1bb0fbd731a6ebfc5f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/ro/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/ro/thunderbird-153.5.0esr.tar.xz";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "2e768d13e5754b6c8d1c3c343ec2c79c4ccd6c848b6a9ca58ec38220198d3ff9";
+      sha256 = "ff67a2bcbab509fce8a18ac5f47c750239526b2bae75cf36181dfb416fa79300";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/ru/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/ru/thunderbird-153.5.0esr.tar.xz";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "8a577a375bd4480daee9df77ef41721e709c4cc867dfaf271fe520de6539c766";
+      sha256 = "c85a07b41de777dbd400103063e0380e7b4bd26761d700b0e6831940901f21e2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/sk/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/sk/thunderbird-153.5.0esr.tar.xz";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "e47a3965acaa03be2248953b7766d1dd4a3d99e15152f91643085f267e87b3d7";
+      sha256 = "53d64edc7cf151140373e1d6c2cd49326205d50a38954ece42d5baec7393a90a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/sl/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/sl/thunderbird-153.5.0esr.tar.xz";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "b53d3486b5543e493cb34845bf6df85a592a90c9e651e88641ff05645a6323f0";
+      sha256 = "eb0b5543415de27fc61f409d1a5938b53a95d2cb28e8bece33e041c67b82d59b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/sq/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/sq/thunderbird-153.5.0esr.tar.xz";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "2a015f516eca696b5ef38e0839520a976076f1454692f41c594c6373565cd3bb";
+      sha256 = "b982b2ccf8c91c9cb80757337c3e6ab1307be306a9db885153371d7662c3bc9f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/sr/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/sr/thunderbird-153.5.0esr.tar.xz";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "61b73a54f23c8fce10200526c50e594510d8c0cf2b2f98ce95cd01a67b674720";
+      sha256 = "e870081a176507da0a4085c5b48661f2536a7c2be1577194cae28bf638f7d437";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/sv-SE/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/sv-SE/thunderbird-153.5.0esr.tar.xz";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "73d286db82d6683cd179e90df016738d3d8bb40cad1bd843b22bbb35add7c92a";
+      sha256 = "0aefc05ad10a9353dc98c35f776258c13be0b0ab2cd09410f6753f9a87e8ff1f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/th/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/th/thunderbird-153.5.0esr.tar.xz";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "8094fbd0d3578c35fafc0b16f11e049d953f997c1bb3ec5f57e908152bff1363";
+      sha256 = "735c9aa1b1eddd027dcf00b5180f1d0de6f2fa540077084972d3aba109e0a859";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/tr/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/tr/thunderbird-153.5.0esr.tar.xz";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "4f75f970ee78f18257b9a334c29d8e22ac5cb2780d0d2afc834d800714bc4147";
+      sha256 = "e53598207362c0c3a4b0856618f855575d5c6880ce6931daefb792f2bac4200c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/uk/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/uk/thunderbird-153.5.0esr.tar.xz";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "ccda2ed0b37ba8fc0a3ecbc957f898f1ac4e8e5b9e81293dca4152348c2d336a";
+      sha256 = "156bfab7bb8976f94a52ef3d8b94903a19f0c9ce327318c58683ea2d60bac6d8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/uz/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/uz/thunderbird-153.5.0esr.tar.xz";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "12463fbefca563a7145da73bee8dfeeb73945c6cf0538f3637f59009857c735a";
+      sha256 = "89383f0d445cd0c073082a51995e41dddeded7194677ce13e0021c0b96e2197f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/vi/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/vi/thunderbird-153.5.0esr.tar.xz";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "87b27476f118112841b91bfc3c09371bbcc94d1484e584644d939094981d697c";
+      sha256 = "8c03f584079b753d892696c39c24076f373b3bf6d553038b25c2d362845714f9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/zh-CN/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/zh-CN/thunderbird-153.5.0esr.tar.xz";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "4dc3ef7d49ba8517953a78dc9883f2990688a3323f38de3ca0775e7a3a52774e";
+      sha256 = "c4cedc0bc0ddd83200e8f8fb5c7773e891fa6d5c287f9e54ea3b34ac1d27ba30";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/zh-TW/thunderbird-153.4.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/zh-TW/thunderbird-153.5.0esr.tar.xz";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "725360ffdbfe564f135ccd928dc1d4ec3122fa27656bf6331abd52f5013f6cf4";
+      sha256 = "93f27ca8f4691dfce192073891a73383c0188053a7533b820ec8affc905d9914";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/af/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/af/Thunderbird%20153.5.0esr.dmg";
       locale = "af";
       arch = "mac";
-      sha256 = "3e2b874e580e77a31347786075602720538d661d5e423e4cd5c1146aeb70870a";
+      sha256 = "a80d38b44fd986fe3c3d1d657ed3fced51b07a927815b5caa9939b4a3cafda44";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/ar/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/ar/Thunderbird%20153.5.0esr.dmg";
       locale = "ar";
       arch = "mac";
-      sha256 = "1b306b5357de7047de37833b656b5ae236e044df4bb3449c1b19a0be14ea1cd6";
+      sha256 = "2be1bc7ddd7d32ef743a9fa9b5d1aa640f06866993d8795fe5f27014dbcc9576";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/ast/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/ast/Thunderbird%20153.5.0esr.dmg";
       locale = "ast";
       arch = "mac";
-      sha256 = "55a363f5395383bd697fbae7965686e5941e10975ee9e1c99ed4e856d1ff2873";
+      sha256 = "589dce55d328b6468dc060efdf690f9f152ae4b54d5f1f6a574086dc90199bc6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/be/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/be/Thunderbird%20153.5.0esr.dmg";
       locale = "be";
       arch = "mac";
-      sha256 = "ee843130bdd1f22f05237523c98034ece0de34a9d0127f5ab86be195b6232585";
+      sha256 = "4045344d2d2e38eb906254683849a68fb5d32cceaae27ce1f83e037a9a9c4d44";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/bg/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/bg/Thunderbird%20153.5.0esr.dmg";
       locale = "bg";
       arch = "mac";
-      sha256 = "b665aa3d899f9219528214826a81d4bb949a9e2b452d474ba645e1f877934027";
+      sha256 = "5746e46377676811e25daab6defeead8aa6fe4a29a6b4a8777b88de7f9990281";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/br/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/br/Thunderbird%20153.5.0esr.dmg";
       locale = "br";
       arch = "mac";
-      sha256 = "8ba396f971d13712197cb45150817142074c27cd85c21fbdf5f5f6102cb25742";
+      sha256 = "f8aab00fb9a24f71206212b356e33d75b365694b91626a7a0abea392e32da01a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/ca/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/ca/Thunderbird%20153.5.0esr.dmg";
       locale = "ca";
       arch = "mac";
-      sha256 = "9c60a5bb9f7418145cd93b67379e7c8c17d5cd27093b3dc3d78341c83b4cb2df";
+      sha256 = "a4fd2ed4ba41d7d0d07c27bde988876bb8ff4df8aaf3d161bf8427af04752020";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/cak/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/cak/Thunderbird%20153.5.0esr.dmg";
       locale = "cak";
       arch = "mac";
-      sha256 = "5c6c82998a6d858ca9b7713817f733f36428656a7350814d9097d6795d402969";
+      sha256 = "1262b6bfb536fa054a92afad2008121165a4b2a55d39984e8711654c1a3d1935";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/cs/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/cs/Thunderbird%20153.5.0esr.dmg";
       locale = "cs";
       arch = "mac";
-      sha256 = "d769006ccf89a11909b7aa00e7749359312e44a251a737a76f8d3855b315e2f0";
+      sha256 = "e935063415c55bed347f33e59bd8ef059f5adc0a739450694f0682561a737af2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/cy/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/cy/Thunderbird%20153.5.0esr.dmg";
       locale = "cy";
       arch = "mac";
-      sha256 = "f8d138a9299bd4f1522447ac0006ddab115a87e437aae97fc39c7bbbe1b489a8";
+      sha256 = "85d9fbc37d5e55fe25409a64cf559d64c24c9fafe76eb581091f28bfb84a3906";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/da/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/da/Thunderbird%20153.5.0esr.dmg";
       locale = "da";
       arch = "mac";
-      sha256 = "ca3869d4968ae03c01fc50cbafb790d60eef9a38cce39acba77509501a186379";
+      sha256 = "b4a9d6a958391aac96c296fc99d4fd83b9f752e4fa3764742152f2deccaf47fe";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/de/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/de/Thunderbird%20153.5.0esr.dmg";
       locale = "de";
       arch = "mac";
-      sha256 = "8a5f0fd6f173fded3d222fc752127ec17fbbda969fcbb82e3e4e27d8041693c0";
+      sha256 = "b0f37f0e8c6c29989c070e0a2c5cc45c1da0580c681a0ceb8f76438f731454be";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/dsb/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/dsb/Thunderbird%20153.5.0esr.dmg";
       locale = "dsb";
       arch = "mac";
-      sha256 = "9a3c0fd7ac796b88199f0d26d729c938d4025e174ab7037ae10892c6c021a684";
+      sha256 = "cedbab9d0aa7b136e802d7aebb2fb93090c78e43f8d51264d2d79dbfd20257f4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/el/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/el/Thunderbird%20153.5.0esr.dmg";
       locale = "el";
       arch = "mac";
-      sha256 = "c31ffefddaaeeb5d901fc7b829023ecb1ebc56e0726cd1957ef1d2b9815f9b1b";
+      sha256 = "b9ed0ac176575523517bbd1b3162602d590d3d5675dfdc93eafcf34e3562f124";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/en-CA/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/en-CA/Thunderbird%20153.5.0esr.dmg";
       locale = "en-CA";
       arch = "mac";
-      sha256 = "c9ebbbb3b352b73fed064d75f04944ec96d9efe34064e6112435d2a7886f21b7";
+      sha256 = "a59e4c1ec46145062606cb554e7ebaf36450efaad4c298f83c466c7943b9434f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/en-GB/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/en-GB/Thunderbird%20153.5.0esr.dmg";
       locale = "en-GB";
       arch = "mac";
-      sha256 = "a7b29b7aadba9c86df5b600ca38635c2eab5e14c0f66b081e0222362f7e51a2c";
+      sha256 = "83514b512bcb64c3d2d681e4f1a80be063ecf1468bdcf210237d670d3fded167";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/en-US/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/en-US/Thunderbird%20153.5.0esr.dmg";
       locale = "en-US";
       arch = "mac";
-      sha256 = "19244dad2e24cd706cd5d44d099126135c443498edffb0ea5b5570129c33e9fc";
+      sha256 = "3c6673d4cd01e97df7824a4c4701f1f51ec00c5532b7b83a4e8aa9e40f3b65a8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/es-AR/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/es-AR/Thunderbird%20153.5.0esr.dmg";
       locale = "es-AR";
       arch = "mac";
-      sha256 = "4e183435f121ce68c1f1e841941b049757093468fb06f7a25cebc595a1365999";
+      sha256 = "c104624eb5323d255ce2e33670d8c8778214edf9bf529f6ffcaeb1bd02d9f498";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/es-ES/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/es-ES/Thunderbird%20153.5.0esr.dmg";
       locale = "es-ES";
       arch = "mac";
-      sha256 = "ff593121191705fd1087bdb616be4ba358a26062492ac7cf39abcbe3ffc6ee5d";
+      sha256 = "13ac0b127e9cf26e15d2d03dbded0b0fe96d4faa66d98de430225c2cd5e674af";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/es-MX/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/es-MX/Thunderbird%20153.5.0esr.dmg";
       locale = "es-MX";
       arch = "mac";
-      sha256 = "fbf686e07737db3bf05be4bc2944c4077d071697ca5c998b77161bf9f7bf5c1f";
+      sha256 = "27730cb1e76847ef7d6bb0181d40fd78264b4555c82ddf942c3d348a392dac2b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/et/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/et/Thunderbird%20153.5.0esr.dmg";
       locale = "et";
       arch = "mac";
-      sha256 = "8c5a00143daba29788c7d22f4159838adfd3c0846cd19cc0673cc00416dd1e33";
+      sha256 = "9010805cfa9261d37020962c41ac72477787709224c960180863f82991ecd27c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/eu/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/eu/Thunderbird%20153.5.0esr.dmg";
       locale = "eu";
       arch = "mac";
-      sha256 = "de5f2654167a9bffd319b5847df0139ecba7041bfa5c30b1e4bc7b98c71bd293";
+      sha256 = "ec79b5adf9ee16e69fc3e0da3277ecb6c40d9aef166e4d1df936c32a52be596e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/fi/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/fi/Thunderbird%20153.5.0esr.dmg";
       locale = "fi";
       arch = "mac";
-      sha256 = "ec5a842925e3da9fa9ea0f605f68c6badf3b92f1d5173d01a2eeaf4f198b9700";
+      sha256 = "21cb245abab4ccb51f054b6fb55f4f2883741c9e31e8b93f068933dd9f5f2812";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/fr/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/fr/Thunderbird%20153.5.0esr.dmg";
       locale = "fr";
       arch = "mac";
-      sha256 = "fdcf0dd804807fc5812af5d9e5652c0be0cfea9aced048c894a3f34fd3815f19";
+      sha256 = "efc6ed7c1930b276d12369bfdf698176f763f3853bcaf101d1ca5c952c77b96b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/fy-NL/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/fy-NL/Thunderbird%20153.5.0esr.dmg";
       locale = "fy-NL";
       arch = "mac";
-      sha256 = "96b2a9d8592831b46d3b4cf0a8b3e5ba0d12427a3eab0297eb84e544c30ffbb7";
+      sha256 = "606cf6a4a3b2122b0ca4126f51e6392ed103820969fc9d33cc7e59c2a7b17e15";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/ga-IE/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/ga-IE/Thunderbird%20153.5.0esr.dmg";
       locale = "ga-IE";
       arch = "mac";
-      sha256 = "93fde1d2fd2c66cde8a11cce69fa6928bb5bb4b612174dfd85611515c48eafa2";
+      sha256 = "e77677526c4db8ec8c97850781b03376cb3fb9c86aea3d05db57e614947f54f6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/gd/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/gd/Thunderbird%20153.5.0esr.dmg";
       locale = "gd";
       arch = "mac";
-      sha256 = "5cfcbf66cfedc196e383542922e0347735e7bb1c47a8af8ccf73888f2c10ae1e";
+      sha256 = "db39030aafa931df3888fdf5a761142c4b00f077f22a448aeea5fc4d8c8e7d03";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/gl/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/gl/Thunderbird%20153.5.0esr.dmg";
       locale = "gl";
       arch = "mac";
-      sha256 = "897d84d142d3d174c7a68aab6202417e01f4b1ce683a6ec04ed3a8734df951fd";
+      sha256 = "7e383c48147e41779b34c70dc989c92238691783f183b412e9c3dfe9b61ae232";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/he/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/he/Thunderbird%20153.5.0esr.dmg";
       locale = "he";
       arch = "mac";
-      sha256 = "7e4a7bd1b92c1a3627ce96434439b2c1cebceedb00a8f0242eda982aa1bfc06d";
+      sha256 = "c3e46d1d3c96b4afdc5594c35902b0b2e31944dc77dee8930feafc820e8db18f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/hr/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/hr/Thunderbird%20153.5.0esr.dmg";
       locale = "hr";
       arch = "mac";
-      sha256 = "7de13cccb02523be6636e6fcade0a4b629a738ded07c2df86b151e91d4fb0db4";
+      sha256 = "60e829d9af41c1661f4a2f4724ef1c35f3836e7323d57dabd1619a45a75bd71b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/hsb/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/hsb/Thunderbird%20153.5.0esr.dmg";
       locale = "hsb";
       arch = "mac";
-      sha256 = "e63c12d44b66be600460538df1aaeefa83f200564a439f15f78688b068b67fb2";
+      sha256 = "8158413928f768641937f982c18d07f615a9388cbec008d2867674b5de1d2de5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/hu/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/hu/Thunderbird%20153.5.0esr.dmg";
       locale = "hu";
       arch = "mac";
-      sha256 = "5fd6970f91f3225ede62dc0a767e0370913d77ebc452f9c6edfb5128d47a38ae";
+      sha256 = "0c88b00b476369ebe4600d7029ca058e336ddfec757d16cbd4308a439ca60aa5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/hy-AM/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/hy-AM/Thunderbird%20153.5.0esr.dmg";
       locale = "hy-AM";
       arch = "mac";
-      sha256 = "3f2df99a00b534a7469c04d385d1d088fa6792bf2c46bf03bad1e03c60acc4da";
+      sha256 = "8e9ffe63686b23e3e7c2e82170d24a248c93b1388ad7393e1eb5eb8b13d207b6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/id/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/id/Thunderbird%20153.5.0esr.dmg";
       locale = "id";
       arch = "mac";
-      sha256 = "7d34018461dc4ca3f4f2f98bfc165b28e28f908e7d0d8bbcd7862c20de42fdb5";
+      sha256 = "c5c5a594ec0e6a3d709cb4875e73189a8303eefe7262ecaf5c6b2bab7bfaa1b2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/is/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/is/Thunderbird%20153.5.0esr.dmg";
       locale = "is";
       arch = "mac";
-      sha256 = "67f17bd1c750fa3ae3ce0433c6cba5a029657897e1e745f003b650b5b0ab8750";
+      sha256 = "ea3a48b0d49f9e3fef83fe8f14a831dc0ff5430042a2e049a9feaee66ce93125";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/it/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/it/Thunderbird%20153.5.0esr.dmg";
       locale = "it";
       arch = "mac";
-      sha256 = "2a32b462c41dd485e5b499d71f99dc3609016f119690da9a268242b1e09b2f04";
+      sha256 = "9609a1e2c9488aae41b986dcdde780c4db37f62a52b39080917fa7cd7c8b1f81";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/ja-JP-mac/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/ja-JP-mac/Thunderbird%20153.5.0esr.dmg";
       locale = "ja-JP-mac";
       arch = "mac";
-      sha256 = "15937533e4fa3d9471235b062d9304e57c59cad09b8c81fbc5b4c246a85689f1";
+      sha256 = "bb031a3fd7eabe402c80a953155c5332b105964fd228992b31f5bf15c3d88f47";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/ka/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/ka/Thunderbird%20153.5.0esr.dmg";
       locale = "ka";
       arch = "mac";
-      sha256 = "c49046ee5e50116addefffda97b2c3dfa62d33e37bdeb2369d105d5676887ffa";
+      sha256 = "9af0e72bd4a11421b89e07a73e46531dab4d3cc7bc5e4e1b9dd9f2af66165410";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/kab/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/kab/Thunderbird%20153.5.0esr.dmg";
       locale = "kab";
       arch = "mac";
-      sha256 = "d542b7eeb98168b14260dcca4af639ee2c7aeab2940988697953f7c1a59acc14";
+      sha256 = "19b2508d78320a82968013ea37a4c72bdece4e1b4a147879f118932596b41f09";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/kk/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/kk/Thunderbird%20153.5.0esr.dmg";
       locale = "kk";
       arch = "mac";
-      sha256 = "ac05c48606d0ade66102bf77ae3f5618bde2c650117bf334c4967906e3014d16";
+      sha256 = "16ac7d447996d860acca5e5ed0a82b99f0aab99903395f62d54ce56d79e9a2aa";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/ko/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/ko/Thunderbird%20153.5.0esr.dmg";
       locale = "ko";
       arch = "mac";
-      sha256 = "eff2b8140fb593e6038a03a8fd225ed248e7bbb3db8a641886786fe1e67612d5";
+      sha256 = "0a0f52880b7bdcbebc70ab0c1573340c5bd553a0eb4dfa8628a3a3a7c4bff529";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/lt/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/lt/Thunderbird%20153.5.0esr.dmg";
       locale = "lt";
       arch = "mac";
-      sha256 = "5af206f6d02b1735752844d8828ad58ac830d385a890e2626a033527aaa84ce7";
+      sha256 = "62b2824d431ddb88df6949b44fc9fec6755e8c096d997a6118084ef4c771f611";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/lv/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/lv/Thunderbird%20153.5.0esr.dmg";
       locale = "lv";
       arch = "mac";
-      sha256 = "24baada0d3f347d0ac242a890a10e36c6c55b59318a76b794fe174e846708923";
+      sha256 = "2bf807094e37103191dd7009638c0b7bef2febb584da0f0f3cac18f5c7c96ebd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/ms/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/ms/Thunderbird%20153.5.0esr.dmg";
       locale = "ms";
       arch = "mac";
-      sha256 = "a0ddde64b09d83f7163d0c1c8aec31759ee3df9d1a6d3dc99119fa9dd9b0fa11";
+      sha256 = "fd91e2874775a090468e89cf624fc1fd612801e2bca01391ed0b96af585f0e62";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/nb-NO/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/nb-NO/Thunderbird%20153.5.0esr.dmg";
       locale = "nb-NO";
       arch = "mac";
-      sha256 = "40021b1f0ce9d88ca233f47fdf3f68a5cd2a8ebd24ba97d838a07dc2f3ff9049";
+      sha256 = "69ef3941d4727eb977184cbb585e16916b38d9a001878b51a5119ca222839f48";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/nl/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/nl/Thunderbird%20153.5.0esr.dmg";
       locale = "nl";
       arch = "mac";
-      sha256 = "66f983b7abc4f6760a5ff97cfeefcf85f4fb1bdde45a1e43507196276c1758de";
+      sha256 = "7d9e99426a7d0c21538d05652b4837fdcec00b324856b58ec333a535b0543826";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/nn-NO/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/nn-NO/Thunderbird%20153.5.0esr.dmg";
       locale = "nn-NO";
       arch = "mac";
-      sha256 = "7f747896f20231a7cf839af3c24870396546db90a2f613298a1a23d5f616a2e6";
+      sha256 = "d31e134ea48df6800e8b6d383d1595eef3eec8123975d2cddd2423bef8be104f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/pa-IN/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/pa-IN/Thunderbird%20153.5.0esr.dmg";
       locale = "pa-IN";
       arch = "mac";
-      sha256 = "b7296a0a7e6a5d9483a50090bc668ca944f23c8f9d1722691463fa937b4134ce";
+      sha256 = "879e6a41dbdf515cf91b2cd9c866d14de29818c5aa132e39b9668e0b07f81939";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/pl/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/pl/Thunderbird%20153.5.0esr.dmg";
       locale = "pl";
       arch = "mac";
-      sha256 = "876e6db65fd1616f7038202e9274d0712f027f744cb46017d1e19590381766f0";
+      sha256 = "d10234603e0d0f5909ca45327e5875c78f0acfa78941f7391309ac5fcf7c662d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/pt-BR/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/pt-BR/Thunderbird%20153.5.0esr.dmg";
       locale = "pt-BR";
       arch = "mac";
-      sha256 = "9cc9c2d849b453ac7b95e76d75f46e3b7908dd133acb4802285e26b2e65a9016";
+      sha256 = "9eeb1727bc4a0bf143426498b8630951b8c1cd05e2105f248430fb0c21041601";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/pt-PT/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/pt-PT/Thunderbird%20153.5.0esr.dmg";
       locale = "pt-PT";
       arch = "mac";
-      sha256 = "fbf9140419838e688e5ae973c8e597bf9454aa574648b885ee20f5338fd82ef8";
+      sha256 = "dbb92adcfebd8214b9752b498649cfc0fc54f5915d209ed813fba74fecfddcb6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/rm/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/rm/Thunderbird%20153.5.0esr.dmg";
       locale = "rm";
       arch = "mac";
-      sha256 = "40abd3aebddc36500a024e42433cc370c0c30a18d51b0e296c581590dc744641";
+      sha256 = "8c5cecbac9f63adb2163dd2c0545bacfa9d0258793155400dffd1d7114be2262";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/ro/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/ro/Thunderbird%20153.5.0esr.dmg";
       locale = "ro";
       arch = "mac";
-      sha256 = "3a2045a7b894864f35a842e0c745414f06a13d819a75a16a4e7e3c7346c5603a";
+      sha256 = "113d00bfd225ad178cb72ac6be99682b50ee5a4d2d5c598833c5837cf2f60e89";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/ru/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/ru/Thunderbird%20153.5.0esr.dmg";
       locale = "ru";
       arch = "mac";
-      sha256 = "70939ce716dbac6c0f06a9e40ab24f30cdf36d4d39d9b2c506fa07a9164f5c0a";
+      sha256 = "bf7b756c2ac4638abe3ea8979ee5f17c7abcae4d0f23897b46400cbf5247ff27";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/sk/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/sk/Thunderbird%20153.5.0esr.dmg";
       locale = "sk";
       arch = "mac";
-      sha256 = "495dc4ed688f50b7116050ccdcbd9dbcd1af7ac4d2e1dd236acd9786e5384fa6";
+      sha256 = "6bc2900be38e1f884da969fb283ad3a85b0e8ff0937932f1a40a81c78ab002ce";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/sl/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/sl/Thunderbird%20153.5.0esr.dmg";
       locale = "sl";
       arch = "mac";
-      sha256 = "5e158ee0db848de187117e91425a355aa1702943425291d49aaef8a101a3f296";
+      sha256 = "f0718e8da403558595fa9e6d4ef524ff1d802ce0f6a417ceb2311a7aa7e1975f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/sq/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/sq/Thunderbird%20153.5.0esr.dmg";
       locale = "sq";
       arch = "mac";
-      sha256 = "e869e9c0ca885566e2b457d4ecd342bf3f1a54ecab1e78e9219d4469a99684da";
+      sha256 = "237f213098ae1939e4c509ed61cee1a16e87aa7bfe577a93121ae3483d1a9547";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/sr/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/sr/Thunderbird%20153.5.0esr.dmg";
       locale = "sr";
       arch = "mac";
-      sha256 = "0b868f76ce19c323c312ac8008536cf9ef19ac53a0f096d82b48fa420ecb4513";
+      sha256 = "2d7e6dc860b2ece89f467cdbf690de6e317f9861c371c6d1534102a845fcee3a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/sv-SE/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/sv-SE/Thunderbird%20153.5.0esr.dmg";
       locale = "sv-SE";
       arch = "mac";
-      sha256 = "e86d14bf5215b99bf0d654bd3cb52a893ab9f00fec30b752cd3172e4d423d6f8";
+      sha256 = "37f32d2e6e5ae9ed12ffccca6427b3d9cd8803aeff0176d63b91e2538b033c7e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/th/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/th/Thunderbird%20153.5.0esr.dmg";
       locale = "th";
       arch = "mac";
-      sha256 = "e7fda8fd4cda22b9f74906bccff9f1adfec9551cd572f10be45be7ac6055fbef";
+      sha256 = "185e4f76e3582cbf00c6177bc6532fa1f5a0ed8ea7f6daed5d708a05e519d48f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/tr/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/tr/Thunderbird%20153.5.0esr.dmg";
       locale = "tr";
       arch = "mac";
-      sha256 = "05bc6fa3d9e44134c2694a8240da38f60fc857c3d4a2d33b1ddbdc498004f1c4";
+      sha256 = "288e29ea6fdaafaa081c8aa9d54e2c46320434b05b1912960451db905262c8eb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/uk/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/uk/Thunderbird%20153.5.0esr.dmg";
       locale = "uk";
       arch = "mac";
-      sha256 = "387d56418c86c9bd3090b83e43ea50fa830c1138567b35f476f466aa354d2536";
+      sha256 = "6ea308808fd1a972f9c52f61b79d00481a286bedba80fc5edc778e1e82557808";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/uz/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/uz/Thunderbird%20153.5.0esr.dmg";
       locale = "uz";
       arch = "mac";
-      sha256 = "c9915ae0d22cdf6821c132d0ef9e9fa0b3a25f199bc518ecd20572100646d5f4";
+      sha256 = "9f22c2cc92615c282d483869dda1289081e16ee4c5fc9c2732440e69ab7186df";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/vi/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/vi/Thunderbird%20153.5.0esr.dmg";
       locale = "vi";
       arch = "mac";
-      sha256 = "d0de750a62cdc5a5ce8019bc57934dcb2e02396406046f40f74c6d6a43e0bb2c";
+      sha256 = "697884e96a910d5630abd8af09116fab4bafc376897392fc9f73555f28b5a7a1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/zh-CN/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/zh-CN/Thunderbird%20153.5.0esr.dmg";
       locale = "zh-CN";
       arch = "mac";
-      sha256 = "80970f88efb64897664194f1d91372886625062eb4b774e484e91114d9b2f930";
+      sha256 = "42ea2a04c5cccead4d190afe19ae7d435836d418a30eeae3acdfd489f392255d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/zh-TW/Thunderbird%20153.4.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/zh-TW/Thunderbird%20153.5.0esr.dmg";
       locale = "zh-TW";
       arch = "mac";
-      sha256 = "ddfd827784107b970dc7baf83e4b52d2ec4b67625b97134f6babb7c57db7948f";
+      sha256 = "7da6211c0c86a8c5c49027cce26b60584b4c6a9c1107f735b1eb278680caab1c";
     }
   ];
 }

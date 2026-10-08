From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird-esr-bin-unwrapped: 153.3.1esr -> 153.4.0esr
Date: Thu, 08 Oct 2026 17:27:56 +0000
Message-ID: <571805.patch.e9ef4d795143@nixpkgs.nixlore.dev>
In-Reply-To: <571805@nixpkgs.nixlore.dev>
References: <571805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571805/commits/e9ef4d795143bc16cb4c2588d0df30af4cb3b5f8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5349b66ed3d6a2cc507a3fffc29bc0d2b7af897a)
---
 .../thunderbird-bin/release_esr_sources.nix   | 530 +++++++++---------
 1 file changed, 265 insertions(+), 265 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix
index a9ce4543c262..27c74f00399d 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix
@@ -1,797 +1,797 @@
 {
-  version = "153.3.1esr";
+  version = "153.4.0esr";
   sources = [
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/af/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/af/thunderbird-153.4.0esr.tar.xz";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "0ba17466519bbeb80bcaaeb8f8917325a9846be3724d16add9a857abbd251a6a";
+      sha256 = "c4274b0b81d010366471b53e66e741b78194d919357798acae8196b81f551403";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/ar/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/ar/thunderbird-153.4.0esr.tar.xz";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "e18efda3287cc8c23f4185b641339f39b16d2d799cd7528a75275bff2fbdba41";
+      sha256 = "f95c195e3090f5d0b884596f01939ce35705e23e2cdb8dad686468963e8f307f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/ast/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/ast/thunderbird-153.4.0esr.tar.xz";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "a5c73e11e6481e3f9e94a9bf246eb853c20b35cbe855ca484d8c231090cbf4d8";
+      sha256 = "70dc1773a95ddff8b4bd6e1207e0c28dc7bd4672ce6fea290d72d41a15e8c314";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/be/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/be/thunderbird-153.4.0esr.tar.xz";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "e040056fbd124ecb8e7c680a553c6e889a05b1851aed8ed3aa1875bd12f6505d";
+      sha256 = "6a04e0e05d44d60d1dd3f06de7960b84a43ad73a9744461a63d39ac76372b224";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/bg/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/bg/thunderbird-153.4.0esr.tar.xz";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "686a136657cec10ca86f571cd256331d87092326e1b0bd99a62d63daebf4c1ac";
+      sha256 = "dfdff59429cf6891f53ab0eb2f9baf75cff4bb937e9f725e7b2f5daf42be94e3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/br/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/br/thunderbird-153.4.0esr.tar.xz";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "962847fb5f740703504d1e7579951f45d74a1294c6f64c743309a307785f609c";
+      sha256 = "3c18f0e1aca806a93e1891c7d3daefeb6588e569688bec7498030810ec51125f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/ca/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/ca/thunderbird-153.4.0esr.tar.xz";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "dba9e3f3ebc501a30ea25f4af7c562783829fc1413b2f49b9747cae5d51a01ed";
+      sha256 = "abb5a363d0d7942387b628369dca216fea0c0b9b6c545f219d0d5c0924b68837";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/cak/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/cak/thunderbird-153.4.0esr.tar.xz";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "17fb574e9320b948557bdeb42926fe3bd92b7e0fb568a50da7937e4c96a31951";
+      sha256 = "e292f8328a1303ffe2b4393d6f538c0444a500d9217cc394d4be7bb7e270d2d1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/cs/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/cs/thunderbird-153.4.0esr.tar.xz";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "80674a5616f3caf6853baf93c6ebf7584abb42ffb604b097c9cb541d981df2cf";
+      sha256 = "7f0a3bb3a6a4be8364fcde58e136ffed67776e3f103255be2f9ef6d7a00e5ae9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/cy/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/cy/thunderbird-153.4.0esr.tar.xz";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "dbc0b2834efa8d2c181a5331ea497a512dae2318847bdf5793b2e157f69cc800";
+      sha256 = "768e251d6980cac2a35927b235717771819568447f8cc89a1e66302de2cbdad0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/da/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/da/thunderbird-153.4.0esr.tar.xz";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "a6711b5143a96be08a40f2a6a4dece5e5c7966948665375923cbb026fb0941a3";
+      sha256 = "cb7edef0f642ce113fa1583ad9159db10b238cb5e40ae6f8e255f3f34c125658";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/de/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/de/thunderbird-153.4.0esr.tar.xz";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "c6811385502d0e9c3e820326b218939d6267b5c90970f0ef2ace6b61da343bbd";
+      sha256 = "fd87458b93d310e7bb28f794feeae7acf16ce9857cb0657f2ac0cfcbcfa00522";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/dsb/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/dsb/thunderbird-153.4.0esr.tar.xz";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "bc80abb9eca193db6957acb1affe141a7a6476b1558eda786b60b14d76a43786";
+      sha256 = "faab755ab06504893a0d0b7fbc1bd8d2b9368d50cca1bcb773b21b70a67bdbe7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/el/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/el/thunderbird-153.4.0esr.tar.xz";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "87cfcec68ffbe360fdfdba27540733424852790c2b37ef020ccf36b9f133fad6";
+      sha256 = "fca50948913d10d66d19a76349d638da67188195b809ae74841d2ae6ebb9c317";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/en-CA/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/en-CA/thunderbird-153.4.0esr.tar.xz";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "55bd0d1ba368a62d89b7b1b7b896989e8f015955b8dca12e99f51f915f065c96";
+      sha256 = "a14bbb292d682a6e84f84e8c519dc45229389b29031a08da7ca4f3ee84d9d573";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/en-GB/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/en-GB/thunderbird-153.4.0esr.tar.xz";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "6a9f2ca4b50399831bd97dff22707d9b0e8c26f435226dc04f5d4ae10d95d831";
+      sha256 = "16b5834c1d13d99491be4d0dbd247ca6b9a50735692f54fdd7f916c442a050ac";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/en-US/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/en-US/thunderbird-153.4.0esr.tar.xz";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "40ec746c0807aad268d513b8465ea30fcd7a123c7ab444b30dd083baa43a8308";
+      sha256 = "fa5dc77f6dce0347a9672df86a13df23231a74f9ac5459b935e7e64f83d73428";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/es-AR/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/es-AR/thunderbird-153.4.0esr.tar.xz";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "14fea989e0ed1e3a838e2d0f540d129b733bda5094482cc887b9fb80734052c8";
+      sha256 = "1509623847ceb8f0a8df720e22ca7d229baf9f64ed89aaa5fe58dcd2b7438656";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/es-ES/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/es-ES/thunderbird-153.4.0esr.tar.xz";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "7f3bf4e4640f13037211a092431e358f405208957e05e3114171900c55a2d57b";
+      sha256 = "6afe9d904fcdf1c99eeef32c3dd528dce8053b079cc98060d0b7aa3570cbe3f1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/es-MX/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/es-MX/thunderbird-153.4.0esr.tar.xz";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "fc3f010d93a59a2c022aac309b0124e58d37f4730bf626162960068bed51d860";
+      sha256 = "07e9759feac50b19c3966b941084f7f667fc9aeb23ccf7bdf84a8e3f51ec0a77";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/et/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/et/thunderbird-153.4.0esr.tar.xz";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "9a072ca88570c02d94b91da9a3b7c119b74331e8168d90228db2c1b77ac76a5e";
+      sha256 = "8075e1c06c1b980d6c619b9e7f2d901560921600baf6048a587622cc866db736";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/eu/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/eu/thunderbird-153.4.0esr.tar.xz";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "e8cca1ed3ee95925a6e2bee150f942116ebbc03a9b3ab42bad4984b900d6ff54";
+      sha256 = "a5e405072891bb155efafefa2a4a04083a9ada0bf8ba0a8fb2d8183e4c1fbb3f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/fi/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/fi/thunderbird-153.4.0esr.tar.xz";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "cb1322d764a74031ba09e0592ede2ace1c4649e73952f247ba262bed1645d255";
+      sha256 = "733d21445a67a5dfe24b5d6354435495b061a054d29344bfcbb5c1e97a48701e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/fr/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/fr/thunderbird-153.4.0esr.tar.xz";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "b5983aeb00c0aa76cb16eec3f470b4f907fbeea0d685d14d0fc7f9c3ad64739a";
+      sha256 = "e553f73eaffc18174ee8c407b657ced7924681971718a38646b06ae0f9fc525c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/fy-NL/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/fy-NL/thunderbird-153.4.0esr.tar.xz";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "16287db768fa5925480ce0ad68129799a0784ed11e602baae43932628cea869e";
+      sha256 = "b532ecefa91084974f2b091dd4edbed0d7da05195486c6f94319cdfdb649e111";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/ga-IE/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/ga-IE/thunderbird-153.4.0esr.tar.xz";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "662d2ba00232ffb2f9a5aaeda9927fbd2ca3f5ab519fd973008bb4d8866cc163";
+      sha256 = "1c7e8cc728b2e63ada2437951df880c5111d340cebf432a8efd0c7fd2205ef8d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/gd/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/gd/thunderbird-153.4.0esr.tar.xz";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "c724a09f62fb9e7368c80f4c4e7a0e5043372896f7753940018a0a2618c9f26a";
+      sha256 = "ddeb69cfc0061c0c303a99236258a11d32a3d9f85f7e14c4ba232d78eea102d5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/gl/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/gl/thunderbird-153.4.0esr.tar.xz";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "9c3f51b25c329cc58963ffdd2d4067955da6c8cc3c9c6565ab12e4a59e5b51b5";
+      sha256 = "8dc23127a589465e28c47c5d52c14cca6b7b88474aa384894c2f5a380a1dae3e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/he/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/he/thunderbird-153.4.0esr.tar.xz";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "2b45a9fbf53295a73ea9b2af386cf0950939657b34bdaeb14bf1bee6eb3129f8";
+      sha256 = "97ab446972d209850e13cdef395a732ad70b1b07eda341d5eb0b3cb2838bfb7a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/hr/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/hr/thunderbird-153.4.0esr.tar.xz";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "a0be8e4dc8c2faf7d72d4becefa903272d9a8fdc9e83facf65213cadf9b80e7a";
+      sha256 = "ceedc76c82535d5e0fd59611aa50f79ea6166f74d2211c21702ef36c36d17feb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/hsb/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/hsb/thunderbird-153.4.0esr.tar.xz";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "a44d7948453e83ca6d5b47bb395ab6caaaee64322f5b31d65a2862126d30a293";
+      sha256 = "e4b581c6018765c0ec249ea08f488842e28ca443272c97a74b6cbfcfcc0865c2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/hu/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/hu/thunderbird-153.4.0esr.tar.xz";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "b9e6ebed3377cf41884adb49ae87dbd8f570245024abe0ac58a3a1829c9ea8a9";
+      sha256 = "01e422b29fdb3a79f6e93b77150f32781bc0f8643dbcedb116cbd5a00e131fe3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/hy-AM/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/hy-AM/thunderbird-153.4.0esr.tar.xz";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "1de1282621835f321179b669b5b0e3178d0ab6762c49c3a6873e5b409e226156";
+      sha256 = "9844df84a81525885f86639448c90fcc816f5a59bd0c9b0c6cf4e7b1783da013";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/id/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/id/thunderbird-153.4.0esr.tar.xz";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "01a5a7037adfe473a7a19d4dd193052eb2b3c4618d349481475451f445994832";
+      sha256 = "aaad99056081e23b4aa47bb99e2cfbeae85ad9a0c912b35cb1dd36f0e6ba490e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/is/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/is/thunderbird-153.4.0esr.tar.xz";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "4acec24013d13185006ec52a091423f0da26b578472bbe9c252ece59f2b395b2";
+      sha256 = "51990ff507a58275e09c220bc0732d317f1613291256332d82b3b55598333124";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/it/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/it/thunderbird-153.4.0esr.tar.xz";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "18effe4d0fc98d66362af3e6601b39294388825aeafc3e3a48bc96f96cb8d7b6";
+      sha256 = "4d2b95c052a2b3a23a287e0782214040eef764abac23e25a04777d1b3f00f596";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/ja/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/ja/thunderbird-153.4.0esr.tar.xz";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "fe8858ddc33661fa10d14d3d5003439382274f4cb09573b35af5741b5d961fd9";
+      sha256 = "bf7d8aea2759ad9b0ae9240a72ea670b76f8ebf5440206eff1788ec6427bd03e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/ka/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/ka/thunderbird-153.4.0esr.tar.xz";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "d45281f9fb31b13710388bb5e25278692be491c3a9cef96ede8e962a74eea6a8";
+      sha256 = "87251a17b59c1ed2366bbf4421c68f92128e22c613a65aa5961ee2cb840ec2b8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/kab/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/kab/thunderbird-153.4.0esr.tar.xz";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "1e8365b4d24f06feee0e7605988c7f1f71f1db3a04a6fd4e24ebb4ae148f05ec";
+      sha256 = "dfdf33846203cd9f6c5a3273209b79fd2d0dd7f8e9712f1243b44a1fe8ec51f1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/kk/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/kk/thunderbird-153.4.0esr.tar.xz";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "2efb96beeaef17d5a89180b6599521e92751b5dc8c4b793e0245a6ebee24974f";
+      sha256 = "2d06f6faf8170b1c5a4eaa1a72cc6953f77158c51f000a7e0bcc2579f73e1f92";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/ko/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/ko/thunderbird-153.4.0esr.tar.xz";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "83efe73626573603f8479f99bb37fa8bd547cd5a5d40b77f22b9a69b01ac7f0c";
+      sha256 = "c7b8e1eca6194f084f879eb63fe8dac4deea450928a968aef6028333ec62707c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/lt/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/lt/thunderbird-153.4.0esr.tar.xz";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "e1d3b2c0366db7c7607cc57b9daa9706ad7a4c3ea04cdec52ab9c9cd72c5b905";
+      sha256 = "32f0b6e4bb04451c6dd00a7659d0a1ec26e32d20e53689d96a8e1edbcd7e92e8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/lv/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/lv/thunderbird-153.4.0esr.tar.xz";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "19663ef35df40cc5213fb21e2ea19dc4f608047c062446e9bef335a4e0199d3d";
+      sha256 = "79a1cd63df7e313b4d938f525fb60fab672535e95e2796621d3c2141f3853bf2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/ms/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/ms/thunderbird-153.4.0esr.tar.xz";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "000a57598558eb926aedc5bf5a5cffd7de54cf719edc9c25c7d75cb538ac0455";
+      sha256 = "fd718603c12feb65297dc6e787099676c91d4a0b5292859dbf035b88a04b21b8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/nb-NO/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/nb-NO/thunderbird-153.4.0esr.tar.xz";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "17b9d765032a51220c199466a62ccf9de62435e47089eb43bccf49302035df99";
+      sha256 = "a02f60b386c1a504544ad3c99045bf68ed4f5248ca63f7bf37d39c84c59f92f4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/nl/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/nl/thunderbird-153.4.0esr.tar.xz";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "78b5068c847eb5b7764eef0d0ce2e4451b60a30afb7f8315a62b6d2cb6623b14";
+      sha256 = "71aba35178f8c818ad812dff3971c9d2f08b2a476b76a8653ae675a9ddd74d30";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/nn-NO/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/nn-NO/thunderbird-153.4.0esr.tar.xz";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "5f9ea1098217622205a7e7cb23dc8536576f666d98c1fc0fa12e8552a5413f89";
+      sha256 = "c3aace1071ae5ebb491f4d78b0488cfa15b389d58247b004665bdc50bd37e29d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/pa-IN/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/pa-IN/thunderbird-153.4.0esr.tar.xz";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "ca8877662889893882bbd8f75567e7efb682f9f015f0af32036f8b125a148881";
+      sha256 = "184272d9634ddc5f09ef18bbfdc4bd6426fe83929f7c2f9c04ddcf3558093c27";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/pl/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/pl/thunderbird-153.4.0esr.tar.xz";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "cb4b54a2ded8bb0e1fbcb16d743c5e000cfc748016a298223e77ce35f4967757";
+      sha256 = "77c212a2db3196592d90cd8d7bc02684cb7cc8974fe436a576deb09c8420bd36";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/pt-BR/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/pt-BR/thunderbird-153.4.0esr.tar.xz";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "79f56bb355d110037e6f41327b1af2d4d98d53de283f16df18fa2695c58a65d0";
+      sha256 = "0351cd381073772f7d81375ff8a992bba53b6496c25299315196f5679a2840a8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/pt-PT/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/pt-PT/thunderbird-153.4.0esr.tar.xz";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "7bc98a80914672f671e76ae33125de425c5961530d6f1e1713a9a73b3756a59d";
+      sha256 = "e8098228f6d15a44bef6517934dad4d65885506dee719c9611df7548fdcdbf6a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/rm/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/rm/thunderbird-153.4.0esr.tar.xz";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "14f128e4f6138386c83ab2b4fbb504213eac4b7d15fa60363dad534ceb670d56";
+      sha256 = "ab597b62d06f0fc31189f72bbc521503146dd6f1818f04c3613f100d913c9933";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/ro/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/ro/thunderbird-153.4.0esr.tar.xz";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "2f99a661b6d41943a9a3d4085ca76ab21c15790882b0f4632e8e44d0cdedfcd4";
+      sha256 = "2e768d13e5754b6c8d1c3c343ec2c79c4ccd6c848b6a9ca58ec38220198d3ff9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/ru/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/ru/thunderbird-153.4.0esr.tar.xz";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "963b56e0dcff589fd55e605cf0dfdf223bc1b9e33e7ca3fcb3969a382fefae2d";
+      sha256 = "8a577a375bd4480daee9df77ef41721e709c4cc867dfaf271fe520de6539c766";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/sk/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/sk/thunderbird-153.4.0esr.tar.xz";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "8d81ea0f2fb3983f45c7af8115dd95e94ab8f7dfd865de7fb1016cf1ec7f68cb";
+      sha256 = "e47a3965acaa03be2248953b7766d1dd4a3d99e15152f91643085f267e87b3d7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/sl/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/sl/thunderbird-153.4.0esr.tar.xz";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "88d4d2b08790a1a1d5b253a949050e47a11af8b56664b6d2621fb05e2358548b";
+      sha256 = "b53d3486b5543e493cb34845bf6df85a592a90c9e651e88641ff05645a6323f0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/sq/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/sq/thunderbird-153.4.0esr.tar.xz";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "8bd8ec17dc454604d8f7c4ea81bb46842603eac33c58cac346095d9739b0f7ff";
+      sha256 = "2a015f516eca696b5ef38e0839520a976076f1454692f41c594c6373565cd3bb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/sr/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/sr/thunderbird-153.4.0esr.tar.xz";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "c15f8ba6b9c175c1c8d1d0b46c658b54af1d05323d16f54810a7b18b0be94878";
+      sha256 = "61b73a54f23c8fce10200526c50e594510d8c0cf2b2f98ce95cd01a67b674720";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/sv-SE/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/sv-SE/thunderbird-153.4.0esr.tar.xz";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "1b503333ca60b60e84dd6bfb14d3cb689fef259c3fe72d1f60fc84a3a947f8c9";
+      sha256 = "73d286db82d6683cd179e90df016738d3d8bb40cad1bd843b22bbb35add7c92a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/th/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/th/thunderbird-153.4.0esr.tar.xz";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "d0c136dea2f7a7f745ee3de7b6a1d7044bb36b6695a5ee999a894a80c79a6496";
+      sha256 = "8094fbd0d3578c35fafc0b16f11e049d953f997c1bb3ec5f57e908152bff1363";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/tr/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/tr/thunderbird-153.4.0esr.tar.xz";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "1473665827602439e9acb5528718849533aec55ffd06eebbacdbd9fc83d854a9";
+      sha256 = "4f75f970ee78f18257b9a334c29d8e22ac5cb2780d0d2afc834d800714bc4147";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/uk/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/uk/thunderbird-153.4.0esr.tar.xz";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "76770948cb2fea81a85d80099344f1b77fef4a182aeffdc8588623467cfb2821";
+      sha256 = "ccda2ed0b37ba8fc0a3ecbc957f898f1ac4e8e5b9e81293dca4152348c2d336a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/uz/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/uz/thunderbird-153.4.0esr.tar.xz";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "fd668dc64a5d8603e229945ec8cf66aac1d19d41fd520b46fe0aed0b351aebdd";
+      sha256 = "12463fbefca563a7145da73bee8dfeeb73945c6cf0538f3637f59009857c735a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/vi/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/vi/thunderbird-153.4.0esr.tar.xz";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "2f00f55674e891c43e335aa56e1934da5b540f14c70f71dd9c57ced72f310b26";
+      sha256 = "87b27476f118112841b91bfc3c09371bbcc94d1484e584644d939094981d697c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/zh-CN/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/zh-CN/thunderbird-153.4.0esr.tar.xz";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "e497d07dcd1923d7c9e7ef441d71c88be89ee56506ae07bd061ae9718c6bb391";
+      sha256 = "4dc3ef7d49ba8517953a78dc9883f2990688a3323f38de3ca0775e7a3a52774e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/linux-x86_64/zh-TW/thunderbird-153.3.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/linux-x86_64/zh-TW/thunderbird-153.4.0esr.tar.xz";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "6aae23f4a6a23abe086b6a9572f38266b6929646cea98883d971ec52a8fa228e";
+      sha256 = "725360ffdbfe564f135ccd928dc1d4ec3122fa27656bf6331abd52f5013f6cf4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/af/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/af/Thunderbird%20153.4.0esr.dmg";
       locale = "af";
       arch = "mac";
-      sha256 = "a9b16d77f7bd47b5a2e28ec3bb56f6653cc7e873cdf3989b3bde710d7c92f62d";
+      sha256 = "3e2b874e580e77a31347786075602720538d661d5e423e4cd5c1146aeb70870a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/ar/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/ar/Thunderbird%20153.4.0esr.dmg";
       locale = "ar";
       arch = "mac";
-      sha256 = "2d3c50b66ba3986af9c2d3c5eeb3bbd8d23df8690b4853b7c76739b0b3764f41";
+      sha256 = "1b306b5357de7047de37833b656b5ae236e044df4bb3449c1b19a0be14ea1cd6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/ast/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/ast/Thunderbird%20153.4.0esr.dmg";
       locale = "ast";
       arch = "mac";
-      sha256 = "a900ab973ce7f1c55492d8be58e081e78a2d210fe4751467f6db79476020c800";
+      sha256 = "55a363f5395383bd697fbae7965686e5941e10975ee9e1c99ed4e856d1ff2873";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/be/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/be/Thunderbird%20153.4.0esr.dmg";
       locale = "be";
       arch = "mac";
-      sha256 = "51194380532d78eb266bf49ea8d754cbb03eae671f08eb87d5d9bd46ad980e04";
+      sha256 = "ee843130bdd1f22f05237523c98034ece0de34a9d0127f5ab86be195b6232585";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/bg/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/bg/Thunderbird%20153.4.0esr.dmg";
       locale = "bg";
       arch = "mac";
-      sha256 = "132ef9361e30939ddeba199f8e4949e9260192f77d27c70d32fbd7b7e9fa3cad";
+      sha256 = "b665aa3d899f9219528214826a81d4bb949a9e2b452d474ba645e1f877934027";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/br/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/br/Thunderbird%20153.4.0esr.dmg";
       locale = "br";
       arch = "mac";
-      sha256 = "ba34d326fcdf1a1dc0bec8a7648851542c4a5bf9a2d0af42089efd8a53916623";
+      sha256 = "8ba396f971d13712197cb45150817142074c27cd85c21fbdf5f5f6102cb25742";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/ca/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/ca/Thunderbird%20153.4.0esr.dmg";
       locale = "ca";
       arch = "mac";
-      sha256 = "f81959cf329f87ba0c4977d5b07a22150471040fd91c7eb976b4ad2bfb1eacec";
+      sha256 = "9c60a5bb9f7418145cd93b67379e7c8c17d5cd27093b3dc3d78341c83b4cb2df";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/cak/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/cak/Thunderbird%20153.4.0esr.dmg";
       locale = "cak";
       arch = "mac";
-      sha256 = "9f1cb9f87af91fd44c51a020b371c7e188789683ee9bf3fc520c8449a75d23db";
+      sha256 = "5c6c82998a6d858ca9b7713817f733f36428656a7350814d9097d6795d402969";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/cs/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/cs/Thunderbird%20153.4.0esr.dmg";
       locale = "cs";
       arch = "mac";
-      sha256 = "928bfd33a4cdf61896dad7c7a6e9a405a94e8c14bda9083cc53485f7d613bada";
+      sha256 = "d769006ccf89a11909b7aa00e7749359312e44a251a737a76f8d3855b315e2f0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/cy/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/cy/Thunderbird%20153.4.0esr.dmg";
       locale = "cy";
       arch = "mac";
-      sha256 = "a599cd06edf70eb54657e3b161f09a80752518c63a1c731bb7f827e02e9f29f3";
+      sha256 = "f8d138a9299bd4f1522447ac0006ddab115a87e437aae97fc39c7bbbe1b489a8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/da/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/da/Thunderbird%20153.4.0esr.dmg";
       locale = "da";
       arch = "mac";
-      sha256 = "73c511845e615b004cd037c6f36f2f1c7bc374846d0149ffb967b545d337eec4";
+      sha256 = "ca3869d4968ae03c01fc50cbafb790d60eef9a38cce39acba77509501a186379";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/de/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/de/Thunderbird%20153.4.0esr.dmg";
       locale = "de";
       arch = "mac";
-      sha256 = "8213811562b09c6238de8d138867c0d61a2ace729d35b47ee66f60aad2b96cac";
+      sha256 = "8a5f0fd6f173fded3d222fc752127ec17fbbda969fcbb82e3e4e27d8041693c0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/dsb/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/dsb/Thunderbird%20153.4.0esr.dmg";
       locale = "dsb";
       arch = "mac";
-      sha256 = "e6cec7cfcbfb6c4d9c6bce9f8d800b03dc0b7c04bf0ec8c93644a54c04485bfa";
+      sha256 = "9a3c0fd7ac796b88199f0d26d729c938d4025e174ab7037ae10892c6c021a684";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/el/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/el/Thunderbird%20153.4.0esr.dmg";
       locale = "el";
       arch = "mac";
-      sha256 = "b0d656905ce6276de6ad435cfeb35ae0751e032509166c96a8ffdc4bee29ae6b";
+      sha256 = "c31ffefddaaeeb5d901fc7b829023ecb1ebc56e0726cd1957ef1d2b9815f9b1b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/en-CA/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/en-CA/Thunderbird%20153.4.0esr.dmg";
       locale = "en-CA";
       arch = "mac";
-      sha256 = "459ec737448a7ac951688aa980ffe1a2621c88e94bdaaa085e0e52a87ead10aa";
+      sha256 = "c9ebbbb3b352b73fed064d75f04944ec96d9efe34064e6112435d2a7886f21b7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/en-GB/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/en-GB/Thunderbird%20153.4.0esr.dmg";
       locale = "en-GB";
       arch = "mac";
-      sha256 = "6c2e773d1ddb8f92c2f95804c1ccb2069e4811073056f3cb4c6b6f4111f761a6";
+      sha256 = "a7b29b7aadba9c86df5b600ca38635c2eab5e14c0f66b081e0222362f7e51a2c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/en-US/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/en-US/Thunderbird%20153.4.0esr.dmg";
       locale = "en-US";
       arch = "mac";
-      sha256 = "0b4fb91a0e211eb5d98672c7986ebe80c5ee9eadcec0f392ba85e4b862afb138";
+      sha256 = "19244dad2e24cd706cd5d44d099126135c443498edffb0ea5b5570129c33e9fc";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/es-AR/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/es-AR/Thunderbird%20153.4.0esr.dmg";
       locale = "es-AR";
       arch = "mac";
-      sha256 = "b9a27f76404aa1056066aac7df50cbe424ad6b78c12e384ef4e00285e47fb9df";
+      sha256 = "4e183435f121ce68c1f1e841941b049757093468fb06f7a25cebc595a1365999";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/es-ES/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/es-ES/Thunderbird%20153.4.0esr.dmg";
       locale = "es-ES";
       arch = "mac";
-      sha256 = "04bee554ffa6812e3edbb6ffaf7873fb396cf9083aeb810087c7323910c06750";
+      sha256 = "ff593121191705fd1087bdb616be4ba358a26062492ac7cf39abcbe3ffc6ee5d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/es-MX/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/es-MX/Thunderbird%20153.4.0esr.dmg";
       locale = "es-MX";
       arch = "mac";
-      sha256 = "9a9c0a81bed74ed09447f010112318359d9ce8909aa5982dde37fa6485ba2e2e";
+      sha256 = "fbf686e07737db3bf05be4bc2944c4077d071697ca5c998b77161bf9f7bf5c1f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/et/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/et/Thunderbird%20153.4.0esr.dmg";
       locale = "et";
       arch = "mac";
-      sha256 = "cb90c39b9ca17986e04728e939c7a442d9c3f27a9a1ef78f37863720a5807e70";
+      sha256 = "8c5a00143daba29788c7d22f4159838adfd3c0846cd19cc0673cc00416dd1e33";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/eu/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/eu/Thunderbird%20153.4.0esr.dmg";
       locale = "eu";
       arch = "mac";
-      sha256 = "573e1d7713959aec57325a1785fb8f2a36b4591703f94061d6f8c371d03db693";
+      sha256 = "de5f2654167a9bffd319b5847df0139ecba7041bfa5c30b1e4bc7b98c71bd293";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/fi/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/fi/Thunderbird%20153.4.0esr.dmg";
       locale = "fi";
       arch = "mac";
-      sha256 = "0292812d2183de362edfb8357c034486ac341537bb2984aecba8911151d3a1b6";
+      sha256 = "ec5a842925e3da9fa9ea0f605f68c6badf3b92f1d5173d01a2eeaf4f198b9700";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/fr/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/fr/Thunderbird%20153.4.0esr.dmg";
       locale = "fr";
       arch = "mac";
-      sha256 = "85420550347fffe0de9f1f00cec34c7979ae5294348b783c636b35264b1edf98";
+      sha256 = "fdcf0dd804807fc5812af5d9e5652c0be0cfea9aced048c894a3f34fd3815f19";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/fy-NL/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/fy-NL/Thunderbird%20153.4.0esr.dmg";
       locale = "fy-NL";
       arch = "mac";
-      sha256 = "3bd87d34e03b33c7fe9e585b4997578b0f0149babbcfc7a52874be2ea449bad1";
+      sha256 = "96b2a9d8592831b46d3b4cf0a8b3e5ba0d12427a3eab0297eb84e544c30ffbb7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/ga-IE/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/ga-IE/Thunderbird%20153.4.0esr.dmg";
       locale = "ga-IE";
       arch = "mac";
-      sha256 = "ec58f12b7675cd16412cc92de5a6337943d4ad4c0faf324c4cd0bc2569508495";
+      sha256 = "93fde1d2fd2c66cde8a11cce69fa6928bb5bb4b612174dfd85611515c48eafa2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/gd/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/gd/Thunderbird%20153.4.0esr.dmg";
       locale = "gd";
       arch = "mac";
-      sha256 = "f90cccbb91b4adb549939179e8860a56311a2d4021b9dbf05484ce9df10f79e6";
+      sha256 = "5cfcbf66cfedc196e383542922e0347735e7bb1c47a8af8ccf73888f2c10ae1e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/gl/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/gl/Thunderbird%20153.4.0esr.dmg";
       locale = "gl";
       arch = "mac";
-      sha256 = "240c4aa71d08be83aa8a2b8870ca5ee0f639b07f2fd3f5fe218e085433339742";
+      sha256 = "897d84d142d3d174c7a68aab6202417e01f4b1ce683a6ec04ed3a8734df951fd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/he/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/he/Thunderbird%20153.4.0esr.dmg";
       locale = "he";
       arch = "mac";
-      sha256 = "f4310f026d31fc7e6319f19ca2673e92a6e5f77834d001f3a0c8a2e720927fc8";
+      sha256 = "7e4a7bd1b92c1a3627ce96434439b2c1cebceedb00a8f0242eda982aa1bfc06d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/hr/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/hr/Thunderbird%20153.4.0esr.dmg";
       locale = "hr";
       arch = "mac";
-      sha256 = "e89829ec2fa09c7ed063c7d7cb1d04b7b7a6d6e8a9cecd2ee97400c286219533";
+      sha256 = "7de13cccb02523be6636e6fcade0a4b629a738ded07c2df86b151e91d4fb0db4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/hsb/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/hsb/Thunderbird%20153.4.0esr.dmg";
       locale = "hsb";
       arch = "mac";
-      sha256 = "4f9d06a106e039b996e86d2bbb3dea5c51798d18cf7997fb82b8aa74c8fdf0e4";
+      sha256 = "e63c12d44b66be600460538df1aaeefa83f200564a439f15f78688b068b67fb2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/hu/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/hu/Thunderbird%20153.4.0esr.dmg";
       locale = "hu";
       arch = "mac";
-      sha256 = "17316d11fe0128185123ca39f372faad921c99851d2be8cb10e9129c18213838";
+      sha256 = "5fd6970f91f3225ede62dc0a767e0370913d77ebc452f9c6edfb5128d47a38ae";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/hy-AM/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/hy-AM/Thunderbird%20153.4.0esr.dmg";
       locale = "hy-AM";
       arch = "mac";
-      sha256 = "40fa3a591fd2ab96277dd8d28cc5e2bafc50aa0d3e8fd29a8c57c7f8bdd1d76f";
+      sha256 = "3f2df99a00b534a7469c04d385d1d088fa6792bf2c46bf03bad1e03c60acc4da";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/id/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/id/Thunderbird%20153.4.0esr.dmg";
       locale = "id";
       arch = "mac";
-      sha256 = "6513219aba37e6fb6ff6b4fe01748c7bc53901f04b5adea8b8fac61342e0e67a";
+      sha256 = "7d34018461dc4ca3f4f2f98bfc165b28e28f908e7d0d8bbcd7862c20de42fdb5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/is/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/is/Thunderbird%20153.4.0esr.dmg";
       locale = "is";
       arch = "mac";
-      sha256 = "b68745de8c666a687a0fd49f19bfa620c6f9d5d2f973500896f0efa3e2f74430";
+      sha256 = "67f17bd1c750fa3ae3ce0433c6cba5a029657897e1e745f003b650b5b0ab8750";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/it/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/it/Thunderbird%20153.4.0esr.dmg";
       locale = "it";
       arch = "mac";
-      sha256 = "3d8f0824f6055257b1f9b9584fc5e50fceb8e6074a406b2f4407a05f53bc012c";
+      sha256 = "2a32b462c41dd485e5b499d71f99dc3609016f119690da9a268242b1e09b2f04";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/ja-JP-mac/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/ja-JP-mac/Thunderbird%20153.4.0esr.dmg";
       locale = "ja-JP-mac";
       arch = "mac";
-      sha256 = "14b16dcdb21a7d791fdaad469b56f52fa1fae7526c30ea6a5ce70240a82ee404";
+      sha256 = "15937533e4fa3d9471235b062d9304e57c59cad09b8c81fbc5b4c246a85689f1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/ka/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/ka/Thunderbird%20153.4.0esr.dmg";
       locale = "ka";
       arch = "mac";
-      sha256 = "74c60a6f5d0839c5034fcdc525981541706f1d4ba9a9b0e6ad6c03f0d3bfa07f";
+      sha256 = "c49046ee5e50116addefffda97b2c3dfa62d33e37bdeb2369d105d5676887ffa";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/kab/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/kab/Thunderbird%20153.4.0esr.dmg";
       locale = "kab";
       arch = "mac";
-      sha256 = "15b41bb6acc0478a718ae9d7a10afa2a09cebbf0ef623bf7b475f3334927d480";
+      sha256 = "d542b7eeb98168b14260dcca4af639ee2c7aeab2940988697953f7c1a59acc14";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/kk/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/kk/Thunderbird%20153.4.0esr.dmg";
       locale = "kk";
       arch = "mac";
-      sha256 = "fa79d0768e021c673072a8eeb15940d90a3f205fcd0365d163cde8942e458cdf";
+      sha256 = "ac05c48606d0ade66102bf77ae3f5618bde2c650117bf334c4967906e3014d16";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/ko/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/ko/Thunderbird%20153.4.0esr.dmg";
       locale = "ko";
       arch = "mac";
-      sha256 = "baee7b135dce0e1673a257043c92ee81ca8461e6ccc906b8d5baff236426800f";
+      sha256 = "eff2b8140fb593e6038a03a8fd225ed248e7bbb3db8a641886786fe1e67612d5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/lt/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/lt/Thunderbird%20153.4.0esr.dmg";
       locale = "lt";
       arch = "mac";
-      sha256 = "d891bfe70a3f70b3cb3613658333da439fc3b50bd2d6d15ee11833f177df0435";
+      sha256 = "5af206f6d02b1735752844d8828ad58ac830d385a890e2626a033527aaa84ce7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/lv/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/lv/Thunderbird%20153.4.0esr.dmg";
       locale = "lv";
       arch = "mac";
-      sha256 = "48721164c419251b5cf92edbcae7dadbfbdc2feb087c4e5bc4f4696bd6a270cf";
+      sha256 = "24baada0d3f347d0ac242a890a10e36c6c55b59318a76b794fe174e846708923";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/ms/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/ms/Thunderbird%20153.4.0esr.dmg";
       locale = "ms";
       arch = "mac";
-      sha256 = "36964908867888893528a50f2fa67a0ffc762ff489ba8bbf7569cad3d8bfd288";
+      sha256 = "a0ddde64b09d83f7163d0c1c8aec31759ee3df9d1a6d3dc99119fa9dd9b0fa11";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/nb-NO/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/nb-NO/Thunderbird%20153.4.0esr.dmg";
       locale = "nb-NO";
       arch = "mac";
-      sha256 = "16ed6be405d4ed6ac28c2ddd3cc11cac7dced7e5688b82645f1bdbc82b08932e";
+      sha256 = "40021b1f0ce9d88ca233f47fdf3f68a5cd2a8ebd24ba97d838a07dc2f3ff9049";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/nl/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/nl/Thunderbird%20153.4.0esr.dmg";
       locale = "nl";
       arch = "mac";
-      sha256 = "d75ef1764e9619ec7c3181433383b59611c017fdbb69e1c5852c5e58d1847931";
+      sha256 = "66f983b7abc4f6760a5ff97cfeefcf85f4fb1bdde45a1e43507196276c1758de";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/nn-NO/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/nn-NO/Thunderbird%20153.4.0esr.dmg";
       locale = "nn-NO";
       arch = "mac";
-      sha256 = "9a9bd1df6749c0bf941c64c02f215b46762ac0d6066b7b1d75f67d5a169f0b8a";
+      sha256 = "7f747896f20231a7cf839af3c24870396546db90a2f613298a1a23d5f616a2e6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/pa-IN/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/pa-IN/Thunderbird%20153.4.0esr.dmg";
       locale = "pa-IN";
       arch = "mac";
-      sha256 = "1e53f73f0ca60710fc269331ebe99845cec1d0ffe901d054067c8e0671a31e43";
+      sha256 = "b7296a0a7e6a5d9483a50090bc668ca944f23c8f9d1722691463fa937b4134ce";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/pl/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/pl/Thunderbird%20153.4.0esr.dmg";
       locale = "pl";
       arch = "mac";
-      sha256 = "9a49bc25ba7e416b9482d31d7408682c0da2d92dc05b8fe6c04f106a4f6e6263";
+      sha256 = "876e6db65fd1616f7038202e9274d0712f027f744cb46017d1e19590381766f0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/pt-BR/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/pt-BR/Thunderbird%20153.4.0esr.dmg";
       locale = "pt-BR";
       arch = "mac";
-      sha256 = "abdcf9901ed03bb889062863fc10de4b07d64770eb79b393516bf3c370460917";
+      sha256 = "9cc9c2d849b453ac7b95e76d75f46e3b7908dd133acb4802285e26b2e65a9016";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/pt-PT/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/pt-PT/Thunderbird%20153.4.0esr.dmg";
       locale = "pt-PT";
       arch = "mac";
-      sha256 = "8007488b88cd7915740c235759f064a0ff17261fe8dbdb6fdd82680283f0d2ba";
+      sha256 = "fbf9140419838e688e5ae973c8e597bf9454aa574648b885ee20f5338fd82ef8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/rm/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/rm/Thunderbird%20153.4.0esr.dmg";
       locale = "rm";
       arch = "mac";
-      sha256 = "688928e522880fc087457dad04dcb8d6a875a199fa8c0ac54f20080c5b5cceff";
+      sha256 = "40abd3aebddc36500a024e42433cc370c0c30a18d51b0e296c581590dc744641";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/ro/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/ro/Thunderbird%20153.4.0esr.dmg";
       locale = "ro";
       arch = "mac";
-      sha256 = "71934b7d36714587bfdaa2e2cda8f7e8c615dd567ed81846219bd56e5dbbb52c";
+      sha256 = "3a2045a7b894864f35a842e0c745414f06a13d819a75a16a4e7e3c7346c5603a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/ru/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/ru/Thunderbird%20153.4.0esr.dmg";
       locale = "ru";
       arch = "mac";
-      sha256 = "e8393f853fd25788042987a653a4cbb9fe6a633acadb672d5fca4044f0fd6cb4";
+      sha256 = "70939ce716dbac6c0f06a9e40ab24f30cdf36d4d39d9b2c506fa07a9164f5c0a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/sk/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/sk/Thunderbird%20153.4.0esr.dmg";
       locale = "sk";
       arch = "mac";
-      sha256 = "0e2ce863b16b2f7fec930f7b07d413fc63ab29d14cfc418df0c2a3a6b344c01e";
+      sha256 = "495dc4ed688f50b7116050ccdcbd9dbcd1af7ac4d2e1dd236acd9786e5384fa6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/sl/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/sl/Thunderbird%20153.4.0esr.dmg";
       locale = "sl";
       arch = "mac";
-      sha256 = "df6a469f426c032349418d3251df1ac21b3d54a8156557087c18bb2380537541";
+      sha256 = "5e158ee0db848de187117e91425a355aa1702943425291d49aaef8a101a3f296";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/sq/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/sq/Thunderbird%20153.4.0esr.dmg";
       locale = "sq";
       arch = "mac";
-      sha256 = "72fc01dc1c83b202a676d741e73618c201b2642d1cd9a6ad38f3ed1ee6177fc7";
+      sha256 = "e869e9c0ca885566e2b457d4ecd342bf3f1a54ecab1e78e9219d4469a99684da";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/sr/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/sr/Thunderbird%20153.4.0esr.dmg";
       locale = "sr";
       arch = "mac";
-      sha256 = "d19d6c22fff14b7f62d0845217fa54067db92ba7bc3476a3d93ee06a72f576c9";
+      sha256 = "0b868f76ce19c323c312ac8008536cf9ef19ac53a0f096d82b48fa420ecb4513";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/sv-SE/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/sv-SE/Thunderbird%20153.4.0esr.dmg";
       locale = "sv-SE";
       arch = "mac";
-      sha256 = "ef703b4a34bb0894ace264d0864b88cf6e4f9fc0a038cd0a39a8e61e42e4f5e6";
+      sha256 = "e86d14bf5215b99bf0d654bd3cb52a893ab9f00fec30b752cd3172e4d423d6f8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/th/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/th/Thunderbird%20153.4.0esr.dmg";
       locale = "th";
       arch = "mac";
-      sha256 = "7b24d672bbca9ee062b719c7fe9f3469b9bbcb805c63fa0def93af3389835bf2";
+      sha256 = "e7fda8fd4cda22b9f74906bccff9f1adfec9551cd572f10be45be7ac6055fbef";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/tr/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/tr/Thunderbird%20153.4.0esr.dmg";
       locale = "tr";
       arch = "mac";
-      sha256 = "4b93c5dceb634c04c51493f84725c20f01d44c688af2f6b40d2643afa61d787c";
+      sha256 = "05bc6fa3d9e44134c2694a8240da38f60fc857c3d4a2d33b1ddbdc498004f1c4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/uk/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/uk/Thunderbird%20153.4.0esr.dmg";
       locale = "uk";
       arch = "mac";
-      sha256 = "740dd61de4bd9de79a75b0545bf4b7e67fc18fe5874905bf66884eee3cde3d0b";
+      sha256 = "387d56418c86c9bd3090b83e43ea50fa830c1138567b35f476f466aa354d2536";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/uz/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/uz/Thunderbird%20153.4.0esr.dmg";
       locale = "uz";
       arch = "mac";
-      sha256 = "0af098366ff4e3f8441c919452cc8f7b2bf6b42e9a2e4a28b5fec43cdc337185";
+      sha256 = "c9915ae0d22cdf6821c132d0ef9e9fa0b3a25f199bc518ecd20572100646d5f4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/vi/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/vi/Thunderbird%20153.4.0esr.dmg";
       locale = "vi";
       arch = "mac";
-      sha256 = "d4aa8a54562e1e762d1936779b8366c0aaa349c7eac389e1ee76cf924dc566f4";
+      sha256 = "d0de750a62cdc5a5ce8019bc57934dcb2e02396406046f40f74c6d6a43e0bb2c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/zh-CN/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/zh-CN/Thunderbird%20153.4.0esr.dmg";
       locale = "zh-CN";
       arch = "mac";
-      sha256 = "64047385dad1a8553c9b9da21c4b111ef8ab3ec57b990dbc5fa89ffe60fac5ae";
+      sha256 = "80970f88efb64897664194f1d91372886625062eb4b774e484e91114d9b2f930";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.1esr/mac/zh-TW/Thunderbird%20153.3.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.4.0esr/mac/zh-TW/Thunderbird%20153.4.0esr.dmg";
       locale = "zh-TW";
       arch = "mac";
-      sha256 = "79bdaa79aca20521176bc32a75ab175e97c4e88ec5e5174a253bdb679fba49ef";
+      sha256 = "ddfd827784107b970dc7baf83e4b52d2ec4b67625b97134f6babb7c57db7948f";
     }
   ];
 }

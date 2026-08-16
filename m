From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird-latest-bin-unwrapped: 153.0.1 -> 153.0.3
Date: Sun, 16 Aug 2026 07:26:25 +0000
Message-ID: <553243.patch.6a35eddbbcb8@nixpkgs.nixlore.dev>
In-Reply-To: <553243@nixpkgs.nixlore.dev>
References: <553243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553243/commits/6a35eddbbcb8e3d2f119e7d926d7876a9b75b541
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 27d23eb6078ded74807e7ef77d70d1882087842e)
---
 .../thunderbird-bin/release_sources.nix       | 530 +++++++++---------
 1 file changed, 265 insertions(+), 265 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
index 9f73227bd2af..8c7bdc207bfb 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
@@ -1,797 +1,797 @@
 {
-  version = "153.0.1";
+  version = "153.0.3";
   sources = [
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/af/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/af/thunderbird-153.0.3.tar.xz";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "8590f85d9fad8b1ecb6bbe402b893e6294baccc4b8d4499e89430ed1209ca2ac";
+      sha256 = "a3eec3edbaae7aeedf61db36399111ce32a1da6acc91d805bd0ded271dd75a5a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/ar/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/ar/thunderbird-153.0.3.tar.xz";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "042a76cc0e235398da07fe153ff35f6a988e495dc8da21ee44fc733cd4501f0a";
+      sha256 = "4eb1855ebb5af9c03b2213c5092b4c073f0a6ef6602ce529a176af6a9ec8451a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/ast/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/ast/thunderbird-153.0.3.tar.xz";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "f287389558a1d32306c6e64c2fa02ebc633888cb0c0e281360cc8f8a20ed8b13";
+      sha256 = "de728540c7f2f84cfc5746c37508af93ba863a59a855f4131195a07aef04f25f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/be/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/be/thunderbird-153.0.3.tar.xz";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "332b00884851617fc2aec07a89a944a4155231b673964633755ce49c02936c4c";
+      sha256 = "fa6b3c61044ec8ab7559b72ac973eb60d1a5a12abeb8381e43b25ce57f73e0c5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/bg/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/bg/thunderbird-153.0.3.tar.xz";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "c4b246a479868d04161ce3909306ff9c3f8e0c791a9f1330cd04353dd41caccb";
+      sha256 = "f6438461e23372efe4914487e7634ac6e984b61940c7af97fbc6ef66f6fc959f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/br/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/br/thunderbird-153.0.3.tar.xz";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "005672bac7cc46692a4bfaa5f6a9c50d3410c6932ae395161a1f6fe294e82e14";
+      sha256 = "33f8518a81a99943de76298087f038c5bc27b93367ea42dbc7d73595c949d18f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/ca/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/ca/thunderbird-153.0.3.tar.xz";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "154572f2eee25f3457240e5fad9a48d9343d81f858e033c55a55cba3fa93e138";
+      sha256 = "a17355daef89f9a6655b905b903e6e3f9ed9196968d5828961d8e60ddf6d04de";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/cak/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/cak/thunderbird-153.0.3.tar.xz";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "938a0ce18604eebfd75208f616675c0f0a6742cb00b8c3c70733e82da9a9670b";
+      sha256 = "9eb70a2936b04d9fdde71853fa527f15f063e318c1f14f86a5f15ac9f62b4f2a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/cs/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/cs/thunderbird-153.0.3.tar.xz";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "b8e48c227fb7f202636f31cfe8ba894b29721534a3cae3a61d433fb937e10963";
+      sha256 = "1906ce653c40c291a0e1263bc6b7e32cbbba8a5dab0713d7f0ea0d0d22780a74";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/cy/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/cy/thunderbird-153.0.3.tar.xz";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "fd68968e205cbc64605203c6c0d8aebfc44aa463b4e968497c22432490252b32";
+      sha256 = "e0a416710b2a89560e04203b5e8c9fcf94daae1bed9715c36b3cbb98b4573e33";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/da/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/da/thunderbird-153.0.3.tar.xz";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "32d346a24bc8b480ec299fabb34445d0d99fd7fd0e2fe61cd3afff66fb970f0b";
+      sha256 = "16f27f3be1dff495cee66cf193f2c44b5ba48101248468c161298a9fa957052c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/de/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/de/thunderbird-153.0.3.tar.xz";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "c662ee2d5b796f012636693539a591b40238bfb891bbe2845c1271192a73cd96";
+      sha256 = "1cfea6dba0c96a8b605ee534b69414be046292fc70d60ccf0a851069c941382c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/dsb/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/dsb/thunderbird-153.0.3.tar.xz";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "8c0f1825a08a25292a4f4679a40b6924e4da247ca41b3ac4a957b181526c5aa6";
+      sha256 = "532fe06bcb7b47709fc00ae325173cafb9a2d23c861e9266436424533396cad7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/el/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/el/thunderbird-153.0.3.tar.xz";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "4818ce69354709cdaf176ac26587e3f265d57e35bee129926c47b23d1c556680";
+      sha256 = "76df6328a4fdee490d6e0576440fb1459c91c079637726260b2aca5fbcc1746b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/en-CA/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/en-CA/thunderbird-153.0.3.tar.xz";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "b49c70b8b3da207af621cc00ba00ada7f4a02213978cbe4338a079b64ee0cdd0";
+      sha256 = "bd0f592b140fb9f630ae90cca99e4f723e92dcafddd6a3ee0ee3b5ca595cba31";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/en-GB/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/en-GB/thunderbird-153.0.3.tar.xz";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "c1840d11f41ae092ff340dec5487ba240bc4d7a92184b41d21a2b52ead1c1b87";
+      sha256 = "81c4ecbb2b941ee4cb40a6e4ed7ee9781132cdd1947689334d767eff550812f4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/en-US/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/en-US/thunderbird-153.0.3.tar.xz";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "7552b2fcefa1fe170cdd5be8443acc725e6684e819d7d3e3f9fbd05dc3c6d3a6";
+      sha256 = "41be6126a30532715a14e68a62a31f7e8c9dc123f5477110113c04e37a842f09";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/es-AR/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/es-AR/thunderbird-153.0.3.tar.xz";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "80da17e0147643e73660e79bb8e9297b8082e28421e8e42ae3c4095f67b14843";
+      sha256 = "0b716b76ded86bb43d48fce21754e2b2fce78b01acd18f08a0ba355aae451328";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/es-ES/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/es-ES/thunderbird-153.0.3.tar.xz";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "2ef5e14fc72520addaeb64134e5ea7a9ecd34c3d9213003d9f90254ae0652b6e";
+      sha256 = "d2e3a651fe01d00c4a16582494b247d3c83c2497104e48879f6e74e5a03b46f4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/es-MX/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/es-MX/thunderbird-153.0.3.tar.xz";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "4017f9f6af0666ac1ea3f19877c2c03060aaf2d01d3d8d2b3f4eb1a04c084138";
+      sha256 = "b9f339ff74c279e67842ece3060529f8f3f54a0a7342e8022acbe9c4a3753e20";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/et/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/et/thunderbird-153.0.3.tar.xz";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "3cfc3a4c5e1c5deeb803dc4cafefea6dcc079299a14cd189850ef1785141769b";
+      sha256 = "6229ff2e5f40f2d9bcf767cc13785fe0150d0c88a9e956a7e1548b2f7683620c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/eu/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/eu/thunderbird-153.0.3.tar.xz";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "f31bd4f413a740a87f42f7b363a4e4e84dc7c672a6d36a97d7728e483a0a7d52";
+      sha256 = "9c954025560b9851de8f727aa754f465edb3802404975012e3a2148ee2322e71";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/fi/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/fi/thunderbird-153.0.3.tar.xz";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "abce62c23c44153d53000c1121522d8c9bdb279ec403e77698df949f1381e1d9";
+      sha256 = "64839b10d859dd320710668d57838b4de823b9628808624fb0b9c7aaf11a1d67";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/fr/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/fr/thunderbird-153.0.3.tar.xz";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "24163b7f342d50eebb74bc9db9cfc6cdf43306bc4d6b00d660dcc984feb2a16b";
+      sha256 = "fb3d6e1b31fe02d09422d341b7d2172d256baa867ee5158fa33478b59165062a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/fy-NL/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/fy-NL/thunderbird-153.0.3.tar.xz";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "de06a2d014cef588b46aacca8065e0ced332af87e16e9b13f04b1be3bcb09f3d";
+      sha256 = "9983926ecb38372016f55503d953df087e4049bc6feafea355ddba2bf5dbe8da";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/ga-IE/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/ga-IE/thunderbird-153.0.3.tar.xz";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "808e5e4bcf744ea5bb8a19f472e5e854d022fc71fdfece9da83aa461198db8b1";
+      sha256 = "ea16bcdfbbb887b8a38992dd20f6101510875d4ae06eff4d209d3977d1458908";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/gd/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/gd/thunderbird-153.0.3.tar.xz";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "87730eaecba577f61c9073ad25cf2fa714ac5ecccaab30525b4ed3a337bbff42";
+      sha256 = "c7af5b69fb92bbd9f216a2aa61fec298d0d22cbe4f2eaa82d5b35cffbc9f1096";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/gl/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/gl/thunderbird-153.0.3.tar.xz";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "2a9527ffbdff847e755e6e09faef6470101eb6bc46f80eecdb0451e9ab68d632";
+      sha256 = "61c98fa9f01e61c28ee8a06e4daa5e448a4434dce409633ca6df9bc302cd5331";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/he/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/he/thunderbird-153.0.3.tar.xz";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "1ad3644b636e3c60b1e1926ab07f96bba8385bfd14aa22ec902e892892377764";
+      sha256 = "7e5fed8bdc7250c5d4a86b8a93cdfa4f8db6a3f14709c8fffae4d46d5d23d740";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/hr/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/hr/thunderbird-153.0.3.tar.xz";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "f7d06312fefa2b53147e872a1500eff7e9841260469bca8836355d3c97604186";
+      sha256 = "9e1065b7204f0a58249bada0388bb0c58d0f486a3370be7066cfa69562230256";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/hsb/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/hsb/thunderbird-153.0.3.tar.xz";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "f91f9249a93d11c1781773301c775b10a22555eadeeb80a13ed9c26af72519c9";
+      sha256 = "0f0c0ad084045be7684a2718d3a168a196638f56f3aefda70ec17d718c4109ba";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/hu/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/hu/thunderbird-153.0.3.tar.xz";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "d015bc50b6f928086e51564606136f3e84a61163b04f408324a4049a88ccc5ca";
+      sha256 = "7ea578763e5e5866c42e2ee628925b0e40b45d0aca7a7663ba70e6f5bccb5ff7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/hy-AM/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/hy-AM/thunderbird-153.0.3.tar.xz";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "93abaaaecc091c393cb91e49eb3d1b8a4aa0dd28b37e7e0e6ac97225f98e14a9";
+      sha256 = "6a01d0e543e6aa17b1bfecc6edcb6684ef2d44410d2a58e9776d4bd0514f597e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/id/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/id/thunderbird-153.0.3.tar.xz";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "e6fac940dda55b907b58c2095948c046ed61ef16cb3246601553ecf0d632be60";
+      sha256 = "9cc7aca058d446dc4eb6d15c3e5d7bdee8d70714d7375ff53315fdbf203f462f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/is/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/is/thunderbird-153.0.3.tar.xz";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "4ba00801f9c4ecda191c47af68269dc278fdd5cd56cb6c6ddd64e51f41a87123";
+      sha256 = "e3eeb6e3f6cc9ffbe7b4022d699fff463913e006dd0f5185dd3bd327ec9683fb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/it/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/it/thunderbird-153.0.3.tar.xz";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "13788329b3c6e99c6f4e85f95ab4f6844e9c58bc402a8028d636689151f6910e";
+      sha256 = "a826b75ded7167f7002ef64fb9ab198816e95f8fbba9f478e8d976c2ea8c09f7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/ja/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/ja/thunderbird-153.0.3.tar.xz";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "3741586814fb896e2a2daa4992da52026fc97d8a0bdef11db7182c90d4a93cbc";
+      sha256 = "5042ea7abfe6d7af71572a053db8f3eab563fb0c4ed0c22054462b8a5e6faced";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/ka/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/ka/thunderbird-153.0.3.tar.xz";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "ec678ab1d9739072d8bf551e0b582fd3fa6188418b2ad0c5245f7e12152505d7";
+      sha256 = "8292be5a6790f32ed43bc65509ff8d32457593a7cc25f0fc8dd4fe1f60313059";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/kab/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/kab/thunderbird-153.0.3.tar.xz";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "2ee8e5cc009dff98e0535e991807b91d4298b1fc2ae1b5ce3bb62b55a946a7b9";
+      sha256 = "5614b16b96d7e965e8bf3558a2953644f6dead2350a73627b16f78360dc6cf88";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/kk/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/kk/thunderbird-153.0.3.tar.xz";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "299ba4352859adf68d7d40e22c7977835d08da71e2607026e8abb1ae6c593684";
+      sha256 = "0a3cf3463cf8c31c9a9e869d85f8a9b5e2d8f3203c45dbfefe460dca61526942";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/ko/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/ko/thunderbird-153.0.3.tar.xz";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "6a45604c552a3e9a8564825034cbfd0fdba7be32d6784b1f7656b09e643e6c71";
+      sha256 = "3068ff4f1fa6faf2d9e0706373afe6d9b66c41244a6340ea75ddf3d979b6b7ce";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/lt/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/lt/thunderbird-153.0.3.tar.xz";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "8df31a261e997a07510347153e562b1f28f0e920b373e2fd3763f8551249f39f";
+      sha256 = "c6ced222e76ec81c9f17958214d266ee8efe7b8b81b2e6fed8d19e298dacb756";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/lv/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/lv/thunderbird-153.0.3.tar.xz";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "ae0634839a4901929a03316587a3f6f0d78be33253942625c2a1633d1373c859";
+      sha256 = "57b9182a12a7be0988aec39056f5b128b5ef634f1ec9be408302fab80e6d80c7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/ms/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/ms/thunderbird-153.0.3.tar.xz";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "5a5f466f56258a014db832d5b073ee5b971230334110e08eaa55e0e0d4d440a6";
+      sha256 = "fc024e87d70f4a6d242f7268cd892c2ce6a7b5c099c52b6f5096804533e91dbf";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/nb-NO/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/nb-NO/thunderbird-153.0.3.tar.xz";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "e14860d79f73fc124b4223d7ee45251223dcb9391a29916d6a2c80acdd231232";
+      sha256 = "137debcbd6365ceace02cd80b495c2f5fbe13f1aec45fb35b5fda2ec3abc8c31";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/nl/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/nl/thunderbird-153.0.3.tar.xz";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "b205ab51fce34a669f2fd8b90592cd6416d04e601e3af63a6de309d154245a91";
+      sha256 = "b0b6bff82cc7bb5b37fbdc5cdbd144d012393f509fff08dd3f4ed383c18ae5e5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/nn-NO/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/nn-NO/thunderbird-153.0.3.tar.xz";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "818df071e425044aaa0b7f50696b620c613db31f6de0170a0d7a8dd1d9ea28dc";
+      sha256 = "2fd62d4995084491326c46858c373ab3bd7bb2730a9c159263aae93abe98f8ee";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/pa-IN/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/pa-IN/thunderbird-153.0.3.tar.xz";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "d847045dbdf2626302aea0d5f99cba1b513a8a5d38d1dc7f171cc551db3a290f";
+      sha256 = "8af2b7bee1015e0979bffe3a0485bae660507d44ba9f034a8273d2432ca4b7c1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/pl/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/pl/thunderbird-153.0.3.tar.xz";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "818ba3ecb1a0c4883c690ac503b9b6c21fb7735e27889518f02db5f2ca082633";
+      sha256 = "8021f348e725f93301a4863287c4389b0588b053816bdabd2d6177cd601a69bd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/pt-BR/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/pt-BR/thunderbird-153.0.3.tar.xz";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "515b40f44cdc68295d7ed95a53460e4400a6a3cdd2aa25e4088a1c9e3622d03c";
+      sha256 = "0843f212fa9a3d2e0ea3f33255a6e34339f5e347d9594f2248e04d221d6c653a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/pt-PT/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/pt-PT/thunderbird-153.0.3.tar.xz";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "f6c8cf5af9fab08560b55e0493717ba046870e6931d6b01eaf746302aa0e5e6a";
+      sha256 = "ae50ca952df377003848c47c5bd586e1abab7c1e9e5f488b7c418432925d55f8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/rm/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/rm/thunderbird-153.0.3.tar.xz";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "89c8065d8c6ce5ed1b6074f924f2651bb8161a3aef7452fd68ea54d03291729d";
+      sha256 = "945fc47e1685342378dc4f0056da2c886125bedf0d16ed39efa34bcad8f38c9e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/ro/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/ro/thunderbird-153.0.3.tar.xz";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "690b76bf819dbfc6aacdc9553138a9782df738f3d94da16c0d419ef8f07019a3";
+      sha256 = "f48f7d958a1813e34c9256ccbdcb62252fa1fedae35cd212094649adfff178f9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/ru/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/ru/thunderbird-153.0.3.tar.xz";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "ec7745dd56b894fbb038d9b88dfd3fe657f6cf04fa71f1f200d808cad69b753f";
+      sha256 = "80e1f2e68934f8b01e87139a256c55cdd7f4b9b7cb28c31d43bcab8f38c7f067";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/sk/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/sk/thunderbird-153.0.3.tar.xz";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "5163b61b3adff5b1f858e52fccc3688a858c7aa693a78f392965768f6a5544da";
+      sha256 = "3699bf8e595038402e6e7e7e094ec1539f136fa5405318bb4b405cca536dacbb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/sl/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/sl/thunderbird-153.0.3.tar.xz";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "a38c8b1dd3b8196bcd2bb57cc6356c0be9afdd6163a148f3800af3fee409195a";
+      sha256 = "500d81a0d170a1471cf5489e0775b50f85fd298ec52e7ca1e8480465f2c64676";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/sq/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/sq/thunderbird-153.0.3.tar.xz";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "45a13b280c46f829478a725edb90afcfb8a3108187f15a27742f48a952b9ec57";
+      sha256 = "470570d517bb4040e4eecc09f1177bc95b4844e5a1e459586d4feb929616775a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/sr/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/sr/thunderbird-153.0.3.tar.xz";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "0737e8f3fcc45e142eb3826bf7d5d59d4fe436e62a9aaff042978ddebf814c3b";
+      sha256 = "6c3b9bcaf7736d80313675154228c164b0f2564c4caf663e0783a5a789318c15";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/sv-SE/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/sv-SE/thunderbird-153.0.3.tar.xz";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "e8f12abc02e532e2fda38097e9511bf0ccc91462036ac63f4f96c99402c7449c";
+      sha256 = "202f4faca69718cbeb8b5478cf5e0076ca76fdceabf3c8ac8cef73a10f171e13";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/th/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/th/thunderbird-153.0.3.tar.xz";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "6b0d08fbf96c8d655f5071a2a473794bab9d063356211ff4c5902e2a1c6e3249";
+      sha256 = "32b290bbb4ea1612e155c86d0fa746ac97a9f8e33942537290b5f00b92a80086";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/tr/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/tr/thunderbird-153.0.3.tar.xz";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "03439b1f06d66f720e591ac3feada63d71dbffceffbd80ea1560d6a23d6e0af5";
+      sha256 = "eb329b778a80ff3ba9d02671f4862bd82890f8bcb2cc782e6b298b1115a5f11e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/uk/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/uk/thunderbird-153.0.3.tar.xz";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "f7cc35f61024a0148dcb6a729a6874eb4a085494ab6c49636193b18097db5e46";
+      sha256 = "d467eb28e97b1f0073931543acb85d3274978c6dbdb2781426b4da8e9e7a589d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/uz/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/uz/thunderbird-153.0.3.tar.xz";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "6c86a7c99a49a14866a97dc40d729542e9802785c07c9ed121122df069868b2c";
+      sha256 = "e4e652f1f704f38eb9a4aae1ca451a7ffcc28b9b1d59717b6da52cbf77984f8e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/vi/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/vi/thunderbird-153.0.3.tar.xz";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "f7121fab33d757234de7c470b97dde18584855799d7db38f095c19faf50127ff";
+      sha256 = "66c820255ddf7b181b6caef0181dde58fded0792a9574968b0042af418e57436";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/zh-CN/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/zh-CN/thunderbird-153.0.3.tar.xz";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "0bf89ebe3a61ede9541a1217b6840ca5416e4527d2299e1ff417ca23de80a879";
+      sha256 = "2f44e0b6474768966c88accdb743cd41ea65c9565d200b464916211cb6b07979";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/linux-x86_64/zh-TW/thunderbird-153.0.1.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/linux-x86_64/zh-TW/thunderbird-153.0.3.tar.xz";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "9f05bb64f4e773e9966698e7735f5c02aebc913913c0e07564ce73bb1c668dfa";
+      sha256 = "1901e6533df000f596d7d1dede919cba323904753b0e034638de513e84aa9a53";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/af/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/af/Thunderbird%20153.0.3.dmg";
       locale = "af";
       arch = "mac";
-      sha256 = "f129bc18f1aed3b7504c04a5f81f8e8a3435197c689a55ee3f157dcb83a5ee57";
+      sha256 = "4098633f203c04d0ab788f354ccbe5b6beebe839d785e5cb62b3e488158bcd2c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/ar/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/ar/Thunderbird%20153.0.3.dmg";
       locale = "ar";
       arch = "mac";
-      sha256 = "0470ef40f8e72b42d99314230a84716d06cadfc6ff2b7dbe430687e408333024";
+      sha256 = "ee44518005bfd0909bba8aceb2df0e01d8b603469ad03c849361e390933506e1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/ast/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/ast/Thunderbird%20153.0.3.dmg";
       locale = "ast";
       arch = "mac";
-      sha256 = "fbb8103e0095bcd465eba68b7fdd531d95585a75d54b4766fbdeaeee1285f2dd";
+      sha256 = "116af39575ed593cc5b33397832bb6008217127877a416c35452770ddc49de43";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/be/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/be/Thunderbird%20153.0.3.dmg";
       locale = "be";
       arch = "mac";
-      sha256 = "5e5a6c1cecf67f50b46207e0697288711cb8359e45c5288aced6b5dfed5da4c3";
+      sha256 = "efd463e52a4fdcb2211c5b9c9ec1c60c71d0e472d7540d0abca8b3d286374b72";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/bg/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/bg/Thunderbird%20153.0.3.dmg";
       locale = "bg";
       arch = "mac";
-      sha256 = "5c694dec0bbc3b66c89349ff13d5079626d7fc7269743d552c0d9273bb0b9a31";
+      sha256 = "af8693c5dfa9451ef6678590b69980b1670cc72585d4a9891b86c916c4747d48";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/br/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/br/Thunderbird%20153.0.3.dmg";
       locale = "br";
       arch = "mac";
-      sha256 = "7da8e158fbbb4cbfac30aff76215bc7faf62bc8717822d575551e8e629a7334f";
+      sha256 = "ed1c845d73b8ae70f020210d0c8969086c079f716b03da8bde69301af9a6f615";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/ca/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/ca/Thunderbird%20153.0.3.dmg";
       locale = "ca";
       arch = "mac";
-      sha256 = "3f42ee7f60f6693a4c36a264fbb7da6aec3de1278a914d09b3becfdcd7ab8ac9";
+      sha256 = "ed082c3bd20222dd4e96f1147d35044454a62b2f8d6ca4754b48c2e6e8e07eed";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/cak/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/cak/Thunderbird%20153.0.3.dmg";
       locale = "cak";
       arch = "mac";
-      sha256 = "d1ec4314e0f6f12100249abf6be696869c77d971f4c37e986b45eaa4afb28fca";
+      sha256 = "95467a5e631ebbc6434dace2901beeef5beef1a48838d9fae2d0db605ab24dff";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/cs/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/cs/Thunderbird%20153.0.3.dmg";
       locale = "cs";
       arch = "mac";
-      sha256 = "7a34a9555702f3adc38cdced55074c4084cbfe5803afd35833f6d2e734934341";
+      sha256 = "df447cc7b3657e1eb1ff0b0b5a6668e3b369416f9c1e87d6359ad2239599ec55";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/cy/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/cy/Thunderbird%20153.0.3.dmg";
       locale = "cy";
       arch = "mac";
-      sha256 = "2dec988dee293214f662d36ca226401cff87abb84f86cedab6155f256ee28db0";
+      sha256 = "05cc0fd9eb553c4cca6946aab1dc030f77029f815ff81b7d2a94af94daf8c5a3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/da/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/da/Thunderbird%20153.0.3.dmg";
       locale = "da";
       arch = "mac";
-      sha256 = "463ebd1b10b3132980aa2a35a8cce3ff4d8fe98ef5a387f559c7df83b8a6f165";
+      sha256 = "dbaccd5e05b8f92fa3c249d7ce995034228108a01c8f897766f80dffad60e675";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/de/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/de/Thunderbird%20153.0.3.dmg";
       locale = "de";
       arch = "mac";
-      sha256 = "bb2ba147fa677fd6f37d0c054091477b210336e3db9c448316d60f8e7b7e8e65";
+      sha256 = "1441b69abb9a32cb721365767f0a7e7654857cdf8dd9b6a2062089b3e755f94a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/dsb/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/dsb/Thunderbird%20153.0.3.dmg";
       locale = "dsb";
       arch = "mac";
-      sha256 = "1232fd31e7455bd656e75fc1059b549e662dffdc26ee5bf4634fabbbc6ea5201";
+      sha256 = "0149ee0d0860925c08b423f0f3be0136f9d39ecc35a3e31b40c828c557bacf11";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/el/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/el/Thunderbird%20153.0.3.dmg";
       locale = "el";
       arch = "mac";
-      sha256 = "e6ae962187c28055532abbe93f8e996c5761a8872904797d84b00631cc57d516";
+      sha256 = "a8162440f4e37302ef7b74ed46506ab0fa21cff68f83680f205a5c191e9c9a8a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/en-CA/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/en-CA/Thunderbird%20153.0.3.dmg";
       locale = "en-CA";
       arch = "mac";
-      sha256 = "e53a2dfb4149f87427b719b30dc13d64820d7af01c6c65b467dc7c4134032194";
+      sha256 = "5e9afab4eceee85660138ef3e36c2390154b16ea419ae6a5b5d3cfb8d5965d75";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/en-GB/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/en-GB/Thunderbird%20153.0.3.dmg";
       locale = "en-GB";
       arch = "mac";
-      sha256 = "6239cc299d35d213a380cf3b2fe5dd2ea4ed4a5d45efe3a32efd4fa28d0a935a";
+      sha256 = "c2e4efa1a2a470410ca0327f0f60c98e4ac2d46a1456a1a0618648a1989a067c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/en-US/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/en-US/Thunderbird%20153.0.3.dmg";
       locale = "en-US";
       arch = "mac";
-      sha256 = "5a44fbd04f50cdf6de457b17126b37df2e7fd56379b762c65b8c9a7163818d38";
+      sha256 = "9f1ce443c8c79f53822f83c4d278b21026de420afa3c7131740e9e711e6b33db";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/es-AR/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/es-AR/Thunderbird%20153.0.3.dmg";
       locale = "es-AR";
       arch = "mac";
-      sha256 = "8826e6a18ecd97f04e45e66f133f372474b8ea4b47c687166c0da048a860f41b";
+      sha256 = "b7e39858ced33e6282b8561e8dcca5135cf6633ec2c595240a2df107cca7d3ec";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/es-ES/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/es-ES/Thunderbird%20153.0.3.dmg";
       locale = "es-ES";
       arch = "mac";
-      sha256 = "dd0003f8e7e51fb09f1d1ef6311285d3910a9ea66ca9c8d8e7d6fddcf31d3039";
+      sha256 = "672efd1d074219878c273715fcb62d237dd300e322e20f2bc2a62c2c560207db";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/es-MX/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/es-MX/Thunderbird%20153.0.3.dmg";
       locale = "es-MX";
       arch = "mac";
-      sha256 = "74827fcc4ce075ea94e2d6ca00541db3130ffb44de5cbabffd94f77b0c9f21cc";
+      sha256 = "171b3d83c53190d156f4f19f43ff0beb83e4ec2aa663cc177d0c6eafab6b274e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/et/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/et/Thunderbird%20153.0.3.dmg";
       locale = "et";
       arch = "mac";
-      sha256 = "49f7b41c4919c6c8e426d93e711806b84e2430401a6f6da5e313e4899ac4b72a";
+      sha256 = "045ddac119c293fb0ceda0ad446188804319fab62a0c976a6018d818bd0a10c7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/eu/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/eu/Thunderbird%20153.0.3.dmg";
       locale = "eu";
       arch = "mac";
-      sha256 = "8347c8f9571d783e50168bd3cadd965546f40420661ab8cf0d7a219454db4b83";
+      sha256 = "b00da8c9ebf81423eaae891a710d938f6dbc1c48e6f18d96f9d0b67cc4ebfd95";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/fi/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/fi/Thunderbird%20153.0.3.dmg";
       locale = "fi";
       arch = "mac";
-      sha256 = "a8b64b164b269b23d0cfa4048a18370ce45ee10ff860eac2e8270293f20228f4";
+      sha256 = "b5a8c360c9cb2a1c2d60cc98bfa05c6909f30870826a0e0ae7aa0ebb43c079b4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/fr/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/fr/Thunderbird%20153.0.3.dmg";
       locale = "fr";
       arch = "mac";
-      sha256 = "c1d336637ee7e3ecfb9cf26693b22c172809406dc86af4a2e0bdf4f47a4f254f";
+      sha256 = "9c41f40df45136274ce1391058afb284de610f1fc455ba3ae59cf387643d488d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/fy-NL/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/fy-NL/Thunderbird%20153.0.3.dmg";
       locale = "fy-NL";
       arch = "mac";
-      sha256 = "bb91fe2b792c98f955c4067e839e98c0894032d140be1d3cbf56e361cbf2d368";
+      sha256 = "81575578022e103aeb7d0719bab0f691951f271a8e224263bc47aa1cedfe53d7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/ga-IE/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/ga-IE/Thunderbird%20153.0.3.dmg";
       locale = "ga-IE";
       arch = "mac";
-      sha256 = "ad3ccf8e7f30826c402f026c792abfd8af421b90da64dc63e8ecb9b92d5d59e4";
+      sha256 = "0537a61a83b84efce0424891a206c361ece885796e634123ead5a3711fa10ad8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/gd/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/gd/Thunderbird%20153.0.3.dmg";
       locale = "gd";
       arch = "mac";
-      sha256 = "a61d3f75fb6dfd161a19db5231fb567585c8a0d9eed774a4249e27f29df718fe";
+      sha256 = "0272781e8995d355e22eddd3d90e79d2d69c224064b1377db697b21215185aae";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/gl/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/gl/Thunderbird%20153.0.3.dmg";
       locale = "gl";
       arch = "mac";
-      sha256 = "49f449f43245c44dd8e45420f976e023ccf6ac5b73d918cf149d871bee32d229";
+      sha256 = "7acc65fada087e3ba56a980e96762e27e18b88160160d715a9d45efd546e56e7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/he/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/he/Thunderbird%20153.0.3.dmg";
       locale = "he";
       arch = "mac";
-      sha256 = "664cab4f3e77b8c2e7bc680de7eaeb7df73f6ca0f745df0652199c26026d12a6";
+      sha256 = "9aadb15153c2c6fbaf1bec0bf955f8eb6e8b85be70a300a176686bf58b89887d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/hr/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/hr/Thunderbird%20153.0.3.dmg";
       locale = "hr";
       arch = "mac";
-      sha256 = "4940004c6a08ad055c5c98a8b485c4dbee3f205b01d68631cd196e46525447f3";
+      sha256 = "c3472ffa78272625661a82035c3e82fe62626c954fb3174fce75b848412440d9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/hsb/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/hsb/Thunderbird%20153.0.3.dmg";
       locale = "hsb";
       arch = "mac";
-      sha256 = "0ac65c1affc58ccd8480fccc12379de3ec160859d12ba4a4808f01b542a9da01";
+      sha256 = "317f33d819e16ba2998652d1d5b0df624f5ebc3e5c6c4362b3549846d25655bc";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/hu/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/hu/Thunderbird%20153.0.3.dmg";
       locale = "hu";
       arch = "mac";
-      sha256 = "fe3880935172998e020eaadff333475b4d6f47fdcd9ef8eb2bfbc0ee3db301ba";
+      sha256 = "661f53871561e1600b85cc80b18b7aa2c2b963113462433cfec1893a7d736628";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/hy-AM/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/hy-AM/Thunderbird%20153.0.3.dmg";
       locale = "hy-AM";
       arch = "mac";
-      sha256 = "e6f0424c029d81a59ce200e57ddc814b4c9bad163768c602e0231f2ee564d1b6";
+      sha256 = "0897aa1312c75fdebbad0a0e2b4ac2ae7865da8a4074d1de1d8a17185ae8f9fb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/id/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/id/Thunderbird%20153.0.3.dmg";
       locale = "id";
       arch = "mac";
-      sha256 = "b7b0718f6f9a8673ad4906afe171f1d6000afdc659c9ba89abcc0342971d94ed";
+      sha256 = "9395855fc96c265af1680fe567020518b35ad71009d7744d5ac7752db7090b5b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/is/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/is/Thunderbird%20153.0.3.dmg";
       locale = "is";
       arch = "mac";
-      sha256 = "349bbe970100512aea407b4b15270d69e49ebc02b0e508c522b7b5c487e4920a";
+      sha256 = "16626862802c14274ade4d165a85fc63eeeae427804ab9f38b78e3cd91c5a3d1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/it/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/it/Thunderbird%20153.0.3.dmg";
       locale = "it";
       arch = "mac";
-      sha256 = "f18384e7d698bbfe5b57e6aa6222c41027f972bfa8b69d7f64185d18f8cbec9e";
+      sha256 = "262ce0287d311049cbf80a6492b449bc95b9498a2f517587878975859248f844";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/ja-JP-mac/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/ja-JP-mac/Thunderbird%20153.0.3.dmg";
       locale = "ja-JP-mac";
       arch = "mac";
-      sha256 = "9f68dde44a3fd8e1f033604da50f83a9baa52a481e300b73123ef4c6de2f4727";
+      sha256 = "a19c09ea7eca64bf016ea9e2bcc8ec55fc8881fd530a86e9f5499dff20293409";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/ka/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/ka/Thunderbird%20153.0.3.dmg";
       locale = "ka";
       arch = "mac";
-      sha256 = "19d3ab404556e6ea231ad0bcd3bf91f064af2647d95a6890cfbfe545a215cb55";
+      sha256 = "d94b251355d1e627fee04a26111ab8df871fe1e0a37ce168e46e95784f06186b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/kab/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/kab/Thunderbird%20153.0.3.dmg";
       locale = "kab";
       arch = "mac";
-      sha256 = "9780697a3efe1c2151839cd73c060fad0621c2f38a336b06b1c0be477f09840a";
+      sha256 = "66bf053e96b19d2ae0351f843dea1d88b69c4fa4f44ae94164b4d36c59f7d843";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/kk/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/kk/Thunderbird%20153.0.3.dmg";
       locale = "kk";
       arch = "mac";
-      sha256 = "90c414a3f567c34082051a7d3537cdda1c044f7decb204a799f437159e67d075";
+      sha256 = "e304ee4d9897dfd0b82cfe50cd54094964638bd716e9e0b88c5c06018845dbe0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/ko/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/ko/Thunderbird%20153.0.3.dmg";
       locale = "ko";
       arch = "mac";
-      sha256 = "3adb5bc906532b56506c3f834696e394c2eb7c884d5c0fa4ce1cc0e03ca7074e";
+      sha256 = "7a4bf1302c5cf724c8802487ac9dea1fc77e3dfc3116d1efe5788f6bdce1ed47";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/lt/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/lt/Thunderbird%20153.0.3.dmg";
       locale = "lt";
       arch = "mac";
-      sha256 = "856b29668fdc173e72ed5de04071bb61f48c04078c92d8837467ffb40cb6e535";
+      sha256 = "1ea2973a37474d4491068569491f6f0a9eddd5b89b3a53e965a0878648e74fd0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/lv/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/lv/Thunderbird%20153.0.3.dmg";
       locale = "lv";
       arch = "mac";
-      sha256 = "b075f3df1267147aa33f070023728f81b035ea6fa3ecfe0a4ec9d26795f98d34";
+      sha256 = "3dcf0ab27536c423258c9733f21c071adfdc65a9321218026d64e2c190a083ce";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/ms/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/ms/Thunderbird%20153.0.3.dmg";
       locale = "ms";
       arch = "mac";
-      sha256 = "fc19d4c7e72ea5d622183fddc32fe42d4ee4e49ee3105febb1c6bcd5d58bdbd1";
+      sha256 = "3a606b2fbf29cac0e22b6b256799bedaffe1268a8feb5a978b36125381e9d469";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/nb-NO/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/nb-NO/Thunderbird%20153.0.3.dmg";
       locale = "nb-NO";
       arch = "mac";
-      sha256 = "1b0aa044217a9a655011210005faa58af5040b55ae116af021d11b5b293b6c24";
+      sha256 = "8b3240ac7d39ef9c12ebce58ccc9b861842bbb81db775b7582174a57703c8e5f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/nl/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/nl/Thunderbird%20153.0.3.dmg";
       locale = "nl";
       arch = "mac";
-      sha256 = "9fac4bdd16e480d5726bec193d56f4b48a1e55ca2aa07b2229421892f70e15a1";
+      sha256 = "70b565031bc5e002eeced15f0ccc7ee677bcec9df1d1e98b8e5b6bb09bad9316";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/nn-NO/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/nn-NO/Thunderbird%20153.0.3.dmg";
       locale = "nn-NO";
       arch = "mac";
-      sha256 = "b385de9cf88eee6600d3ff6eec1b10f30755874bf1d129b5d6ce46c61f17fac3";
+      sha256 = "f947908809b27edfbfa94d252778fab22cd1d9caf931e68c35aaaf0bf76c07cf";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/pa-IN/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/pa-IN/Thunderbird%20153.0.3.dmg";
       locale = "pa-IN";
       arch = "mac";
-      sha256 = "dcd4a82e762b6cab948b655ec8602a53d7ac127a6ca5d4d446a9f85c02ed3a5f";
+      sha256 = "7b819bd7ba92238ac422034b88c13b0de83f3fae9956e9cec7e45d6f608bc12c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/pl/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/pl/Thunderbird%20153.0.3.dmg";
       locale = "pl";
       arch = "mac";
-      sha256 = "8964535e27c3ae9571e199a7a936bd75e703732f5b27fe2693914cc9cd7bda42";
+      sha256 = "0dc73fc082512fbbd4aaba4c8df7847b001f2ae8a7745534fa36d85dc1a7f138";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/pt-BR/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/pt-BR/Thunderbird%20153.0.3.dmg";
       locale = "pt-BR";
       arch = "mac";
-      sha256 = "219b73db08602be41986e66cafb30a1099992d1c4780ba1967c7bd0e30cf0fee";
+      sha256 = "5c0fef3a67c00db68d5d05770428210d500874c822aa18299e6c9d4503020400";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/pt-PT/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/pt-PT/Thunderbird%20153.0.3.dmg";
       locale = "pt-PT";
       arch = "mac";
-      sha256 = "cae7c6356a3d0ba68a982ef5bf86254941f748dc9c2c39d5da47a012d567d112";
+      sha256 = "386fa498b38df1c99b6c81086c28c773a2927fbea46678c337a0cb97e6adb51e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/rm/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/rm/Thunderbird%20153.0.3.dmg";
       locale = "rm";
       arch = "mac";
-      sha256 = "f4512ff07a302bc73aaca82c9bbced7665451665109ef68bc03ed652dc46f694";
+      sha256 = "56b5e0e06dd1acd1b648b67599d625f84c7dac5fe15d07e3b21cd89517f4c2b9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/ro/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/ro/Thunderbird%20153.0.3.dmg";
       locale = "ro";
       arch = "mac";
-      sha256 = "284bfaf83eaa8032038a3222a5237dd8e6b10bb43bfa7deb6fad6787c01c4864";
+      sha256 = "3ba07439bb9d66191698268009de2449be657f384116d85e61bb6e5ee3668a10";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/ru/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/ru/Thunderbird%20153.0.3.dmg";
       locale = "ru";
       arch = "mac";
-      sha256 = "1e5603446e7872be0f61fa416298dbb3036c3f71e71f6f8a33014fea50ebe189";
+      sha256 = "9811d5608b4685a95bd3e7c23cc69fc0f1f04ce935a1b923192a4917ffd3071c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/sk/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/sk/Thunderbird%20153.0.3.dmg";
       locale = "sk";
       arch = "mac";
-      sha256 = "47363965458638f5cf0ecf4d482b887ca187c7f6621f67fc054e0282c942828a";
+      sha256 = "1aeab09d5c4c243cb21299c4358da320fafc5ba82848f4965927bfabc6f971e4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/sl/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/sl/Thunderbird%20153.0.3.dmg";
       locale = "sl";
       arch = "mac";
-      sha256 = "a0c562bd4974f3ea8532ee0ce63c1f759b8d805097c9085322088b6f9b2a92e6";
+      sha256 = "ddd3905533fb8eca84c4a20e4e6c1ef6c153c1384117263e17c4d0184593d6cb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/sq/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/sq/Thunderbird%20153.0.3.dmg";
       locale = "sq";
       arch = "mac";
-      sha256 = "f968ad64007856db945276c5616882c35487bd0945878ab063d0a7a49baa2853";
+      sha256 = "974cd1a945879d3a6ef3771c8e2705cdcced28ddbaf4552561211b8e2708b030";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/sr/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/sr/Thunderbird%20153.0.3.dmg";
       locale = "sr";
       arch = "mac";
-      sha256 = "ff14e4abdcaef77c5d3831947362e3e453ab0d2e6fe1c1b28fc2c0b7550e2c13";
+      sha256 = "a38bd90c162154cc0aca25fcd1a28533ab28934751682646c3ec83fe822b8ca6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/sv-SE/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/sv-SE/Thunderbird%20153.0.3.dmg";
       locale = "sv-SE";
       arch = "mac";
-      sha256 = "e7f3e940cab5a5f85ee9904ca690bc29681c1e2ca93369dc3f0bcb82dafb60e2";
+      sha256 = "ce21302a566105bdeb6e044857a2d12d4a91cd5d471444b9d124cf5ddbccfb94";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/th/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/th/Thunderbird%20153.0.3.dmg";
       locale = "th";
       arch = "mac";
-      sha256 = "65adfed4863cf0b8ae780b56d1f87d20a4abd2f68a58edc432eb2d4f1206d79d";
+      sha256 = "2df9ab81e21638e5e1dc10f4398a4deee04bf21f66c07aee2d41db06c18e49c8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/tr/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/tr/Thunderbird%20153.0.3.dmg";
       locale = "tr";
       arch = "mac";
-      sha256 = "5b0d6de329da0e16259bba78dfdc140c25d841f7be8f6ce52ffa816b769f285d";
+      sha256 = "c334669b6ab817a83eb3cb355a7a4c65f01b56eab198be52238c9b8041184cb2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/uk/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/uk/Thunderbird%20153.0.3.dmg";
       locale = "uk";
       arch = "mac";
-      sha256 = "6c284539a8c8387210548ca0793004ef106ce7e2777a0ca9d66405360655e326";
+      sha256 = "3c896d96938ade596ea823a2bf18c98f802323f7e6d141fa39472917931b41f3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/uz/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/uz/Thunderbird%20153.0.3.dmg";
       locale = "uz";
       arch = "mac";
-      sha256 = "a457531eba32869bd32eb84e8ed75107ff14f0bd340d91315bc275250e1fdab2";
+      sha256 = "591fc46e25c889b66cd8ce44703cd43f3180d8af5f9e39177216de33f60a7261";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/vi/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/vi/Thunderbird%20153.0.3.dmg";
       locale = "vi";
       arch = "mac";
-      sha256 = "f0ebf2670332ec868b4cef2e747fca7733c40b9227fbe650c94dafb88cc05862";
+      sha256 = "325e6eab74a22d15903b7e520d375159976890e4d49acf57f0b7d2f1c4f7854a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/zh-CN/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/zh-CN/Thunderbird%20153.0.3.dmg";
       locale = "zh-CN";
       arch = "mac";
-      sha256 = "038d98fa9a29b62b40bf93a61cd9e60937f0a812b68556fef271c7027510d368";
+      sha256 = "0570a9fd7bdec753b591aa2f5c0950f92e5c7190dcfc3c4a6d6bfb2c26fc13e9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.1/mac/zh-TW/Thunderbird%20153.0.1.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.3/mac/zh-TW/Thunderbird%20153.0.3.dmg";
       locale = "zh-TW";
       arch = "mac";
-      sha256 = "191549da893524a75686beacab0d8ced79f1fd8601da0f4ce46117817682223f";
+      sha256 = "9e46fe7d41d1467d0f26ba68ce846deb1b053061829450c4031d9ab8cef1d274";
     }
   ];
 }

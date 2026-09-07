From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird-esr-bin-unwrapped: 153.1.1esr -> 153.2.0esr
Date: Mon, 07 Sep 2026 05:49:31 +0000
Message-ID: <560773.patch.c0726f18dfaa@nixpkgs.nixlore.dev>
In-Reply-To: <560773@nixpkgs.nixlore.dev>
References: <560773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560773/commits/c0726f18dfaaa4b837cde1b7bca3be55d07f00ad
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cd04a0cc6c87d2a07b5f61cfec5d25f4eabc7c6c)
---
 .../thunderbird-bin/release_esr_sources.nix   | 530 +++++++++---------
 1 file changed, 265 insertions(+), 265 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix
index f6c3cefa2377..44c0ef37a50d 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix
@@ -1,797 +1,797 @@
 {
-  version = "153.1.1esr";
+  version = "153.2.0esr";
   sources = [
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/af/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/af/thunderbird-153.2.0esr.tar.xz";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "a7cea536f4975470ba5b2607b4a9d98e4175f904846a1bbc8106b986b7c8b834";
+      sha256 = "1fe7bdfdee68362ca40187cc0448ae2ec9f882dbec121e2b86163a67779e6898";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/ar/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/ar/thunderbird-153.2.0esr.tar.xz";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "ec9afea5451fd6394a7545f6b18db2e262014b6e5422875d19d802356e7ad55a";
+      sha256 = "b5e08077d0e2851fa9e6e7ed16fde35b4e9a6cbbf3f21dcb62cb5e5c07d14034";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/ast/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/ast/thunderbird-153.2.0esr.tar.xz";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "0f2d598b209eac24d12ba5351e6067242f4000b0f0d527260cc5788551464667";
+      sha256 = "e82d113a5db16f125ad293456071e7fa141b2986e4cc8e1b3a64f41a9912cc4b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/be/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/be/thunderbird-153.2.0esr.tar.xz";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "5531c85b91449b3526448feb1f745f94bd9e9950de03cbc43d8f8e307a138c40";
+      sha256 = "07f681d1d4329f0661a284e936314f49ee14aac4373d9735d4945a9e7a9d7318";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/bg/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/bg/thunderbird-153.2.0esr.tar.xz";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "32bf9c6f30d909bff86208e34302f96b24ef4592d7c73b6e997b743ccf1cff71";
+      sha256 = "9276efbc43ceb7c1c704220b365876be3bab4d822b5b376b7dfe193668e433dd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/br/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/br/thunderbird-153.2.0esr.tar.xz";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "2f1475ada65d28d2c6c1f912ba7b349ca189322eeb93c2f9ad45f13d6c736dbf";
+      sha256 = "34a808abed4db3a1ed10ddcb1300d2de26f2ef2b91a0e09d01879ae5400d3e94";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/ca/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/ca/thunderbird-153.2.0esr.tar.xz";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "2dc9aaea0183304f59e188abb489460911d289cd58907ffb099937d20aa7b130";
+      sha256 = "10f68edf61018351ac1b46181f7246510ea880aa48d15d70366722d8542941d7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/cak/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/cak/thunderbird-153.2.0esr.tar.xz";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "2ac39ac1a0af6286c8f6eab447e6b1bbfd6789e69bdfa33b551c566ccda5da36";
+      sha256 = "c18f965168d4b05e14fe5df8b8941ed1d592a506b1470b804e531d707acdb74f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/cs/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/cs/thunderbird-153.2.0esr.tar.xz";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "1dd9ac312dc043e80ef6c99a131acc9192fa4ddc21c59b226edcd6bc23d1afe1";
+      sha256 = "0422caa36bf0877f81c286e82a949cf681fce619b0650aa4da2b0673d5c319a0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/cy/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/cy/thunderbird-153.2.0esr.tar.xz";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "7ddace46bfb5742eab107dae8fa1224e3595a002b6d4416804be7c550f99c6a0";
+      sha256 = "0006d55c720c70063b8e164257e74246f5cd0244686ae8a685adab4be33fb74b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/da/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/da/thunderbird-153.2.0esr.tar.xz";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "d9d85871bf51a7d17811a8134d98a7024aca3d6777be215518afe5386f6e60fe";
+      sha256 = "5256ea1a4357332d85ad845c0ee5b38e4cb7c34e2b368ff19edb5764e2231c24";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/de/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/de/thunderbird-153.2.0esr.tar.xz";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "2a4bcc09974407eb02942df72e1cea3a008a80fe77a60d9a9ffed9618e7e3761";
+      sha256 = "a069e32f6d13f530f17e378b4bb7b36e46b5721fda7af002ba42f765ab741e81";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/dsb/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/dsb/thunderbird-153.2.0esr.tar.xz";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "8c90692d4ff94e2d35c7f3ae614c743494994258d726c04a5463716217a914f1";
+      sha256 = "18e8d5dc217b20fa60c5ace54e31c6a245a235c68c7c409265e26ffbe506a87f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/el/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/el/thunderbird-153.2.0esr.tar.xz";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "fa81914bca5ccc361eb64735d07804a7eeff3c658914ad0c6891cc35010d2769";
+      sha256 = "efa1ef527f4b5a2e68bebf121046456a13ca1f10d49afadf82411f34b433ee47";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/en-CA/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/en-CA/thunderbird-153.2.0esr.tar.xz";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "b1a45fd63022aafc0725026175a700b835f64a399a30c139c9611716b554c74c";
+      sha256 = "a2a89bc55807fa9f5a5def1f74779b77e8b8b6bf1537f77228ae865424c89de5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/en-GB/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/en-GB/thunderbird-153.2.0esr.tar.xz";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "73c2d32293cbcf16505d24e917d66b011c7669841749cedbf683696220befe34";
+      sha256 = "6f444f719f72f15e7b864f5a410aa861d480c4e34d62a714654450b452fa4059";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/en-US/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/en-US/thunderbird-153.2.0esr.tar.xz";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "50217e3ba7bca7de8fdd639f42bbb2b37bf5dcb2d8b483f855cf4785cbf9beaa";
+      sha256 = "6902db36689ccd505e96def7c39cd16ff1c2de0ddb5e316f2c4b893295f8d0dc";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/es-AR/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/es-AR/thunderbird-153.2.0esr.tar.xz";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "536547c7e5a0f5a4428eb0840919069f846681f061898a52f9ca01aa56088e2d";
+      sha256 = "a302ff0cadc897278acf5f854da4893588d8864ceb3a12bcc14a4a6fde8bf34c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/es-ES/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/es-ES/thunderbird-153.2.0esr.tar.xz";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "da67d67d4501167f070580869cf1d92142fd4c02dd8d47671a82335b9b6c164b";
+      sha256 = "b71f4b21d2daa92fee7967cadee183cd65f8a35ae516d547c5985b3a02438f0d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/es-MX/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/es-MX/thunderbird-153.2.0esr.tar.xz";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "c4a3c58b9a3e575f6d76b7973de972562670c5bea29b1ef33c98759f092a99ac";
+      sha256 = "56da87c76c2326144d6660d771920017295e8032e077bbf3175b6d30e8b52f52";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/et/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/et/thunderbird-153.2.0esr.tar.xz";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "83be709463a6df52712a5b7d228964805e3427c5c63d894b2d3dc9b2af147b99";
+      sha256 = "533301d7690fce8fda727d9ddcfc9045e780849013900d25019efa46db8ec7e2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/eu/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/eu/thunderbird-153.2.0esr.tar.xz";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "6d855fc02766785eb09c185d15d5298cd4ee91795b8114e9c1490321e9f711e8";
+      sha256 = "b51d97d4c8b9b7a9f4926fc8d06e9acfcf9a2692b2124ccdecc3426cf7be47e1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/fi/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/fi/thunderbird-153.2.0esr.tar.xz";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "4be5a731e4aae44985baea2d7caca91308c192961efa49d2d2dbf67490f48ceb";
+      sha256 = "56aecf9696ed6db56acaff9cb79c985cb7f7c43b3d132e5d1864156e7ed81b1c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/fr/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/fr/thunderbird-153.2.0esr.tar.xz";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "218e98a92b24eb8019d3d2913c75e8a71ee9e600e77d9c10c4c6f766b599173c";
+      sha256 = "7b7b79743d3a7cdc6e0eb1a860272b62394d5f538c393b68596e2b30ac22f710";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/fy-NL/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/fy-NL/thunderbird-153.2.0esr.tar.xz";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "337051342524850c73d327a35acc6f236a17f629405be94398b148b558707d21";
+      sha256 = "fc2bca77165c0e7524b7f5be61520eafae9ea5dfa11427efc6f62dc1a0e0142d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/ga-IE/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/ga-IE/thunderbird-153.2.0esr.tar.xz";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "c2256da92b17f87adaf146d938f37fde2c8ac3c569f7d055a8ce8222fcfab4c8";
+      sha256 = "9fd17f7a0e30cfa2978a751a13ea35e6a8a0ed17f1a5523e1d5ef046ec61e007";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/gd/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/gd/thunderbird-153.2.0esr.tar.xz";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "c2ab0baed498151113bd937c69ebaa3a8674ebfa5f638a9404a44eeb9b79905e";
+      sha256 = "cf7d8d9d586c1bbd86c2a834242abca52a1349c4714216de963db54a1ec163dc";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/gl/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/gl/thunderbird-153.2.0esr.tar.xz";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "6c6ce68d2c12dcf396518544abb315c03dec6df40fead47ca626e2dfcdad9037";
+      sha256 = "d91a493bf3604b8a3aada01cda7e9673f0a43c3956b083ea8719c02fc6a06c21";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/he/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/he/thunderbird-153.2.0esr.tar.xz";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "cbefe5dcf16c24195d0644e51d6a914bd10a58ecfc9b4ce50d4a7a725d963d3e";
+      sha256 = "a5e5cd527ea145d47e1664287d3b7a46b5dab12417921c0edd6d93e8be7fb6d7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/hr/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/hr/thunderbird-153.2.0esr.tar.xz";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "812e181ae781980b0d8730a493df73edc5ff8d986f99c2c0e919ed043f3aff02";
+      sha256 = "2cd297dc3042de5b3c985d552bd0d0b7f47202d4b9962f941d3c9915ede2e4db";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/hsb/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/hsb/thunderbird-153.2.0esr.tar.xz";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "f849490b84fb93a485554c0f95b1a376d874f92469796aa2e79595e21d9a454d";
+      sha256 = "8fa8db96d0e554b15f6e2bc8a4152f8a80468a47fca1523267cabca5f3c2acbd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/hu/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/hu/thunderbird-153.2.0esr.tar.xz";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "427346e91d3042bd5af61ff92aff1722216d68a89a33d09ca3ae8c38abe8a342";
+      sha256 = "a3a2b1b42c31f1fd35faf2a5bdddcc5ece5a7843d650f808e3995906a3d057db";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/hy-AM/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/hy-AM/thunderbird-153.2.0esr.tar.xz";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "1f32c03160beab095394f506cd0c71058b751578a3e194f9f7a7a36507a777f1";
+      sha256 = "8ca3a06e5925ff14edab6c820c20a77b4e6ae7f928134a08acfd765e566cda4f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/id/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/id/thunderbird-153.2.0esr.tar.xz";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "f6be1bdeb8f0cc3ce19e7a5e8bb343780589944b8c115c9dd92011739f8ba5ac";
+      sha256 = "1c3204c454b6f6ac9dfdd0d93f14fa5ea7ffb04e2aec338e0205d27cf732b554";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/is/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/is/thunderbird-153.2.0esr.tar.xz";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "a871464f4438f30852f106a2cb2e06fbb56ea4ee5ccc99ae48ebf65261f69cd1";
+      sha256 = "4445a71c510f81715ebf4c7b8e378bb2a28ff148bb87c9763fd107e919c71868";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/it/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/it/thunderbird-153.2.0esr.tar.xz";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "50a0d56ee31d52049f248ff58128a5e5cd986de8b87486372609006802d56dca";
+      sha256 = "efb8450038d43f4295819b869a6e13991c0ef5a3509bf55ddff4d824f6eab813";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/ja/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/ja/thunderbird-153.2.0esr.tar.xz";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "42038f8d623efdbd8bcda0dd866a0acd629e76b3571147424f8030ad07da50b3";
+      sha256 = "2407af419db42600a5d2068d41e4e734211c878d18ed0bfc594ba281796411d1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/ka/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/ka/thunderbird-153.2.0esr.tar.xz";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "e6aafca44d5fe43a2ee8e27d0dd75a5175397aa8eede94891ffd0d4065399139";
+      sha256 = "e84e45e452841b0f11a6ef3af568b6aa37ee47a0eaa8a50fc5eacecc9b4eb800";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/kab/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/kab/thunderbird-153.2.0esr.tar.xz";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "fb386cbda364da013858a4ce506a2afd9c0b1f4f6af10df57930892a38dfef2b";
+      sha256 = "7849976e45d5713ee9d7f013cd36ae035c6631b81ba4506cfda435aa02ea2064";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/kk/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/kk/thunderbird-153.2.0esr.tar.xz";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "4c763937f74254202101b858004a6d336c16cb75a2031c8674a1a787f2c3bcb2";
+      sha256 = "efaa4005f55934ad6eee1609ec9bf7296fbc1aa13b4116792ff2ee79bfd20c4c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/ko/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/ko/thunderbird-153.2.0esr.tar.xz";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "6bf5629e9b47a13a5f74bb068157cf9775a8c2fcf030ef539ce7364a12d78a1f";
+      sha256 = "06e826715faef05361d1bb7f307d5ebcb3665d29db2a33377b83e5b98898a09c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/lt/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/lt/thunderbird-153.2.0esr.tar.xz";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "be05ce492924b1b5b6a25976f03b782562e6f87b832ea6e50140403b665ce7d4";
+      sha256 = "3f5dc2741c49a1bb2c54c05f0e0d14092fce4cde7d9e2373a8c6bb731a567dfc";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/lv/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/lv/thunderbird-153.2.0esr.tar.xz";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "1b977e3cd835be731e11b8824f8c2689dd081ee3d01e04f733d512e7f5e669d6";
+      sha256 = "98c85158daf4ff3e77cd42a8430011d975c9fa5ed06986146f27aee7ab54ba30";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/ms/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/ms/thunderbird-153.2.0esr.tar.xz";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "4bc12ba617c8c308b0e89072beffed04387abfb2e6e9b1202e137fcd6510bcf8";
+      sha256 = "d2a9700c9b6771b1774903f34ea2cbff04e12370b63556dd833272801edb0387";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/nb-NO/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/nb-NO/thunderbird-153.2.0esr.tar.xz";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "1729867aa31a33af910028490d64b2f5440a31c0ecce908b6d87c7876a898c21";
+      sha256 = "6138b462793ba2f3aad45425cce59ba75925acc22ee9bce13adbccf4e38bd1fa";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/nl/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/nl/thunderbird-153.2.0esr.tar.xz";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "adfb508af785fc2d78e1825ee18c950fd6c080ca8c69bea26f1b6c9cc0b445d3";
+      sha256 = "3a6adb51c41b900f2cd366dbfb2c9ee68fcf83174a6c9032a5ed10bc29b376bd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/nn-NO/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/nn-NO/thunderbird-153.2.0esr.tar.xz";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "1a41bfa1d35a686ee2f26dcc1f6d78b39e63fcf3837b89218bb146e2e985b99e";
+      sha256 = "503a5fbd5313c32eceed99dc56ed2cf8cde5f712467fc7e529b2d96e5527d099";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/pa-IN/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/pa-IN/thunderbird-153.2.0esr.tar.xz";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "bba8f7b6d545a88bda5ed07051fa35ebb1c57090ff959ca55e3ce2f71f39bc42";
+      sha256 = "8e55fb76262ca173aa7f58b34451b32498dce49b54dabc01106760e1d047c730";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/pl/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/pl/thunderbird-153.2.0esr.tar.xz";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "caf5bc077665bd08ef4ad1ff9abe1559813fb2e6a5a1e9454f67d8fb8b611918";
+      sha256 = "f69cec0ad3a8a697167a7afdc692ea9ecf271edd9c3f4b8f05269695979a53f1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/pt-BR/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/pt-BR/thunderbird-153.2.0esr.tar.xz";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "6a6bbc671c359eadd1b0ba4ec61956c3739b590c83748de56d0a078b1f027bfb";
+      sha256 = "59245d179f1ec0740a911fbc1936c14c974b7fafba09c9725fb29622e6863630";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/pt-PT/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/pt-PT/thunderbird-153.2.0esr.tar.xz";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "ec487f6e33d62fa64f05a8a9bb288ddbb9afe214ba575c9d16da3bfa02cb80c2";
+      sha256 = "712f6ed0b21caf858c3e8109d66a77e1d7f508e3461fab677d4156fb36621b15";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/rm/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/rm/thunderbird-153.2.0esr.tar.xz";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "21a7ac41211d098d548b1dce47dcae77b1c217d46f119848313d3ecb95128d75";
+      sha256 = "92e06a0ec3aa48d40db25b97b04810dda65b2394bc1442688fb42810341cb810";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/ro/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/ro/thunderbird-153.2.0esr.tar.xz";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "d8da07c875a9ca29d2a7a410f81aed5c9ffb85537ff5a1ae8d6c11139c0a253b";
+      sha256 = "bd220b1adb435e1ebc1075ed31975727a2ab10eb2c1e69c0a396b62d0064ceb1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/ru/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/ru/thunderbird-153.2.0esr.tar.xz";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "7c67a8c5ce7af8eb8587264b1529ddafdceea3afd6b8650245821311ae9e78cc";
+      sha256 = "e870ddf7e8f1b1c2c043a2c91c21bf1ab828006a77d68f1de369aae4cc2d6a6c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/sk/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/sk/thunderbird-153.2.0esr.tar.xz";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "1b493352443d27ed8f8fe28c22018e543660c2f1e067f430df99e77f0fdf1cba";
+      sha256 = "ff7db2bb5d3a9308530b14e5d7c43700d16a83b8fefe4d8488fa3f76e2dd7719";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/sl/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/sl/thunderbird-153.2.0esr.tar.xz";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "2e95e25157cd3e5038490a2c1e738602046f16f87f6f855d18eb82b0feb7d9ee";
+      sha256 = "6a62cba0a7696d822891d26c5ecc7f884ed591e53c3b9173ee08e599c9c33a3e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/sq/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/sq/thunderbird-153.2.0esr.tar.xz";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "c311b11dcd6f54a43d445e458034ff9244117249141c3d30650a80448dc090ef";
+      sha256 = "f395deca16f368e20c84df43561cb72899d24b140d83c35c17d32ef798c451a0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/sr/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/sr/thunderbird-153.2.0esr.tar.xz";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "9d7ce61e673bb29a868668046debc8db954fa28aa9b22626c320a76a90cdd16a";
+      sha256 = "2bc00b21dc8caa49a53163f4b6ecd475338567d67460f58546074d68c09ba64e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/sv-SE/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/sv-SE/thunderbird-153.2.0esr.tar.xz";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "a0c9e9b17c6a9604fb010fa35e779c4d82bd4f52dd23f8a2e98a2e7bf713e2df";
+      sha256 = "46371a40ec88c528973196ecd6098b8065ecfa2794254b6a365cabb43d18ff07";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/th/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/th/thunderbird-153.2.0esr.tar.xz";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "7891ea79e8c309778b481ced4a0606fdc7387d217465ae4b2b8ff88c3f75bb95";
+      sha256 = "0751c9cc477b81df605bd63df3fc23bfda913b507e00399a9a876c08ea1caa01";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/tr/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/tr/thunderbird-153.2.0esr.tar.xz";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "062cb61cc5d7a958b86daf02d2da3cc17bdf57760f4fd5a8a0c91c5c34dc2080";
+      sha256 = "628672b757b9b2dd72a7ba0363ad8f811dfb096e7a62943fbe3ac702cfa7781f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/uk/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/uk/thunderbird-153.2.0esr.tar.xz";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "b743cac492fab46a985893340fd63257d0aea992bd8304f582b384caf524cecd";
+      sha256 = "5a98260c92a1afe06144329aa6970e59a2fcaf407f5fcd420cc7b7e9d1cad6e5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/uz/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/uz/thunderbird-153.2.0esr.tar.xz";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "1add947c9c46c3eeee6c2e88552ed6ce7ccc42f47ab3285b6b0bf7f0daf63a47";
+      sha256 = "d6dae4b1b311e4c34f577fbe8ad021882d9874f3015d32af77c23c71d6e1b88e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/vi/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/vi/thunderbird-153.2.0esr.tar.xz";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "6d3c342bea68ba46552dde86e0df00d8aaf424a821243d990fb76cc8f62f7969";
+      sha256 = "e22b61dd1f713fcaa8af7b15de27b6a9d4f85e7f1b0297481daf949ea32ca324";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/zh-CN/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/zh-CN/thunderbird-153.2.0esr.tar.xz";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "723704bfb04a30b4abb6886e211f9b27d55452b993c8930c158f03d6097cab2f";
+      sha256 = "f27284c0b02cd4700981f18d69835c27019a498478afdcb50f59632e3ee6dbe9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/zh-TW/thunderbird-153.1.1esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/zh-TW/thunderbird-153.2.0esr.tar.xz";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "26cb5974e264bea508b4cd59d53cec5318a7a64931899e9056dc6a47c76ee4f4";
+      sha256 = "6cacd3b7460efd23f2e1e7617340550f26a8750a5d52f5fd2cae028d0db38d2f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/af/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/af/Thunderbird%20153.2.0esr.dmg";
       locale = "af";
       arch = "mac";
-      sha256 = "5a50ee1403f3c63ee7325639b7ad3fd2ffe842daa94a9086c6b57e4711d7e940";
+      sha256 = "4610834676a631c87b03bb150e427d5833ed10075bb34f3f1ea01c2e7f0bb417";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/ar/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/ar/Thunderbird%20153.2.0esr.dmg";
       locale = "ar";
       arch = "mac";
-      sha256 = "41a6fab54d18d9e344a6d15993bb35a7e6c782a210f770c7893c234498cc22f0";
+      sha256 = "dccfdbd80e1e8fd5583c614abfdc4d1c8fd6430a8ec9653c468819d27be9cadf";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/ast/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/ast/Thunderbird%20153.2.0esr.dmg";
       locale = "ast";
       arch = "mac";
-      sha256 = "5abfe58801f1cc4a518dcf2db2c5bbe7da97502661b05edc02c7cda969e91cdc";
+      sha256 = "948d46993d8b39c6d3f59ff810557d02309f6de61a396d74f7a52c00ec4a1e96";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/be/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/be/Thunderbird%20153.2.0esr.dmg";
       locale = "be";
       arch = "mac";
-      sha256 = "62e857c955d80b215b00a4e24c6dd9990654baa84465cde8026a679c10ecb2b8";
+      sha256 = "ca284efd1b96ead5cfbd6915c83e8f125a030def276acbf950bc4452828202df";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/bg/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/bg/Thunderbird%20153.2.0esr.dmg";
       locale = "bg";
       arch = "mac";
-      sha256 = "6893c0d03d4842555ff3a9a8ffa453a1396710fc34859c8d5bc3a0399526424e";
+      sha256 = "b89d6ccb4124c9a0287659b9b86713d152545f47955fbf759352d8a9618857fa";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/br/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/br/Thunderbird%20153.2.0esr.dmg";
       locale = "br";
       arch = "mac";
-      sha256 = "8e2cb3db519e09abf50692f851e6391c380ed7517178677fdb82704c8820bb54";
+      sha256 = "ebda94a74ca60dfe6181fc5447128827da176a9890911a7ee21dd60ef3dcf42a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/ca/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/ca/Thunderbird%20153.2.0esr.dmg";
       locale = "ca";
       arch = "mac";
-      sha256 = "fdf57298b82a9451ff14a105be7fb6a50ca2b323f9ce4578b313d7d572c97a5d";
+      sha256 = "37a1ee51803678108c32f28b15b6d78cdead6d949eaa70d6ea608e6d2d724d89";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/cak/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/cak/Thunderbird%20153.2.0esr.dmg";
       locale = "cak";
       arch = "mac";
-      sha256 = "f2ad16048676e3c682ebd966cddd63b499a826b6f6dc5aef3515fb6158abeceb";
+      sha256 = "67e3d31a8527b59c6133ad2f104bf5c98754a4f7574c955d9d9a969971ba7780";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/cs/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/cs/Thunderbird%20153.2.0esr.dmg";
       locale = "cs";
       arch = "mac";
-      sha256 = "c8d5ebaf7a94901931265b9fb816e37d2d646ecfb3beed871c807200606d1afc";
+      sha256 = "e081da1dcfc4287a629c8cb1939be30673e0df925ce97366fdf9a205c5525bb0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/cy/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/cy/Thunderbird%20153.2.0esr.dmg";
       locale = "cy";
       arch = "mac";
-      sha256 = "1ec6cf264800c57129c248f43893e19685a938613a6b54c1f4b979c686195c6b";
+      sha256 = "88979f33f6f6df42f09ca61cc176c4dd362b0f5bbf168bb9fbdd6d2f14814fb7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/da/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/da/Thunderbird%20153.2.0esr.dmg";
       locale = "da";
       arch = "mac";
-      sha256 = "3527a620f05b766ba2b00bed191204b1a1064c5f39da320a8e94ea950a10fa35";
+      sha256 = "95976e5430ab4d33819dc28c0613289fac990b8adcb319a6d87defa18f94232b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/de/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/de/Thunderbird%20153.2.0esr.dmg";
       locale = "de";
       arch = "mac";
-      sha256 = "a42473ebcaf49f5d5ace854b457aebfc731ec49fd2b382fa55a3db1bb33db0d2";
+      sha256 = "e5267bda16c2594756b54ad36015af1f3e2b325558d60a049512946b53ec48ce";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/dsb/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/dsb/Thunderbird%20153.2.0esr.dmg";
       locale = "dsb";
       arch = "mac";
-      sha256 = "a9f98b3f49bb167e11fc5da233376bdf9c8a21516da50d9ad3e34374704767b5";
+      sha256 = "54b43f7ccc2b2d7279c6338cdbedf3ebbfc64a8f1fdcffb749327d47283c059a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/el/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/el/Thunderbird%20153.2.0esr.dmg";
       locale = "el";
       arch = "mac";
-      sha256 = "adac5ee7a28bc29588f08cdf44a311bb3956c59f96f3d8752a04ef0b6254d29d";
+      sha256 = "fe91d6eae8a36f300bc00e08a5e41e2d5d5c68c3ae8c5fac10a550da2add93f3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/en-CA/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/en-CA/Thunderbird%20153.2.0esr.dmg";
       locale = "en-CA";
       arch = "mac";
-      sha256 = "45a5d34eb2564c62ea2cb68b49f68b5a489105467efc706e722129620d6b5573";
+      sha256 = "a2a0a67e370c2595354a8c199d6693c9e67c9901bd5e466b237bb2f50452f05e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/en-GB/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/en-GB/Thunderbird%20153.2.0esr.dmg";
       locale = "en-GB";
       arch = "mac";
-      sha256 = "6d1590e76a30bfbeb8e3d01e4a55db7c5054f1658bcfa88c10cd23f90bd6ea19";
+      sha256 = "504c1f9536dc0f96f236a1d51b555a52700560da405c04f30eefb60b68fcb62a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/en-US/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/en-US/Thunderbird%20153.2.0esr.dmg";
       locale = "en-US";
       arch = "mac";
-      sha256 = "683a882563f8a89518e108fd4aedbd3ffa2b7e500087c8d52596d850812a1084";
+      sha256 = "c0b3364c1bbf310aec610de9145aeab682016fd743dc8dd6e0aa1a53596beb47";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/es-AR/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/es-AR/Thunderbird%20153.2.0esr.dmg";
       locale = "es-AR";
       arch = "mac";
-      sha256 = "4180dad9dca2f8a28f3dcde7e9ee04d49e3644743af26ed100d129c9627e902d";
+      sha256 = "7e31a1465b2cb1cfbe8fd23dfbd72e74b0b575142a1766ea9143e7d345369ed1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/es-ES/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/es-ES/Thunderbird%20153.2.0esr.dmg";
       locale = "es-ES";
       arch = "mac";
-      sha256 = "09569f9aeb600fa9495bc731a6f8fe6e11b77ef9090fc0cc03af4300740e1a87";
+      sha256 = "019179ea483aef46b0a1f6db66454fa9e3321cc00980c4d0a54dd66cd5cb3f69";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/es-MX/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/es-MX/Thunderbird%20153.2.0esr.dmg";
       locale = "es-MX";
       arch = "mac";
-      sha256 = "73460e9c1dfd47eff02c836a3be6cb4e22b95e786d95ea222e8f4535fa103b30";
+      sha256 = "35c126a3352a89ffd6c61b58c3f19636ec435b923c4a9e520062ef08efae107c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/et/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/et/Thunderbird%20153.2.0esr.dmg";
       locale = "et";
       arch = "mac";
-      sha256 = "7342f1e8ca913be7dc9b67fd1e7877c34f1f318dabec064a8c5cb6a15436950f";
+      sha256 = "1def993a3ece7f785c6f620c18dd327f258ba8dc4fc1cecc264a665999827e70";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/eu/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/eu/Thunderbird%20153.2.0esr.dmg";
       locale = "eu";
       arch = "mac";
-      sha256 = "c3d481681cda0a76295842b158f4bc968ed53b894c4a7899f1c03ff077d53eae";
+      sha256 = "5a72e5bdbd365f25d5d1510bdb20365aca848164f91648ef5de17f459ef9a36b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/fi/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/fi/Thunderbird%20153.2.0esr.dmg";
       locale = "fi";
       arch = "mac";
-      sha256 = "93e435c5a8e307a2840086b51519948ce90e4d8255861d9cefcf9951ccc18da6";
+      sha256 = "28d0bbac655815ecbc3b7ea837d5f3fcb7be8ef0a92ad2560f3e893e0041135a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/fr/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/fr/Thunderbird%20153.2.0esr.dmg";
       locale = "fr";
       arch = "mac";
-      sha256 = "f79bbe04664b7ae31c020408a8f9ecac35ca17548da1a631c5d1d10a67ba1e07";
+      sha256 = "8cb9946d53fc8b45e4e1f5f3ae4d00d6227293a81195512a1ebec3e4254324d1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/fy-NL/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/fy-NL/Thunderbird%20153.2.0esr.dmg";
       locale = "fy-NL";
       arch = "mac";
-      sha256 = "eb02d70be314d34a13e0b201bcaeda14d4f397ba749afb996d5af4a81229c999";
+      sha256 = "9c88ffea37cf345f7861189d1fc51e4e9b995320c0c135eeadbf9e75154e1e46";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/ga-IE/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/ga-IE/Thunderbird%20153.2.0esr.dmg";
       locale = "ga-IE";
       arch = "mac";
-      sha256 = "3126d820905ecb613a582db5718b6fedba330d011f95c04ed46567361a9ae191";
+      sha256 = "da97f223cfdc40e1c448dc5e2d5f46d65fbf3b0cf1e1ba8333c18abc27753ba4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/gd/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/gd/Thunderbird%20153.2.0esr.dmg";
       locale = "gd";
       arch = "mac";
-      sha256 = "e2acdfce4cec2d0d2510c5a0943f75b7c0c3ece0f188699e8a9b0ae7df5924d3";
+      sha256 = "1aea716953e5d36024359129681732021ec26f3784e679239d9ef54c54367c56";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/gl/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/gl/Thunderbird%20153.2.0esr.dmg";
       locale = "gl";
       arch = "mac";
-      sha256 = "589806d948f463bf91620778524f10dddb2b703a86e8a7acbe9f71d5b504deec";
+      sha256 = "c69433e06f0ea29f591abdeb433b5a5aa5e99c0a9e155430c7b8d577dfad1738";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/he/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/he/Thunderbird%20153.2.0esr.dmg";
       locale = "he";
       arch = "mac";
-      sha256 = "85143cfd746359a27f438615bb34f103882f728abc5cf289e181f4bca6ac4f46";
+      sha256 = "52ded866ac4c3d1ec972b23ab77a70f439cb5e48d866f36fd5df8f905e499b8d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/hr/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/hr/Thunderbird%20153.2.0esr.dmg";
       locale = "hr";
       arch = "mac";
-      sha256 = "a5fd74f74608931e8edcd40e49bbe226e7bb41911db228bd0b446cd37a9ccfbb";
+      sha256 = "38d6e7188c0609a0ac91f9306f88aa7e147d1d61a53d4260411170001dd38519";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/hsb/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/hsb/Thunderbird%20153.2.0esr.dmg";
       locale = "hsb";
       arch = "mac";
-      sha256 = "d1005782751a59f2113e36bf404686452d86104bfa2374d99ee1ad7bfe997dba";
+      sha256 = "1c12f5ade32edaae8dc126d205acfda5abe5caec87634ed31defdc11e5edbf60";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/hu/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/hu/Thunderbird%20153.2.0esr.dmg";
       locale = "hu";
       arch = "mac";
-      sha256 = "c06e8c11eff85c7c395c7825e22cf4e327b199227c7014d82688ea3cedeaed49";
+      sha256 = "4ad897b31e2afca1a1ee202fa4fdb1337d3d18ad340ec4b71154d1d4e9e9b9ca";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/hy-AM/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/hy-AM/Thunderbird%20153.2.0esr.dmg";
       locale = "hy-AM";
       arch = "mac";
-      sha256 = "4568c03b2af8043ba9d6bf4a89892b5dff703ab18bec4d4101191ef6d11df8b9";
+      sha256 = "8bb4707c31cad83202cd25e0d695b4551ddfbf019fff6c0f0ca8cba70aa01b4b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/id/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/id/Thunderbird%20153.2.0esr.dmg";
       locale = "id";
       arch = "mac";
-      sha256 = "4b2402d13ad9781e5a9ae81fdd7c8be9f4f326ae35032225a3fb0c39662a4ffb";
+      sha256 = "9bae49190c90a5a9f050f129c130bd5a22e212fcc527428ccdd774e6e3e23673";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/is/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/is/Thunderbird%20153.2.0esr.dmg";
       locale = "is";
       arch = "mac";
-      sha256 = "c96c1165d785985ecc5bd259529daa4d18ba04b961d0b7589ed2b2ca66244f19";
+      sha256 = "aa85dd151437f303e91c987a2be930e9224d617faa12b4d0cdca49e5081021aa";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/it/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/it/Thunderbird%20153.2.0esr.dmg";
       locale = "it";
       arch = "mac";
-      sha256 = "26a004e10e2d3d17003893f641403731912976d0ad8e66113355a89a1d5fb71b";
+      sha256 = "755e2e9c42284c1213526d41dcc6a7c8f3cce744ceba8d1eb3b77d30ace372d8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/ja-JP-mac/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/ja-JP-mac/Thunderbird%20153.2.0esr.dmg";
       locale = "ja-JP-mac";
       arch = "mac";
-      sha256 = "658357dd6c53fdd9d6df83eb14d594890d2f8462b509454fcab24f568bd5fe45";
+      sha256 = "75b072d2e81ea5ccb679b551ecceccc4cec3a29c6a456d45df6e1d6985485dd5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/ka/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/ka/Thunderbird%20153.2.0esr.dmg";
       locale = "ka";
       arch = "mac";
-      sha256 = "ab6a64a43772c37d3bc49e0a46da96aa20dd3d46f441cf8b8d25dc53380b7d48";
+      sha256 = "f817b7b20673504f7798aa7ba08be318e48436efa5fbd8b8999ce15c7e596b76";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/kab/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/kab/Thunderbird%20153.2.0esr.dmg";
       locale = "kab";
       arch = "mac";
-      sha256 = "084a9de740428c722f0ceb42a54ffa7d10d282fad1fccaa479988e11819044f5";
+      sha256 = "38e2ac2ae8dfe549fa9f8b9397cb8e307d4b39645bb154ca2aedb70b48486ea8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/kk/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/kk/Thunderbird%20153.2.0esr.dmg";
       locale = "kk";
       arch = "mac";
-      sha256 = "7ad778c549f8bdafddb207ab88889037e4a2be0874282842659a982568123178";
+      sha256 = "d1d045d802dcc6e11afc3fdd0b79b928a07b874b4834fe6a2abebf1ae9a59071";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/ko/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/ko/Thunderbird%20153.2.0esr.dmg";
       locale = "ko";
       arch = "mac";
-      sha256 = "8fc7193235e0564e6d66cb8c13ac6f2b200948cc23e08aca64b237cbd2bdd2f8";
+      sha256 = "6a9b04c009c999179715e9c3310b73d4eba7829ce36e7c482ee3072761ed8615";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/lt/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/lt/Thunderbird%20153.2.0esr.dmg";
       locale = "lt";
       arch = "mac";
-      sha256 = "18e33bf3d8dd9123d91e0283da34e1ee565523dab0b8ae00e1e0416db2ef106e";
+      sha256 = "69748d9728c3fa825783d34fa63cef55a06f6ad4fd13099d196425bb58997d2e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/lv/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/lv/Thunderbird%20153.2.0esr.dmg";
       locale = "lv";
       arch = "mac";
-      sha256 = "7b60fc5e19646c533fffa56a4b1e6013eedb1c45ed877c8acdf3b1675beebe90";
+      sha256 = "5b86fbf5f5a1c65828b32bd0c5f5784bbd9c38c8234ff2ec30cdcc677ef4a0ce";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/ms/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/ms/Thunderbird%20153.2.0esr.dmg";
       locale = "ms";
       arch = "mac";
-      sha256 = "5b46e5a042506a675c63725f448acb685a8d75175aeef0a6661841ba3161d706";
+      sha256 = "e691e6593313fb1c5d64841bf7f45bbcf6f11cab5f3f04c34bad06ba74a42bd9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/nb-NO/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/nb-NO/Thunderbird%20153.2.0esr.dmg";
       locale = "nb-NO";
       arch = "mac";
-      sha256 = "2bd0e03d2ce47117d2f05228c75b573a23d7465b8ef5d1d53c2f206d22a25479";
+      sha256 = "06de45914527d8b8627ff03013c98a6918d6597ef12d4e4c85267a455a218dde";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/nl/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/nl/Thunderbird%20153.2.0esr.dmg";
       locale = "nl";
       arch = "mac";
-      sha256 = "ac1050b233648aadeebebda013d5f9a1b49f8b1549752e2412cbe7d149893ee2";
+      sha256 = "1cef0712304e1f47df8f6e0b40f4023cb6a925b15c1716e9c887bbe14ba801b5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/nn-NO/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/nn-NO/Thunderbird%20153.2.0esr.dmg";
       locale = "nn-NO";
       arch = "mac";
-      sha256 = "3f99ab9fce8a5567fcf9c0fd2267b4320ddb021a56c003847097389cee6ffcf3";
+      sha256 = "a277ca27e0bbcb0cd884f6322fb609cdf16b3a439b5f342aba3538e43c17e1be";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/pa-IN/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/pa-IN/Thunderbird%20153.2.0esr.dmg";
       locale = "pa-IN";
       arch = "mac";
-      sha256 = "c0b0e92ea9eabbd0cd0df8a69ad91c9f6038591fcac62d7d89e9d236f88ca072";
+      sha256 = "51ee804971a2d82ec045fcc6ceafb70d6a5db975ac04d997c694d20c3e2ab2dd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/pl/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/pl/Thunderbird%20153.2.0esr.dmg";
       locale = "pl";
       arch = "mac";
-      sha256 = "ccfaffac49edcad871e70d5a62cfadb44e2be4c45f004c5ab7e31b975e1e49aa";
+      sha256 = "84848ec7fdf0150ecab874dff10c11737153a450f39738351009367d7310ce9f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/pt-BR/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/pt-BR/Thunderbird%20153.2.0esr.dmg";
       locale = "pt-BR";
       arch = "mac";
-      sha256 = "52ac4d6526f90913b6ecd8f0be1e468ca69513e29434e9cdaf087076930b8394";
+      sha256 = "f4137c3efba8021a97931cd16afe1746aa1f850d9eab2abd4dffbf8b6bbce03e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/pt-PT/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/pt-PT/Thunderbird%20153.2.0esr.dmg";
       locale = "pt-PT";
       arch = "mac";
-      sha256 = "639ab12a200e0c4456dfc0e161a19907f8452d8d40524f4ae734ecc9eb6ef72b";
+      sha256 = "303e991efa56a78c55b9640af8a756e66e1f8d565becfe50d56b62ed04b12245";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/rm/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/rm/Thunderbird%20153.2.0esr.dmg";
       locale = "rm";
       arch = "mac";
-      sha256 = "ce3222264df0d8ead50421518b9ae2f7e3eeb3e8651268c4d5def89adffb7cef";
+      sha256 = "fe0b79c2909ac1e3a9e46b83796e59f602250c011656f8d5632ee0fc1052d5a1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/ro/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/ro/Thunderbird%20153.2.0esr.dmg";
       locale = "ro";
       arch = "mac";
-      sha256 = "de93b4265c577360748fdd89de5a94f27a611d8d509a31f2ec571559c72ec560";
+      sha256 = "9508ae758432ab87420afb24ad3dc573e94e0942391342f80313194f038439e2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/ru/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/ru/Thunderbird%20153.2.0esr.dmg";
       locale = "ru";
       arch = "mac";
-      sha256 = "3b5104e65e1a200926dfd8060013e00a0f3a933eea63854ce4c216d5e0627b60";
+      sha256 = "5479fd6d23cf2d96e7035f147d1b871f9362eb7f37ca2c684f2bc3dec2e739d4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/sk/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/sk/Thunderbird%20153.2.0esr.dmg";
       locale = "sk";
       arch = "mac";
-      sha256 = "fad22dcbe9a3bba02989ec2dd6ce26087f372f3a32f1feb3443dcd7ca145ffb9";
+      sha256 = "f113f845803b58354003c716f2a185002ea3dfff82257adcec8ff2d96dc81249";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/sl/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/sl/Thunderbird%20153.2.0esr.dmg";
       locale = "sl";
       arch = "mac";
-      sha256 = "4b67fca819a97d577c9800c667d55ed8c3159a740da6d55a4641ec388d0bdc30";
+      sha256 = "14afe0bb79ab4228ce79c94e5761b784a6b7d11918d0a4e56e086b8196a269bc";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/sq/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/sq/Thunderbird%20153.2.0esr.dmg";
       locale = "sq";
       arch = "mac";
-      sha256 = "addae9258b1c5ff5b64d842bf58570a845c2067230ccc68d19b76cc9fb692d45";
+      sha256 = "d5bb5e8762a216a35499f2df9548c1856f8bc8650bf14d402f422603a26889a4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/sr/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/sr/Thunderbird%20153.2.0esr.dmg";
       locale = "sr";
       arch = "mac";
-      sha256 = "e7cf970514013f7148b16466c65e6faecfa3e6f7e835c97518f5c30984c4bf2e";
+      sha256 = "10157e19d53b83af0b79270c62b993ba43f383189d5f8ef0e5f9540a4a22f304";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/sv-SE/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/sv-SE/Thunderbird%20153.2.0esr.dmg";
       locale = "sv-SE";
       arch = "mac";
-      sha256 = "b7677eae95008d9c17b0666c27953f936018155903ed81d0e4396c75e76164fd";
+      sha256 = "53132084f035110e42ec241001141b3fda6a58fd9e57bfbdf76a82b6150110a6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/th/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/th/Thunderbird%20153.2.0esr.dmg";
       locale = "th";
       arch = "mac";
-      sha256 = "8e72c7c728cc7a12231ab1b6aaab51addde4e49bd14bbf4e1357fa96990c88fb";
+      sha256 = "186004f0b082d1f3f75c01cac3236b723712a7b3c1a189a9b620a03bc6c9f0aa";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/tr/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/tr/Thunderbird%20153.2.0esr.dmg";
       locale = "tr";
       arch = "mac";
-      sha256 = "589d7509e3c58172f5b852be9d842393652e271cefe361b9dec7ee472bf6b276";
+      sha256 = "dd4955be051a6144afd36ddea796d5286df268bb5cbe03b31cdc1c18b051920b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/uk/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/uk/Thunderbird%20153.2.0esr.dmg";
       locale = "uk";
       arch = "mac";
-      sha256 = "0364692580f8abb1becbc5e3b40eda1456ac0177e3cd4199359f8acff976881b";
+      sha256 = "ff1b259081f23a564c438359eddce8f8544f0eb171ba3b02a2665d553c5b0a5b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/uz/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/uz/Thunderbird%20153.2.0esr.dmg";
       locale = "uz";
       arch = "mac";
-      sha256 = "408bb7a5b5520b876e19bb5e938b0a170238af3b791155097e6cf784725d34ff";
+      sha256 = "7fd499ba73334dab87c240bb427c371a54b4c957947c94e8942a5df6f4f1f938";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/vi/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/vi/Thunderbird%20153.2.0esr.dmg";
       locale = "vi";
       arch = "mac";
-      sha256 = "e335550cd651c8c05df362363ea9045947f6b88cb4d4a1440f633d22e2442f7c";
+      sha256 = "12581eee82fd7de4ecb864558e221fb4ba6e7ff617f140558c47390cb0f48885";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/zh-CN/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/zh-CN/Thunderbird%20153.2.0esr.dmg";
       locale = "zh-CN";
       arch = "mac";
-      sha256 = "278201d11d9e12c9f4c36a9d3dbfe7a3b457fd20f2b0d8d2d43c53ac60d65e0f";
+      sha256 = "f0eca6b2e5a4cb5a0efb94e85ddff0adeae4716561454dd5ff81d60fb1d2b03e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/zh-TW/Thunderbird%20153.1.1esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/zh-TW/Thunderbird%20153.2.0esr.dmg";
       locale = "zh-TW";
       arch = "mac";
-      sha256 = "07201ef50fb6bc52c989fcf3552a07e4b4f926c2d18ffb59367403e703eedee1";
+      sha256 = "323a7e25132abff783528a81ba044a90e1ec118803015ac366f0915cafd533a9";
     }
   ];
 }

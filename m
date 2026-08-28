From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird-esr-bin-unwrapped: 153.0.2esr -> 153.1.1esr
Date: Fri, 28 Aug 2026 10:51:27 +0000
Message-ID: <557356.patch.22baab7b39b5@nixpkgs.nixlore.dev>
In-Reply-To: <557356@nixpkgs.nixlore.dev>
References: <557356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557356/commits/22baab7b39b53b023ee06061982cbbde8b3b6021
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 96132a4670ce8f332b3e7d471b36d13a8009ebdb)
---
 .../thunderbird-bin/release_esr_sources.nix   | 530 +++++++++---------
 1 file changed, 265 insertions(+), 265 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix
index 6b535d9a080f..f6c3cefa2377 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix
@@ -1,797 +1,797 @@
 {
-  version = "153.0.2esr";
+  version = "153.1.1esr";
   sources = [
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/af/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/af/thunderbird-153.1.1esr.tar.xz";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "5bde94a84cba4d13e7b0305456e7eb31cb6ba77614b08012ef9058c09c148b48";
+      sha256 = "a7cea536f4975470ba5b2607b4a9d98e4175f904846a1bbc8106b986b7c8b834";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/ar/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/ar/thunderbird-153.1.1esr.tar.xz";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "e954292941f03dbf072cd8375d7c55ef21dd56ff7744e75f4a4be01b4317af93";
+      sha256 = "ec9afea5451fd6394a7545f6b18db2e262014b6e5422875d19d802356e7ad55a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/ast/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/ast/thunderbird-153.1.1esr.tar.xz";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "2515e739996870d69454f9c24a991f8cfbed0f69b5641f93b7c51eca214a275d";
+      sha256 = "0f2d598b209eac24d12ba5351e6067242f4000b0f0d527260cc5788551464667";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/be/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/be/thunderbird-153.1.1esr.tar.xz";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "f707d1a291db95a38f76f5cf4e1856c563b9c309d00085f52d98cac17ba07f4f";
+      sha256 = "5531c85b91449b3526448feb1f745f94bd9e9950de03cbc43d8f8e307a138c40";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/bg/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/bg/thunderbird-153.1.1esr.tar.xz";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "119af1e57c6f4bfb68dfb409b481bbb1f6809131a97e8d00470e869757f956ef";
+      sha256 = "32bf9c6f30d909bff86208e34302f96b24ef4592d7c73b6e997b743ccf1cff71";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/br/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/br/thunderbird-153.1.1esr.tar.xz";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "cd8b982958c00fcf9ff9111301ef0a7d16e35555dd66ba62781a7f45d453a76f";
+      sha256 = "2f1475ada65d28d2c6c1f912ba7b349ca189322eeb93c2f9ad45f13d6c736dbf";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/ca/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/ca/thunderbird-153.1.1esr.tar.xz";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "dae48f0bff279417b5e62d3b43883334594781c697f66e60aa6aaf71a7ed068f";
+      sha256 = "2dc9aaea0183304f59e188abb489460911d289cd58907ffb099937d20aa7b130";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/cak/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/cak/thunderbird-153.1.1esr.tar.xz";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "2705d4b801578969afd01b3c0247525789a726c8a8064542b83914b8deafb382";
+      sha256 = "2ac39ac1a0af6286c8f6eab447e6b1bbfd6789e69bdfa33b551c566ccda5da36";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/cs/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/cs/thunderbird-153.1.1esr.tar.xz";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "5e8f416e2caf68ee3da5855c4d66c70fcaf34b92928b105953addb7a874a437b";
+      sha256 = "1dd9ac312dc043e80ef6c99a131acc9192fa4ddc21c59b226edcd6bc23d1afe1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/cy/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/cy/thunderbird-153.1.1esr.tar.xz";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "8db3d9d5fb26d0a07ad6d9d5af7ba980af51d891e14c88fc89366a102da75fa4";
+      sha256 = "7ddace46bfb5742eab107dae8fa1224e3595a002b6d4416804be7c550f99c6a0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/da/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/da/thunderbird-153.1.1esr.tar.xz";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "9235ff5f098c4bd11d8a8d2bab9d14d4a4abef1255577a586ee857c91c71d010";
+      sha256 = "d9d85871bf51a7d17811a8134d98a7024aca3d6777be215518afe5386f6e60fe";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/de/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/de/thunderbird-153.1.1esr.tar.xz";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "7dd1676d834d875b951118645de16b8f6bc8ba812efeadccc0abe2717e0849a2";
+      sha256 = "2a4bcc09974407eb02942df72e1cea3a008a80fe77a60d9a9ffed9618e7e3761";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/dsb/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/dsb/thunderbird-153.1.1esr.tar.xz";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "0c0b899748ee4f0e71a2206f547b11a590e985708481766c7350fafc776089a1";
+      sha256 = "8c90692d4ff94e2d35c7f3ae614c743494994258d726c04a5463716217a914f1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/el/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/el/thunderbird-153.1.1esr.tar.xz";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "b311039dbaf93ec4dffac767b1218a76016493855df36a1ea24bf51bd0b74502";
+      sha256 = "fa81914bca5ccc361eb64735d07804a7eeff3c658914ad0c6891cc35010d2769";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/en-CA/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/en-CA/thunderbird-153.1.1esr.tar.xz";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "bb184b448c6c88b2239515fe08b00f455b0eba9309255b35ae74d38bb2450827";
+      sha256 = "b1a45fd63022aafc0725026175a700b835f64a399a30c139c9611716b554c74c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/en-GB/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/en-GB/thunderbird-153.1.1esr.tar.xz";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "097322fef4855a1a8ebafe4b4cb41d87260dd99455a946bdf3af77c937ea1f73";
+      sha256 = "73c2d32293cbcf16505d24e917d66b011c7669841749cedbf683696220befe34";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/en-US/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/en-US/thunderbird-153.1.1esr.tar.xz";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "5f2c14685ff55d47d66ce4723824f63dafb7c861202b93468f31054bd7a2e43f";
+      sha256 = "50217e3ba7bca7de8fdd639f42bbb2b37bf5dcb2d8b483f855cf4785cbf9beaa";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/es-AR/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/es-AR/thunderbird-153.1.1esr.tar.xz";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "eb7967916ce4c95da9701608fa2bfa4c6730f1d8980da978a54171428f08bc05";
+      sha256 = "536547c7e5a0f5a4428eb0840919069f846681f061898a52f9ca01aa56088e2d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/es-ES/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/es-ES/thunderbird-153.1.1esr.tar.xz";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "b41511f26d65ab93c8103599a391382e3d2905a6c303dbb2510ef9616097f752";
+      sha256 = "da67d67d4501167f070580869cf1d92142fd4c02dd8d47671a82335b9b6c164b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/es-MX/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/es-MX/thunderbird-153.1.1esr.tar.xz";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "c13da1d8c4d8d9d95e2550a50e611f9316833f96b3bcc969fa54050495745c2d";
+      sha256 = "c4a3c58b9a3e575f6d76b7973de972562670c5bea29b1ef33c98759f092a99ac";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/et/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/et/thunderbird-153.1.1esr.tar.xz";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "33c4410dd9724f6b58d0bf8c362b935c8e692a6840bab55086d94cd2b6e17960";
+      sha256 = "83be709463a6df52712a5b7d228964805e3427c5c63d894b2d3dc9b2af147b99";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/eu/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/eu/thunderbird-153.1.1esr.tar.xz";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "e4ecf709da94ed0524083295b83bf4dd9db62cab80847b5660feff4cce0e111b";
+      sha256 = "6d855fc02766785eb09c185d15d5298cd4ee91795b8114e9c1490321e9f711e8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/fi/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/fi/thunderbird-153.1.1esr.tar.xz";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "5ddb1868ccba4d8bf29c6cce8ad3ecaecb61e7e084f23cf3fdecf1f093fc85fb";
+      sha256 = "4be5a731e4aae44985baea2d7caca91308c192961efa49d2d2dbf67490f48ceb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/fr/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/fr/thunderbird-153.1.1esr.tar.xz";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "661e9fd3b608d195a6ef6c9c5fa63771b39ac2ea3647021bcf71b1a81d09dd63";
+      sha256 = "218e98a92b24eb8019d3d2913c75e8a71ee9e600e77d9c10c4c6f766b599173c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/fy-NL/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/fy-NL/thunderbird-153.1.1esr.tar.xz";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "e3f6a542947db7c0b549e92cda52f008f19d5b29f84f8a6ce6a79545dbdbe0e0";
+      sha256 = "337051342524850c73d327a35acc6f236a17f629405be94398b148b558707d21";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/ga-IE/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/ga-IE/thunderbird-153.1.1esr.tar.xz";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "2df10c3b6c66155fdd840dad73632317bc4a553205c39b598cdbae6403057b14";
+      sha256 = "c2256da92b17f87adaf146d938f37fde2c8ac3c569f7d055a8ce8222fcfab4c8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/gd/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/gd/thunderbird-153.1.1esr.tar.xz";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "6662c95b3f3f93a1647f923e1a658cad6c0cfab5e764df4d1c49a053841bc5be";
+      sha256 = "c2ab0baed498151113bd937c69ebaa3a8674ebfa5f638a9404a44eeb9b79905e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/gl/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/gl/thunderbird-153.1.1esr.tar.xz";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "a67939904091eba3fb8d7bb63cdaa690090786800c2f987625ba697ae9893868";
+      sha256 = "6c6ce68d2c12dcf396518544abb315c03dec6df40fead47ca626e2dfcdad9037";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/he/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/he/thunderbird-153.1.1esr.tar.xz";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "7529934d8f84042e2af55404262b16151602c1d4f3b29d9ecd7574268135d478";
+      sha256 = "cbefe5dcf16c24195d0644e51d6a914bd10a58ecfc9b4ce50d4a7a725d963d3e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/hr/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/hr/thunderbird-153.1.1esr.tar.xz";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "f8be0d6b56c62033ffc7b3739b27f35662ac7db6f5b6f7003110eaeabf447327";
+      sha256 = "812e181ae781980b0d8730a493df73edc5ff8d986f99c2c0e919ed043f3aff02";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/hsb/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/hsb/thunderbird-153.1.1esr.tar.xz";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "0d52aa0e74821877f241a66ed7d57ea45eb84dbdbe20575c0b3e80678def0b6c";
+      sha256 = "f849490b84fb93a485554c0f95b1a376d874f92469796aa2e79595e21d9a454d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/hu/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/hu/thunderbird-153.1.1esr.tar.xz";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "f114b98ff9f87dd5b132c0a31099fe9fcdf1b87e6b3675479abe728cee676fdf";
+      sha256 = "427346e91d3042bd5af61ff92aff1722216d68a89a33d09ca3ae8c38abe8a342";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/hy-AM/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/hy-AM/thunderbird-153.1.1esr.tar.xz";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "58c756c801074b30e3ccadadfaec5835865b880d92e1f7d4f233a16d35524be1";
+      sha256 = "1f32c03160beab095394f506cd0c71058b751578a3e194f9f7a7a36507a777f1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/id/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/id/thunderbird-153.1.1esr.tar.xz";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "bc90ddb855b49d36e5cb7a73dc9f72f9a57de2f8133a5bd46e4d9b4f42cc637a";
+      sha256 = "f6be1bdeb8f0cc3ce19e7a5e8bb343780589944b8c115c9dd92011739f8ba5ac";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/is/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/is/thunderbird-153.1.1esr.tar.xz";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "61d7d21fed1840e9b3b8b8870cd08efa2564e35de57d62ef5f138d1cefa78f44";
+      sha256 = "a871464f4438f30852f106a2cb2e06fbb56ea4ee5ccc99ae48ebf65261f69cd1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/it/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/it/thunderbird-153.1.1esr.tar.xz";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "4940f692083ac1f66612dde44287dffd99f11ff16f34b8a75e8896d2e3018e6b";
+      sha256 = "50a0d56ee31d52049f248ff58128a5e5cd986de8b87486372609006802d56dca";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/ja/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/ja/thunderbird-153.1.1esr.tar.xz";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "25c96a708e7bd97283038bf5388631f70d545d0233363002dfc91ada7305ddfa";
+      sha256 = "42038f8d623efdbd8bcda0dd866a0acd629e76b3571147424f8030ad07da50b3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/ka/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/ka/thunderbird-153.1.1esr.tar.xz";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "5674716d48b6400c63fbacd6bf71d53a6f48ca586da409d46c284f6541ebfdf8";
+      sha256 = "e6aafca44d5fe43a2ee8e27d0dd75a5175397aa8eede94891ffd0d4065399139";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/kab/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/kab/thunderbird-153.1.1esr.tar.xz";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "4f966da6bf51ffd6a93ba2d22da1dd4e5fcde7636414031628da7770e68a032b";
+      sha256 = "fb386cbda364da013858a4ce506a2afd9c0b1f4f6af10df57930892a38dfef2b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/kk/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/kk/thunderbird-153.1.1esr.tar.xz";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "66cbecb55b4cdd90564a0aba4eac20682c5c56b2fee171396236e204caef3166";
+      sha256 = "4c763937f74254202101b858004a6d336c16cb75a2031c8674a1a787f2c3bcb2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/ko/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/ko/thunderbird-153.1.1esr.tar.xz";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "82adb50244cecbcb338f7972afc305ccd502baa6e0ba72b47bdeaa716f8b6333";
+      sha256 = "6bf5629e9b47a13a5f74bb068157cf9775a8c2fcf030ef539ce7364a12d78a1f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/lt/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/lt/thunderbird-153.1.1esr.tar.xz";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "11255a1cfe8deaaab0aa387c54a1b1afe4970faac470f448c325b12d9452fc98";
+      sha256 = "be05ce492924b1b5b6a25976f03b782562e6f87b832ea6e50140403b665ce7d4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/lv/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/lv/thunderbird-153.1.1esr.tar.xz";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "93e2cb92b06745cf589cbfeca20d77d489a0d0420fac4147b41c8aa3d030fb38";
+      sha256 = "1b977e3cd835be731e11b8824f8c2689dd081ee3d01e04f733d512e7f5e669d6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/ms/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/ms/thunderbird-153.1.1esr.tar.xz";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "632e469e40c9f3ba10844afc752f6f40894e3f43e9e7ceccfd102b70c310d474";
+      sha256 = "4bc12ba617c8c308b0e89072beffed04387abfb2e6e9b1202e137fcd6510bcf8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/nb-NO/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/nb-NO/thunderbird-153.1.1esr.tar.xz";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "4c6c89acfe9d796b6828684d7d9c218d8fea6570d1a8e2d29d02bbef31a02392";
+      sha256 = "1729867aa31a33af910028490d64b2f5440a31c0ecce908b6d87c7876a898c21";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/nl/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/nl/thunderbird-153.1.1esr.tar.xz";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "bb3c0ed7f833e7b9bf864dc30e71540ee56efe98da9f4cad8c9480a09bba1998";
+      sha256 = "adfb508af785fc2d78e1825ee18c950fd6c080ca8c69bea26f1b6c9cc0b445d3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/nn-NO/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/nn-NO/thunderbird-153.1.1esr.tar.xz";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "2913c8d1e967dcb5f4054f03a18ddde84ca8a39c18dc08fa35f923baedf78f5a";
+      sha256 = "1a41bfa1d35a686ee2f26dcc1f6d78b39e63fcf3837b89218bb146e2e985b99e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/pa-IN/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/pa-IN/thunderbird-153.1.1esr.tar.xz";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "826909411cd9b9dee66ced769923ab7db103b34caecd0313be19b514ee03f9d7";
+      sha256 = "bba8f7b6d545a88bda5ed07051fa35ebb1c57090ff959ca55e3ce2f71f39bc42";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/pl/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/pl/thunderbird-153.1.1esr.tar.xz";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "d251362a985e2c37a1e3d8b85ec32b7f8095cf1806b96b85b81af5100895d516";
+      sha256 = "caf5bc077665bd08ef4ad1ff9abe1559813fb2e6a5a1e9454f67d8fb8b611918";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/pt-BR/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/pt-BR/thunderbird-153.1.1esr.tar.xz";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "396a6d28ee8df096fc96871e97ab9b706100795270860e094dabf37e973d6351";
+      sha256 = "6a6bbc671c359eadd1b0ba4ec61956c3739b590c83748de56d0a078b1f027bfb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/pt-PT/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/pt-PT/thunderbird-153.1.1esr.tar.xz";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "12f18ea3b178d1073d8db321d7c5cc84149adffdbfb5f2c3830625903a5b8c99";
+      sha256 = "ec487f6e33d62fa64f05a8a9bb288ddbb9afe214ba575c9d16da3bfa02cb80c2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/rm/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/rm/thunderbird-153.1.1esr.tar.xz";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "c6e442f58de62feea8dd8b27fb38fa28be5d528593c3fb738744b681bc8edebb";
+      sha256 = "21a7ac41211d098d548b1dce47dcae77b1c217d46f119848313d3ecb95128d75";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/ro/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/ro/thunderbird-153.1.1esr.tar.xz";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "7733c492ab2091323bf5fc227758e97bda371a944b98e34f4a74d0fdd30056ba";
+      sha256 = "d8da07c875a9ca29d2a7a410f81aed5c9ffb85537ff5a1ae8d6c11139c0a253b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/ru/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/ru/thunderbird-153.1.1esr.tar.xz";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "8c69a2f9d3a6f740f7cd663fa07de6bde19a02b66ecd992a327c06ddbc01790d";
+      sha256 = "7c67a8c5ce7af8eb8587264b1529ddafdceea3afd6b8650245821311ae9e78cc";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/sk/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/sk/thunderbird-153.1.1esr.tar.xz";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "726e27bd5762e51ef678f71821cabd9419791a9fa3dbcc64d1ec97d14f5d79d3";
+      sha256 = "1b493352443d27ed8f8fe28c22018e543660c2f1e067f430df99e77f0fdf1cba";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/sl/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/sl/thunderbird-153.1.1esr.tar.xz";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "622cb017debf5dc545eaf91f19801a2369ab45ff83670ce3f3a8996066194820";
+      sha256 = "2e95e25157cd3e5038490a2c1e738602046f16f87f6f855d18eb82b0feb7d9ee";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/sq/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/sq/thunderbird-153.1.1esr.tar.xz";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "5b6a020f1010bc02f494b9acf9a19d7fd5edbff073147b4ce2a9ad04e88df35d";
+      sha256 = "c311b11dcd6f54a43d445e458034ff9244117249141c3d30650a80448dc090ef";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/sr/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/sr/thunderbird-153.1.1esr.tar.xz";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "f22a6a30370921323a4e823ee709d826a7bbda38bb91fa5432c41ee3ff273f08";
+      sha256 = "9d7ce61e673bb29a868668046debc8db954fa28aa9b22626c320a76a90cdd16a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/sv-SE/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/sv-SE/thunderbird-153.1.1esr.tar.xz";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "be1393a2c0d5237a59d73ca8596575aa1b180d3a5ef411929f2d51f3580a0e1f";
+      sha256 = "a0c9e9b17c6a9604fb010fa35e779c4d82bd4f52dd23f8a2e98a2e7bf713e2df";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/th/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/th/thunderbird-153.1.1esr.tar.xz";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "7cb965cad213b9009587b45d6ddd9b6721fa0fcee86db4c6247e6ef0f5d18038";
+      sha256 = "7891ea79e8c309778b481ced4a0606fdc7387d217465ae4b2b8ff88c3f75bb95";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/tr/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/tr/thunderbird-153.1.1esr.tar.xz";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "ef94b0c1959712205f4c4079520fb9f7d973e37d01dfa36881298991526c68be";
+      sha256 = "062cb61cc5d7a958b86daf02d2da3cc17bdf57760f4fd5a8a0c91c5c34dc2080";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/uk/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/uk/thunderbird-153.1.1esr.tar.xz";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "a0c930a9dc3a49ea7b67a0747825938fef675a97829e650ca6cb7877b2f9e2c8";
+      sha256 = "b743cac492fab46a985893340fd63257d0aea992bd8304f582b384caf524cecd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/uz/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/uz/thunderbird-153.1.1esr.tar.xz";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "8c26cb1321a530419d6e91ef1805863ab3ffe292ad6498ae34805c6602bd803a";
+      sha256 = "1add947c9c46c3eeee6c2e88552ed6ce7ccc42f47ab3285b6b0bf7f0daf63a47";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/vi/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/vi/thunderbird-153.1.1esr.tar.xz";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "26996c39d147f456c94cd5327ed39b6647c71d3e5b156931e0407eaf0b4fa849";
+      sha256 = "6d3c342bea68ba46552dde86e0df00d8aaf424a821243d990fb76cc8f62f7969";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/zh-CN/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/zh-CN/thunderbird-153.1.1esr.tar.xz";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "b2a1da298999ece90c331aba51803961d909717cff269182e70ceb3641b50d1e";
+      sha256 = "723704bfb04a30b4abb6886e211f9b27d55452b993c8930c158f03d6097cab2f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/linux-x86_64/zh-TW/thunderbird-153.0.2esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/linux-x86_64/zh-TW/thunderbird-153.1.1esr.tar.xz";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "bad6d320a9aa400e2489a65a75710f6a4c5aa642c125656e847ec04dfc6fb66a";
+      sha256 = "26cb5974e264bea508b4cd59d53cec5318a7a64931899e9056dc6a47c76ee4f4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/af/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/af/Thunderbird%20153.1.1esr.dmg";
       locale = "af";
       arch = "mac";
-      sha256 = "5d5c859982d19d40dfe68a6d6655fdd4afa8ebc1c65ff3c1e65c1e037fe7a2e4";
+      sha256 = "5a50ee1403f3c63ee7325639b7ad3fd2ffe842daa94a9086c6b57e4711d7e940";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/ar/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/ar/Thunderbird%20153.1.1esr.dmg";
       locale = "ar";
       arch = "mac";
-      sha256 = "6f1e70d4eb730e72d199fef47c2977a7ef1bc817fffe4480bf076d725700e808";
+      sha256 = "41a6fab54d18d9e344a6d15993bb35a7e6c782a210f770c7893c234498cc22f0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/ast/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/ast/Thunderbird%20153.1.1esr.dmg";
       locale = "ast";
       arch = "mac";
-      sha256 = "85d3614d877b73dabf89a907056cc298ee71338aa0318c1c750d8eb06137cc40";
+      sha256 = "5abfe58801f1cc4a518dcf2db2c5bbe7da97502661b05edc02c7cda969e91cdc";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/be/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/be/Thunderbird%20153.1.1esr.dmg";
       locale = "be";
       arch = "mac";
-      sha256 = "b10afb2c175b4badcb5f4e73b2b9f259c287db2f0bab69dda27975da671b8c82";
+      sha256 = "62e857c955d80b215b00a4e24c6dd9990654baa84465cde8026a679c10ecb2b8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/bg/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/bg/Thunderbird%20153.1.1esr.dmg";
       locale = "bg";
       arch = "mac";
-      sha256 = "b1b94e5a83b4d35475ee91acfb09b3499905b9102b938f0c45eaa213192d91f3";
+      sha256 = "6893c0d03d4842555ff3a9a8ffa453a1396710fc34859c8d5bc3a0399526424e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/br/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/br/Thunderbird%20153.1.1esr.dmg";
       locale = "br";
       arch = "mac";
-      sha256 = "5777a2872380e3f8b1c01649202c77a5d7abd6d9ae0bd9a70af82fc70b827f7f";
+      sha256 = "8e2cb3db519e09abf50692f851e6391c380ed7517178677fdb82704c8820bb54";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/ca/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/ca/Thunderbird%20153.1.1esr.dmg";
       locale = "ca";
       arch = "mac";
-      sha256 = "1ecee3c142dcf23ade2f43cb2c2594e7f5acebf76b7bb64fef8c399cf3d5a18e";
+      sha256 = "fdf57298b82a9451ff14a105be7fb6a50ca2b323f9ce4578b313d7d572c97a5d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/cak/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/cak/Thunderbird%20153.1.1esr.dmg";
       locale = "cak";
       arch = "mac";
-      sha256 = "4fccee8f9f21550936b02dad9a5229fa237205a436c039e027a3d85f627caeff";
+      sha256 = "f2ad16048676e3c682ebd966cddd63b499a826b6f6dc5aef3515fb6158abeceb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/cs/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/cs/Thunderbird%20153.1.1esr.dmg";
       locale = "cs";
       arch = "mac";
-      sha256 = "42e4405065162957a806ed309d849783377bcb9563262af78d63211b4f3a284e";
+      sha256 = "c8d5ebaf7a94901931265b9fb816e37d2d646ecfb3beed871c807200606d1afc";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/cy/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/cy/Thunderbird%20153.1.1esr.dmg";
       locale = "cy";
       arch = "mac";
-      sha256 = "8a89f6e724942fe593f636dc490635afb7b7c6cea08051598500b9ef7fe9cfa9";
+      sha256 = "1ec6cf264800c57129c248f43893e19685a938613a6b54c1f4b979c686195c6b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/da/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/da/Thunderbird%20153.1.1esr.dmg";
       locale = "da";
       arch = "mac";
-      sha256 = "c998053a7b3a74c7ca574409fd52817a3a518922b70cb4f20b98f8dc815827dd";
+      sha256 = "3527a620f05b766ba2b00bed191204b1a1064c5f39da320a8e94ea950a10fa35";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/de/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/de/Thunderbird%20153.1.1esr.dmg";
       locale = "de";
       arch = "mac";
-      sha256 = "3bf568f6d9a0e0a02cf0d7c0f8876b4cfc5a8f3de5fd86dc56cd2bc44e4ce037";
+      sha256 = "a42473ebcaf49f5d5ace854b457aebfc731ec49fd2b382fa55a3db1bb33db0d2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/dsb/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/dsb/Thunderbird%20153.1.1esr.dmg";
       locale = "dsb";
       arch = "mac";
-      sha256 = "79ed625691482ced81a0e6df6c3e821abbb5a6a0c71d6dccf513e72600dec7e6";
+      sha256 = "a9f98b3f49bb167e11fc5da233376bdf9c8a21516da50d9ad3e34374704767b5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/el/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/el/Thunderbird%20153.1.1esr.dmg";
       locale = "el";
       arch = "mac";
-      sha256 = "433465b626e282f0e3e5135379537e52d94d8f1e0ced0ae61251832700e8fccf";
+      sha256 = "adac5ee7a28bc29588f08cdf44a311bb3956c59f96f3d8752a04ef0b6254d29d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/en-CA/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/en-CA/Thunderbird%20153.1.1esr.dmg";
       locale = "en-CA";
       arch = "mac";
-      sha256 = "75c03397b3d704ea98452dd1444f5631198932f84bacc571fdafabe0380aaa27";
+      sha256 = "45a5d34eb2564c62ea2cb68b49f68b5a489105467efc706e722129620d6b5573";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/en-GB/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/en-GB/Thunderbird%20153.1.1esr.dmg";
       locale = "en-GB";
       arch = "mac";
-      sha256 = "0360e615e28d418b790691f806de33f69962d33c359eac8a5f24d0024c6dfb2a";
+      sha256 = "6d1590e76a30bfbeb8e3d01e4a55db7c5054f1658bcfa88c10cd23f90bd6ea19";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/en-US/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/en-US/Thunderbird%20153.1.1esr.dmg";
       locale = "en-US";
       arch = "mac";
-      sha256 = "de5cdf1a962a572726700a7c02fba6e28768c528a6ce19bcfdbfa4dc1365d67b";
+      sha256 = "683a882563f8a89518e108fd4aedbd3ffa2b7e500087c8d52596d850812a1084";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/es-AR/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/es-AR/Thunderbird%20153.1.1esr.dmg";
       locale = "es-AR";
       arch = "mac";
-      sha256 = "a4f4bc37ef6a6add497f8c51f02460296f83e82b79d5eebd33f140732cded76b";
+      sha256 = "4180dad9dca2f8a28f3dcde7e9ee04d49e3644743af26ed100d129c9627e902d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/es-ES/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/es-ES/Thunderbird%20153.1.1esr.dmg";
       locale = "es-ES";
       arch = "mac";
-      sha256 = "da5931c02aaa0213e9d25dc11ab204c277d0e6f14840668d54dd7f45388981cc";
+      sha256 = "09569f9aeb600fa9495bc731a6f8fe6e11b77ef9090fc0cc03af4300740e1a87";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/es-MX/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/es-MX/Thunderbird%20153.1.1esr.dmg";
       locale = "es-MX";
       arch = "mac";
-      sha256 = "a4cbbec42f576f790157eb468ec003f080d11a79e2f45a571b90637f1d670e09";
+      sha256 = "73460e9c1dfd47eff02c836a3be6cb4e22b95e786d95ea222e8f4535fa103b30";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/et/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/et/Thunderbird%20153.1.1esr.dmg";
       locale = "et";
       arch = "mac";
-      sha256 = "4e8c20eb9b61607ce646efbb549edcdb896fb6293b77b1b062eeecd69ebeea1f";
+      sha256 = "7342f1e8ca913be7dc9b67fd1e7877c34f1f318dabec064a8c5cb6a15436950f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/eu/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/eu/Thunderbird%20153.1.1esr.dmg";
       locale = "eu";
       arch = "mac";
-      sha256 = "aa8cbc3f2e450ff8edd6afcb9500ba5e783fddb67ce4263fbd8e23f652d8df2c";
+      sha256 = "c3d481681cda0a76295842b158f4bc968ed53b894c4a7899f1c03ff077d53eae";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/fi/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/fi/Thunderbird%20153.1.1esr.dmg";
       locale = "fi";
       arch = "mac";
-      sha256 = "246c39757cbd97e829e1121bae0c5adb2d0f69863926d1d5ac1158c72155a1cb";
+      sha256 = "93e435c5a8e307a2840086b51519948ce90e4d8255861d9cefcf9951ccc18da6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/fr/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/fr/Thunderbird%20153.1.1esr.dmg";
       locale = "fr";
       arch = "mac";
-      sha256 = "b6bd3fcc1bb9fa822d7a52c3b876d42755dfbb8600d471351e3172c66a022c63";
+      sha256 = "f79bbe04664b7ae31c020408a8f9ecac35ca17548da1a631c5d1d10a67ba1e07";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/fy-NL/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/fy-NL/Thunderbird%20153.1.1esr.dmg";
       locale = "fy-NL";
       arch = "mac";
-      sha256 = "46e37bc56f0c466076b7e2063fae78da19bd334aeabf98665addd234abdb4ea4";
+      sha256 = "eb02d70be314d34a13e0b201bcaeda14d4f397ba749afb996d5af4a81229c999";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/ga-IE/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/ga-IE/Thunderbird%20153.1.1esr.dmg";
       locale = "ga-IE";
       arch = "mac";
-      sha256 = "e55e0ec8f8885b781a79d933a2dfcfcdf29ffe0dc5d7efbbe959a14b2c99c4bd";
+      sha256 = "3126d820905ecb613a582db5718b6fedba330d011f95c04ed46567361a9ae191";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/gd/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/gd/Thunderbird%20153.1.1esr.dmg";
       locale = "gd";
       arch = "mac";
-      sha256 = "1bbc3186fcd4de35c286bbaab9de2143d32be120aa4238af2217630b7b670cb7";
+      sha256 = "e2acdfce4cec2d0d2510c5a0943f75b7c0c3ece0f188699e8a9b0ae7df5924d3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/gl/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/gl/Thunderbird%20153.1.1esr.dmg";
       locale = "gl";
       arch = "mac";
-      sha256 = "a414a9af356daa4efadad8deff7f3873dca3b1f415fe77a4d17fc894faf78c94";
+      sha256 = "589806d948f463bf91620778524f10dddb2b703a86e8a7acbe9f71d5b504deec";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/he/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/he/Thunderbird%20153.1.1esr.dmg";
       locale = "he";
       arch = "mac";
-      sha256 = "62cf83aaf142a3808fd89d93143432a216f0a1f2260012199ee1f5ff7c5047b0";
+      sha256 = "85143cfd746359a27f438615bb34f103882f728abc5cf289e181f4bca6ac4f46";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/hr/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/hr/Thunderbird%20153.1.1esr.dmg";
       locale = "hr";
       arch = "mac";
-      sha256 = "67881216a230611363f982a8474d9ae9bdc404b0c2cff73eeff4aa516b90e311";
+      sha256 = "a5fd74f74608931e8edcd40e49bbe226e7bb41911db228bd0b446cd37a9ccfbb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/hsb/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/hsb/Thunderbird%20153.1.1esr.dmg";
       locale = "hsb";
       arch = "mac";
-      sha256 = "1fff8122d3c99061ab09c342d1529db506803365307fa5d2415c64496b1b898c";
+      sha256 = "d1005782751a59f2113e36bf404686452d86104bfa2374d99ee1ad7bfe997dba";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/hu/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/hu/Thunderbird%20153.1.1esr.dmg";
       locale = "hu";
       arch = "mac";
-      sha256 = "fe5dca60c20e7ec40876b117489a958b8b1c97d4605757335345b68c32f09b9a";
+      sha256 = "c06e8c11eff85c7c395c7825e22cf4e327b199227c7014d82688ea3cedeaed49";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/hy-AM/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/hy-AM/Thunderbird%20153.1.1esr.dmg";
       locale = "hy-AM";
       arch = "mac";
-      sha256 = "6de1ab4901d62097acf0e039fecb17b4ad3770f1a636faf2452a78c304be7769";
+      sha256 = "4568c03b2af8043ba9d6bf4a89892b5dff703ab18bec4d4101191ef6d11df8b9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/id/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/id/Thunderbird%20153.1.1esr.dmg";
       locale = "id";
       arch = "mac";
-      sha256 = "f8e6165f66ad1b7ab21cfeb672e9b5b13c6e00ebc159b979edf128b61cd5c502";
+      sha256 = "4b2402d13ad9781e5a9ae81fdd7c8be9f4f326ae35032225a3fb0c39662a4ffb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/is/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/is/Thunderbird%20153.1.1esr.dmg";
       locale = "is";
       arch = "mac";
-      sha256 = "d33b192815edd1e1a5e4f17b86e945bb187ff59b307356ad89e594b8bf297580";
+      sha256 = "c96c1165d785985ecc5bd259529daa4d18ba04b961d0b7589ed2b2ca66244f19";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/it/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/it/Thunderbird%20153.1.1esr.dmg";
       locale = "it";
       arch = "mac";
-      sha256 = "a98df2b76790da7c920b2eea76b9d160ee96beb02b8f6e5f3c3b687732130659";
+      sha256 = "26a004e10e2d3d17003893f641403731912976d0ad8e66113355a89a1d5fb71b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/ja-JP-mac/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/ja-JP-mac/Thunderbird%20153.1.1esr.dmg";
       locale = "ja-JP-mac";
       arch = "mac";
-      sha256 = "9aa714777269c19c6d58e847084487690700f3603682abdc74f05ffbccd69c31";
+      sha256 = "658357dd6c53fdd9d6df83eb14d594890d2f8462b509454fcab24f568bd5fe45";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/ka/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/ka/Thunderbird%20153.1.1esr.dmg";
       locale = "ka";
       arch = "mac";
-      sha256 = "13f5ae8d6f292cd77e2e3f8319eeb44dc543f7ca7631ed650f8bd119e7458367";
+      sha256 = "ab6a64a43772c37d3bc49e0a46da96aa20dd3d46f441cf8b8d25dc53380b7d48";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/kab/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/kab/Thunderbird%20153.1.1esr.dmg";
       locale = "kab";
       arch = "mac";
-      sha256 = "74c3be3e1991ff341f748259b39af23efd405cec4ce02fc1a3b1444d9df49e0a";
+      sha256 = "084a9de740428c722f0ceb42a54ffa7d10d282fad1fccaa479988e11819044f5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/kk/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/kk/Thunderbird%20153.1.1esr.dmg";
       locale = "kk";
       arch = "mac";
-      sha256 = "70ca6c2aec0bd0d13839b3feefdafe7299151cac5f2f93e6a69c122cd86b64f4";
+      sha256 = "7ad778c549f8bdafddb207ab88889037e4a2be0874282842659a982568123178";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/ko/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/ko/Thunderbird%20153.1.1esr.dmg";
       locale = "ko";
       arch = "mac";
-      sha256 = "fd405d589da0a51c20c64e544af8c86df615bf2380797192d18e128d94b78352";
+      sha256 = "8fc7193235e0564e6d66cb8c13ac6f2b200948cc23e08aca64b237cbd2bdd2f8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/lt/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/lt/Thunderbird%20153.1.1esr.dmg";
       locale = "lt";
       arch = "mac";
-      sha256 = "946fe8dc329e45bec6c9c200c0ba38ee0ed6981bf5379a7d47dff41257963323";
+      sha256 = "18e33bf3d8dd9123d91e0283da34e1ee565523dab0b8ae00e1e0416db2ef106e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/lv/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/lv/Thunderbird%20153.1.1esr.dmg";
       locale = "lv";
       arch = "mac";
-      sha256 = "d88777d4e9e643b168adc6353fcc662599fe95620a45feb925c9d76c89c09ab2";
+      sha256 = "7b60fc5e19646c533fffa56a4b1e6013eedb1c45ed877c8acdf3b1675beebe90";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/ms/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/ms/Thunderbird%20153.1.1esr.dmg";
       locale = "ms";
       arch = "mac";
-      sha256 = "c6c47b245ebc6a59c61f10c207e7fc1dcf0e73776f5feac5a8d4695f31c4fd73";
+      sha256 = "5b46e5a042506a675c63725f448acb685a8d75175aeef0a6661841ba3161d706";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/nb-NO/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/nb-NO/Thunderbird%20153.1.1esr.dmg";
       locale = "nb-NO";
       arch = "mac";
-      sha256 = "469644c01d952380f9c3e731367bff4ead1660cf7ac6e05e66831757aab661fe";
+      sha256 = "2bd0e03d2ce47117d2f05228c75b573a23d7465b8ef5d1d53c2f206d22a25479";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/nl/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/nl/Thunderbird%20153.1.1esr.dmg";
       locale = "nl";
       arch = "mac";
-      sha256 = "9fa7a77a5a0f2afc717faa7277d1823f3f4acb47e3f0a15bce2777b6ccc56ddf";
+      sha256 = "ac1050b233648aadeebebda013d5f9a1b49f8b1549752e2412cbe7d149893ee2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/nn-NO/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/nn-NO/Thunderbird%20153.1.1esr.dmg";
       locale = "nn-NO";
       arch = "mac";
-      sha256 = "ca497d356f0d178a460cf1b045ff6d3f878587fd9946ec617265c7cdff5a60f0";
+      sha256 = "3f99ab9fce8a5567fcf9c0fd2267b4320ddb021a56c003847097389cee6ffcf3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/pa-IN/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/pa-IN/Thunderbird%20153.1.1esr.dmg";
       locale = "pa-IN";
       arch = "mac";
-      sha256 = "dcc2126e9bd68b0918b12f9cf3ca5d5a2acdb77326c458b74a140160e0a1b1c3";
+      sha256 = "c0b0e92ea9eabbd0cd0df8a69ad91c9f6038591fcac62d7d89e9d236f88ca072";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/pl/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/pl/Thunderbird%20153.1.1esr.dmg";
       locale = "pl";
       arch = "mac";
-      sha256 = "9cc8972fbc787348de3505e7d87e2e16039eb11c2f3a4cfecf3577c7a777f1eb";
+      sha256 = "ccfaffac49edcad871e70d5a62cfadb44e2be4c45f004c5ab7e31b975e1e49aa";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/pt-BR/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/pt-BR/Thunderbird%20153.1.1esr.dmg";
       locale = "pt-BR";
       arch = "mac";
-      sha256 = "996302dc5175a2e76926ef1d1bdd7a967c4dc4543a787ed7bbbaa5e634cd501e";
+      sha256 = "52ac4d6526f90913b6ecd8f0be1e468ca69513e29434e9cdaf087076930b8394";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/pt-PT/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/pt-PT/Thunderbird%20153.1.1esr.dmg";
       locale = "pt-PT";
       arch = "mac";
-      sha256 = "7d6ceec5dd6c82dde1a10dd914cc943bffdd07b16e313baf21d8a2226d4929bb";
+      sha256 = "639ab12a200e0c4456dfc0e161a19907f8452d8d40524f4ae734ecc9eb6ef72b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/rm/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/rm/Thunderbird%20153.1.1esr.dmg";
       locale = "rm";
       arch = "mac";
-      sha256 = "dce5af6e472c3647cf9aeacfd17936072eaa8abfd259cde01212d13523f73334";
+      sha256 = "ce3222264df0d8ead50421518b9ae2f7e3eeb3e8651268c4d5def89adffb7cef";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/ro/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/ro/Thunderbird%20153.1.1esr.dmg";
       locale = "ro";
       arch = "mac";
-      sha256 = "60f864ba408f7848ad9ef8bd80e0073e70aac8bba62557366a0cca44a3c10017";
+      sha256 = "de93b4265c577360748fdd89de5a94f27a611d8d509a31f2ec571559c72ec560";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/ru/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/ru/Thunderbird%20153.1.1esr.dmg";
       locale = "ru";
       arch = "mac";
-      sha256 = "d6671161fea25e0d0a96a76c2506b59f72dabfa9631f510a6b3aa0b1392a6c82";
+      sha256 = "3b5104e65e1a200926dfd8060013e00a0f3a933eea63854ce4c216d5e0627b60";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/sk/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/sk/Thunderbird%20153.1.1esr.dmg";
       locale = "sk";
       arch = "mac";
-      sha256 = "7961ea10bfbf637d2aeda55b7c89ed5277dc6a2395782af8869e2fa600d593f2";
+      sha256 = "fad22dcbe9a3bba02989ec2dd6ce26087f372f3a32f1feb3443dcd7ca145ffb9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/sl/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/sl/Thunderbird%20153.1.1esr.dmg";
       locale = "sl";
       arch = "mac";
-      sha256 = "b08b23682a6847c2974a227d9f57b8b7148a6ea74e2fdb0e93eab673b8d7ac55";
+      sha256 = "4b67fca819a97d577c9800c667d55ed8c3159a740da6d55a4641ec388d0bdc30";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/sq/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/sq/Thunderbird%20153.1.1esr.dmg";
       locale = "sq";
       arch = "mac";
-      sha256 = "eaa76b887fc8a6d3d6409035a5db5828548f10d30ba2c387957c28b9830456f9";
+      sha256 = "addae9258b1c5ff5b64d842bf58570a845c2067230ccc68d19b76cc9fb692d45";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/sr/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/sr/Thunderbird%20153.1.1esr.dmg";
       locale = "sr";
       arch = "mac";
-      sha256 = "bd0e422fdcc6f7686d45329c1cf7f9c60dbca1312f619a9a22fea4f621f047c0";
+      sha256 = "e7cf970514013f7148b16466c65e6faecfa3e6f7e835c97518f5c30984c4bf2e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/sv-SE/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/sv-SE/Thunderbird%20153.1.1esr.dmg";
       locale = "sv-SE";
       arch = "mac";
-      sha256 = "67f314eaba65ae5c27dd54fe811ace35e9890bc87bd866d6f5964eef517102da";
+      sha256 = "b7677eae95008d9c17b0666c27953f936018155903ed81d0e4396c75e76164fd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/th/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/th/Thunderbird%20153.1.1esr.dmg";
       locale = "th";
       arch = "mac";
-      sha256 = "e7c47be5fdb9c7a6fd5e4fb1c6aee577b7069362cdc7d50f9575ffc384f41be1";
+      sha256 = "8e72c7c728cc7a12231ab1b6aaab51addde4e49bd14bbf4e1357fa96990c88fb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/tr/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/tr/Thunderbird%20153.1.1esr.dmg";
       locale = "tr";
       arch = "mac";
-      sha256 = "a55f016ffb1df54d3d7abb476aa0734de2094e30b2062de0609eb5c5178ac281";
+      sha256 = "589d7509e3c58172f5b852be9d842393652e271cefe361b9dec7ee472bf6b276";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/uk/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/uk/Thunderbird%20153.1.1esr.dmg";
       locale = "uk";
       arch = "mac";
-      sha256 = "3bec8179aae00df672a239ded8d8179ade95d03b3f52ee52804e02fe04e11052";
+      sha256 = "0364692580f8abb1becbc5e3b40eda1456ac0177e3cd4199359f8acff976881b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/uz/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/uz/Thunderbird%20153.1.1esr.dmg";
       locale = "uz";
       arch = "mac";
-      sha256 = "17f5d0282a8f610d9f9b17a8f72017ba687fa2562e2b1d3e84fbe50d9702281d";
+      sha256 = "408bb7a5b5520b876e19bb5e938b0a170238af3b791155097e6cf784725d34ff";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/vi/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/vi/Thunderbird%20153.1.1esr.dmg";
       locale = "vi";
       arch = "mac";
-      sha256 = "71f2b37402c75a15338ea36c30ca3deb1a26b80ec5b7140015f9a1b37851f7a0";
+      sha256 = "e335550cd651c8c05df362363ea9045947f6b88cb4d4a1440f633d22e2442f7c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/zh-CN/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/zh-CN/Thunderbird%20153.1.1esr.dmg";
       locale = "zh-CN";
       arch = "mac";
-      sha256 = "cd5c6a4ba753037acb267c8be9dd4bc8864018b342e8fe4f332b1ac489dc76e0";
+      sha256 = "278201d11d9e12c9f4c36a9d3dbfe7a3b457fd20f2b0d8d2d43c53ac60d65e0f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.0.2esr/mac/zh-TW/Thunderbird%20153.0.2esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.1.1esr/mac/zh-TW/Thunderbird%20153.1.1esr.dmg";
       locale = "zh-TW";
       arch = "mac";
-      sha256 = "81223ee283fc47688d5f577eb80007694fdeede70e11c290d31892dcfcd6ee29";
+      sha256 = "07201ef50fb6bc52c989fcf3552a07e4b4f926c2d18ffb59367403e703eedee1";
     }
   ];
 }

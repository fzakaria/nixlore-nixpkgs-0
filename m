From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird-esr-bin-unwrapped: 153.7.0esr -> 153.8.0esr
Date: Sat, 05 Dec 2026 03:17:01 +0000
Message-ID: <597777.patch.a2fb1d94974d@nixpkgs.nixlore.dev>
In-Reply-To: <597777@nixpkgs.nixlore.dev>
References: <597777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597777/commits/a2fb1d94974d92e1f0d285e3b5aaf166cfb80452
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e23dde9e067bf69279431d99bcdfe03098a271a3)
---
 .../thunderbird-bin/release_esr_sources.nix   | 530 +++++++++---------
 1 file changed, 265 insertions(+), 265 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix
index ab827d84695b..bb5024b28bef 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix
@@ -1,797 +1,797 @@
 {
-  version = "153.7.0esr";
+  version = "153.8.0esr";
   sources = [
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/af/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/af/thunderbird-153.8.0esr.tar.xz";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "14b8907ac6fc7d2dd54eac712614888bee2f8a069a4cfa6b77f7198ba8efe8f5";
+      sha256 = "a3e11b86377be28cc75b0e6574626c7bf0d599aacda05a30d3715c55ea1a0ba5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/ar/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/ar/thunderbird-153.8.0esr.tar.xz";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "b6f42bbaeb439d8d125de45953a8a25b691c06994435989e9f50bd3224351831";
+      sha256 = "8c29e727241b8bbf0a6e1a8d0a31def600aef1cc1ef75599d058422347bdb599";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/ast/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/ast/thunderbird-153.8.0esr.tar.xz";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "517da4622db12dde3c961f6921f4a3f68dc8034bcdddb360ce1e25517b44d4f8";
+      sha256 = "b4ad50852ca55e97a45c665d684c177ffdd9563411a20e07b3d42e0c7f51174d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/be/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/be/thunderbird-153.8.0esr.tar.xz";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "9c411580292a5b3055591337eb6acec615521fea84bbe4c84900a2b884398ab5";
+      sha256 = "d733da0852511064f10afb50ec353137be3feb3a9a64b1237b646acff1c6abdb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/bg/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/bg/thunderbird-153.8.0esr.tar.xz";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "c7605c582a4090a546bc161106408a9411a6320841e6a17dc9c0a755dea0b5d2";
+      sha256 = "8944420984ee7506547a8ba5d8f710cdf896222d8ca7f6643e418e9c3fb92fa8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/br/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/br/thunderbird-153.8.0esr.tar.xz";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "459258bf10c8dd4a9de80e315bd238d1ad820c172b6f99adcbe71c65173fc1e6";
+      sha256 = "6867fd264b53905f3403d191e5f2a5ca6b3b7616f463f094120ccc9d5eeb4299";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/ca/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/ca/thunderbird-153.8.0esr.tar.xz";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "f4951872cffa7cd5be9e05d5c39971e981d5b702ae7023fd92ae5bd165f4ef0c";
+      sha256 = "6e27cc0f95362d7432221478a3d20fff59e781acbd43977f398ff9c283b094fa";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/cak/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/cak/thunderbird-153.8.0esr.tar.xz";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "e1dff9506c88a8e339b4c8c7e0b25fc2b0a1d2406a8402d00736bc4103f9171d";
+      sha256 = "bf769aa9658ff94980ea57d85c68015dd62d2c507a6fff94e7fe887e3b1a09b1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/cs/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/cs/thunderbird-153.8.0esr.tar.xz";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "48dc39ad023eb5239ba286f15c43b3d5177e354f955986d5dbc83be3411a1df3";
+      sha256 = "a71ab81f960585debeed535c33075e8bbc070a40fdfa73c50b2c7fd3b302af05";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/cy/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/cy/thunderbird-153.8.0esr.tar.xz";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "acc683c0cd4bc72479e5d40a4b7bdd1e7df93f0b083ee2cf457217ee9aa2fe3b";
+      sha256 = "bea5134365b0b9c08b0be59171a9f93e597ca5f32f1d6ac9fc4fe4af7caf7c7c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/da/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/da/thunderbird-153.8.0esr.tar.xz";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "39d7b399fb8812400f93c49097d1127e085657b1a9036dc6ea83c0f8447d83af";
+      sha256 = "f4762ca6e23da1c47c97d8110a246ac8e74a54f6501236a5ab8464c940513a31";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/de/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/de/thunderbird-153.8.0esr.tar.xz";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "c7b17eda3e39f998c90b8f8a8808842a33cbbc7b28ff54bf9dcf6dfa086af312";
+      sha256 = "e659197dc7f352dfa68e23b997789ba2f933c8d89fa20dc1860a87680f09301a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/dsb/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/dsb/thunderbird-153.8.0esr.tar.xz";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "893a166cdf7ec562c5c5a55a8d8a33205353891c83a23afe169bd9953ac2d794";
+      sha256 = "a87056ba4c934df159658ddf7ac97056c7b34f30d693339df03a8384b59c0f02";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/el/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/el/thunderbird-153.8.0esr.tar.xz";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "1edbdecbb50edbe1de5bd1a4ffb06c6f07e1655463c2b10eac4fd46bb48c170e";
+      sha256 = "fb8845d727879ad2de5e3d321fead58c79ddb4ae1ea9a4af02d3685642244b08";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/en-CA/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/en-CA/thunderbird-153.8.0esr.tar.xz";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "0fa9bee86c31129fe7f52b60a6d74f0ae8ab93aa8a71655cef20838c92c53479";
+      sha256 = "cfe5648f5eeb498fafdff706420cf88628bf694a0d12239898ce7985ad581286";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/en-GB/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/en-GB/thunderbird-153.8.0esr.tar.xz";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "71e6a360eb021e0b5c4512d416b1836547d0cd347b91d2841956075e9316114b";
+      sha256 = "5b4433a413a20a69c65c97e0b55248be8104a56b15badce26d4db83c8a572291";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/en-US/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/en-US/thunderbird-153.8.0esr.tar.xz";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "dbdda16e00f09c5a61ddad607517014b9e3364bef3499a1a2f64f0a3e575bcb6";
+      sha256 = "1c3031bdbe4c2f48cfdbeb4827fb5d65f8dfc4d53a1f68ddc02d235df2209cb7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/es-AR/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/es-AR/thunderbird-153.8.0esr.tar.xz";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "b339787fc5e924959e3c8070d66973b8b6cf737a05cd0488b2fc6397eaaacb8b";
+      sha256 = "d3e52b08403ef9fbf6a6289070daf3bf91d5742ee0a556d8c1afca488414534b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/es-ES/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/es-ES/thunderbird-153.8.0esr.tar.xz";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "6755e735b620c9e88d399e6c4b853e8adb5831160d8eb00f214545e5de922528";
+      sha256 = "c6784e8709203c64f06d3c0faa0427eeae2e8592ac7c0d29563c14bd974dd336";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/es-MX/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/es-MX/thunderbird-153.8.0esr.tar.xz";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "8356a77c2887280d84d3039ae9403445247ca19c06fd576b6c494a81a653bb6d";
+      sha256 = "7b068aebf333b3ad0b997e17e109926edefd192dcf0ac0722a234b2e25acb611";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/et/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/et/thunderbird-153.8.0esr.tar.xz";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "09dfa2a3c223af8ee08198bc7a402e1f2a339a2b6e90ecc049d096494edce353";
+      sha256 = "8f40797b7fbfeb32bf78a9bc327f52c5d65a615f26a2d67df9c37840130d10cc";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/eu/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/eu/thunderbird-153.8.0esr.tar.xz";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "b6b7d55893b586383e2c652d42e033f8488e26f53354e42f8ca9fd272fc927bd";
+      sha256 = "f65f35d88c775de90355e02a54db0081af74f80f449b7736ab3520930cc7175c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/fi/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/fi/thunderbird-153.8.0esr.tar.xz";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "f15bd0092919917f607b8216bacb29e58689e758bd09042383bb65a2aa334f1f";
+      sha256 = "3c867622ef9564972e214de1c7ca0dfc49977d577ae62a6958e0a3ffc0e6d816";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/fr/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/fr/thunderbird-153.8.0esr.tar.xz";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "31641cc141d690de507b7fc9acfd7df4897aa80dc44f5b8cf73d5be6958a56c7";
+      sha256 = "54476b1cdf602ca19cf0447ff423a7773b51042d70e3e5635549236f8cbae9c0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/fy-NL/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/fy-NL/thunderbird-153.8.0esr.tar.xz";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "c42ebb52396b2d9b9818d743adf39523969fe5c72f7977ae8915f412060af359";
+      sha256 = "383e3f958118935fb4b8663f57b2cd96a30e97bc38b5354bc38093d2b700216b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/ga-IE/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/ga-IE/thunderbird-153.8.0esr.tar.xz";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "016b6af9e5043b7978218cdb38852ac4d054f63be9d2d0adaa86449e37f9c428";
+      sha256 = "cc0972295447763fa02208e47ff0d6d665d2a372dec036a1144900ab9cb7d4d9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/gd/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/gd/thunderbird-153.8.0esr.tar.xz";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "16bf9488c3fec43f382daae4ff07e47571807c50825d83b717d794f1a9f2ac0f";
+      sha256 = "e7611c59104e6ae604b4fbb2787d8f61e0a12bf6ddbdd1da40811ce0d5ee0e9c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/gl/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/gl/thunderbird-153.8.0esr.tar.xz";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "9ea5684b229075253a6e222631747003f03f13ac102827c9b8878c35fde056a1";
+      sha256 = "cf9bad850dd21cba1c5649584cf549133134a9ddd5679ac19916d743ebb8569f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/he/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/he/thunderbird-153.8.0esr.tar.xz";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "373c92ed092d1ba52cb60056147c2f48c7a179de363c690a46ae83241b4cd0f0";
+      sha256 = "e73d5f40ad0f28e8f25945014ec09ce7709bc707168cf52fbea1793035c3f811";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/hr/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/hr/thunderbird-153.8.0esr.tar.xz";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "29e10f18b82b7cac11ba19322650a991ec160eac5d2ba412cbc0afd4a8a95cfd";
+      sha256 = "cf6b28e820547c40c78572fd99ddca27101bb636f698953eb6432d184995ad19";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/hsb/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/hsb/thunderbird-153.8.0esr.tar.xz";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "fae9d2525f132bd158b0b20ab30518b380b8a45072bbfe1626dc0e2759e4f874";
+      sha256 = "e2083ee0838e77ff562de020c7c775a719f4800e2438492e26e61c29ff90ab3f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/hu/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/hu/thunderbird-153.8.0esr.tar.xz";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "250fddab650ec3216f192dbc40b2fce9cdeaf50a2bcb5a28f31624ababe1c97a";
+      sha256 = "573ed448ecc55119c7370187e3f80f040b456b276dce0892b540197075240a93";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/hy-AM/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/hy-AM/thunderbird-153.8.0esr.tar.xz";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "4528856d20dd63690341a14de9e99fb6f7351dd8df29ba5fdfb96e7a52020a25";
+      sha256 = "3711f51daea165ed819131628e5d65462f6b4100d23910c51b827e5a9eb5bf2b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/id/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/id/thunderbird-153.8.0esr.tar.xz";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "1218565c4e7c99a208dcd1ac9a6aa6ed0eac297ce778fb5f86931fb6bd6db727";
+      sha256 = "e43c27c8acc826bbcd06e9755631204ca5c94d1b2e9a899c9a6d9c100063a61d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/is/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/is/thunderbird-153.8.0esr.tar.xz";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "c39003e789cbcddc29b53bf208324c45a4479cfe0e7b5b6226a35f0be57c16ee";
+      sha256 = "570f1caa5b012758f04673d90283a4f0b9091c40c87b96b03e4b4c2ba7aff455";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/it/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/it/thunderbird-153.8.0esr.tar.xz";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "f5a148efd6e04977e128de12183b7a787868370fd4bc7662e8e15be497eeae34";
+      sha256 = "10f19bebe39bae482155c0421545610259e72d468f8df61640deb0c56d2c2c57";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/ja/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/ja/thunderbird-153.8.0esr.tar.xz";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "b9f68fc95f5efc54aad61a5aef61a43b790c0aa6484f7cfe702d12e0df39ff05";
+      sha256 = "e77818618fcddefc8303a47b76f97803ff911689f233c91e2a9405e69b5b845a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/ka/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/ka/thunderbird-153.8.0esr.tar.xz";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "c639eb22bec9cd0ffdd9ba1cbd903112ee7b95035bd6281410871989d6f3c23e";
+      sha256 = "fe88c0f4b8438cc443ae87904f5526e7b4fa87f42ab13612df95818c21f4b686";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/kab/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/kab/thunderbird-153.8.0esr.tar.xz";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "1e0530e2a6997e86a23ae131634c34151fd15f0b7c74fd286127b72122951a9c";
+      sha256 = "93da3789cf756dd3ec9c14df6d9b70509418112404e59b16b40cae402fc6a53f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/kk/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/kk/thunderbird-153.8.0esr.tar.xz";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "4f89cb167dd88e4b9a990d849d3e30c6ef422673fae4adbf9b3bd9635de1694c";
+      sha256 = "634810d9719661166c6d66e082d059fbcca7c8c7a1af8b057f1a0be59cc9d87b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/ko/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/ko/thunderbird-153.8.0esr.tar.xz";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "2060acd56cdfd3a2542066508ff5e2e5601736c9cd3d2a4a114c4fedeae9c2e8";
+      sha256 = "87a141cb011b11eb1d5af4344a19b060dca162913c0860e14c94bd2697da14ce";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/lt/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/lt/thunderbird-153.8.0esr.tar.xz";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "14c21943f64dbd046e42d4fc975d5e37fc54d5d3e01c8c89e13bfa51e3c954bd";
+      sha256 = "a8b3ab2787221b4bcbd5989160092f40d8c28c5037ee8f71c727265beae069b0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/lv/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/lv/thunderbird-153.8.0esr.tar.xz";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "33d7670fa59e25ac8825d691b4a39465db3e01f26eb96dd62670dce5253bde67";
+      sha256 = "a932e34f57df0a59abe2d631148d31f6459ed06948de7803e2e01268dd3983e5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/ms/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/ms/thunderbird-153.8.0esr.tar.xz";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "87119787ccd40268ab53b227eaced171626223b2125881af1969e549fc29fc50";
+      sha256 = "a22fa1f174027db25dc59bac1abaa706e76ea56d8028d1ba41cb9a2de4878b6e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/nb-NO/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/nb-NO/thunderbird-153.8.0esr.tar.xz";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "536037e55a710af0e874eb8c3b8e32cc869dc60913f402a50d88276fa20519eb";
+      sha256 = "dcf988710d1aff9d63ef48fe12e83ba57432e61092e6a90152060ccaed0ed6e9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/nl/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/nl/thunderbird-153.8.0esr.tar.xz";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "10b6b5e85db705b8ed24df5392e3be71a87e7d5f42e7f5e99f917441099b6eb8";
+      sha256 = "efce8420491f2cca85f77dd3be03ea0feec6fdded999ce42fcda256ea47e4e22";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/nn-NO/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/nn-NO/thunderbird-153.8.0esr.tar.xz";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "84f54aa99c695f9399c1ce37c58166afbad22097f9d695c8d9cb9bcef8e4e326";
+      sha256 = "74ac142ab54d7854da0f9f80aa9877f44e2c4a263bad1564b84d7cb24b736366";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/pa-IN/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/pa-IN/thunderbird-153.8.0esr.tar.xz";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "b26f0820ce516c7c236daae078c43bc85a95ca8b99b72a06479fcb96a6eb5f61";
+      sha256 = "324f0f394d1fae45e764803dc5ae392cfb50c902e20f373cf78be66d950d89a3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/pl/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/pl/thunderbird-153.8.0esr.tar.xz";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "8ae95c5a0e0dbd053a3cf45e28fd929d0f50b6b25bdff67956ef07bab12c033f";
+      sha256 = "da97e14b75989ccb8f53a02a88dd2853c709363f2741a860f6aed33912bf4da7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/pt-BR/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/pt-BR/thunderbird-153.8.0esr.tar.xz";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "84653393dce69cc8d19d228e2070b6034ad711f51a143be29c5d3a1899f164cb";
+      sha256 = "a9b77e835bb9e61fe27ccb20750126542e18e82ed666a471d649ad49a1220e66";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/pt-PT/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/pt-PT/thunderbird-153.8.0esr.tar.xz";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "df8cc2d07989ec246ef37e0d4f1073a8e6b99082e21116e4c699a9a4eaada02f";
+      sha256 = "2ae6d42f08c63d4527a2511b5b0f3b314df83e61c2fa5c204f7624d6122f7f06";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/rm/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/rm/thunderbird-153.8.0esr.tar.xz";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "0056b1ac30e9691d8a1ebcd998cb0acabff5ef900d7b1bf4080506981855a056";
+      sha256 = "18e994ca09e1e7b61cb6bd6acb9d455873ac105307e499d7b1d3f01878a4ffbf";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/ro/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/ro/thunderbird-153.8.0esr.tar.xz";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "2ed4c01c9df48862d25ee05296c60510fac40a77d09a01df801c1a66f64498d6";
+      sha256 = "ad3a9719adcb4a7da2af7113f6a403f727de6f933c491cfe994ec96ef8533e90";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/ru/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/ru/thunderbird-153.8.0esr.tar.xz";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "e0ab49c8ebe62d61b6fb626e8bc8a755a10942b89606d0ca42b2da61b05ead18";
+      sha256 = "070af2127f6761fff3924c1fd0512b6379a36c03bcff310b2d5143c60842b35e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/sk/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/sk/thunderbird-153.8.0esr.tar.xz";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "660641d175c2437dc89774741885acfe6b6f44459cfaefdefcc98c10a295e446";
+      sha256 = "9c71edffcf6459dde6758cb401e8317c998ec5ed1c8360b9df011ca90dcff0f3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/sl/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/sl/thunderbird-153.8.0esr.tar.xz";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "d7cc282aa3a465b51a2aabeeae645d06b36564cdccef3e99aadad2ead325bfaa";
+      sha256 = "0cc15eeadda7967e4fe2f5c06e000db852bbe9b4d70174b6e4a524e17a193a89";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/sq/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/sq/thunderbird-153.8.0esr.tar.xz";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "89da878fd101cc27abdfb63c05adce32fe08420288965f220b91d5f124ec1cc1";
+      sha256 = "9dac899012900d27ce6abefd51ea506dfbcd67886f9bf9232235485496a8167c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/sr/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/sr/thunderbird-153.8.0esr.tar.xz";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "184a16b8c5e338b4e308f36547e98fb22f9a83d98be456e0271718dcf84e134f";
+      sha256 = "f035ae4eaaad800403e52e41a64cd4bfbc139b868f8f0f396091c5a5ca0836a7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/sv-SE/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/sv-SE/thunderbird-153.8.0esr.tar.xz";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "a943747a78096c6217d286f01e0476205e91243371dfe95fdfea436960c712bb";
+      sha256 = "9dbc97543fc8ed406699c50484a528d18fa4a833d42398a0cda378c7ef3947f4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/th/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/th/thunderbird-153.8.0esr.tar.xz";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "e5e9dbe2f024d169ecc67cfab07e7d6fc0752933f3ea5819ccc203e6b359fd47";
+      sha256 = "c00791e20d4e0345c74b47521a70408e3f61ed6fd3fab0981bb5879a9b633190";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/tr/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/tr/thunderbird-153.8.0esr.tar.xz";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "c44055d2f2ba48f3b353b5a37e7b8b5078572f6e45de289ebc6ad0fe99c86ffd";
+      sha256 = "b524b81d04227d4e202029104292dc493028e4a7226faab7354d8d1923092acf";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/uk/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/uk/thunderbird-153.8.0esr.tar.xz";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "f25d577efb3c47301a41e782775ac97bd3b0116053bb70155bd99ae9fa2ef601";
+      sha256 = "4104e144d910894a26102c2b17a922d5b7d1fa5a4d2732b4ebc57fda9802378a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/uz/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/uz/thunderbird-153.8.0esr.tar.xz";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "a501716294a8e075f9395f29923db21122de8c90f6dc86bf7e64b402ca07930b";
+      sha256 = "7abb9f83437968a18ccee07cfab56ab016b5ae93e842ea876c72b3c62bb2c623";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/vi/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/vi/thunderbird-153.8.0esr.tar.xz";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "6c0e039abaeca200a88b5426453786c24bead85b95f459c222597fa042194c89";
+      sha256 = "7a004575d6074a8541d7bd54f87c5ad08bb415d674e3d809d4bde82da3fed938";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/zh-CN/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/zh-CN/thunderbird-153.8.0esr.tar.xz";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "06be93d66bfc46b6820944437a203b932e68dd3d7c7af9b0003f491f91524eab";
+      sha256 = "ade3cce9ae9a489ac840b4f78ecf6bcae5538f3b3a37ee06f992d359e39cb599";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/zh-TW/thunderbird-153.7.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/linux-x86_64/zh-TW/thunderbird-153.8.0esr.tar.xz";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "483f3cb32b01afe2d54f1bee15e6ae7903700d75119d5ad8f6252ec6f7632a64";
+      sha256 = "44830d35d17025260654df4e9e28f2b40d521c2319a35fbb05940fbc14ffa5d5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/af/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/af/Thunderbird%20153.8.0esr.dmg";
       locale = "af";
       arch = "mac";
-      sha256 = "26ad41cade5e87eb81677b39116e0324127c534a26fdefe3324332be2cbbc6b3";
+      sha256 = "3c65a702ecf9658514769ba020cee1146fdb4ce49a5c0a32e53b2455b4c63296";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/ar/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/ar/Thunderbird%20153.8.0esr.dmg";
       locale = "ar";
       arch = "mac";
-      sha256 = "9cf556816336103da3a122fd027d984eef37c5e8958d5c1e422457c3ef49d71e";
+      sha256 = "00e52489ba8d6bed70178009f26fecccf5ee47f79f642a9e714be712e0ce5c64";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/ast/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/ast/Thunderbird%20153.8.0esr.dmg";
       locale = "ast";
       arch = "mac";
-      sha256 = "69ea6259607d9749051dc1fc7858f4dfb6684447847a72b05ec869485ff931d6";
+      sha256 = "ed1a22d047c296872d0c71568bab7faeae72235d8d86cd9d09853aff14a4341d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/be/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/be/Thunderbird%20153.8.0esr.dmg";
       locale = "be";
       arch = "mac";
-      sha256 = "550b06bad4bfddb0f0b7b0d1b7354cb4cb2f762e5cd3e4cc6727c34fa1ab23b8";
+      sha256 = "f1d04c8e75384f760599e3d8ebf11a598c0091dd1576c4abf81295170354955b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/bg/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/bg/Thunderbird%20153.8.0esr.dmg";
       locale = "bg";
       arch = "mac";
-      sha256 = "34b49f26a4217c6e28bc760fc6531ab4378bcd574e8b10f46a4fff6b26ed4be9";
+      sha256 = "4d0fd4d23115a9832e914954fb70eb33432753d896d714a39412dedc1ced5ead";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/br/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/br/Thunderbird%20153.8.0esr.dmg";
       locale = "br";
       arch = "mac";
-      sha256 = "c5101ea22367d957c68d15fe2b9058c8faa2ea79332cfa1aa5c600dbb829f6d3";
+      sha256 = "524adae7197cbef8570592655955ebadcc8957b406e82c30ddf3477116058218";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/ca/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/ca/Thunderbird%20153.8.0esr.dmg";
       locale = "ca";
       arch = "mac";
-      sha256 = "02844b6198d1ecf4e08b04c38a46caaf1c871a2c54bdebd1beb0ff3b09f3da1a";
+      sha256 = "bfdfe6b6e1bce696eb77062d93f579b17eb1c4c9210b883cfd807228c81d7cf0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/cak/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/cak/Thunderbird%20153.8.0esr.dmg";
       locale = "cak";
       arch = "mac";
-      sha256 = "e7adfb4b4edb8a3397df5037cb1eb5ec39d0de59a65110eb68ba4069c896b3e8";
+      sha256 = "a2b546ee58e1c2639f01b2194140d2a18138d13ac37f6289c6cc5c5695e54543";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/cs/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/cs/Thunderbird%20153.8.0esr.dmg";
       locale = "cs";
       arch = "mac";
-      sha256 = "2b684af0f40abd47bd8d238c87df73ca39f7a2f10d9dae4ba3d0034ed0dd3116";
+      sha256 = "2fc6649b925031ee411794097d14c9cf78c90171bc65184f395451303b2ba5a6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/cy/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/cy/Thunderbird%20153.8.0esr.dmg";
       locale = "cy";
       arch = "mac";
-      sha256 = "9c2ce1fa6c6a7a431310f064e7b10ea5e0eb8dc7dd573e12a64c8f4d76c5e403";
+      sha256 = "bb6f17eabb49b216f9539bd8b3736d3c4c2c57b809e431c9b0ca57cadccbb097";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/da/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/da/Thunderbird%20153.8.0esr.dmg";
       locale = "da";
       arch = "mac";
-      sha256 = "a47c2976f3eaa624f318aac147eb73b161f57d0c89ca8af0f3e6dc1c37b120df";
+      sha256 = "b70bb6d9e1f2546ff0ba50175622de81a3edd29e3425caae465a9cf3fee47bfd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/de/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/de/Thunderbird%20153.8.0esr.dmg";
       locale = "de";
       arch = "mac";
-      sha256 = "0cb4c9cb7a506a2b69d1e6542e89b57b53b44fb5201b1ef981e51d97b343c3a3";
+      sha256 = "2374fe5863a570ba29e4164d025804f51940ed3192c21ce5a4a3b77d9abfb12c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/dsb/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/dsb/Thunderbird%20153.8.0esr.dmg";
       locale = "dsb";
       arch = "mac";
-      sha256 = "9d541d2cc2e39de1238241e9ccc701df80088d87cebf730ad74f0714e23e2350";
+      sha256 = "b3e6bc80893bd0d3a6862e87a1002964e24c5aafc6abae6227118ca4fe754c12";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/el/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/el/Thunderbird%20153.8.0esr.dmg";
       locale = "el";
       arch = "mac";
-      sha256 = "48b68d909a99f6784119947bd2b7bb1b06ec1d1c34eb2ea66b6d65fb1649872b";
+      sha256 = "f36a6c1ebba14d0b37ae00ca885d0fbf489d9c0ff1b2ca77cdb65f43c98d2ab4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/en-CA/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/en-CA/Thunderbird%20153.8.0esr.dmg";
       locale = "en-CA";
       arch = "mac";
-      sha256 = "39a2a2baef8f2d56dc8998bb372577e1c676f81c9a47e2d6d182af3373483a96";
+      sha256 = "81fd5c4cf2c3d0d6a8b9a11824af28f156dee4bd80208968ecede2526fea5273";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/en-GB/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/en-GB/Thunderbird%20153.8.0esr.dmg";
       locale = "en-GB";
       arch = "mac";
-      sha256 = "8cb9dade036392b3f3d58bbf75982fa00de575647000ecc0327888ae5d37fe03";
+      sha256 = "7f2f747171e41bca7765a1f95ea21d5323ffc63c9a4f691775e1851c27ae5eae";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/en-US/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/en-US/Thunderbird%20153.8.0esr.dmg";
       locale = "en-US";
       arch = "mac";
-      sha256 = "4eef4ced6216268fd5301318001e0e9647eccf7a4a5b6544cdf7c571d24a5aa3";
+      sha256 = "9ccd4843cdc177c367cbca4866a64197551d7552c839162e26960b3f3d86a1da";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/es-AR/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/es-AR/Thunderbird%20153.8.0esr.dmg";
       locale = "es-AR";
       arch = "mac";
-      sha256 = "852ff66300686769c158962fca272d29e0615910a142a07daca0af4c2676603b";
+      sha256 = "3de978029cfdca2f88e6dcf8e7f164d6738cd3fa20db43ea5647473d7f2ee2a1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/es-ES/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/es-ES/Thunderbird%20153.8.0esr.dmg";
       locale = "es-ES";
       arch = "mac";
-      sha256 = "672c93faf0e794e6b48f7d09a023aeed22bacbc24f4f5583044ce64044a473bb";
+      sha256 = "d1ccfbc25a32fb57ac776a85e945831ea52cedd3f52f829111c8c1b1c26fb0ef";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/es-MX/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/es-MX/Thunderbird%20153.8.0esr.dmg";
       locale = "es-MX";
       arch = "mac";
-      sha256 = "1f85a198a31788d989400f5b01613ed8ba4dd061145e6e20bff6ce34a66d8b63";
+      sha256 = "c1d6edfd5e51649137ee339bb1677f23ec2214fa64a7b781f99a1416c74394b5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/et/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/et/Thunderbird%20153.8.0esr.dmg";
       locale = "et";
       arch = "mac";
-      sha256 = "897d4c8839ce9552bf899e1d1da28bcff9f102000021b96ca54fdbc7ebcb7d0d";
+      sha256 = "3d1eb5fb7f2419c9edf1ec9ead48d12cd401ab0a3be53ecf47e62adada4e8d0b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/eu/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/eu/Thunderbird%20153.8.0esr.dmg";
       locale = "eu";
       arch = "mac";
-      sha256 = "99f1e7a7e79c4341391b24fed5d5079c96f90cd3f8b5f629b802d4ffacf1edd8";
+      sha256 = "4ec48ddc73ce6be39f97201def7453053392b9c238c34a1bbaa14b1563fef78c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/fi/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/fi/Thunderbird%20153.8.0esr.dmg";
       locale = "fi";
       arch = "mac";
-      sha256 = "b136d050988ba7e4192ced544141148f0c41a9dc95e7b2911b944e4c239bb8e1";
+      sha256 = "7cee20e044d5f036f177efa4269d8d6a0690ababd4fc9cbdcf2331f488a9ac14";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/fr/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/fr/Thunderbird%20153.8.0esr.dmg";
       locale = "fr";
       arch = "mac";
-      sha256 = "f7efd294e1a962eebadb2bcc9d371ce17f16c953848a6e72df002ca33bf107ab";
+      sha256 = "087db4f416545c65d18463dba5e06b16f73ffad68d2409db4ae9596f10f81cd1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/fy-NL/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/fy-NL/Thunderbird%20153.8.0esr.dmg";
       locale = "fy-NL";
       arch = "mac";
-      sha256 = "06dfaa3e5ed0a8dcb6df3a62fa4ba07f6c5ad009941dfa7871a6a3d09d067172";
+      sha256 = "d9e2361c1d703ab428190d0a91d28c77ee1c0ebb47c55e315839699c2391d0cc";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/ga-IE/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/ga-IE/Thunderbird%20153.8.0esr.dmg";
       locale = "ga-IE";
       arch = "mac";
-      sha256 = "0ffa04ccb8fc1979a48ca7889564e3fec2807987af6460d2a7f52c4a036264ad";
+      sha256 = "8a632bca252152baa91c2fd1906af02a94d5601e5f3c62a2d86c11d3bd6fb17f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/gd/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/gd/Thunderbird%20153.8.0esr.dmg";
       locale = "gd";
       arch = "mac";
-      sha256 = "7c38eed611e64d9990099781a0fbe1dd40c2e558f2965f89101d83a294d01bc3";
+      sha256 = "11907cbac4afc7eb2492abe942e759c7217e88cc265beb1a0b32f026251a31d6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/gl/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/gl/Thunderbird%20153.8.0esr.dmg";
       locale = "gl";
       arch = "mac";
-      sha256 = "a1d9bf68f43860f68ba5eadc76b17dcbb7544ec606a563db51607c1824fd75ad";
+      sha256 = "8219b7ee629b1267acf32588eb5e6d2c30d62e513af8d73275b30d78c9d3fc07";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/he/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/he/Thunderbird%20153.8.0esr.dmg";
       locale = "he";
       arch = "mac";
-      sha256 = "26002d6c9e31c65d92d327be0f796e8e14ce33b1cbf1c12f92066dc82840c609";
+      sha256 = "3fa5fc9cfb9c7f45f508b22ac6e7b887d3f1f57fb5de5bc62d83411b4fa92b08";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/hr/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/hr/Thunderbird%20153.8.0esr.dmg";
       locale = "hr";
       arch = "mac";
-      sha256 = "33f26d5d4ef30ad62c4bb38659926f50399e5e837607481df967355fdad81d76";
+      sha256 = "ec89df914fc40f4c9a03b45a772e0ba387c914b71bffc41ef66e6913f07986bd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/hsb/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/hsb/Thunderbird%20153.8.0esr.dmg";
       locale = "hsb";
       arch = "mac";
-      sha256 = "c4828fd9aa23f37bfe0ef5f44c80142c0b6767402a125bb7edb5ecf4f1b23906";
+      sha256 = "2f031b0883504111b2e723e7e11d59690308bd0c7fb66b8e2f00c4415f0e4062";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/hu/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/hu/Thunderbird%20153.8.0esr.dmg";
       locale = "hu";
       arch = "mac";
-      sha256 = "8163bd737c002a89fdad63d485e86bde11dbf999f68679f841a0cb9826e9a252";
+      sha256 = "a5f2d968a98193ab09dbe52358587c30920f4ec18d8da5c9df97b2d5299bd137";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/hy-AM/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/hy-AM/Thunderbird%20153.8.0esr.dmg";
       locale = "hy-AM";
       arch = "mac";
-      sha256 = "79e06e277bcd31d8ecec3c616c86f8ffec53ea1a4de8fe27fbba0e5c2f4ca26b";
+      sha256 = "87d061a5aefef8eacbb0dea9dfddde6583796cf5513740131942954b375f58f1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/id/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/id/Thunderbird%20153.8.0esr.dmg";
       locale = "id";
       arch = "mac";
-      sha256 = "77cec233d1c685fec4dd6e3b80e5ee69e703b0e663fca9fbd550ee949256f53c";
+      sha256 = "1e4e811db7afa5fc1d549ef3e836ae01e272dd951e1a2813a6a69ee0f0063b44";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/is/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/is/Thunderbird%20153.8.0esr.dmg";
       locale = "is";
       arch = "mac";
-      sha256 = "9227b37abe253ced470e94f5092462e3789006eb6a454556961cc8b0f8c06938";
+      sha256 = "725ffe55bbabf1f5db4d43166acd305741fa65474dae4091de8f45c5d9f851f5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/it/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/it/Thunderbird%20153.8.0esr.dmg";
       locale = "it";
       arch = "mac";
-      sha256 = "3fbe082f3423f3cc43b80d25cb3ab1c2ff3304127ceb32eaf5cad7c3836105a8";
+      sha256 = "b2018038ff0fe80e14a5aef066aa5229fff12fdd635c754f10e01ccf0729a206";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/ja-JP-mac/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/ja-JP-mac/Thunderbird%20153.8.0esr.dmg";
       locale = "ja-JP-mac";
       arch = "mac";
-      sha256 = "3c750999f5e3bf1ac987eaafdb57883f12f05465b96a454b78bdb55e2e2af272";
+      sha256 = "7a44fe9e11c773fb13b13773d0f8fa1394feeeb0a35b94475308665eab350c13";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/ka/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/ka/Thunderbird%20153.8.0esr.dmg";
       locale = "ka";
       arch = "mac";
-      sha256 = "9a72f80e257def99d7c9fa25a694f00a18e09148c885e27666905143c85796e6";
+      sha256 = "967f809cf89c204fadd4694269be4be554d95b1fb3c6d6a6e5f33c1a19fb79dc";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/kab/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/kab/Thunderbird%20153.8.0esr.dmg";
       locale = "kab";
       arch = "mac";
-      sha256 = "d64c647d890678c4fdc87366d158ace774540565869b9abcfa341b75f6e74329";
+      sha256 = "27ded552babb6c2eea7c24fd0278ed911fe85a807f93c4d84fb00be42894c033";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/kk/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/kk/Thunderbird%20153.8.0esr.dmg";
       locale = "kk";
       arch = "mac";
-      sha256 = "193cb36e1be43a370162348245db7269d21b0eedc5399c89561ca55167538a4a";
+      sha256 = "57652b4a26053e6dbc5d2a47711c51afe8218b89dd7a7cafdbdeb62aaae5ed49";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/ko/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/ko/Thunderbird%20153.8.0esr.dmg";
       locale = "ko";
       arch = "mac";
-      sha256 = "cc3d078fa8c42cf059693c91b72f33fad8e6c3505a16c6e91cc9db9d74ba3053";
+      sha256 = "be4c1fd902bdcde01f734db0d4ec9688fa97894d2d7de675be33917026b5bb30";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/lt/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/lt/Thunderbird%20153.8.0esr.dmg";
       locale = "lt";
       arch = "mac";
-      sha256 = "591c09cdaad7f0f4f796214fef6af38843c28acc0c943255c25854572b84f060";
+      sha256 = "5d1a600ac32b28805a66e18a2b8c1df6054b9e01121e87c0febb0ed9f0755f7b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/lv/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/lv/Thunderbird%20153.8.0esr.dmg";
       locale = "lv";
       arch = "mac";
-      sha256 = "eccffc1ae71d7df7a4c3892e28f61b5d952af44e070d1b8c4306be2bc940bb27";
+      sha256 = "2d4c0f61276ea8ff0f97ab6da4f79aaaab0aa0ad5f1b2cf3936d903c77d50cb9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/ms/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/ms/Thunderbird%20153.8.0esr.dmg";
       locale = "ms";
       arch = "mac";
-      sha256 = "0628697e3899997fe74fab2db4dd5571ec710aed0bbfd7626bd57cd63e2519df";
+      sha256 = "3d3dcffef32220c6cdc0543afdb784f53b72345441dec108109dbe0b025a5006";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/nb-NO/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/nb-NO/Thunderbird%20153.8.0esr.dmg";
       locale = "nb-NO";
       arch = "mac";
-      sha256 = "d6551dd8b09f0bba80150c6912a017f51234ceb30b0ff1f62b2a95d34d76b0e1";
+      sha256 = "88aad4a3222fffd4461c1a73577a1eab3de73a14c6d70f1df5acc5b75f8a701b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/nl/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/nl/Thunderbird%20153.8.0esr.dmg";
       locale = "nl";
       arch = "mac";
-      sha256 = "27ad2adf413b324ab27c8278b7840784e92dcbccc59a3acea16809bd1286c235";
+      sha256 = "b3d6dc1f9b3e1ddc2bd2eec5fdb4e39c1c826e1294da951175497d0e6f254312";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/nn-NO/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/nn-NO/Thunderbird%20153.8.0esr.dmg";
       locale = "nn-NO";
       arch = "mac";
-      sha256 = "6ff360b2dcbcc0765b84d568ffda4628f503487daa43b5367d7aee6d0ade191c";
+      sha256 = "759549cebd18a1a621c203cdfe17f96e770379ca73db3db59e23a8fa824dab2f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/pa-IN/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/pa-IN/Thunderbird%20153.8.0esr.dmg";
       locale = "pa-IN";
       arch = "mac";
-      sha256 = "72479f9b4f741c19fda7c08b1fa0e7d0c96fbdf97280378e7e5b5a05b5edeab9";
+      sha256 = "27c3a9a08d98e3f1261120ef6b750e72e81b3a6b24f9c97c8845fc19583ac18b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/pl/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/pl/Thunderbird%20153.8.0esr.dmg";
       locale = "pl";
       arch = "mac";
-      sha256 = "4a068d41e206db45a13beb7aa03308e734fd0990bd2fd8a9d81aea3c62bbcdf1";
+      sha256 = "a6ea66e75b284ef21fd56d54af336c3ee1a9e579261b32bf14a78c348c7d8da8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/pt-BR/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/pt-BR/Thunderbird%20153.8.0esr.dmg";
       locale = "pt-BR";
       arch = "mac";
-      sha256 = "24389af08555740097032a2fe0879574db5de3a4eea4b68953b26a8a54ea1cab";
+      sha256 = "7f24c2ffded61acc6c4af752957c8619d3b3a4fc7b240935eba5c4604d51e9dc";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/pt-PT/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/pt-PT/Thunderbird%20153.8.0esr.dmg";
       locale = "pt-PT";
       arch = "mac";
-      sha256 = "b2bfb7d98767af7fb963da8bf0abff14396885d1659653a6768a5ec381ee0081";
+      sha256 = "a452bfa8a60a4ab84d62c50494bf5f0d088d2fca510d0e300b5480bcf9f157d3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/rm/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/rm/Thunderbird%20153.8.0esr.dmg";
       locale = "rm";
       arch = "mac";
-      sha256 = "b025843ea171f8738d302065f2011dcd6ed1eb8d6bf839942be8a26b40e3895a";
+      sha256 = "55c2ea0bfc44d06911cb85ebc360139d6ebfbe7f3bf7b4c82364f3849b425d48";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/ro/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/ro/Thunderbird%20153.8.0esr.dmg";
       locale = "ro";
       arch = "mac";
-      sha256 = "b7453b3aa33589b9387daf57f7649783d8f01dbefb1f7a42d53843ad7391175a";
+      sha256 = "c774b82353c5fa2cf797032145ff27c409c7d12685878948511ccaf7483d3f2a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/ru/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/ru/Thunderbird%20153.8.0esr.dmg";
       locale = "ru";
       arch = "mac";
-      sha256 = "7a11df494b9d5d51cd3e39f59cf1bf166e11f95a954a0f65a5a1dc8b71de49ac";
+      sha256 = "8090c442eb401a8ef7aec3666eadc59c44122762c880d8756e33b7f5e957f392";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/sk/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/sk/Thunderbird%20153.8.0esr.dmg";
       locale = "sk";
       arch = "mac";
-      sha256 = "2c824e22b14476665424c5809abe89aaa8cd1396ebd13be9326a548eb4cea5b4";
+      sha256 = "18d4f339e740717e6d649635ad3e03cb49d60f3fa005840fc8968d7c0b1e3850";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/sl/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/sl/Thunderbird%20153.8.0esr.dmg";
       locale = "sl";
       arch = "mac";
-      sha256 = "050dd4ec0c1c223e8a25448f45cb14d5411ad83f28461d65b393a894a70641f4";
+      sha256 = "6af63b30b5fe1d2dc9d8c755503ef4fd2566d77b170eeab3d76ca5361f9221ac";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/sq/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/sq/Thunderbird%20153.8.0esr.dmg";
       locale = "sq";
       arch = "mac";
-      sha256 = "d7d151048cefcbd69a4fbe75847dc5d92bccc7ba89b3dd9a124fb633b52a4827";
+      sha256 = "c85ecbcd64c257f53eb187a3d107e25aa562bca48935bc2e9594fb32b1fc8b92";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/sr/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/sr/Thunderbird%20153.8.0esr.dmg";
       locale = "sr";
       arch = "mac";
-      sha256 = "18f4a21ebff90baa461f778cc8b840c5a5811a93c952d298730544a5ef30b977";
+      sha256 = "cf2992522e1b2a9c77638b5637c036d4cca822b1a6b222881e1e153eab646bc3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/sv-SE/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/sv-SE/Thunderbird%20153.8.0esr.dmg";
       locale = "sv-SE";
       arch = "mac";
-      sha256 = "68d220dbef6e4f7208437af10197d052fc9154bf8ad425bdd8c97d67d563daa5";
+      sha256 = "207eb4f5d2c1ee3acc7a33d387dbfd37ebb4c024d3666dd22d56fd92a01e4958";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/th/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/th/Thunderbird%20153.8.0esr.dmg";
       locale = "th";
       arch = "mac";
-      sha256 = "4d7a6cf14f6d31499d7a4302f6fa3605b739d6772c981f13724ffdeb4dc1b744";
+      sha256 = "d511728c337071cb90afbedcd2de87ff1489a3fca48274488ee59929603879f6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/tr/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/tr/Thunderbird%20153.8.0esr.dmg";
       locale = "tr";
       arch = "mac";
-      sha256 = "5db434b31affb691b3d24101efde5457b4033f86faf99f06689a50ca0de0b44f";
+      sha256 = "6be79db941d105580e05a26f656c9c8a67a2dc3c323d6ded598dba94525eb846";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/uk/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/uk/Thunderbird%20153.8.0esr.dmg";
       locale = "uk";
       arch = "mac";
-      sha256 = "765027cf4a46d0661df11e1312f846152df185eaa41279a6f1729f76ddcfca7b";
+      sha256 = "97eef28f7e5267fadb52bc6a087e5d9220e41e162f9bfba27b2a59ae22dd26e5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/uz/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/uz/Thunderbird%20153.8.0esr.dmg";
       locale = "uz";
       arch = "mac";
-      sha256 = "7db4ef516255d819421c01a6c39290077c5f369c7bf424244900c3db5fb78fbe";
+      sha256 = "7c37d52875c50eab2670673f34e672258917e933fa88d9af34e0780d9a93cd26";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/vi/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/vi/Thunderbird%20153.8.0esr.dmg";
       locale = "vi";
       arch = "mac";
-      sha256 = "489ee24bc58b9518cae1b2c8cd62be437a83d331462782d49c3b22c1adec38de";
+      sha256 = "b0fc413502a646a2c713d4f9ed54bdedeeedc76a79c967b6b794e327364c56fe";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/zh-CN/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/zh-CN/Thunderbird%20153.8.0esr.dmg";
       locale = "zh-CN";
       arch = "mac";
-      sha256 = "64af9bc97756a3630f4794bc94e8003705928750630cf2bd0623c7af97d7af61";
+      sha256 = "85993ee90b313006083e530cb76e0fb8707e3fdaa0de80d7d0bf3e247d5bda4d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/zh-TW/Thunderbird%20153.7.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.8.0esr/mac/zh-TW/Thunderbird%20153.8.0esr.dmg";
       locale = "zh-TW";
       arch = "mac";
-      sha256 = "06352e6b5fc7d323faf888e6dcb28082460ae2af83630d6d919f1f86db8b7072";
+      sha256 = "f805eebd688226f881fbc8e3b35d7f7c43deec18d7e157be56bd101f235ebeb6";
     }
   ];
 }

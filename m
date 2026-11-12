From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird-esr-bin-unwrapped: 153.6.0esr -> 153.7.0esr
Date: Thu, 12 Nov 2026 19:26:14 +0000
Message-ID: <587327.patch.634f2b9baa55@nixpkgs.nixlore.dev>
In-Reply-To: <587327@nixpkgs.nixlore.dev>
References: <587327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587327/commits/634f2b9baa556e1bc588ce81af386c65c26e64da
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8e7623e0a624f10c22967aa738458fe28e9e8998)
---
 .../thunderbird-bin/release_esr_sources.nix   | 530 +++++++++---------
 1 file changed, 265 insertions(+), 265 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix
index 245e67d0eb0d..ab827d84695b 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix
@@ -1,797 +1,797 @@
 {
-  version = "153.6.0esr";
+  version = "153.7.0esr";
   sources = [
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/af/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/af/thunderbird-153.7.0esr.tar.xz";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "59f91c685cf1aca31ca54faa9a54ea328fc4c396349efca21dca95c4312e5d8f";
+      sha256 = "14b8907ac6fc7d2dd54eac712614888bee2f8a069a4cfa6b77f7198ba8efe8f5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/ar/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/ar/thunderbird-153.7.0esr.tar.xz";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "07b38e17cc0899f5c38bcacf284ea097191ba705924aaa654eba8dfe08cfb73c";
+      sha256 = "b6f42bbaeb439d8d125de45953a8a25b691c06994435989e9f50bd3224351831";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/ast/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/ast/thunderbird-153.7.0esr.tar.xz";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "2805aa350dad656d44d4c2a867558edfc74c6a11bffe8794475c194e90a7ef1f";
+      sha256 = "517da4622db12dde3c961f6921f4a3f68dc8034bcdddb360ce1e25517b44d4f8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/be/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/be/thunderbird-153.7.0esr.tar.xz";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "522aa13becde3ef120b15228efd27d9938edde96237bce508b22b975c5ee93d7";
+      sha256 = "9c411580292a5b3055591337eb6acec615521fea84bbe4c84900a2b884398ab5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/bg/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/bg/thunderbird-153.7.0esr.tar.xz";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "44229e050b41e27254cd4b47918f2e5d203cfdabbf577b788499775831ab5904";
+      sha256 = "c7605c582a4090a546bc161106408a9411a6320841e6a17dc9c0a755dea0b5d2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/br/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/br/thunderbird-153.7.0esr.tar.xz";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "827e8579b5c986714aa868294a45a958d814f7312c622220e01c81c3c390e838";
+      sha256 = "459258bf10c8dd4a9de80e315bd238d1ad820c172b6f99adcbe71c65173fc1e6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/ca/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/ca/thunderbird-153.7.0esr.tar.xz";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "e1919034aecea1dda13738ea3cb6e9ebcda0f56468934c83758aa3259cfb1de7";
+      sha256 = "f4951872cffa7cd5be9e05d5c39971e981d5b702ae7023fd92ae5bd165f4ef0c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/cak/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/cak/thunderbird-153.7.0esr.tar.xz";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "a30cb039c9a16177a8231233559ff6a85a1fb7bca80378e401203a2862b3053b";
+      sha256 = "e1dff9506c88a8e339b4c8c7e0b25fc2b0a1d2406a8402d00736bc4103f9171d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/cs/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/cs/thunderbird-153.7.0esr.tar.xz";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "e2810b807400979dc4774d88e513136c371c4f2346a85f3adfa4cf0f99ff5461";
+      sha256 = "48dc39ad023eb5239ba286f15c43b3d5177e354f955986d5dbc83be3411a1df3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/cy/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/cy/thunderbird-153.7.0esr.tar.xz";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "a233f719db4ba6952bf1b6420106dbf164d295f0abe9c2015d91ce020adb2dd0";
+      sha256 = "acc683c0cd4bc72479e5d40a4b7bdd1e7df93f0b083ee2cf457217ee9aa2fe3b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/da/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/da/thunderbird-153.7.0esr.tar.xz";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "0d00cf4040ebbef71b6478ee99c7617f3682f500116a32775b0115fd4205d4b8";
+      sha256 = "39d7b399fb8812400f93c49097d1127e085657b1a9036dc6ea83c0f8447d83af";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/de/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/de/thunderbird-153.7.0esr.tar.xz";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "703e66ffeb1c652434a5d4b18e5519c40785548699180fc1e64a2bcd7107b8f5";
+      sha256 = "c7b17eda3e39f998c90b8f8a8808842a33cbbc7b28ff54bf9dcf6dfa086af312";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/dsb/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/dsb/thunderbird-153.7.0esr.tar.xz";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "7815d8c79df66fd66edd995981b634198cd906b70246f26cf8d4cfa6b85916a5";
+      sha256 = "893a166cdf7ec562c5c5a55a8d8a33205353891c83a23afe169bd9953ac2d794";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/el/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/el/thunderbird-153.7.0esr.tar.xz";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "b9d801f600b597e6cd34393cb25ffa99930489e37a5bb291786fa47c912ae37d";
+      sha256 = "1edbdecbb50edbe1de5bd1a4ffb06c6f07e1655463c2b10eac4fd46bb48c170e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/en-CA/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/en-CA/thunderbird-153.7.0esr.tar.xz";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "6f76438bc9c6d9029fe35e00595217e3dd24f31b81ec2942a136bd0d031e20ff";
+      sha256 = "0fa9bee86c31129fe7f52b60a6d74f0ae8ab93aa8a71655cef20838c92c53479";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/en-GB/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/en-GB/thunderbird-153.7.0esr.tar.xz";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "054f82e60346380aefd58608c5b39f6c9d50432144be0cb189c52328faa140a0";
+      sha256 = "71e6a360eb021e0b5c4512d416b1836547d0cd347b91d2841956075e9316114b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/en-US/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/en-US/thunderbird-153.7.0esr.tar.xz";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "b615e9996150d64e2d520981d0088dd5d45f375bc0f153d53a682ffbac2d08f3";
+      sha256 = "dbdda16e00f09c5a61ddad607517014b9e3364bef3499a1a2f64f0a3e575bcb6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/es-AR/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/es-AR/thunderbird-153.7.0esr.tar.xz";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "f26672124b5b175ba46de66ab0bb948b15a6b5edaaf6aa37421231af65cbac28";
+      sha256 = "b339787fc5e924959e3c8070d66973b8b6cf737a05cd0488b2fc6397eaaacb8b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/es-ES/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/es-ES/thunderbird-153.7.0esr.tar.xz";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "4847d974ed3cc0114e48493ce69bb1399170b650efdc432cfef87179ffe83274";
+      sha256 = "6755e735b620c9e88d399e6c4b853e8adb5831160d8eb00f214545e5de922528";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/es-MX/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/es-MX/thunderbird-153.7.0esr.tar.xz";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "7c8394629ff277a1a33ada1ba31b6761e958998793d7d865195a362fc1f7955a";
+      sha256 = "8356a77c2887280d84d3039ae9403445247ca19c06fd576b6c494a81a653bb6d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/et/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/et/thunderbird-153.7.0esr.tar.xz";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "abf6ff3d66e0abc6d4e967dd08a6940c0cbd1d7975d5c84f37842907e957853f";
+      sha256 = "09dfa2a3c223af8ee08198bc7a402e1f2a339a2b6e90ecc049d096494edce353";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/eu/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/eu/thunderbird-153.7.0esr.tar.xz";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "6d8c458416652decbc8bac7918119522fe88dd9b2c8cc4d1afb5486330b605f6";
+      sha256 = "b6b7d55893b586383e2c652d42e033f8488e26f53354e42f8ca9fd272fc927bd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/fi/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/fi/thunderbird-153.7.0esr.tar.xz";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "f11f1fe00ae3f069bc94f4d0528c8f201c699528ac48dbf578688db15e016159";
+      sha256 = "f15bd0092919917f607b8216bacb29e58689e758bd09042383bb65a2aa334f1f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/fr/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/fr/thunderbird-153.7.0esr.tar.xz";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "956780581647ca49466046afc693ed06b305ba3871abbe75bceae0874da60c93";
+      sha256 = "31641cc141d690de507b7fc9acfd7df4897aa80dc44f5b8cf73d5be6958a56c7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/fy-NL/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/fy-NL/thunderbird-153.7.0esr.tar.xz";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "e82e3aba183bad0be40c736df3859484162828854a97ca57eafaee2880cf663b";
+      sha256 = "c42ebb52396b2d9b9818d743adf39523969fe5c72f7977ae8915f412060af359";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/ga-IE/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/ga-IE/thunderbird-153.7.0esr.tar.xz";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "3a91d44e390cf1ee83a3a78ecef6b5372eb01ace3e0546418c26e617c9f2e519";
+      sha256 = "016b6af9e5043b7978218cdb38852ac4d054f63be9d2d0adaa86449e37f9c428";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/gd/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/gd/thunderbird-153.7.0esr.tar.xz";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "d80faa4822bebf37b50b3bc7a98432c1cdee3c979ecab2cb69a2800bbc40b869";
+      sha256 = "16bf9488c3fec43f382daae4ff07e47571807c50825d83b717d794f1a9f2ac0f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/gl/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/gl/thunderbird-153.7.0esr.tar.xz";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "4454140641dd7f9f9530cb76958abf3021811677215a8d901b1fd49a6e1dcdb5";
+      sha256 = "9ea5684b229075253a6e222631747003f03f13ac102827c9b8878c35fde056a1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/he/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/he/thunderbird-153.7.0esr.tar.xz";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "bc64dd10f730660b6b8f33ed956d52b8d2c3dc3fdbc94eb339a1d77da3cacbb4";
+      sha256 = "373c92ed092d1ba52cb60056147c2f48c7a179de363c690a46ae83241b4cd0f0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/hr/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/hr/thunderbird-153.7.0esr.tar.xz";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "f13d235861239a1645f8b2b9becac13cd153138385f1b0307cfe7db5764a3cd6";
+      sha256 = "29e10f18b82b7cac11ba19322650a991ec160eac5d2ba412cbc0afd4a8a95cfd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/hsb/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/hsb/thunderbird-153.7.0esr.tar.xz";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "435cc329345fd8186a0f1f536ba84cd93cbb3d478970523d588f7ab0aeaccbfd";
+      sha256 = "fae9d2525f132bd158b0b20ab30518b380b8a45072bbfe1626dc0e2759e4f874";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/hu/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/hu/thunderbird-153.7.0esr.tar.xz";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "87045dc2d1df05f18be2299a1fab5769bf38292b218f7928df465401d5d102cf";
+      sha256 = "250fddab650ec3216f192dbc40b2fce9cdeaf50a2bcb5a28f31624ababe1c97a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/hy-AM/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/hy-AM/thunderbird-153.7.0esr.tar.xz";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "36d387adb45566c92fd7f20023e64ada44485126d7b430e225a30ef34badc716";
+      sha256 = "4528856d20dd63690341a14de9e99fb6f7351dd8df29ba5fdfb96e7a52020a25";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/id/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/id/thunderbird-153.7.0esr.tar.xz";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "6f8a83104f284fe8057fef974b2043334da9fa3ac5289ceab859c3891fb8b0c7";
+      sha256 = "1218565c4e7c99a208dcd1ac9a6aa6ed0eac297ce778fb5f86931fb6bd6db727";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/is/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/is/thunderbird-153.7.0esr.tar.xz";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "ace40b85eeaa4bb33ee290eb16efc78f865243c98e3d53d01c01494968fd085d";
+      sha256 = "c39003e789cbcddc29b53bf208324c45a4479cfe0e7b5b6226a35f0be57c16ee";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/it/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/it/thunderbird-153.7.0esr.tar.xz";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "c122c6cdb0c2a4d08d3b3d15f2401daaa854992cf6637abb6f372482ae559b46";
+      sha256 = "f5a148efd6e04977e128de12183b7a787868370fd4bc7662e8e15be497eeae34";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/ja/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/ja/thunderbird-153.7.0esr.tar.xz";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "78c2a8f4c57d0d97e04e4cca274f7308a8fb7218f1e654cabdbce06a52d060a9";
+      sha256 = "b9f68fc95f5efc54aad61a5aef61a43b790c0aa6484f7cfe702d12e0df39ff05";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/ka/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/ka/thunderbird-153.7.0esr.tar.xz";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "477e4552e6c76a024cd5586aed2f356db6da75c6f1ad7ef9ca5f7b3aeda97df7";
+      sha256 = "c639eb22bec9cd0ffdd9ba1cbd903112ee7b95035bd6281410871989d6f3c23e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/kab/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/kab/thunderbird-153.7.0esr.tar.xz";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "6eb44577a56ed74373086995f8c71b7fd08ae4137889cbae80ff23d91cd8756d";
+      sha256 = "1e0530e2a6997e86a23ae131634c34151fd15f0b7c74fd286127b72122951a9c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/kk/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/kk/thunderbird-153.7.0esr.tar.xz";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "c1aacf8db6405eab750b48cb27a1d461556f2c6bcf8ab8c01088f6fb4a9d1a7b";
+      sha256 = "4f89cb167dd88e4b9a990d849d3e30c6ef422673fae4adbf9b3bd9635de1694c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/ko/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/ko/thunderbird-153.7.0esr.tar.xz";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "a9c114f45dcb27277c757206d2fad8e11f33d67e89f44c4d69568615ca009d41";
+      sha256 = "2060acd56cdfd3a2542066508ff5e2e5601736c9cd3d2a4a114c4fedeae9c2e8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/lt/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/lt/thunderbird-153.7.0esr.tar.xz";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "02d21f55cffb3c85aa9ffbc3690808588f90259ef8f36a6ccf2e7829c39ec342";
+      sha256 = "14c21943f64dbd046e42d4fc975d5e37fc54d5d3e01c8c89e13bfa51e3c954bd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/lv/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/lv/thunderbird-153.7.0esr.tar.xz";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "1ad8791549b6169db5dfa037bb4dff1006cd818042164fa0f612b2c65b2881c0";
+      sha256 = "33d7670fa59e25ac8825d691b4a39465db3e01f26eb96dd62670dce5253bde67";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/ms/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/ms/thunderbird-153.7.0esr.tar.xz";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "af6609636ceae99ae77892f7564268279e84436f37700044c5388e1e8195a299";
+      sha256 = "87119787ccd40268ab53b227eaced171626223b2125881af1969e549fc29fc50";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/nb-NO/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/nb-NO/thunderbird-153.7.0esr.tar.xz";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "bd40a1b2d9cb4e7d5e25e5a44e974537aaba738489886f5639334cbfbb82bc14";
+      sha256 = "536037e55a710af0e874eb8c3b8e32cc869dc60913f402a50d88276fa20519eb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/nl/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/nl/thunderbird-153.7.0esr.tar.xz";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "bbe516f9b4c92d6ebe6eebcc1d43f17a497cfde36ec6ae6cbbe9e83c046374b6";
+      sha256 = "10b6b5e85db705b8ed24df5392e3be71a87e7d5f42e7f5e99f917441099b6eb8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/nn-NO/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/nn-NO/thunderbird-153.7.0esr.tar.xz";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "e5c007d0a66c2ac847600214849c3c2c56f8ebac95a72802dccc9d6f01dcc8ca";
+      sha256 = "84f54aa99c695f9399c1ce37c58166afbad22097f9d695c8d9cb9bcef8e4e326";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/pa-IN/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/pa-IN/thunderbird-153.7.0esr.tar.xz";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "2fd0aab3354c9299531eaf3ff7373b222199734d9574d46667d6f03a68c166f6";
+      sha256 = "b26f0820ce516c7c236daae078c43bc85a95ca8b99b72a06479fcb96a6eb5f61";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/pl/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/pl/thunderbird-153.7.0esr.tar.xz";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "fc83f8055bebad0d316c1a4193b7654a4dc673a57a0dc069d5fa5092b13f6ab6";
+      sha256 = "8ae95c5a0e0dbd053a3cf45e28fd929d0f50b6b25bdff67956ef07bab12c033f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/pt-BR/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/pt-BR/thunderbird-153.7.0esr.tar.xz";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "6fe5e5085ae03e7ae59ea6fd2c68338da7a2650cd3bafd3d86cbb2d9ae2421bd";
+      sha256 = "84653393dce69cc8d19d228e2070b6034ad711f51a143be29c5d3a1899f164cb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/pt-PT/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/pt-PT/thunderbird-153.7.0esr.tar.xz";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "f0f66897d3305fb6783207e83ab1a13b07dbaa044282a7520659931f4d41ef05";
+      sha256 = "df8cc2d07989ec246ef37e0d4f1073a8e6b99082e21116e4c699a9a4eaada02f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/rm/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/rm/thunderbird-153.7.0esr.tar.xz";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "6835fb8b70bbc4bfb6d092235207dbe073950e28889e36e7fd7b2a0324d54b84";
+      sha256 = "0056b1ac30e9691d8a1ebcd998cb0acabff5ef900d7b1bf4080506981855a056";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/ro/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/ro/thunderbird-153.7.0esr.tar.xz";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "75bbc6c094e7816ab005fd17f2247d604114d8e3edb3608c29635a6018be4ca4";
+      sha256 = "2ed4c01c9df48862d25ee05296c60510fac40a77d09a01df801c1a66f64498d6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/ru/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/ru/thunderbird-153.7.0esr.tar.xz";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "36e38a8d7e10e738c1a0d9b13ac8e1003d7fbd97b50ffd996c526e23f317ce2c";
+      sha256 = "e0ab49c8ebe62d61b6fb626e8bc8a755a10942b89606d0ca42b2da61b05ead18";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/sk/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/sk/thunderbird-153.7.0esr.tar.xz";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "2ca14b960ebee03b53d51128bb1fb66bd9b359c2a05c8930521a11d33b467b88";
+      sha256 = "660641d175c2437dc89774741885acfe6b6f44459cfaefdefcc98c10a295e446";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/sl/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/sl/thunderbird-153.7.0esr.tar.xz";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "9f7a1aca3b48c9e81206705c360afe6a150d71eb79626ff6552c3a8dc8f5e82c";
+      sha256 = "d7cc282aa3a465b51a2aabeeae645d06b36564cdccef3e99aadad2ead325bfaa";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/sq/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/sq/thunderbird-153.7.0esr.tar.xz";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "bfa9ba714fd6a8aa4e7b9ddf07288ad071afa680c10f38fa0c3d9da24b6ae320";
+      sha256 = "89da878fd101cc27abdfb63c05adce32fe08420288965f220b91d5f124ec1cc1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/sr/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/sr/thunderbird-153.7.0esr.tar.xz";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "edc8262665e2c46a50a4b8db2aba4ff149625218453dac3ca607eb238003a5e3";
+      sha256 = "184a16b8c5e338b4e308f36547e98fb22f9a83d98be456e0271718dcf84e134f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/sv-SE/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/sv-SE/thunderbird-153.7.0esr.tar.xz";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "bb2cad814a735bfff3631afc49b9e2e70dfbb0541ab48adee73f8d9495b3e2f6";
+      sha256 = "a943747a78096c6217d286f01e0476205e91243371dfe95fdfea436960c712bb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/th/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/th/thunderbird-153.7.0esr.tar.xz";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "50660681a428ddb3ae07dc7de28a671d943cbd6d263b570e1afbb0f55a5a6150";
+      sha256 = "e5e9dbe2f024d169ecc67cfab07e7d6fc0752933f3ea5819ccc203e6b359fd47";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/tr/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/tr/thunderbird-153.7.0esr.tar.xz";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "3c34d5f76bb4ee50216eb34ee3971e701c5622dc90a7398a98468b87b9e98551";
+      sha256 = "c44055d2f2ba48f3b353b5a37e7b8b5078572f6e45de289ebc6ad0fe99c86ffd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/uk/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/uk/thunderbird-153.7.0esr.tar.xz";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "8c4322c134b0fddeeec1c1e448284696fed8384f0306c5a349cc913c42f65b6d";
+      sha256 = "f25d577efb3c47301a41e782775ac97bd3b0116053bb70155bd99ae9fa2ef601";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/uz/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/uz/thunderbird-153.7.0esr.tar.xz";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "1fcf2c23e308e6bb48acbffffc84e78307f47e3c5cbd133c3c663b4c7685e0a7";
+      sha256 = "a501716294a8e075f9395f29923db21122de8c90f6dc86bf7e64b402ca07930b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/vi/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/vi/thunderbird-153.7.0esr.tar.xz";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "b8e08424441d4f886eb46355842be16b3fcebee85cc2c0071381052503a611e1";
+      sha256 = "6c0e039abaeca200a88b5426453786c24bead85b95f459c222597fa042194c89";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/zh-CN/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/zh-CN/thunderbird-153.7.0esr.tar.xz";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "2aac8882f0d50ff5e1455f6712925ef795cadc04f41a19fd7a265a20f27b94f0";
+      sha256 = "06be93d66bfc46b6820944437a203b932e68dd3d7c7af9b0003f491f91524eab";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/zh-TW/thunderbird-153.6.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/linux-x86_64/zh-TW/thunderbird-153.7.0esr.tar.xz";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "779563a8bf5959542c3ec726b8c27e2fcd634d72a560fbbdacc736aa8da0f650";
+      sha256 = "483f3cb32b01afe2d54f1bee15e6ae7903700d75119d5ad8f6252ec6f7632a64";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/af/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/af/Thunderbird%20153.7.0esr.dmg";
       locale = "af";
       arch = "mac";
-      sha256 = "8e50392207b5e00cb05b4cdadbe005b008b644c7d3539f01d6244ae820f0550f";
+      sha256 = "26ad41cade5e87eb81677b39116e0324127c534a26fdefe3324332be2cbbc6b3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/ar/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/ar/Thunderbird%20153.7.0esr.dmg";
       locale = "ar";
       arch = "mac";
-      sha256 = "0f695194bab333c705bba07fe72737578f5d5998d6f416f390a4b72e75003e12";
+      sha256 = "9cf556816336103da3a122fd027d984eef37c5e8958d5c1e422457c3ef49d71e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/ast/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/ast/Thunderbird%20153.7.0esr.dmg";
       locale = "ast";
       arch = "mac";
-      sha256 = "bfe40d22d430ff751e3ce944677d62121de637dffbfd54aea1863626672f38c5";
+      sha256 = "69ea6259607d9749051dc1fc7858f4dfb6684447847a72b05ec869485ff931d6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/be/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/be/Thunderbird%20153.7.0esr.dmg";
       locale = "be";
       arch = "mac";
-      sha256 = "24d243cff776e7300ca46d7ef11c0af4247297a33236ce749db26a42843a8b47";
+      sha256 = "550b06bad4bfddb0f0b7b0d1b7354cb4cb2f762e5cd3e4cc6727c34fa1ab23b8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/bg/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/bg/Thunderbird%20153.7.0esr.dmg";
       locale = "bg";
       arch = "mac";
-      sha256 = "0efe1e2fe05a0f452f4e2dc1315c3fb3186e145f682c93965964892adf7474e2";
+      sha256 = "34b49f26a4217c6e28bc760fc6531ab4378bcd574e8b10f46a4fff6b26ed4be9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/br/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/br/Thunderbird%20153.7.0esr.dmg";
       locale = "br";
       arch = "mac";
-      sha256 = "9cfd7f5676ac8b3b8e8eb0a290f4a9d1f7539c88c3b25ce2aa7edea9bfc2fcae";
+      sha256 = "c5101ea22367d957c68d15fe2b9058c8faa2ea79332cfa1aa5c600dbb829f6d3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/ca/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/ca/Thunderbird%20153.7.0esr.dmg";
       locale = "ca";
       arch = "mac";
-      sha256 = "10566221a5ce5ccee01f58a0c446a2a0704e2d6a01cf9e55e0f77705a45cf74f";
+      sha256 = "02844b6198d1ecf4e08b04c38a46caaf1c871a2c54bdebd1beb0ff3b09f3da1a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/cak/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/cak/Thunderbird%20153.7.0esr.dmg";
       locale = "cak";
       arch = "mac";
-      sha256 = "21b0d78efca23437fdea490de318b6e63d81d6a335fbaf19932b90a83ff1cf8b";
+      sha256 = "e7adfb4b4edb8a3397df5037cb1eb5ec39d0de59a65110eb68ba4069c896b3e8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/cs/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/cs/Thunderbird%20153.7.0esr.dmg";
       locale = "cs";
       arch = "mac";
-      sha256 = "85af7c3ab57466d452d68bfd02e4861fc7e1d24a1b6f9b0a43c93b707379def9";
+      sha256 = "2b684af0f40abd47bd8d238c87df73ca39f7a2f10d9dae4ba3d0034ed0dd3116";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/cy/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/cy/Thunderbird%20153.7.0esr.dmg";
       locale = "cy";
       arch = "mac";
-      sha256 = "eed2565ea906ec7e83439c725546219ab4658d7fcca2151659ee69c667807687";
+      sha256 = "9c2ce1fa6c6a7a431310f064e7b10ea5e0eb8dc7dd573e12a64c8f4d76c5e403";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/da/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/da/Thunderbird%20153.7.0esr.dmg";
       locale = "da";
       arch = "mac";
-      sha256 = "faf6ccc0dbd68ecce93375647a7044fc61e50c087ee12c168a8703b0e51c5bbf";
+      sha256 = "a47c2976f3eaa624f318aac147eb73b161f57d0c89ca8af0f3e6dc1c37b120df";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/de/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/de/Thunderbird%20153.7.0esr.dmg";
       locale = "de";
       arch = "mac";
-      sha256 = "e8f6b6096fb9105ade54317ecaa0166e2509913a95e9a4709f3cf0456d132583";
+      sha256 = "0cb4c9cb7a506a2b69d1e6542e89b57b53b44fb5201b1ef981e51d97b343c3a3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/dsb/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/dsb/Thunderbird%20153.7.0esr.dmg";
       locale = "dsb";
       arch = "mac";
-      sha256 = "4d6e88e7df3586acb486bd33f5493d1aab88eb9c50f4fea53d4f1d12ae088f6a";
+      sha256 = "9d541d2cc2e39de1238241e9ccc701df80088d87cebf730ad74f0714e23e2350";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/el/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/el/Thunderbird%20153.7.0esr.dmg";
       locale = "el";
       arch = "mac";
-      sha256 = "cb3b8f206524d58529b402224b046b61be02656a04a45dec6557ba2fb307dd31";
+      sha256 = "48b68d909a99f6784119947bd2b7bb1b06ec1d1c34eb2ea66b6d65fb1649872b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/en-CA/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/en-CA/Thunderbird%20153.7.0esr.dmg";
       locale = "en-CA";
       arch = "mac";
-      sha256 = "208dd450097dbfc6eab698d5b8e28c818be9af8a2f73fb088b90e3cb1fde8c88";
+      sha256 = "39a2a2baef8f2d56dc8998bb372577e1c676f81c9a47e2d6d182af3373483a96";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/en-GB/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/en-GB/Thunderbird%20153.7.0esr.dmg";
       locale = "en-GB";
       arch = "mac";
-      sha256 = "447d9d2bfec2e622542386bf09ee93047193de93914e72a4e73f3c9f7877f4a1";
+      sha256 = "8cb9dade036392b3f3d58bbf75982fa00de575647000ecc0327888ae5d37fe03";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/en-US/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/en-US/Thunderbird%20153.7.0esr.dmg";
       locale = "en-US";
       arch = "mac";
-      sha256 = "8d203501398f2af085014312c135e674286f58fd8aabd23225ed8ff33fce2d73";
+      sha256 = "4eef4ced6216268fd5301318001e0e9647eccf7a4a5b6544cdf7c571d24a5aa3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/es-AR/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/es-AR/Thunderbird%20153.7.0esr.dmg";
       locale = "es-AR";
       arch = "mac";
-      sha256 = "537b588d945693ab72e57b249debe4f779bf0887e519e6ce445ddf422a5f15c3";
+      sha256 = "852ff66300686769c158962fca272d29e0615910a142a07daca0af4c2676603b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/es-ES/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/es-ES/Thunderbird%20153.7.0esr.dmg";
       locale = "es-ES";
       arch = "mac";
-      sha256 = "724ca67feef62c6da3413282d956d1058816286973b0d15a7f1a0cc58cbb157e";
+      sha256 = "672c93faf0e794e6b48f7d09a023aeed22bacbc24f4f5583044ce64044a473bb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/es-MX/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/es-MX/Thunderbird%20153.7.0esr.dmg";
       locale = "es-MX";
       arch = "mac";
-      sha256 = "dcb23d2859566160de971826817f3e521b2933ad991da760ea92f383029ef425";
+      sha256 = "1f85a198a31788d989400f5b01613ed8ba4dd061145e6e20bff6ce34a66d8b63";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/et/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/et/Thunderbird%20153.7.0esr.dmg";
       locale = "et";
       arch = "mac";
-      sha256 = "69a2751f2dcfc68caa8cbf1b5f1a5ab7bee51df1499e625946372ff29d0b993c";
+      sha256 = "897d4c8839ce9552bf899e1d1da28bcff9f102000021b96ca54fdbc7ebcb7d0d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/eu/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/eu/Thunderbird%20153.7.0esr.dmg";
       locale = "eu";
       arch = "mac";
-      sha256 = "738d5b3f796cfed5134baa7bbf46fd93d038d9395abb082c115f4fb675399d4f";
+      sha256 = "99f1e7a7e79c4341391b24fed5d5079c96f90cd3f8b5f629b802d4ffacf1edd8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/fi/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/fi/Thunderbird%20153.7.0esr.dmg";
       locale = "fi";
       arch = "mac";
-      sha256 = "7120eb65273575fe5fa828a2bf28850272d7f680ad40fe16cbe382e51c0f9e0c";
+      sha256 = "b136d050988ba7e4192ced544141148f0c41a9dc95e7b2911b944e4c239bb8e1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/fr/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/fr/Thunderbird%20153.7.0esr.dmg";
       locale = "fr";
       arch = "mac";
-      sha256 = "6be4fe84357a7698957a56059276c8e37c4837142ee248cb0aaf6906aa536c76";
+      sha256 = "f7efd294e1a962eebadb2bcc9d371ce17f16c953848a6e72df002ca33bf107ab";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/fy-NL/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/fy-NL/Thunderbird%20153.7.0esr.dmg";
       locale = "fy-NL";
       arch = "mac";
-      sha256 = "8f39d0e09fa294e1df85fd4153dbb33424a9650d00110902979cc3ade0f4170e";
+      sha256 = "06dfaa3e5ed0a8dcb6df3a62fa4ba07f6c5ad009941dfa7871a6a3d09d067172";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/ga-IE/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/ga-IE/Thunderbird%20153.7.0esr.dmg";
       locale = "ga-IE";
       arch = "mac";
-      sha256 = "ffc48b3e7f567d8dfc68143cc9505fcf9723cf3fda3a731ce7be82c3a0a3667c";
+      sha256 = "0ffa04ccb8fc1979a48ca7889564e3fec2807987af6460d2a7f52c4a036264ad";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/gd/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/gd/Thunderbird%20153.7.0esr.dmg";
       locale = "gd";
       arch = "mac";
-      sha256 = "790bb1e376eebe6b93687b46e69f3bc7158889c7a0f1fea9c7fcd6be19398fd8";
+      sha256 = "7c38eed611e64d9990099781a0fbe1dd40c2e558f2965f89101d83a294d01bc3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/gl/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/gl/Thunderbird%20153.7.0esr.dmg";
       locale = "gl";
       arch = "mac";
-      sha256 = "1cafb08e19c237649a1d7c97070a8184953f167f8ae5ba9c8298e50b4ef29b4a";
+      sha256 = "a1d9bf68f43860f68ba5eadc76b17dcbb7544ec606a563db51607c1824fd75ad";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/he/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/he/Thunderbird%20153.7.0esr.dmg";
       locale = "he";
       arch = "mac";
-      sha256 = "22de4b515fc2dabc4a246cb4ab8150996639933a407ca147d507bd2cfa03b01f";
+      sha256 = "26002d6c9e31c65d92d327be0f796e8e14ce33b1cbf1c12f92066dc82840c609";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/hr/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/hr/Thunderbird%20153.7.0esr.dmg";
       locale = "hr";
       arch = "mac";
-      sha256 = "99880ee4cfdb300c1e55d8557ffe06b056d7a7a9e6b56dafe8267aba49c6b67f";
+      sha256 = "33f26d5d4ef30ad62c4bb38659926f50399e5e837607481df967355fdad81d76";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/hsb/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/hsb/Thunderbird%20153.7.0esr.dmg";
       locale = "hsb";
       arch = "mac";
-      sha256 = "9c1d1e6718f75e00e58e1c1821521533f3eb026112e4e9e24500c50fbbf4da21";
+      sha256 = "c4828fd9aa23f37bfe0ef5f44c80142c0b6767402a125bb7edb5ecf4f1b23906";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/hu/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/hu/Thunderbird%20153.7.0esr.dmg";
       locale = "hu";
       arch = "mac";
-      sha256 = "c910dd08122a020e04d988acb3bd7a3d67e61602cdf35eae927fbf9aef95e9ee";
+      sha256 = "8163bd737c002a89fdad63d485e86bde11dbf999f68679f841a0cb9826e9a252";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/hy-AM/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/hy-AM/Thunderbird%20153.7.0esr.dmg";
       locale = "hy-AM";
       arch = "mac";
-      sha256 = "f2375cdf0d6dcbd08b888daf4e7062b1303b288eef1f194fbc182535ccd13e46";
+      sha256 = "79e06e277bcd31d8ecec3c616c86f8ffec53ea1a4de8fe27fbba0e5c2f4ca26b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/id/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/id/Thunderbird%20153.7.0esr.dmg";
       locale = "id";
       arch = "mac";
-      sha256 = "f0bd8ecd90aa391ad34bc8ae41393a8e37798b04c4946519671df90c869acc5d";
+      sha256 = "77cec233d1c685fec4dd6e3b80e5ee69e703b0e663fca9fbd550ee949256f53c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/is/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/is/Thunderbird%20153.7.0esr.dmg";
       locale = "is";
       arch = "mac";
-      sha256 = "3bcdb473caa25960c65493d8461a365e88829646fb6727c8471cc208272bb2e3";
+      sha256 = "9227b37abe253ced470e94f5092462e3789006eb6a454556961cc8b0f8c06938";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/it/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/it/Thunderbird%20153.7.0esr.dmg";
       locale = "it";
       arch = "mac";
-      sha256 = "7de1555ea263b7043f30f210053829174e100a1439adb9c53ccbc5dc31fbdec9";
+      sha256 = "3fbe082f3423f3cc43b80d25cb3ab1c2ff3304127ceb32eaf5cad7c3836105a8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/ja-JP-mac/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/ja-JP-mac/Thunderbird%20153.7.0esr.dmg";
       locale = "ja-JP-mac";
       arch = "mac";
-      sha256 = "d3e7dcb3960fc0f16e24edf6b6d89af71b31d373078c13805dcb4c3e35a9670a";
+      sha256 = "3c750999f5e3bf1ac987eaafdb57883f12f05465b96a454b78bdb55e2e2af272";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/ka/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/ka/Thunderbird%20153.7.0esr.dmg";
       locale = "ka";
       arch = "mac";
-      sha256 = "f58bd40b9b39ac1a68a2880c8d9a55535de9389a66828e5c8cff967bf1a8fc94";
+      sha256 = "9a72f80e257def99d7c9fa25a694f00a18e09148c885e27666905143c85796e6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/kab/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/kab/Thunderbird%20153.7.0esr.dmg";
       locale = "kab";
       arch = "mac";
-      sha256 = "bdef91917160e176d1b69d55cd2b176c4aa47b601e7baaf4b29f95dd039f18a2";
+      sha256 = "d64c647d890678c4fdc87366d158ace774540565869b9abcfa341b75f6e74329";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/kk/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/kk/Thunderbird%20153.7.0esr.dmg";
       locale = "kk";
       arch = "mac";
-      sha256 = "0072beb9646268d5065344db02fdaa4a77f3c4cc428cc8af0c37a60e79736a7e";
+      sha256 = "193cb36e1be43a370162348245db7269d21b0eedc5399c89561ca55167538a4a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/ko/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/ko/Thunderbird%20153.7.0esr.dmg";
       locale = "ko";
       arch = "mac";
-      sha256 = "a8e52152aa448d9a1f62dbae5632fb5da97608971337d916481895639f27b63e";
+      sha256 = "cc3d078fa8c42cf059693c91b72f33fad8e6c3505a16c6e91cc9db9d74ba3053";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/lt/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/lt/Thunderbird%20153.7.0esr.dmg";
       locale = "lt";
       arch = "mac";
-      sha256 = "77366ace973d09d9cfe92b04e8a7929226d35eada8d0cd61899437191acdc31d";
+      sha256 = "591c09cdaad7f0f4f796214fef6af38843c28acc0c943255c25854572b84f060";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/lv/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/lv/Thunderbird%20153.7.0esr.dmg";
       locale = "lv";
       arch = "mac";
-      sha256 = "ec05d03a91fa9985255692da6e6f6d581b0113415c186d9d483914535854cbe0";
+      sha256 = "eccffc1ae71d7df7a4c3892e28f61b5d952af44e070d1b8c4306be2bc940bb27";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/ms/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/ms/Thunderbird%20153.7.0esr.dmg";
       locale = "ms";
       arch = "mac";
-      sha256 = "0c0d71151a7c713697c39d4a358fedadc9ba32e010b56de70ab7e92bcfb91185";
+      sha256 = "0628697e3899997fe74fab2db4dd5571ec710aed0bbfd7626bd57cd63e2519df";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/nb-NO/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/nb-NO/Thunderbird%20153.7.0esr.dmg";
       locale = "nb-NO";
       arch = "mac";
-      sha256 = "d5a5354edaa574f7c599df45926042b58a0f461b59157b4887c6f699fcd92e5e";
+      sha256 = "d6551dd8b09f0bba80150c6912a017f51234ceb30b0ff1f62b2a95d34d76b0e1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/nl/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/nl/Thunderbird%20153.7.0esr.dmg";
       locale = "nl";
       arch = "mac";
-      sha256 = "742583e21419a385b7d2e47ec00e97edc7356d66f138b5d0c06905f6cb3f2b20";
+      sha256 = "27ad2adf413b324ab27c8278b7840784e92dcbccc59a3acea16809bd1286c235";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/nn-NO/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/nn-NO/Thunderbird%20153.7.0esr.dmg";
       locale = "nn-NO";
       arch = "mac";
-      sha256 = "c35eef8f067de9a07fbe0ebb5b0ab2ff6d518687ce0fe24c368b3477e607fcc1";
+      sha256 = "6ff360b2dcbcc0765b84d568ffda4628f503487daa43b5367d7aee6d0ade191c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/pa-IN/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/pa-IN/Thunderbird%20153.7.0esr.dmg";
       locale = "pa-IN";
       arch = "mac";
-      sha256 = "9b78c7a723941c77608474e040cad5d1c18425d267a2ae6d775c213a1c7b1f1b";
+      sha256 = "72479f9b4f741c19fda7c08b1fa0e7d0c96fbdf97280378e7e5b5a05b5edeab9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/pl/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/pl/Thunderbird%20153.7.0esr.dmg";
       locale = "pl";
       arch = "mac";
-      sha256 = "39cb6c6e34941f92c9b3eddcb39e8372c289b4a47ceac6466455f0166eff6348";
+      sha256 = "4a068d41e206db45a13beb7aa03308e734fd0990bd2fd8a9d81aea3c62bbcdf1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/pt-BR/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/pt-BR/Thunderbird%20153.7.0esr.dmg";
       locale = "pt-BR";
       arch = "mac";
-      sha256 = "4e847d28ce8c9a5266841d3c22cf1e216b67c528e7d3bc9e5cdc4f4d8125b435";
+      sha256 = "24389af08555740097032a2fe0879574db5de3a4eea4b68953b26a8a54ea1cab";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/pt-PT/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/pt-PT/Thunderbird%20153.7.0esr.dmg";
       locale = "pt-PT";
       arch = "mac";
-      sha256 = "6d19df899b5789d956b416d661f17217d2a4d5b516545cae21c6b54c2911a319";
+      sha256 = "b2bfb7d98767af7fb963da8bf0abff14396885d1659653a6768a5ec381ee0081";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/rm/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/rm/Thunderbird%20153.7.0esr.dmg";
       locale = "rm";
       arch = "mac";
-      sha256 = "33120511ca547aee10dda3fc09ddca2c5d3a4e278b0134d7d6b4cfa69236c124";
+      sha256 = "b025843ea171f8738d302065f2011dcd6ed1eb8d6bf839942be8a26b40e3895a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/ro/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/ro/Thunderbird%20153.7.0esr.dmg";
       locale = "ro";
       arch = "mac";
-      sha256 = "711667a26d4911aab162b4e56f0deb758c0edcdb1a09e497eb69e1c456ae2141";
+      sha256 = "b7453b3aa33589b9387daf57f7649783d8f01dbefb1f7a42d53843ad7391175a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/ru/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/ru/Thunderbird%20153.7.0esr.dmg";
       locale = "ru";
       arch = "mac";
-      sha256 = "a738ee4d12ecca5e39437646e29680847eccf2cbca89508c7469aa6da7321097";
+      sha256 = "7a11df494b9d5d51cd3e39f59cf1bf166e11f95a954a0f65a5a1dc8b71de49ac";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/sk/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/sk/Thunderbird%20153.7.0esr.dmg";
       locale = "sk";
       arch = "mac";
-      sha256 = "e09dfce9317ed14bfe4ad6d649e4987d067cd1aef78f087f70d724e059d818af";
+      sha256 = "2c824e22b14476665424c5809abe89aaa8cd1396ebd13be9326a548eb4cea5b4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/sl/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/sl/Thunderbird%20153.7.0esr.dmg";
       locale = "sl";
       arch = "mac";
-      sha256 = "0674ef3b060c6fda7386e90700f21a21032136fb28ddc751cfea13bebbe8392e";
+      sha256 = "050dd4ec0c1c223e8a25448f45cb14d5411ad83f28461d65b393a894a70641f4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/sq/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/sq/Thunderbird%20153.7.0esr.dmg";
       locale = "sq";
       arch = "mac";
-      sha256 = "ebde12ec7cafb430795fb0c67a59093bc37e01a47c3d045cf813ad1bb38e7b15";
+      sha256 = "d7d151048cefcbd69a4fbe75847dc5d92bccc7ba89b3dd9a124fb633b52a4827";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/sr/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/sr/Thunderbird%20153.7.0esr.dmg";
       locale = "sr";
       arch = "mac";
-      sha256 = "5881690dd844c266ce1bd113af9feeeeb1df7392f05b51b5c7855a32e72d57f5";
+      sha256 = "18f4a21ebff90baa461f778cc8b840c5a5811a93c952d298730544a5ef30b977";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/sv-SE/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/sv-SE/Thunderbird%20153.7.0esr.dmg";
       locale = "sv-SE";
       arch = "mac";
-      sha256 = "69e256d12dd16ba0c03acdfaa6c034ebdca1a68b3a664c1118f7745e92813473";
+      sha256 = "68d220dbef6e4f7208437af10197d052fc9154bf8ad425bdd8c97d67d563daa5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/th/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/th/Thunderbird%20153.7.0esr.dmg";
       locale = "th";
       arch = "mac";
-      sha256 = "b33f6034677371ffd1179120f1c25b24a177e0ed75811210c00be9e0df305a35";
+      sha256 = "4d7a6cf14f6d31499d7a4302f6fa3605b739d6772c981f13724ffdeb4dc1b744";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/tr/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/tr/Thunderbird%20153.7.0esr.dmg";
       locale = "tr";
       arch = "mac";
-      sha256 = "c42b0d81752c7cd100e9dd60893cced4f058ae55a7eda9b74d4e86af3838cc20";
+      sha256 = "5db434b31affb691b3d24101efde5457b4033f86faf99f06689a50ca0de0b44f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/uk/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/uk/Thunderbird%20153.7.0esr.dmg";
       locale = "uk";
       arch = "mac";
-      sha256 = "a7623fd146d5a28a51ce335a0f973f767a5033114f17cde73db404f156001500";
+      sha256 = "765027cf4a46d0661df11e1312f846152df185eaa41279a6f1729f76ddcfca7b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/uz/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/uz/Thunderbird%20153.7.0esr.dmg";
       locale = "uz";
       arch = "mac";
-      sha256 = "d588db06a00d463167aad8f9aabed076ba3e0833ae7adfc8f9f14045f494f948";
+      sha256 = "7db4ef516255d819421c01a6c39290077c5f369c7bf424244900c3db5fb78fbe";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/vi/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/vi/Thunderbird%20153.7.0esr.dmg";
       locale = "vi";
       arch = "mac";
-      sha256 = "35c2a8b29b656a62a348d1d862dab5be8b17a565951633fbc6fff8da4fb430db";
+      sha256 = "489ee24bc58b9518cae1b2c8cd62be437a83d331462782d49c3b22c1adec38de";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/zh-CN/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/zh-CN/Thunderbird%20153.7.0esr.dmg";
       locale = "zh-CN";
       arch = "mac";
-      sha256 = "381bd968b59f296823e4f7781d3262bc480afae9e5105e3edf9ff0b2054e0651";
+      sha256 = "64af9bc97756a3630f4794bc94e8003705928750630cf2bd0623c7af97d7af61";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/zh-TW/Thunderbird%20153.6.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.7.0esr/mac/zh-TW/Thunderbird%20153.7.0esr.dmg";
       locale = "zh-TW";
       arch = "mac";
-      sha256 = "cdd3d90f993f33428eff43b9d75364271349d3dc3bd46be8af3b32ae8d4918c7";
+      sha256 = "06352e6b5fc7d323faf888e6dcb28082460ae2af83630d6d919f1f86db8b7072";
     }
   ];
 }

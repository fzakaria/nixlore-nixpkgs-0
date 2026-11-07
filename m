From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] thunderbird-esr-bin-unwrapped: 153.5.0esr -> 153.6.0esr
Date: Sat, 07 Nov 2026 17:47:21 +0000
Message-ID: <584605.patch.b24b1b24de08@nixpkgs.nixlore.dev>
In-Reply-To: <584605@nixpkgs.nixlore.dev>
References: <584605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584605/commits/b24b1b24de08b5fb8529b05dc1467ecb43ab7aa1
X-GitHub-Login: HotelLima521
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4d02e9b24ad9cf4d80e7b7b1d489c16771d05cec)
---
 .../thunderbird-bin/release_esr_sources.nix   | 530 +++++++++---------
 1 file changed, 265 insertions(+), 265 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix
index 6966e88a8a6a..245e67d0eb0d 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix
@@ -1,797 +1,797 @@
 {
-  version = "153.5.0esr";
+  version = "153.6.0esr";
   sources = [
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/af/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/af/thunderbird-153.6.0esr.tar.xz";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "c177a379447df9790984391d7ae075c6243d68e127de37aa4f7be88eda92ce30";
+      sha256 = "59f91c685cf1aca31ca54faa9a54ea328fc4c396349efca21dca95c4312e5d8f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/ar/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/ar/thunderbird-153.6.0esr.tar.xz";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "298f265da4522a8fe73de63193af77fec996171422d0c0f7b4c561344b042aea";
+      sha256 = "07b38e17cc0899f5c38bcacf284ea097191ba705924aaa654eba8dfe08cfb73c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/ast/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/ast/thunderbird-153.6.0esr.tar.xz";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "c26d6554d1b13398daa343b41f8c42532d47118d4200053fa5adad8dcbe8834c";
+      sha256 = "2805aa350dad656d44d4c2a867558edfc74c6a11bffe8794475c194e90a7ef1f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/be/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/be/thunderbird-153.6.0esr.tar.xz";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "39d02136cf99babca04bde5104c407f58a5851ae0e75c9c98ee7d501e26ff510";
+      sha256 = "522aa13becde3ef120b15228efd27d9938edde96237bce508b22b975c5ee93d7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/bg/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/bg/thunderbird-153.6.0esr.tar.xz";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "94a31fc0ff416a7760b78c5a333fb09655106d68e11a582ac84d27df8fe58efc";
+      sha256 = "44229e050b41e27254cd4b47918f2e5d203cfdabbf577b788499775831ab5904";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/br/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/br/thunderbird-153.6.0esr.tar.xz";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "8ecefa37b7f536177e011cd88e0eedc9fdab1dfb106b748d35e4bba6836ce235";
+      sha256 = "827e8579b5c986714aa868294a45a958d814f7312c622220e01c81c3c390e838";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/ca/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/ca/thunderbird-153.6.0esr.tar.xz";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "b6be44f9c451148cf261d72d1d4c4b6e55a7da82a50b48867961bc9919c12f59";
+      sha256 = "e1919034aecea1dda13738ea3cb6e9ebcda0f56468934c83758aa3259cfb1de7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/cak/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/cak/thunderbird-153.6.0esr.tar.xz";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "287adbefeef288fabe55ce62805c856c5b7051be770891b9063ef44d4f7a2801";
+      sha256 = "a30cb039c9a16177a8231233559ff6a85a1fb7bca80378e401203a2862b3053b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/cs/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/cs/thunderbird-153.6.0esr.tar.xz";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "479e93b38f3f222eda4c076cc46c16aed9e5b68f6bd79added5ca5f64d61ab14";
+      sha256 = "e2810b807400979dc4774d88e513136c371c4f2346a85f3adfa4cf0f99ff5461";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/cy/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/cy/thunderbird-153.6.0esr.tar.xz";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "cad9cbc8cde30aa1097d6c2017e5d2d8f2272b07ad30c7cffe6e72039b7ed6db";
+      sha256 = "a233f719db4ba6952bf1b6420106dbf164d295f0abe9c2015d91ce020adb2dd0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/da/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/da/thunderbird-153.6.0esr.tar.xz";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "e63247c580f9a98fc55d0dcc937ae4b729734319324f9efae67ed8efb539544d";
+      sha256 = "0d00cf4040ebbef71b6478ee99c7617f3682f500116a32775b0115fd4205d4b8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/de/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/de/thunderbird-153.6.0esr.tar.xz";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "12db92990967330fdd68f12905d239ea522a7d5aa36bfefb439792cd7fd88bbb";
+      sha256 = "703e66ffeb1c652434a5d4b18e5519c40785548699180fc1e64a2bcd7107b8f5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/dsb/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/dsb/thunderbird-153.6.0esr.tar.xz";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "7f34d6e3880c845f77c5d17c54fd49daddc73c2985564fe295a519a6ba5a1c65";
+      sha256 = "7815d8c79df66fd66edd995981b634198cd906b70246f26cf8d4cfa6b85916a5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/el/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/el/thunderbird-153.6.0esr.tar.xz";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "abea4e661645dc14191c9ceb607dd438a43d3b00c3afb9e5f8d40bc7684600b7";
+      sha256 = "b9d801f600b597e6cd34393cb25ffa99930489e37a5bb291786fa47c912ae37d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/en-CA/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/en-CA/thunderbird-153.6.0esr.tar.xz";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "159b49464e82647bc9245dbbd958c0e41860184c8bc8f5b5f6771c74e3f9166d";
+      sha256 = "6f76438bc9c6d9029fe35e00595217e3dd24f31b81ec2942a136bd0d031e20ff";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/en-GB/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/en-GB/thunderbird-153.6.0esr.tar.xz";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "03d28525fba1054bd021667e2b9e2af3ce4829b591683e7ae51e1c5cd1e0bcec";
+      sha256 = "054f82e60346380aefd58608c5b39f6c9d50432144be0cb189c52328faa140a0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/en-US/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/en-US/thunderbird-153.6.0esr.tar.xz";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "e99ca8c8f6cbf0d2f1d0126ea5514d3e7a4d1bd67e4393077f3be6517a997566";
+      sha256 = "b615e9996150d64e2d520981d0088dd5d45f375bc0f153d53a682ffbac2d08f3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/es-AR/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/es-AR/thunderbird-153.6.0esr.tar.xz";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "411e096ea0cc38f3fd5c6edb6905fb18090fc4f7e47e59fbbe6d6fbaa09b6e47";
+      sha256 = "f26672124b5b175ba46de66ab0bb948b15a6b5edaaf6aa37421231af65cbac28";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/es-ES/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/es-ES/thunderbird-153.6.0esr.tar.xz";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "e459ba416e81f7f3b91a3d447fc219e37c5d79f2125b00d404a2fa1b89c3a9a2";
+      sha256 = "4847d974ed3cc0114e48493ce69bb1399170b650efdc432cfef87179ffe83274";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/es-MX/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/es-MX/thunderbird-153.6.0esr.tar.xz";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "fa428d4537e2d2653c39c034a30fedc77cd8ae16ae1093ac40db2226c9caa417";
+      sha256 = "7c8394629ff277a1a33ada1ba31b6761e958998793d7d865195a362fc1f7955a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/et/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/et/thunderbird-153.6.0esr.tar.xz";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "76090f7e67e11b16bc7ff22cfaa87fa89842b82a9d2df77a5b9bd2876c4879aa";
+      sha256 = "abf6ff3d66e0abc6d4e967dd08a6940c0cbd1d7975d5c84f37842907e957853f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/eu/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/eu/thunderbird-153.6.0esr.tar.xz";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "2996da349e6c3517b4a89e09bed6dd92ebb4877cd47efddef64d6cf691c67c14";
+      sha256 = "6d8c458416652decbc8bac7918119522fe88dd9b2c8cc4d1afb5486330b605f6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/fi/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/fi/thunderbird-153.6.0esr.tar.xz";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "82466958f7e7c7a5f7397562db02ec3507c960d29daf2aea19f85fe330723d38";
+      sha256 = "f11f1fe00ae3f069bc94f4d0528c8f201c699528ac48dbf578688db15e016159";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/fr/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/fr/thunderbird-153.6.0esr.tar.xz";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "7e8c047bc7f02f89f1ef92e3fc23bb426d2d1ea3e69fa973e332fc4aca849386";
+      sha256 = "956780581647ca49466046afc693ed06b305ba3871abbe75bceae0874da60c93";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/fy-NL/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/fy-NL/thunderbird-153.6.0esr.tar.xz";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "59dc225ce11d551f5fe9a87ad00705c07edcb0635d6c77d4ab9eab90bb9e7ed0";
+      sha256 = "e82e3aba183bad0be40c736df3859484162828854a97ca57eafaee2880cf663b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/ga-IE/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/ga-IE/thunderbird-153.6.0esr.tar.xz";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "92e15c5c0e3a7ebbfe8022b7b0097bfb4cca8b63039e4570e78448cbce4d4b9e";
+      sha256 = "3a91d44e390cf1ee83a3a78ecef6b5372eb01ace3e0546418c26e617c9f2e519";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/gd/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/gd/thunderbird-153.6.0esr.tar.xz";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "dbf8b4ce57b7c64f1e772e2182f4a8d3acb6bd5b331f0b2c7c252160b574d164";
+      sha256 = "d80faa4822bebf37b50b3bc7a98432c1cdee3c979ecab2cb69a2800bbc40b869";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/gl/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/gl/thunderbird-153.6.0esr.tar.xz";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "b9c2d82146088e6b2af4690d79c9988d2990ad0e932808aa28d209f3b3198ad2";
+      sha256 = "4454140641dd7f9f9530cb76958abf3021811677215a8d901b1fd49a6e1dcdb5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/he/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/he/thunderbird-153.6.0esr.tar.xz";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "12a4ab3eb4dc3f6b1d40aa64b8827c6a6e30a85242a2475aceb4fb6d16202644";
+      sha256 = "bc64dd10f730660b6b8f33ed956d52b8d2c3dc3fdbc94eb339a1d77da3cacbb4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/hr/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/hr/thunderbird-153.6.0esr.tar.xz";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "801837dfa92c0b41832b56059ba2667978d91842356fbd703f14c4da90bd80af";
+      sha256 = "f13d235861239a1645f8b2b9becac13cd153138385f1b0307cfe7db5764a3cd6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/hsb/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/hsb/thunderbird-153.6.0esr.tar.xz";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "7703c656e735a47bcf35ff7b9623833bcc5a5727f8b60965c87fb6df64be1610";
+      sha256 = "435cc329345fd8186a0f1f536ba84cd93cbb3d478970523d588f7ab0aeaccbfd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/hu/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/hu/thunderbird-153.6.0esr.tar.xz";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "d9a29f16ed7b12aebc338dec35c8e1dc4d50c5f6ddb5184b5427242948882787";
+      sha256 = "87045dc2d1df05f18be2299a1fab5769bf38292b218f7928df465401d5d102cf";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/hy-AM/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/hy-AM/thunderbird-153.6.0esr.tar.xz";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "3ca6b2a9690626420338081fb1e9654b42cd47b714df7116e0cb84d56c529841";
+      sha256 = "36d387adb45566c92fd7f20023e64ada44485126d7b430e225a30ef34badc716";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/id/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/id/thunderbird-153.6.0esr.tar.xz";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "151c6dc19962544c259887400003d73444cd852ee4cabe6238f1cc6f53728ff0";
+      sha256 = "6f8a83104f284fe8057fef974b2043334da9fa3ac5289ceab859c3891fb8b0c7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/is/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/is/thunderbird-153.6.0esr.tar.xz";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "8290e445e244fbab9ab9e3dc9f69dfc19c95057f9fb513976aa8d200dc7b5981";
+      sha256 = "ace40b85eeaa4bb33ee290eb16efc78f865243c98e3d53d01c01494968fd085d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/it/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/it/thunderbird-153.6.0esr.tar.xz";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "39d967d0ebcda5253776f6ea6a582224a6b1f4c90f92bb16c3355e51829fb847";
+      sha256 = "c122c6cdb0c2a4d08d3b3d15f2401daaa854992cf6637abb6f372482ae559b46";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/ja/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/ja/thunderbird-153.6.0esr.tar.xz";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "cc54e5a3cc4c633194842ee2de0c2fd9007c18b56d13f4cd3a12d6d4df1a6936";
+      sha256 = "78c2a8f4c57d0d97e04e4cca274f7308a8fb7218f1e654cabdbce06a52d060a9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/ka/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/ka/thunderbird-153.6.0esr.tar.xz";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "9477054107d23934aadae57b72b1e3cf2720eaf21ae844c87070a7837f5daa72";
+      sha256 = "477e4552e6c76a024cd5586aed2f356db6da75c6f1ad7ef9ca5f7b3aeda97df7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/kab/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/kab/thunderbird-153.6.0esr.tar.xz";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "f8592948b042b58c246b87bca0b8be0fc6b096c8d2c0172dfc85af84f0fc607e";
+      sha256 = "6eb44577a56ed74373086995f8c71b7fd08ae4137889cbae80ff23d91cd8756d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/kk/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/kk/thunderbird-153.6.0esr.tar.xz";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "b7ee77ad74e655461275726355ac30ffa17f369ec58796df72983dd174b65989";
+      sha256 = "c1aacf8db6405eab750b48cb27a1d461556f2c6bcf8ab8c01088f6fb4a9d1a7b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/ko/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/ko/thunderbird-153.6.0esr.tar.xz";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "bf6e16355e60371d2559d6e46c8e9350cbc1e301e85086e9079183caeea2091e";
+      sha256 = "a9c114f45dcb27277c757206d2fad8e11f33d67e89f44c4d69568615ca009d41";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/lt/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/lt/thunderbird-153.6.0esr.tar.xz";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "ea4761bd1911dccf025bf73bc48b4e2d09a5d029b16a9f59cb77837cea43579a";
+      sha256 = "02d21f55cffb3c85aa9ffbc3690808588f90259ef8f36a6ccf2e7829c39ec342";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/lv/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/lv/thunderbird-153.6.0esr.tar.xz";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "338679014a5fd90944b20f606e6c69a61081c43a8a6f82114be782e592dab73f";
+      sha256 = "1ad8791549b6169db5dfa037bb4dff1006cd818042164fa0f612b2c65b2881c0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/ms/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/ms/thunderbird-153.6.0esr.tar.xz";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "6d3f1f38f00f501f663c8991081ae2b607d69bbde13550790dc628fb36de0df1";
+      sha256 = "af6609636ceae99ae77892f7564268279e84436f37700044c5388e1e8195a299";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/nb-NO/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/nb-NO/thunderbird-153.6.0esr.tar.xz";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "c557b826c6091535f9b7c4bc1ca1b43defd3aadc6b732b2c4ad4f79459f6b959";
+      sha256 = "bd40a1b2d9cb4e7d5e25e5a44e974537aaba738489886f5639334cbfbb82bc14";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/nl/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/nl/thunderbird-153.6.0esr.tar.xz";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "cfacbc48f3f1afae7ec30e954fd8c85a157731e32d1d00e42cd4fe538687350b";
+      sha256 = "bbe516f9b4c92d6ebe6eebcc1d43f17a497cfde36ec6ae6cbbe9e83c046374b6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/nn-NO/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/nn-NO/thunderbird-153.6.0esr.tar.xz";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "e764232a968b06e79bbbe59ca8c88e9b26a7aa8730af062ac44b48887ad17582";
+      sha256 = "e5c007d0a66c2ac847600214849c3c2c56f8ebac95a72802dccc9d6f01dcc8ca";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/pa-IN/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/pa-IN/thunderbird-153.6.0esr.tar.xz";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "71ac830b47e90bb972a6ad1143dc48522bb732cd6e747d77ed746b6cc899dab0";
+      sha256 = "2fd0aab3354c9299531eaf3ff7373b222199734d9574d46667d6f03a68c166f6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/pl/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/pl/thunderbird-153.6.0esr.tar.xz";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "7e209238caddd8ca7ef381dc7d82b5ca68dd28c36e2c58b1c871b83f152933fb";
+      sha256 = "fc83f8055bebad0d316c1a4193b7654a4dc673a57a0dc069d5fa5092b13f6ab6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/pt-BR/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/pt-BR/thunderbird-153.6.0esr.tar.xz";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "f36de779b565d138862a2ca183e20b423b2a406899f102a51d650e5e449b2724";
+      sha256 = "6fe5e5085ae03e7ae59ea6fd2c68338da7a2650cd3bafd3d86cbb2d9ae2421bd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/pt-PT/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/pt-PT/thunderbird-153.6.0esr.tar.xz";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "e23c9654758d17e8b5254c55276d80051695dc18b18a9a6aed322161f62503c7";
+      sha256 = "f0f66897d3305fb6783207e83ab1a13b07dbaa044282a7520659931f4d41ef05";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/rm/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/rm/thunderbird-153.6.0esr.tar.xz";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "3175fd690afa401d4cf39ebf2a8ad7c114b77d09b4319b1bb0fbd731a6ebfc5f";
+      sha256 = "6835fb8b70bbc4bfb6d092235207dbe073950e28889e36e7fd7b2a0324d54b84";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/ro/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/ro/thunderbird-153.6.0esr.tar.xz";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "ff67a2bcbab509fce8a18ac5f47c750239526b2bae75cf36181dfb416fa79300";
+      sha256 = "75bbc6c094e7816ab005fd17f2247d604114d8e3edb3608c29635a6018be4ca4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/ru/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/ru/thunderbird-153.6.0esr.tar.xz";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "c85a07b41de777dbd400103063e0380e7b4bd26761d700b0e6831940901f21e2";
+      sha256 = "36e38a8d7e10e738c1a0d9b13ac8e1003d7fbd97b50ffd996c526e23f317ce2c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/sk/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/sk/thunderbird-153.6.0esr.tar.xz";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "53d64edc7cf151140373e1d6c2cd49326205d50a38954ece42d5baec7393a90a";
+      sha256 = "2ca14b960ebee03b53d51128bb1fb66bd9b359c2a05c8930521a11d33b467b88";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/sl/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/sl/thunderbird-153.6.0esr.tar.xz";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "eb0b5543415de27fc61f409d1a5938b53a95d2cb28e8bece33e041c67b82d59b";
+      sha256 = "9f7a1aca3b48c9e81206705c360afe6a150d71eb79626ff6552c3a8dc8f5e82c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/sq/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/sq/thunderbird-153.6.0esr.tar.xz";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "b982b2ccf8c91c9cb80757337c3e6ab1307be306a9db885153371d7662c3bc9f";
+      sha256 = "bfa9ba714fd6a8aa4e7b9ddf07288ad071afa680c10f38fa0c3d9da24b6ae320";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/sr/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/sr/thunderbird-153.6.0esr.tar.xz";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "e870081a176507da0a4085c5b48661f2536a7c2be1577194cae28bf638f7d437";
+      sha256 = "edc8262665e2c46a50a4b8db2aba4ff149625218453dac3ca607eb238003a5e3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/sv-SE/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/sv-SE/thunderbird-153.6.0esr.tar.xz";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "0aefc05ad10a9353dc98c35f776258c13be0b0ab2cd09410f6753f9a87e8ff1f";
+      sha256 = "bb2cad814a735bfff3631afc49b9e2e70dfbb0541ab48adee73f8d9495b3e2f6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/th/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/th/thunderbird-153.6.0esr.tar.xz";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "735c9aa1b1eddd027dcf00b5180f1d0de6f2fa540077084972d3aba109e0a859";
+      sha256 = "50660681a428ddb3ae07dc7de28a671d943cbd6d263b570e1afbb0f55a5a6150";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/tr/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/tr/thunderbird-153.6.0esr.tar.xz";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "e53598207362c0c3a4b0856618f855575d5c6880ce6931daefb792f2bac4200c";
+      sha256 = "3c34d5f76bb4ee50216eb34ee3971e701c5622dc90a7398a98468b87b9e98551";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/uk/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/uk/thunderbird-153.6.0esr.tar.xz";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "156bfab7bb8976f94a52ef3d8b94903a19f0c9ce327318c58683ea2d60bac6d8";
+      sha256 = "8c4322c134b0fddeeec1c1e448284696fed8384f0306c5a349cc913c42f65b6d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/uz/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/uz/thunderbird-153.6.0esr.tar.xz";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "89383f0d445cd0c073082a51995e41dddeded7194677ce13e0021c0b96e2197f";
+      sha256 = "1fcf2c23e308e6bb48acbffffc84e78307f47e3c5cbd133c3c663b4c7685e0a7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/vi/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/vi/thunderbird-153.6.0esr.tar.xz";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "8c03f584079b753d892696c39c24076f373b3bf6d553038b25c2d362845714f9";
+      sha256 = "b8e08424441d4f886eb46355842be16b3fcebee85cc2c0071381052503a611e1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/zh-CN/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/zh-CN/thunderbird-153.6.0esr.tar.xz";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "c4cedc0bc0ddd83200e8f8fb5c7773e891fa6d5c287f9e54ea3b34ac1d27ba30";
+      sha256 = "2aac8882f0d50ff5e1455f6712925ef795cadc04f41a19fd7a265a20f27b94f0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/linux-x86_64/zh-TW/thunderbird-153.5.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/linux-x86_64/zh-TW/thunderbird-153.6.0esr.tar.xz";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "93f27ca8f4691dfce192073891a73383c0188053a7533b820ec8affc905d9914";
+      sha256 = "779563a8bf5959542c3ec726b8c27e2fcd634d72a560fbbdacc736aa8da0f650";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/af/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/af/Thunderbird%20153.6.0esr.dmg";
       locale = "af";
       arch = "mac";
-      sha256 = "a80d38b44fd986fe3c3d1d657ed3fced51b07a927815b5caa9939b4a3cafda44";
+      sha256 = "8e50392207b5e00cb05b4cdadbe005b008b644c7d3539f01d6244ae820f0550f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/ar/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/ar/Thunderbird%20153.6.0esr.dmg";
       locale = "ar";
       arch = "mac";
-      sha256 = "2be1bc7ddd7d32ef743a9fa9b5d1aa640f06866993d8795fe5f27014dbcc9576";
+      sha256 = "0f695194bab333c705bba07fe72737578f5d5998d6f416f390a4b72e75003e12";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/ast/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/ast/Thunderbird%20153.6.0esr.dmg";
       locale = "ast";
       arch = "mac";
-      sha256 = "589dce55d328b6468dc060efdf690f9f152ae4b54d5f1f6a574086dc90199bc6";
+      sha256 = "bfe40d22d430ff751e3ce944677d62121de637dffbfd54aea1863626672f38c5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/be/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/be/Thunderbird%20153.6.0esr.dmg";
       locale = "be";
       arch = "mac";
-      sha256 = "4045344d2d2e38eb906254683849a68fb5d32cceaae27ce1f83e037a9a9c4d44";
+      sha256 = "24d243cff776e7300ca46d7ef11c0af4247297a33236ce749db26a42843a8b47";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/bg/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/bg/Thunderbird%20153.6.0esr.dmg";
       locale = "bg";
       arch = "mac";
-      sha256 = "5746e46377676811e25daab6defeead8aa6fe4a29a6b4a8777b88de7f9990281";
+      sha256 = "0efe1e2fe05a0f452f4e2dc1315c3fb3186e145f682c93965964892adf7474e2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/br/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/br/Thunderbird%20153.6.0esr.dmg";
       locale = "br";
       arch = "mac";
-      sha256 = "f8aab00fb9a24f71206212b356e33d75b365694b91626a7a0abea392e32da01a";
+      sha256 = "9cfd7f5676ac8b3b8e8eb0a290f4a9d1f7539c88c3b25ce2aa7edea9bfc2fcae";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/ca/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/ca/Thunderbird%20153.6.0esr.dmg";
       locale = "ca";
       arch = "mac";
-      sha256 = "a4fd2ed4ba41d7d0d07c27bde988876bb8ff4df8aaf3d161bf8427af04752020";
+      sha256 = "10566221a5ce5ccee01f58a0c446a2a0704e2d6a01cf9e55e0f77705a45cf74f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/cak/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/cak/Thunderbird%20153.6.0esr.dmg";
       locale = "cak";
       arch = "mac";
-      sha256 = "1262b6bfb536fa054a92afad2008121165a4b2a55d39984e8711654c1a3d1935";
+      sha256 = "21b0d78efca23437fdea490de318b6e63d81d6a335fbaf19932b90a83ff1cf8b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/cs/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/cs/Thunderbird%20153.6.0esr.dmg";
       locale = "cs";
       arch = "mac";
-      sha256 = "e935063415c55bed347f33e59bd8ef059f5adc0a739450694f0682561a737af2";
+      sha256 = "85af7c3ab57466d452d68bfd02e4861fc7e1d24a1b6f9b0a43c93b707379def9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/cy/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/cy/Thunderbird%20153.6.0esr.dmg";
       locale = "cy";
       arch = "mac";
-      sha256 = "85d9fbc37d5e55fe25409a64cf559d64c24c9fafe76eb581091f28bfb84a3906";
+      sha256 = "eed2565ea906ec7e83439c725546219ab4658d7fcca2151659ee69c667807687";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/da/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/da/Thunderbird%20153.6.0esr.dmg";
       locale = "da";
       arch = "mac";
-      sha256 = "b4a9d6a958391aac96c296fc99d4fd83b9f752e4fa3764742152f2deccaf47fe";
+      sha256 = "faf6ccc0dbd68ecce93375647a7044fc61e50c087ee12c168a8703b0e51c5bbf";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/de/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/de/Thunderbird%20153.6.0esr.dmg";
       locale = "de";
       arch = "mac";
-      sha256 = "b0f37f0e8c6c29989c070e0a2c5cc45c1da0580c681a0ceb8f76438f731454be";
+      sha256 = "e8f6b6096fb9105ade54317ecaa0166e2509913a95e9a4709f3cf0456d132583";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/dsb/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/dsb/Thunderbird%20153.6.0esr.dmg";
       locale = "dsb";
       arch = "mac";
-      sha256 = "cedbab9d0aa7b136e802d7aebb2fb93090c78e43f8d51264d2d79dbfd20257f4";
+      sha256 = "4d6e88e7df3586acb486bd33f5493d1aab88eb9c50f4fea53d4f1d12ae088f6a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/el/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/el/Thunderbird%20153.6.0esr.dmg";
       locale = "el";
       arch = "mac";
-      sha256 = "b9ed0ac176575523517bbd1b3162602d590d3d5675dfdc93eafcf34e3562f124";
+      sha256 = "cb3b8f206524d58529b402224b046b61be02656a04a45dec6557ba2fb307dd31";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/en-CA/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/en-CA/Thunderbird%20153.6.0esr.dmg";
       locale = "en-CA";
       arch = "mac";
-      sha256 = "a59e4c1ec46145062606cb554e7ebaf36450efaad4c298f83c466c7943b9434f";
+      sha256 = "208dd450097dbfc6eab698d5b8e28c818be9af8a2f73fb088b90e3cb1fde8c88";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/en-GB/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/en-GB/Thunderbird%20153.6.0esr.dmg";
       locale = "en-GB";
       arch = "mac";
-      sha256 = "83514b512bcb64c3d2d681e4f1a80be063ecf1468bdcf210237d670d3fded167";
+      sha256 = "447d9d2bfec2e622542386bf09ee93047193de93914e72a4e73f3c9f7877f4a1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/en-US/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/en-US/Thunderbird%20153.6.0esr.dmg";
       locale = "en-US";
       arch = "mac";
-      sha256 = "3c6673d4cd01e97df7824a4c4701f1f51ec00c5532b7b83a4e8aa9e40f3b65a8";
+      sha256 = "8d203501398f2af085014312c135e674286f58fd8aabd23225ed8ff33fce2d73";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/es-AR/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/es-AR/Thunderbird%20153.6.0esr.dmg";
       locale = "es-AR";
       arch = "mac";
-      sha256 = "c104624eb5323d255ce2e33670d8c8778214edf9bf529f6ffcaeb1bd02d9f498";
+      sha256 = "537b588d945693ab72e57b249debe4f779bf0887e519e6ce445ddf422a5f15c3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/es-ES/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/es-ES/Thunderbird%20153.6.0esr.dmg";
       locale = "es-ES";
       arch = "mac";
-      sha256 = "13ac0b127e9cf26e15d2d03dbded0b0fe96d4faa66d98de430225c2cd5e674af";
+      sha256 = "724ca67feef62c6da3413282d956d1058816286973b0d15a7f1a0cc58cbb157e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/es-MX/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/es-MX/Thunderbird%20153.6.0esr.dmg";
       locale = "es-MX";
       arch = "mac";
-      sha256 = "27730cb1e76847ef7d6bb0181d40fd78264b4555c82ddf942c3d348a392dac2b";
+      sha256 = "dcb23d2859566160de971826817f3e521b2933ad991da760ea92f383029ef425";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/et/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/et/Thunderbird%20153.6.0esr.dmg";
       locale = "et";
       arch = "mac";
-      sha256 = "9010805cfa9261d37020962c41ac72477787709224c960180863f82991ecd27c";
+      sha256 = "69a2751f2dcfc68caa8cbf1b5f1a5ab7bee51df1499e625946372ff29d0b993c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/eu/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/eu/Thunderbird%20153.6.0esr.dmg";
       locale = "eu";
       arch = "mac";
-      sha256 = "ec79b5adf9ee16e69fc3e0da3277ecb6c40d9aef166e4d1df936c32a52be596e";
+      sha256 = "738d5b3f796cfed5134baa7bbf46fd93d038d9395abb082c115f4fb675399d4f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/fi/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/fi/Thunderbird%20153.6.0esr.dmg";
       locale = "fi";
       arch = "mac";
-      sha256 = "21cb245abab4ccb51f054b6fb55f4f2883741c9e31e8b93f068933dd9f5f2812";
+      sha256 = "7120eb65273575fe5fa828a2bf28850272d7f680ad40fe16cbe382e51c0f9e0c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/fr/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/fr/Thunderbird%20153.6.0esr.dmg";
       locale = "fr";
       arch = "mac";
-      sha256 = "efc6ed7c1930b276d12369bfdf698176f763f3853bcaf101d1ca5c952c77b96b";
+      sha256 = "6be4fe84357a7698957a56059276c8e37c4837142ee248cb0aaf6906aa536c76";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/fy-NL/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/fy-NL/Thunderbird%20153.6.0esr.dmg";
       locale = "fy-NL";
       arch = "mac";
-      sha256 = "606cf6a4a3b2122b0ca4126f51e6392ed103820969fc9d33cc7e59c2a7b17e15";
+      sha256 = "8f39d0e09fa294e1df85fd4153dbb33424a9650d00110902979cc3ade0f4170e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/ga-IE/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/ga-IE/Thunderbird%20153.6.0esr.dmg";
       locale = "ga-IE";
       arch = "mac";
-      sha256 = "e77677526c4db8ec8c97850781b03376cb3fb9c86aea3d05db57e614947f54f6";
+      sha256 = "ffc48b3e7f567d8dfc68143cc9505fcf9723cf3fda3a731ce7be82c3a0a3667c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/gd/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/gd/Thunderbird%20153.6.0esr.dmg";
       locale = "gd";
       arch = "mac";
-      sha256 = "db39030aafa931df3888fdf5a761142c4b00f077f22a448aeea5fc4d8c8e7d03";
+      sha256 = "790bb1e376eebe6b93687b46e69f3bc7158889c7a0f1fea9c7fcd6be19398fd8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/gl/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/gl/Thunderbird%20153.6.0esr.dmg";
       locale = "gl";
       arch = "mac";
-      sha256 = "7e383c48147e41779b34c70dc989c92238691783f183b412e9c3dfe9b61ae232";
+      sha256 = "1cafb08e19c237649a1d7c97070a8184953f167f8ae5ba9c8298e50b4ef29b4a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/he/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/he/Thunderbird%20153.6.0esr.dmg";
       locale = "he";
       arch = "mac";
-      sha256 = "c3e46d1d3c96b4afdc5594c35902b0b2e31944dc77dee8930feafc820e8db18f";
+      sha256 = "22de4b515fc2dabc4a246cb4ab8150996639933a407ca147d507bd2cfa03b01f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/hr/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/hr/Thunderbird%20153.6.0esr.dmg";
       locale = "hr";
       arch = "mac";
-      sha256 = "60e829d9af41c1661f4a2f4724ef1c35f3836e7323d57dabd1619a45a75bd71b";
+      sha256 = "99880ee4cfdb300c1e55d8557ffe06b056d7a7a9e6b56dafe8267aba49c6b67f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/hsb/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/hsb/Thunderbird%20153.6.0esr.dmg";
       locale = "hsb";
       arch = "mac";
-      sha256 = "8158413928f768641937f982c18d07f615a9388cbec008d2867674b5de1d2de5";
+      sha256 = "9c1d1e6718f75e00e58e1c1821521533f3eb026112e4e9e24500c50fbbf4da21";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/hu/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/hu/Thunderbird%20153.6.0esr.dmg";
       locale = "hu";
       arch = "mac";
-      sha256 = "0c88b00b476369ebe4600d7029ca058e336ddfec757d16cbd4308a439ca60aa5";
+      sha256 = "c910dd08122a020e04d988acb3bd7a3d67e61602cdf35eae927fbf9aef95e9ee";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/hy-AM/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/hy-AM/Thunderbird%20153.6.0esr.dmg";
       locale = "hy-AM";
       arch = "mac";
-      sha256 = "8e9ffe63686b23e3e7c2e82170d24a248c93b1388ad7393e1eb5eb8b13d207b6";
+      sha256 = "f2375cdf0d6dcbd08b888daf4e7062b1303b288eef1f194fbc182535ccd13e46";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/id/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/id/Thunderbird%20153.6.0esr.dmg";
       locale = "id";
       arch = "mac";
-      sha256 = "c5c5a594ec0e6a3d709cb4875e73189a8303eefe7262ecaf5c6b2bab7bfaa1b2";
+      sha256 = "f0bd8ecd90aa391ad34bc8ae41393a8e37798b04c4946519671df90c869acc5d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/is/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/is/Thunderbird%20153.6.0esr.dmg";
       locale = "is";
       arch = "mac";
-      sha256 = "ea3a48b0d49f9e3fef83fe8f14a831dc0ff5430042a2e049a9feaee66ce93125";
+      sha256 = "3bcdb473caa25960c65493d8461a365e88829646fb6727c8471cc208272bb2e3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/it/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/it/Thunderbird%20153.6.0esr.dmg";
       locale = "it";
       arch = "mac";
-      sha256 = "9609a1e2c9488aae41b986dcdde780c4db37f62a52b39080917fa7cd7c8b1f81";
+      sha256 = "7de1555ea263b7043f30f210053829174e100a1439adb9c53ccbc5dc31fbdec9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/ja-JP-mac/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/ja-JP-mac/Thunderbird%20153.6.0esr.dmg";
       locale = "ja-JP-mac";
       arch = "mac";
-      sha256 = "bb031a3fd7eabe402c80a953155c5332b105964fd228992b31f5bf15c3d88f47";
+      sha256 = "d3e7dcb3960fc0f16e24edf6b6d89af71b31d373078c13805dcb4c3e35a9670a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/ka/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/ka/Thunderbird%20153.6.0esr.dmg";
       locale = "ka";
       arch = "mac";
-      sha256 = "9af0e72bd4a11421b89e07a73e46531dab4d3cc7bc5e4e1b9dd9f2af66165410";
+      sha256 = "f58bd40b9b39ac1a68a2880c8d9a55535de9389a66828e5c8cff967bf1a8fc94";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/kab/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/kab/Thunderbird%20153.6.0esr.dmg";
       locale = "kab";
       arch = "mac";
-      sha256 = "19b2508d78320a82968013ea37a4c72bdece4e1b4a147879f118932596b41f09";
+      sha256 = "bdef91917160e176d1b69d55cd2b176c4aa47b601e7baaf4b29f95dd039f18a2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/kk/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/kk/Thunderbird%20153.6.0esr.dmg";
       locale = "kk";
       arch = "mac";
-      sha256 = "16ac7d447996d860acca5e5ed0a82b99f0aab99903395f62d54ce56d79e9a2aa";
+      sha256 = "0072beb9646268d5065344db02fdaa4a77f3c4cc428cc8af0c37a60e79736a7e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/ko/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/ko/Thunderbird%20153.6.0esr.dmg";
       locale = "ko";
       arch = "mac";
-      sha256 = "0a0f52880b7bdcbebc70ab0c1573340c5bd553a0eb4dfa8628a3a3a7c4bff529";
+      sha256 = "a8e52152aa448d9a1f62dbae5632fb5da97608971337d916481895639f27b63e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/lt/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/lt/Thunderbird%20153.6.0esr.dmg";
       locale = "lt";
       arch = "mac";
-      sha256 = "62b2824d431ddb88df6949b44fc9fec6755e8c096d997a6118084ef4c771f611";
+      sha256 = "77366ace973d09d9cfe92b04e8a7929226d35eada8d0cd61899437191acdc31d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/lv/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/lv/Thunderbird%20153.6.0esr.dmg";
       locale = "lv";
       arch = "mac";
-      sha256 = "2bf807094e37103191dd7009638c0b7bef2febb584da0f0f3cac18f5c7c96ebd";
+      sha256 = "ec05d03a91fa9985255692da6e6f6d581b0113415c186d9d483914535854cbe0";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/ms/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/ms/Thunderbird%20153.6.0esr.dmg";
       locale = "ms";
       arch = "mac";
-      sha256 = "fd91e2874775a090468e89cf624fc1fd612801e2bca01391ed0b96af585f0e62";
+      sha256 = "0c0d71151a7c713697c39d4a358fedadc9ba32e010b56de70ab7e92bcfb91185";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/nb-NO/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/nb-NO/Thunderbird%20153.6.0esr.dmg";
       locale = "nb-NO";
       arch = "mac";
-      sha256 = "69ef3941d4727eb977184cbb585e16916b38d9a001878b51a5119ca222839f48";
+      sha256 = "d5a5354edaa574f7c599df45926042b58a0f461b59157b4887c6f699fcd92e5e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/nl/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/nl/Thunderbird%20153.6.0esr.dmg";
       locale = "nl";
       arch = "mac";
-      sha256 = "7d9e99426a7d0c21538d05652b4837fdcec00b324856b58ec333a535b0543826";
+      sha256 = "742583e21419a385b7d2e47ec00e97edc7356d66f138b5d0c06905f6cb3f2b20";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/nn-NO/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/nn-NO/Thunderbird%20153.6.0esr.dmg";
       locale = "nn-NO";
       arch = "mac";
-      sha256 = "d31e134ea48df6800e8b6d383d1595eef3eec8123975d2cddd2423bef8be104f";
+      sha256 = "c35eef8f067de9a07fbe0ebb5b0ab2ff6d518687ce0fe24c368b3477e607fcc1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/pa-IN/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/pa-IN/Thunderbird%20153.6.0esr.dmg";
       locale = "pa-IN";
       arch = "mac";
-      sha256 = "879e6a41dbdf515cf91b2cd9c866d14de29818c5aa132e39b9668e0b07f81939";
+      sha256 = "9b78c7a723941c77608474e040cad5d1c18425d267a2ae6d775c213a1c7b1f1b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/pl/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/pl/Thunderbird%20153.6.0esr.dmg";
       locale = "pl";
       arch = "mac";
-      sha256 = "d10234603e0d0f5909ca45327e5875c78f0acfa78941f7391309ac5fcf7c662d";
+      sha256 = "39cb6c6e34941f92c9b3eddcb39e8372c289b4a47ceac6466455f0166eff6348";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/pt-BR/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/pt-BR/Thunderbird%20153.6.0esr.dmg";
       locale = "pt-BR";
       arch = "mac";
-      sha256 = "9eeb1727bc4a0bf143426498b8630951b8c1cd05e2105f248430fb0c21041601";
+      sha256 = "4e847d28ce8c9a5266841d3c22cf1e216b67c528e7d3bc9e5cdc4f4d8125b435";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/pt-PT/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/pt-PT/Thunderbird%20153.6.0esr.dmg";
       locale = "pt-PT";
       arch = "mac";
-      sha256 = "dbb92adcfebd8214b9752b498649cfc0fc54f5915d209ed813fba74fecfddcb6";
+      sha256 = "6d19df899b5789d956b416d661f17217d2a4d5b516545cae21c6b54c2911a319";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/rm/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/rm/Thunderbird%20153.6.0esr.dmg";
       locale = "rm";
       arch = "mac";
-      sha256 = "8c5cecbac9f63adb2163dd2c0545bacfa9d0258793155400dffd1d7114be2262";
+      sha256 = "33120511ca547aee10dda3fc09ddca2c5d3a4e278b0134d7d6b4cfa69236c124";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/ro/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/ro/Thunderbird%20153.6.0esr.dmg";
       locale = "ro";
       arch = "mac";
-      sha256 = "113d00bfd225ad178cb72ac6be99682b50ee5a4d2d5c598833c5837cf2f60e89";
+      sha256 = "711667a26d4911aab162b4e56f0deb758c0edcdb1a09e497eb69e1c456ae2141";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/ru/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/ru/Thunderbird%20153.6.0esr.dmg";
       locale = "ru";
       arch = "mac";
-      sha256 = "bf7b756c2ac4638abe3ea8979ee5f17c7abcae4d0f23897b46400cbf5247ff27";
+      sha256 = "a738ee4d12ecca5e39437646e29680847eccf2cbca89508c7469aa6da7321097";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/sk/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/sk/Thunderbird%20153.6.0esr.dmg";
       locale = "sk";
       arch = "mac";
-      sha256 = "6bc2900be38e1f884da969fb283ad3a85b0e8ff0937932f1a40a81c78ab002ce";
+      sha256 = "e09dfce9317ed14bfe4ad6d649e4987d067cd1aef78f087f70d724e059d818af";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/sl/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/sl/Thunderbird%20153.6.0esr.dmg";
       locale = "sl";
       arch = "mac";
-      sha256 = "f0718e8da403558595fa9e6d4ef524ff1d802ce0f6a417ceb2311a7aa7e1975f";
+      sha256 = "0674ef3b060c6fda7386e90700f21a21032136fb28ddc751cfea13bebbe8392e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/sq/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/sq/Thunderbird%20153.6.0esr.dmg";
       locale = "sq";
       arch = "mac";
-      sha256 = "237f213098ae1939e4c509ed61cee1a16e87aa7bfe577a93121ae3483d1a9547";
+      sha256 = "ebde12ec7cafb430795fb0c67a59093bc37e01a47c3d045cf813ad1bb38e7b15";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/sr/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/sr/Thunderbird%20153.6.0esr.dmg";
       locale = "sr";
       arch = "mac";
-      sha256 = "2d7e6dc860b2ece89f467cdbf690de6e317f9861c371c6d1534102a845fcee3a";
+      sha256 = "5881690dd844c266ce1bd113af9feeeeb1df7392f05b51b5c7855a32e72d57f5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/sv-SE/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/sv-SE/Thunderbird%20153.6.0esr.dmg";
       locale = "sv-SE";
       arch = "mac";
-      sha256 = "37f32d2e6e5ae9ed12ffccca6427b3d9cd8803aeff0176d63b91e2538b033c7e";
+      sha256 = "69e256d12dd16ba0c03acdfaa6c034ebdca1a68b3a664c1118f7745e92813473";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/th/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/th/Thunderbird%20153.6.0esr.dmg";
       locale = "th";
       arch = "mac";
-      sha256 = "185e4f76e3582cbf00c6177bc6532fa1f5a0ed8ea7f6daed5d708a05e519d48f";
+      sha256 = "b33f6034677371ffd1179120f1c25b24a177e0ed75811210c00be9e0df305a35";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/tr/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/tr/Thunderbird%20153.6.0esr.dmg";
       locale = "tr";
       arch = "mac";
-      sha256 = "288e29ea6fdaafaa081c8aa9d54e2c46320434b05b1912960451db905262c8eb";
+      sha256 = "c42b0d81752c7cd100e9dd60893cced4f058ae55a7eda9b74d4e86af3838cc20";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/uk/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/uk/Thunderbird%20153.6.0esr.dmg";
       locale = "uk";
       arch = "mac";
-      sha256 = "6ea308808fd1a972f9c52f61b79d00481a286bedba80fc5edc778e1e82557808";
+      sha256 = "a7623fd146d5a28a51ce335a0f973f767a5033114f17cde73db404f156001500";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/uz/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/uz/Thunderbird%20153.6.0esr.dmg";
       locale = "uz";
       arch = "mac";
-      sha256 = "9f22c2cc92615c282d483869dda1289081e16ee4c5fc9c2732440e69ab7186df";
+      sha256 = "d588db06a00d463167aad8f9aabed076ba3e0833ae7adfc8f9f14045f494f948";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/vi/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/vi/Thunderbird%20153.6.0esr.dmg";
       locale = "vi";
       arch = "mac";
-      sha256 = "697884e96a910d5630abd8af09116fab4bafc376897392fc9f73555f28b5a7a1";
+      sha256 = "35c2a8b29b656a62a348d1d862dab5be8b17a565951633fbc6fff8da4fb430db";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/zh-CN/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/zh-CN/Thunderbird%20153.6.0esr.dmg";
       locale = "zh-CN";
       arch = "mac";
-      sha256 = "42ea2a04c5cccead4d190afe19ae7d435836d418a30eeae3acdfd489f392255d";
+      sha256 = "381bd968b59f296823e4f7781d3262bc480afae9e5105e3edf9ff0b2054e0651";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.5.0esr/mac/zh-TW/Thunderbird%20153.5.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.6.0esr/mac/zh-TW/Thunderbird%20153.6.0esr.dmg";
       locale = "zh-TW";
       arch = "mac";
-      sha256 = "7da6211c0c86a8c5c49027cce26b60584b4c6a9c1107f735b1eb278680caab1c";
+      sha256 = "cdd3d90f993f33428eff43b9d75364271349d3dc3bd46be8af3b32ae8d4918c7";
     }
   ];
 }

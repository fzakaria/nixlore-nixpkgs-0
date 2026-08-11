From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firefox-bin-unwrapped: 153.0.3 -> 153.0.4
Date: Tue, 11 Aug 2026 18:41:22 +0000
Message-ID: <551574.patch.101826571b20@nixpkgs.nixlore.dev>
In-Reply-To: <551574@nixpkgs.nixlore.dev>
References: <551574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551574/commits/101826571b20ed8a91e6bfe5a7727c9c6604426d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.firefox.com/en-US/firefox/153.0.4/releasenotes/
(cherry picked from commit b582e2757dd68896910ecffcfe8c609e4584f984)
---
 .../browsers/firefox-bin/release_sources.nix  | 1238 ++++++++---------
 1 file changed, 619 insertions(+), 619 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
index 750524ad5e7e..9b595147d65b 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
@@ -1,1859 +1,1859 @@
 {
-  version = "153.0.3";
+  version = "153.0.4";
   sources = [
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/ach/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/ach/firefox-153.0.4.tar.xz";
       locale = "ach";
       arch = "linux-x86_64";
-      sha256 = "9908aca403958cfb8d7351ca3b5daf08294c5c85bf9ac9b2f673f73104f49c2a";
+      sha256 = "04510671d0a8e78361cd4bbbeebe6ce183784f9cfce43a1c845a3ec90ef2caa3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/af/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/af/firefox-153.0.4.tar.xz";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "724fb3a4173087a5677097502707f5175c2da782a18dda2d825d6aa24ffbd79f";
+      sha256 = "4028a019839ae6b4a14ab3990ae5236e5ebc7f2ce37638d080c9d72f3d6d8be3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/an/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/an/firefox-153.0.4.tar.xz";
       locale = "an";
       arch = "linux-x86_64";
-      sha256 = "a1c0ae236c1b8d5bd0623989b671433c86ea792418a19d8d8f0f059f6293a445";
+      sha256 = "ae533416472fbb2e10256599ef7f02dfab32fd758da714d72e9af2475187cff5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/ar/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/ar/firefox-153.0.4.tar.xz";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "f648ca9876fa5cafea43d3e8b4eca0eed99bc31514c72aa97bbdc0b41b6a971e";
+      sha256 = "185ae94ed0a6b5b6a68df4f92d6480ab517d71b2e49eeb02acb0041f567d74f1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/ast/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/ast/firefox-153.0.4.tar.xz";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "b109f98b4f7bbcfe3ee80fa92150989a5544174fb0f5dcf685dab58aea6cc0fc";
+      sha256 = "3d8e0db3696ebd484f8ba7881fccfdc9e4a7bca81f4d5f652bb1b2cc10ee60a6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/az/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/az/firefox-153.0.4.tar.xz";
       locale = "az";
       arch = "linux-x86_64";
-      sha256 = "0296ecad3503b2b7a4d8dab308461e8167ac804dacac8b323c99cf486c594dc7";
+      sha256 = "0b2f79328f15852e42b9e06b9ea39c0151c8e9e9b43d6ee0f74108580d02055e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/be/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/be/firefox-153.0.4.tar.xz";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "87fa921ad2189520e73167d3ddfada3d9a39422e0a4112653c9cdc3c3ebf5ef7";
+      sha256 = "c5266d6bb1c78dd5cc078a6d14077216e47bf4a64f364984fd6471e95c3c07bc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/bg/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/bg/firefox-153.0.4.tar.xz";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "6604f32debb604a3982ef5725f1a7b4428df25dd6f228a0fd98901648bffff39";
+      sha256 = "ff87d7ff29216df6bea885c862e08cb66b0ee9f0d4c4a750f4359f5bb98463d1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/bn/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/bn/firefox-153.0.4.tar.xz";
       locale = "bn";
       arch = "linux-x86_64";
-      sha256 = "278065619e91d0e247e01a24971821473fd8b05df1ed02f86241e518ef6bcc21";
+      sha256 = "b96af40ce449de2b35a49842e4da65a8a4e21d8ce45dd6c78a21cff7a73fe70b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/br/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/br/firefox-153.0.4.tar.xz";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "a3c94cc84719d3eab25f9540f87431588719c5f4c7a26685cf2d2530b418c8ba";
+      sha256 = "4b5fdc9eb26992745b5488fc016b034a94d8c4e20dbc66ad98c4a9234af81c8f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/bs/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/bs/firefox-153.0.4.tar.xz";
       locale = "bs";
       arch = "linux-x86_64";
-      sha256 = "c626aaf848b030943468d8c8816ed4e9712c2bcde6859d96f62ba180ed4b466a";
+      sha256 = "3958d83344a2c0e977347dd7a9231a6e01a4f39db86a1c5ae84d4aa72af4e89b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/ca-valencia/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/ca-valencia/firefox-153.0.4.tar.xz";
       locale = "ca-valencia";
       arch = "linux-x86_64";
-      sha256 = "eb86c99466a5f889e9702e36d57dfda9215975b33708e39cf5cdec4354f9bcca";
+      sha256 = "50e60adddb831d6fff981322f8dcb97364fdfdbc00eeb3a2b763d6a7f4c36f6c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/ca/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/ca/firefox-153.0.4.tar.xz";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "e52c1db168054b6d003b8677cd526c2d77f01a30e1402e9efd17037b94893c88";
+      sha256 = "d9b955f5210a39c316f6db435e336e5ff108330760b7599d6440317dc3616b83";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/cak/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/cak/firefox-153.0.4.tar.xz";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "1dbc5411c4308d59021f07169b6c841cd1837aef9ca1189427e661fbf507f651";
+      sha256 = "2c931756bbfc6f2c226dae71e5f991376eb6ff1a49bbaeae66a2eed1d9b44ec7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/cs/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/cs/firefox-153.0.4.tar.xz";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "e4193b696e25d6531bc1fecbecb1f199e078343ebf8f5a89c241d3f5902ec822";
+      sha256 = "bd3562c44c9890e8984cc2c91634a90f9642f254cf6d036581abbbdd91f1f324";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/cy/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/cy/firefox-153.0.4.tar.xz";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "53fbd70db4adea224202a72d9d9772ce589db3eb2a12912308eab07ec854b0a6";
+      sha256 = "ef1dce1e6ab485527d01d5dcae60285b2edf16efc2a82bc4a39655078a55de15";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/da/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/da/firefox-153.0.4.tar.xz";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "2be41fd941b3d435bd4961265e7bf60a07dacb68dd5926f7bc7c8fbd519384df";
+      sha256 = "965a5614278770a6c6dd98c3d01c80d980b8cd649a26b68b726c4491701f4f78";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/de/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/de/firefox-153.0.4.tar.xz";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "2d3dd00bb672e80c39c7575770a8e59097e955e222ef70e3623bfccd795698a8";
+      sha256 = "0eecc407544a73117bcc180a204deb9cbde8621c45f04f9775ecdd1b7e87d588";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/dsb/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/dsb/firefox-153.0.4.tar.xz";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "da38b3c772e7ae3bbe86c6a1436a978471b32784d06143c760145eaff8504c8f";
+      sha256 = "026e28f46e4ee964f543a5a69a3a94e3fae7b0d2edb206ffd27b84f8d48989c4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/el/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/el/firefox-153.0.4.tar.xz";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "87a6f4ee72ae39064ffb1dcf953bd32c0ae4032369f325c492b86743dcdaa7f6";
+      sha256 = "acfdd72eb3ab080ce3ada3e20b29465d68e6f50b2037e76685df2298a86c3412";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/en-CA/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/en-CA/firefox-153.0.4.tar.xz";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "c58507cbcbb72fb2cac360ce320bed6b7df2f5dde1ea2dda29437f18bf760e63";
+      sha256 = "ca9fb7fa8fc6b8369c5a58a2d631fcc19cd1bdf5e7030c3659b7cadf48881025";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/en-GB/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/en-GB/firefox-153.0.4.tar.xz";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "c219274c20112423d2e23fd788a1ccee6814552e1b58da62e7e30b4572668777";
+      sha256 = "3537eb8515c7fa325107762b1a11abeae47933e9c27edd9949ccab5cb58c962e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/en-US/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/en-US/firefox-153.0.4.tar.xz";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "22b312280900bfb174b685ece32c7b3c6d72e7f8e53d6d30f21ac41a8dc500a2";
+      sha256 = "7a8392b08168cb7f068055bdd0616a6becf0bf009ae54f405721b8234cfd14e4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/eo/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/eo/firefox-153.0.4.tar.xz";
       locale = "eo";
       arch = "linux-x86_64";
-      sha256 = "676dcf0979fb97b6de88672ef988e86f3ae1148ee4602bedb707a3c4c8bbc21d";
+      sha256 = "506706c798c0d31e13b82138f532c9d725cd139a4680944702ce98d8f94840fc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/es-AR/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/es-AR/firefox-153.0.4.tar.xz";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "70feabafe827cb496492ec669c208854789744d172e059c167cab075ae2ffe06";
+      sha256 = "0b35169df1980eea9bf7415b7b779d6b3fa960fd64b20b22273ff2cf162a5547";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/es-CL/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/es-CL/firefox-153.0.4.tar.xz";
       locale = "es-CL";
       arch = "linux-x86_64";
-      sha256 = "f5e2ab9c791cef76c6a719efd2d12b67e31604f1e5593997bc1ffc16cbb09397";
+      sha256 = "a9b2732b3b441898185cf24d86bbbebb2445aff52f958d480d877eefce42816c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/es-ES/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/es-ES/firefox-153.0.4.tar.xz";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "9d04484790a06f04c1545dee4cc65b2b431d5ad03262678b06aaf0b65906c141";
+      sha256 = "0c8e22d10813a27903e05399c2aa46cc42a232539a4b813a7de946967f40a151";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/es-MX/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/es-MX/firefox-153.0.4.tar.xz";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "23a2bb14acf11a88d23d4d096cfa533532a5334dbbdeea2602d041eb5997d7ee";
+      sha256 = "eca20caa3afbeecce61492cbd24b7b232f88b8edb4088bdd566d3918b9391fad";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/et/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/et/firefox-153.0.4.tar.xz";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "7757e64f974bf08c102096dee87420152c8cdb4f8ace893258b1279aad800abd";
+      sha256 = "fc4a99f91a5ffdc3cff5acb76c21b7f765a9d117e8b53a7470bc97a26332f7ea";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/eu/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/eu/firefox-153.0.4.tar.xz";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "2b8537410a7ca65f6e3722917cbb6e900a62b8da9e9ef5974fc21aa8f05eb9ec";
+      sha256 = "43722b4cf976c5e6193e771be38fe0e6e9d5fb36d3c94624d0bace01b283cb4d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/fa/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/fa/firefox-153.0.4.tar.xz";
       locale = "fa";
       arch = "linux-x86_64";
-      sha256 = "82b3df1c343cb5a875429c204b38f53a050b3dcefced400b81ae558b527f2adb";
+      sha256 = "e68244e2297b5fb220663e934039fd031c954099643a6999e408c0ba7e253b46";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/ff/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/ff/firefox-153.0.4.tar.xz";
       locale = "ff";
       arch = "linux-x86_64";
-      sha256 = "d90380be47d48b99aa0a5bdb60181aac3389ca3bbca4b257bc2cbd097346abed";
+      sha256 = "7f2386ef83138fc02c8a05aab576cba6cb5856b6a8a024bdcf2304dbc22790f4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/fi/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/fi/firefox-153.0.4.tar.xz";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "2e556f45bc308511bb6d99f7a38eaa3694088d8e74030e72dafb3dfead15111a";
+      sha256 = "8df1895c6ed7d475e3088dff5a279afd8c66e43fd54d0a108c69077c03d990ac";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/fr/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/fr/firefox-153.0.4.tar.xz";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "79f1dcec5ad70223d7462cb4c9a817d757bcb23eb3f9f44a2df8fa8c0f4faeca";
+      sha256 = "c895e54b22f9636482553140d962546a575ba733e14dc3ac423ca5a7a59c86f7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/fur/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/fur/firefox-153.0.4.tar.xz";
       locale = "fur";
       arch = "linux-x86_64";
-      sha256 = "a3bfb7019be99007c312a5410d3e0b367941e5d52f320264f08c4d591ed300c5";
+      sha256 = "8346842474da8f29799e226323f27fb5a540e2ec4996ebf422c1c5178c459c8f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/fy-NL/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/fy-NL/firefox-153.0.4.tar.xz";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "7d43e0e607d7fc120f7eddb737fb238e9c0ff1400b78842e65186f782195641a";
+      sha256 = "a2323b9cb057d471599b708f0f9f3411dd07c8e494ad0ba282726610c4185504";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/ga-IE/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/ga-IE/firefox-153.0.4.tar.xz";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "8cffd4e778ab504f44c1d576c7e4503c94ba8891704492d8c9ebe75ee613bbd5";
+      sha256 = "47a0f91a938d2a7ea8fbc5b8d5862cfbced7b6ef41703180cd2f0e8a67ad0197";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/gd/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/gd/firefox-153.0.4.tar.xz";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "3cac9ffce0d806b20cab0ba7771c58a78293023e52ca61b9ddce460425c2433e";
+      sha256 = "289e87e4575d6a9304bd49ae36e60cc8d8f402964cba05f5cc1717018db3b26b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/gl/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/gl/firefox-153.0.4.tar.xz";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "590f0a2f9c75287be43e0395e21ce0bfe52545ad942dcb05a30e94636aa3eaf7";
+      sha256 = "047f4634db13cfcb6929f502a528931af1c6af0628a17e5096915317ef0f9a36";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/gn/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/gn/firefox-153.0.4.tar.xz";
       locale = "gn";
       arch = "linux-x86_64";
-      sha256 = "4bfb288504491388d64d785d7ac4a3afb1d1065979870a5874b7770fc499f9d8";
+      sha256 = "9b44123263ba730bbe94849e8712355438cffb1ad79c77e1d91a04b199df6535";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/gu-IN/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/gu-IN/firefox-153.0.4.tar.xz";
       locale = "gu-IN";
       arch = "linux-x86_64";
-      sha256 = "4dbf0005d0003895295199fb7c040e8524eea43509ba93ede4a9fc9a835bcd45";
+      sha256 = "1dc72d7a6ebe310eccdaca83700170fc1a00fc0f5b0720fd27290d3c8621b82b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/he/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/he/firefox-153.0.4.tar.xz";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "042486c06584547f2739f1e4c32efd1ea3ff56b027edddd365523bfca0d68e59";
+      sha256 = "29b05531d8ddd47cc705ebc0e69a363d554f6502f668ba780cc00db67a0365bc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/hi-IN/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/hi-IN/firefox-153.0.4.tar.xz";
       locale = "hi-IN";
       arch = "linux-x86_64";
-      sha256 = "1a8297abb5d260a6b4078c08cf8ae5ba0788460c0ff383adddcfe23eb151be38";
+      sha256 = "dffe9127e07334e773cb232f045887dcd570194369b6a2b08c4b031d0e423c6f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/hr/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/hr/firefox-153.0.4.tar.xz";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "b0898d7d2024505ac52f43ba9ec24010ccf0a4383119a1ca67ea4ab7886459b7";
+      sha256 = "df6aaf2fa340c8a9848c06534a1badf4fa9540f1a5b121edac4abbb89285bbf2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/hsb/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/hsb/firefox-153.0.4.tar.xz";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "962f2bd1423db969be9df5f14e97430e24cfb4a32e5b40f10c2cb193155cc3dd";
+      sha256 = "f37a11122e091f12a5f58016b364ce4086b0197c5b75b4632b33cccc5bcd2da8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/hu/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/hu/firefox-153.0.4.tar.xz";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "356885f42031feee17d41d1c74953b4fdaff3080a1d8b7df7abd021a6e3bcd45";
+      sha256 = "4fb2571ef36b8922b7699c8103eb059833a31ac094cbeba773208fcba86b5585";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/hy-AM/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/hy-AM/firefox-153.0.4.tar.xz";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "37de35a2f56335e00b139a933a80d121791e8f5f53db60bdd87e938e7829ddb0";
+      sha256 = "427affe0353328145f1b7ace63871b0a354a1b780c5389ad90243e00bf2018e7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/ia/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/ia/firefox-153.0.4.tar.xz";
       locale = "ia";
       arch = "linux-x86_64";
-      sha256 = "ed53e5a9611b29558da131af0817751a7efa095d3fef4adc6ce057e382a77980";
+      sha256 = "e56bb515cfb2c3af1af6749a97a9082348aece7f43260ba38122b7f137b0a5db";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/id/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/id/firefox-153.0.4.tar.xz";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "b18ce35ec0a64815f4396906aa9a8a399b03f843f500664f0913d26ca05d877e";
+      sha256 = "98e86f83160db05c740fe3c0fdf108b82d9c6a4618349b2b30cb80644e70ac6b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/is/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/is/firefox-153.0.4.tar.xz";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "bb75bc62ef1bdd3dd9ad0baf57015c6a9066b4029f2631571f13080bd35964c4";
+      sha256 = "51bec777caa5c574f784bf817f0ac6f736a6f6f1d169fd8d6adaf255fa4e084f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/it/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/it/firefox-153.0.4.tar.xz";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "a9b63a4c441ea7aab4691aa053c6289ae94a5117e560418cb2a91cca240111eb";
+      sha256 = "d82f66cb7ee366dfc447e9ac9b8dd4abd4303eb5035f8844bae392ce8ebc1298";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/ja/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/ja/firefox-153.0.4.tar.xz";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "e307c9ddf512fce87e24f816172039007eab843c4b853ee41970d22eeac2828f";
+      sha256 = "c84cd1b30825449a291cedb179d2d218cb738558e6b10cbf1cbf9db0d2ffaebf";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/ka/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/ka/firefox-153.0.4.tar.xz";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "e3d803af05ef83ee97efa8d7af25b46d8744553df0c90a7ffa1f1d7e76af75f4";
+      sha256 = "8b4087d16f9229fd33577ea5543192a5fbe2f80efedafafe4b774e4b19809385";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/kab/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/kab/firefox-153.0.4.tar.xz";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "14c3f01be82f2f250f12cc7c0ec73aba93a566ca3786fd64cdd91a540ec53034";
+      sha256 = "11bb794e396c08ac86b52cd0f747dbb799c99dfa894299a431fd48ac28aa7c44";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/kk/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/kk/firefox-153.0.4.tar.xz";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "eb61315e354af1fdcac6cda025c9f96a09cb3fd8f69a3b54ebe586b1cc7b61c8";
+      sha256 = "8826ded95b9e41a958cbe1af58b4f9a911db72b036d44e16ad9ecd2b09011c11";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/km/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/km/firefox-153.0.4.tar.xz";
       locale = "km";
       arch = "linux-x86_64";
-      sha256 = "567a02f74ac948d3322e2a66588865b8df2f3bea187974583566398cdeea19af";
+      sha256 = "863e5b562ff2b6d3a222298a85e28a556edd708c352e3d59ea9313823ade3ec9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/kn/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/kn/firefox-153.0.4.tar.xz";
       locale = "kn";
       arch = "linux-x86_64";
-      sha256 = "38038e5dfddf002a1707c509546af6e29188fe1f43621bc6c399c3fcea662aca";
+      sha256 = "44f44890271f91802032e918f34baba3e287508cd22f46a6a57d68aa6339ae1f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/ko/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/ko/firefox-153.0.4.tar.xz";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "75db6ca8c424f0a85237752dff26838ab3033f4212357d7df0f0edea8f4fb464";
+      sha256 = "645bbcd9a48d0d9bea4d0b4dbf0349c6c9e832dd608300d6cdb3eff3d07b0cbf";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/lij/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/lij/firefox-153.0.4.tar.xz";
       locale = "lij";
       arch = "linux-x86_64";
-      sha256 = "ebbb53c6ef3c8c94ddb5efef2bab62d1156da943c2a35a784c7cad944080daf1";
+      sha256 = "4f00d34143a20f007176475b3e97d77d7ce62e6c79bcdf04fc170a46516acf2f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/lt/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/lt/firefox-153.0.4.tar.xz";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "35a24f0f2bf6176c1eea419438dbfef472c45449b54fcde4da725534bfb91828";
+      sha256 = "db9e623dd1fa08115b65a79e70ce59d6ae7ea573da19caccc0ee79abdbd55818";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/lv/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/lv/firefox-153.0.4.tar.xz";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "0981d1f63d69ccede05300396ee16ae921106886ab20291f9d362529607348ec";
+      sha256 = "ff571ef0e337e7c1baac8ca0d3e0023fe10af0c9d7c53152ddaca9d34b1988eb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/mk/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/mk/firefox-153.0.4.tar.xz";
       locale = "mk";
       arch = "linux-x86_64";
-      sha256 = "5c5e0c40a73a2ce9563bb40444142b79124a3faed8309b571ae14ddad7f43d31";
+      sha256 = "3b2f129dafb1bb2c39505892647d6f4ef89c549fcd45874f74e11cd0cd502d3b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/mr/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/mr/firefox-153.0.4.tar.xz";
       locale = "mr";
       arch = "linux-x86_64";
-      sha256 = "54f2acd16d87adf92a16fc6b5fc781672681bc20913e5c133f1a2d844cd9e0f0";
+      sha256 = "c665df22c8c53336fad3a8c666cc68c78e7e27c3d0acb14634a2c306682c637e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/ms/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/ms/firefox-153.0.4.tar.xz";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "1adefd87b776c538f54b960241bae41f5443a4180b43be7aafeb2203eb0e7cdf";
+      sha256 = "b5ae6685e805789519d8cee8f73f0c01361795dc58df573638ebc58c0d70f8f5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/my/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/my/firefox-153.0.4.tar.xz";
       locale = "my";
       arch = "linux-x86_64";
-      sha256 = "557abaa604fe836f5e8a52cd70a0e6aaae2ca610ddebe3e67f722781b3508021";
+      sha256 = "0fd36cc4dc2bc96b2a4795c37e2044417dcf95a28e8521edbce9bf2ba0f033ea";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/nb-NO/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/nb-NO/firefox-153.0.4.tar.xz";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "f56050758b31a283d3a6f9444cc6fd2680549751d5410806fe34733a3e683ca7";
+      sha256 = "cb62cb7211dd05c685b64642d358d3e605cc6244da784411424b94d669b8243c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/ne-NP/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/ne-NP/firefox-153.0.4.tar.xz";
       locale = "ne-NP";
       arch = "linux-x86_64";
-      sha256 = "09de3a7d7b0c1254dffd49a2e3327577ccbe247d8923cd6ee1b9d64294aa2fd0";
+      sha256 = "95e846eefadbdde044da23589f538a587df53561bb8b197a809a72d20fdf9714";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/nl/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/nl/firefox-153.0.4.tar.xz";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "144934536dd2330a56c935de39e6ebfebc27952c4e9d632097d01f5fc047e473";
+      sha256 = "73795ff31fdd4b720ac38e78c2c4955a25b498e8fe06ab9e7b0f6acc1a603f2f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/nn-NO/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/nn-NO/firefox-153.0.4.tar.xz";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "b4b342c7e46e9b16374fb219de1ed692581f09d86b40d37a714158916b59d438";
+      sha256 = "7aa2eb1bcdab967f2f858e1b3a14be44a937c4a2c4e7ccce4a5e58196b024cd5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/oc/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/oc/firefox-153.0.4.tar.xz";
       locale = "oc";
       arch = "linux-x86_64";
-      sha256 = "5f684a4e833127e292b66321e156161afffa705c3f0eefc2e479f56e38a26415";
+      sha256 = "bebddc1b5e577bb0823a3ee3a47b2a90b00cb1ffa7d154e7fa136d6060aa56de";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/pa-IN/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/pa-IN/firefox-153.0.4.tar.xz";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "4cbbfdd1b2da6329af3aa8f13c796444e5da8549af291c1175eba8021fa863d0";
+      sha256 = "d9c411e6d4bbe2f4ea8755aa37eb9284b7762ba790e80e471259212224b632b6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/pl/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/pl/firefox-153.0.4.tar.xz";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "b14c26a91126047adfae006abf3d5ba20c172ce6dfaeb5c52ea3c7bc9cc7f10d";
+      sha256 = "115dbe70abb7f57fdfc0f01b38b683298ed92cb2ed89e5a5276b4cc676769d0f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/pt-BR/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/pt-BR/firefox-153.0.4.tar.xz";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "bb213a82c0bd86d265fdefdd2e6e945b0879b1d62ff90d1e75380e8683ab827e";
+      sha256 = "a56efe31126dcb209ee13d8da801f8c0e4f49ca1d0b7792fd75556d9021d6ef2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/pt-PT/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/pt-PT/firefox-153.0.4.tar.xz";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "d218b888353dd742b024ed7df2edcc1881403724f57c13ff6044ed7634d914b7";
+      sha256 = "be26894ad9e04c60c100893d6d9464ef6a4b6376b5be6c4cf37d772ee88066f6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/rm/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/rm/firefox-153.0.4.tar.xz";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "df2754fb6f574fbf083e2a7a47a22c9a26973b4c1a9df6b11fd4aebfaad29e01";
+      sha256 = "0d78e7f7b158096d1b80bcff527247b8588aede3afbbb58fe0fbae5dff92c371";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/ro/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/ro/firefox-153.0.4.tar.xz";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "ec13a666333b6a903a1a829744dd9f2139e822c42da0f5de5bc7fe6c1838530b";
+      sha256 = "e2b87a311dfeb33e4062fd84e24d68365b20f8c1a8b07a1d479c089bd1d7891e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/ru/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/ru/firefox-153.0.4.tar.xz";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "22e530aa049c8a0d2da198308e5d0936354593849ac46fa1c3fda2531b4853af";
+      sha256 = "b20b2b659bbe6b0ef42a0223f35f8ae1c50915d139224bb958827991820fa3ea";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/sat/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/sat/firefox-153.0.4.tar.xz";
       locale = "sat";
       arch = "linux-x86_64";
-      sha256 = "0b2dc5127fe9b0c041824b87371732291d2244a7ae2c1d809d5dea7583b0623a";
+      sha256 = "a9f3eeb454380315cef6e59a815676e903b1fe041b9a5b5a80411538783fa807";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/sc/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/sc/firefox-153.0.4.tar.xz";
       locale = "sc";
       arch = "linux-x86_64";
-      sha256 = "c5c65aa61fb2b6e93c07c30c75c794162fa3b177c3c19bf3c519e5bfc6b7d5c1";
+      sha256 = "446ba2d04e66a0c02bfaa22a79546a860a028990d3b11639340e152f628447f3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/sco/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/sco/firefox-153.0.4.tar.xz";
       locale = "sco";
       arch = "linux-x86_64";
-      sha256 = "15b7bcff8069253866da450a57fe6fca0488a083b4bb7133b054ca6a040ccbe9";
+      sha256 = "c20704203a289ee24cae37658aac2b671d88b40bba35d8c6525562d5ad212215";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/si/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/si/firefox-153.0.4.tar.xz";
       locale = "si";
       arch = "linux-x86_64";
-      sha256 = "c8041c810a8c25cdec393e6609be999505dbe7967aa77ce17af7a95249417b28";
+      sha256 = "8cab7fc44db755971e8f6c853ae8cc4ebd390433a0fdf3d0a20c83f8ff6ee939";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/sk/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/sk/firefox-153.0.4.tar.xz";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "56e710187d10df23b3648862340743fbe5286e881dbebbdc383be62d3acaf1a6";
+      sha256 = "d6aa62d423f73a555c39bc4c553fd1527c566ea1c9deb09db3bf8ff505e78409";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/skr/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/skr/firefox-153.0.4.tar.xz";
       locale = "skr";
       arch = "linux-x86_64";
-      sha256 = "3efbcef1fd0d464f8a25b6045526599245cae32daf06fa742b750463f5e2c27f";
+      sha256 = "05e5b8a771d9761e724591620111cef9dc974ca06c9ed49f212a780cac7f1450";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/sl/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/sl/firefox-153.0.4.tar.xz";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "f8d2eef716f4d6f5817c84ed87239825be182e7816b672aef1a03cd83846b403";
+      sha256 = "3a5f632205a0275c3e2b18e984bb627ec755894062418a563a72c6fb808d11f1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/son/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/son/firefox-153.0.4.tar.xz";
       locale = "son";
       arch = "linux-x86_64";
-      sha256 = "5cb87d0b42d30ed8fa1e93ee5581f052288bdcb7d40f0290388878e938a55ad0";
+      sha256 = "9d454452bfb0d642dc34890ae4207e88f81a22d1abd98f88dbd54f426786ae8c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/sq/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/sq/firefox-153.0.4.tar.xz";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "fd1576763d90eea7a3f05967f5cad0686d0f39b38a1f6ff953169fc5df961e7f";
+      sha256 = "73aeac6bab00fed9a2763a3a15e30dc3eecee8711f5f4abc70b2cefb259df9b5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/sr/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/sr/firefox-153.0.4.tar.xz";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "86100e38ac5d2dde1311103db9ed99a59a0e05664cedb9f4c5dce6f121bc3016";
+      sha256 = "fbf34262219fc7ccbf90e0cf8476dba0b1c79f5942fcc0b24f59a0c2bbe60c2c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/sv-SE/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/sv-SE/firefox-153.0.4.tar.xz";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "a10ac920a750ba2d03a3da9ec78af476130fc5f0f9d6d62f8c8f2fe3b7d47e0d";
+      sha256 = "f26d871a787c46b523b5c0852a8c012b52a537a8e15f6b1028cc337002594296";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/szl/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/szl/firefox-153.0.4.tar.xz";
       locale = "szl";
       arch = "linux-x86_64";
-      sha256 = "27aa332b01ee1622bbf784db15de7017ebef336166e3974de7414b35beb9fbde";
+      sha256 = "433d0f60538c2bd387cd6fa284e73311aa38f8dae62d573af5456b12fd0b6ed6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/ta/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/ta/firefox-153.0.4.tar.xz";
       locale = "ta";
       arch = "linux-x86_64";
-      sha256 = "fe682420452c6c3dcd430f7dec8c9f1590d7d7388439722a6f49e3893bf08568";
+      sha256 = "5b5eb776796e09ac44552124ed34247d4a2dd69e89db536478318c078462c0e6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/te/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/te/firefox-153.0.4.tar.xz";
       locale = "te";
       arch = "linux-x86_64";
-      sha256 = "cf898c0fbea755017b56f4ca5804a71f9d8f353b96fd573075ca6943aa941ef3";
+      sha256 = "4edfb9ea7acbb2d9bc3caa2276f2679fa9e530868f2cb45a17daffc86f4e8c3e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/tg/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/tg/firefox-153.0.4.tar.xz";
       locale = "tg";
       arch = "linux-x86_64";
-      sha256 = "513e734cb138076513dba1351c0bd6c9cdc1e999ae0a0fd7edd8939e079a5aac";
+      sha256 = "5e2e983a812e151fdde410d744506daacdaea34ab0fcd9d984ac07ebf4d75a25";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/th/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/th/firefox-153.0.4.tar.xz";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "b0dc504e487ec0273388cc977fa73c471ac860834d4b50478473b05b7cded475";
+      sha256 = "a0c50859e3f9fbde316585d159167a11799a53a495610f839cdc93587430cb6f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/tl/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/tl/firefox-153.0.4.tar.xz";
       locale = "tl";
       arch = "linux-x86_64";
-      sha256 = "caac9360dbba1707ac5a73cbd31538d7f73a22ed02b9bdc4267f256e57e9a422";
+      sha256 = "8ebce6d6510c170ecbba4f4d734a41725b286a54ad3dc7aaef53a0289eab8abd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/tr/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/tr/firefox-153.0.4.tar.xz";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "9790d14a36ef58bf4e07f0471c8bf66f2635288ddc3cc35a582f8c747ff33c35";
+      sha256 = "0d2f6c5fd516ef130862979d5d0699cd37fde071c2f973a9958a9b9d8bb3055b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/trs/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/trs/firefox-153.0.4.tar.xz";
       locale = "trs";
       arch = "linux-x86_64";
-      sha256 = "25e4d216f16689dc662f6cfd71703349dafe735ff8addf99346fe3e76d7f8fe8";
+      sha256 = "c04bbcda18d69baff223882be4b8ee8eea184a6237576db514661da0191c4ec6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/uk/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/uk/firefox-153.0.4.tar.xz";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "3d7358c96913f7f1c0826d9c5869834d0cf53ff4c096ec40e930a5af8d0e7adf";
+      sha256 = "660575597f3ed000c48e8e5f4107b86e09a69d25ff917b6724ffd92de15c3efa";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/ur/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/ur/firefox-153.0.4.tar.xz";
       locale = "ur";
       arch = "linux-x86_64";
-      sha256 = "1015b32b6b206eb8337d9d2c29e227717daea40daa4db0bae8f16d16f6c2cfdd";
+      sha256 = "01b720332a9cb990357f0bbe3d0ca480cc8d26a2229524bca6978b5d822b0c10";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/uz/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/uz/firefox-153.0.4.tar.xz";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "4d7a77b3243988916bd2281b4bbce232be24ebc0d9cdaad53e9d1ece265d0fcb";
+      sha256 = "6e3c4dbc1d03e50784840858272df8356f4e8a10efd88b8cfe8f297a5dcb5451";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/vi/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/vi/firefox-153.0.4.tar.xz";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "1070d4f8cb455d242bc2e6c00df85d1b079b218fe1d8b14cf4dea1153e110f37";
+      sha256 = "43e83e7511584622418e1ad4a6d00001f28b35fcbd7d3ac57ce7c58be65d4848";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/xh/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/xh/firefox-153.0.4.tar.xz";
       locale = "xh";
       arch = "linux-x86_64";
-      sha256 = "8c9880519e092518b2f6204a35cd76b12e002525cf97b835f81f72140ed6fde1";
+      sha256 = "d573165d295ad755fcd17d199d5096dfaf0fde5a5d9cc06154e453755ea012f5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/zh-CN/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/zh-CN/firefox-153.0.4.tar.xz";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "83a9ee411986a633d8717338c42ce5b536e301cd6d1f21456324612d4f39d2f0";
+      sha256 = "9b05f0a07ce78fc1b78705174f41df5386836d098b01e8b280863660dc2e408b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-x86_64/zh-TW/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-x86_64/zh-TW/firefox-153.0.4.tar.xz";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "da6f55094fbb7707e8d0feff1d6f3c55aeb640044aba9aae403fa3da630dad3c";
+      sha256 = "8b432b0e32affd2ab94288a459fbbc4c8b230957aa1c38f9b6725ce8f71a75d1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/ach/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/ach/firefox-153.0.4.tar.xz";
       locale = "ach";
       arch = "linux-aarch64";
-      sha256 = "ca7f4f4a87b60558a510164415bb7c2d70e9190d532076892a50821ac604dfd5";
+      sha256 = "9d10414a0857d2dcb835585acf08fe862b4b95e1fa780c0e8de14e0ebbdec778";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/af/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/af/firefox-153.0.4.tar.xz";
       locale = "af";
       arch = "linux-aarch64";
-      sha256 = "63c4ba2965b1a9038d28ef2e800a9e042d228eb87aab6b6b720f6b3e0ce9000c";
+      sha256 = "8b871ded0612a0c0eadc41e45a82cd9cefa9e5713286920c1e3895a4fad2dbc7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/an/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/an/firefox-153.0.4.tar.xz";
       locale = "an";
       arch = "linux-aarch64";
-      sha256 = "4a6d5883a069eea8d8ef8a5f35f0685966d65647e9db8b2335ca0bb67b91ed5e";
+      sha256 = "40af34c31b9fed6386080aff34a1867ef16cd5c22caf64139b918f406f240661";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/ar/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/ar/firefox-153.0.4.tar.xz";
       locale = "ar";
       arch = "linux-aarch64";
-      sha256 = "a1a7219bb2467ba3fd2ea3191ca269253f2638c384e44a1e92b23b57d9f83c38";
+      sha256 = "21d1a989bd4ae2f3ff9f8040581c5850dbfd4ae6314ccdd77487f95df9d348b9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/ast/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/ast/firefox-153.0.4.tar.xz";
       locale = "ast";
       arch = "linux-aarch64";
-      sha256 = "eb85cf6bf4a29ccc790140bea5edf01a4bab8bf230478ff6236f2afb21479525";
+      sha256 = "ca71bbe66490ff7a0abdaa663df1ae8fa0ea3c89e1649a83e50440a5318f6fef";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/az/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/az/firefox-153.0.4.tar.xz";
       locale = "az";
       arch = "linux-aarch64";
-      sha256 = "dc7e49a4480ce5356cc4cc4c87702fbafd91d528e46752d50ef02cfb0b2d1b20";
+      sha256 = "5f97e166a960385b6205ddc02324147fdfb4d9b9e3909c3fe9ffa2542dda5413";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/be/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/be/firefox-153.0.4.tar.xz";
       locale = "be";
       arch = "linux-aarch64";
-      sha256 = "34b88cc7483e08b759e551ad2e0db09c42c76a294f73cba347ccc8e06e2a14eb";
+      sha256 = "a4a607193117505259c5c1c7d6c01b2ec00f12cf0b850dd67f63edace2bf5513";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/bg/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/bg/firefox-153.0.4.tar.xz";
       locale = "bg";
       arch = "linux-aarch64";
-      sha256 = "3c230765ebd1b3a04b3032b0ffce58ac0836aa0141e8a4e24da85352885412bc";
+      sha256 = "19120ecb8b16a121c5537ecd249938bf4913511875eba2ea73c0273d07088e1c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/bn/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/bn/firefox-153.0.4.tar.xz";
       locale = "bn";
       arch = "linux-aarch64";
-      sha256 = "79dc0a01dd598324072038fb7bec8e1500a2259a7479fff71b12acfece88856f";
+      sha256 = "883b52069ceef200f2b1b128d46ad92436dd588bc11b832dc66cd5028395b326";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/br/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/br/firefox-153.0.4.tar.xz";
       locale = "br";
       arch = "linux-aarch64";
-      sha256 = "192f863c411c685b52949184541f956f71327ec8fe5f9464453a2a8a53cd1143";
+      sha256 = "f8768a062bec7913929ca307e371f370f8edde7e69342e75870240b0683caac5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/bs/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/bs/firefox-153.0.4.tar.xz";
       locale = "bs";
       arch = "linux-aarch64";
-      sha256 = "7f564ce97a3067a1720d5f3e14020856189f7a40b5d616e0cf8e09c6b117b36f";
+      sha256 = "3b86e60cfe2ef6c5ce213ea8d17747e44d4ff99fc5e08b70f4a308a205a80ad7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/ca-valencia/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/ca-valencia/firefox-153.0.4.tar.xz";
       locale = "ca-valencia";
       arch = "linux-aarch64";
-      sha256 = "f4d03056cc6e6611b4e02ee7670a25b8fca85a75217c2e18c91f65cdd4374b27";
+      sha256 = "e376224cce97fac7926eba1aa3aa25134e5b54c72246ab93c8bd3260d4392b77";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/ca/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/ca/firefox-153.0.4.tar.xz";
       locale = "ca";
       arch = "linux-aarch64";
-      sha256 = "702feb2906f10c767d7f9c68fac3b4b175aa9ddba6413f66f1921ead8e5fd0c2";
+      sha256 = "280909d2e2986619d4bff68cb9fe3dd60aeecdad258d67a9873856d240a4171a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/cak/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/cak/firefox-153.0.4.tar.xz";
       locale = "cak";
       arch = "linux-aarch64";
-      sha256 = "c90e3da4b2dd062f3a530abcfd7509c091f16993d91919d63b67b0dba2dc9e1b";
+      sha256 = "829cb035a85aa46a2483ebb633c7993f20ad05f134eb5af15ede053317ff9bad";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/cs/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/cs/firefox-153.0.4.tar.xz";
       locale = "cs";
       arch = "linux-aarch64";
-      sha256 = "8e72694c073238d4dd260a527d0719c2a70b000a69762a4025d9403af7128b15";
+      sha256 = "b408e57d2c342d2a5a95f5a315dcf43cb0b120263a0654a4548f10dce071df45";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/cy/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/cy/firefox-153.0.4.tar.xz";
       locale = "cy";
       arch = "linux-aarch64";
-      sha256 = "4acebc8940df60e8392fd0a483212acc7609f9d72f7eb7bf2c11febc678f1973";
+      sha256 = "e58feb45978862213fecec6e8b67a366fb40b2131247ac79867f71ce2bc45e18";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/da/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/da/firefox-153.0.4.tar.xz";
       locale = "da";
       arch = "linux-aarch64";
-      sha256 = "d328946c9c9d36536a131986122979e67029193c41f8742cc8ec8a07e99143ef";
+      sha256 = "d59552955038566ddf385b3aa2bc9ecd7a58870a5352087fa7b648816dbce992";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/de/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/de/firefox-153.0.4.tar.xz";
       locale = "de";
       arch = "linux-aarch64";
-      sha256 = "87fc2eaff82db8b7de827f4dcfbb9b510e3761a9fde42b25365170b0902ceaee";
+      sha256 = "86fe8a10327bbb70e01f13bec866430edd1758fba0c1fe56aee34331020db48d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/dsb/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/dsb/firefox-153.0.4.tar.xz";
       locale = "dsb";
       arch = "linux-aarch64";
-      sha256 = "a3362d7f6a297bba44aa051fd0b402e1fcece725b002a1dbc6789d17221dbf4b";
+      sha256 = "622a685831e2d0e27c778899896404422629669c0bfdb91af5c4c0270dfc2f23";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/el/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/el/firefox-153.0.4.tar.xz";
       locale = "el";
       arch = "linux-aarch64";
-      sha256 = "b73bd33f8b14c2ad7ed2322656f5fc16f12313f3fe44182f42da8abae4d800a3";
+      sha256 = "5b41ccc1f605b180de7879f92e3c28fdd3dd1e4ccfbc4df8c023047a2ab3847d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/en-CA/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/en-CA/firefox-153.0.4.tar.xz";
       locale = "en-CA";
       arch = "linux-aarch64";
-      sha256 = "9d6f1a1d90903e860a734144f30b4f68ecd37eaa7973c38cddaf708f3090220a";
+      sha256 = "6800661446aa1b0b8c8bc21a4a4145298dbfa9e6263266b7a4866c302a53eb7b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/en-GB/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/en-GB/firefox-153.0.4.tar.xz";
       locale = "en-GB";
       arch = "linux-aarch64";
-      sha256 = "2ec2233cf9b99c57fc11f0cc3c81329a50304126b6cff2ae2835bb1deead0483";
+      sha256 = "d28abdb7059b6d24ed5f7b6e64f20431c10ae7e7ca53485102375ebbbf074e4b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/en-US/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/en-US/firefox-153.0.4.tar.xz";
       locale = "en-US";
       arch = "linux-aarch64";
-      sha256 = "c19b325accedebbc3a1235e3c7104d80c5a4412b368f7d0935b4718114416870";
+      sha256 = "b57595a3d79dcde59a1b6d96db915ffdde0ec0a0f34ff85bfe640697bf2ff77d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/eo/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/eo/firefox-153.0.4.tar.xz";
       locale = "eo";
       arch = "linux-aarch64";
-      sha256 = "d8ba76791ad581ab2683979920fe57a202ac3d53d05ee37c3100af67ce0da768";
+      sha256 = "26c83d185ae6aad6c7a28b0f7e94bdb0258464edee9ca1426d39771cf44f9320";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/es-AR/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/es-AR/firefox-153.0.4.tar.xz";
       locale = "es-AR";
       arch = "linux-aarch64";
-      sha256 = "c43e7ddbe161d9a850754c475d13a895b60a25df2bf3e8288ff514da59d7e8d7";
+      sha256 = "9e8d193e7f4a67eed1f1a47a33736a5c2590278a1dded30e212d97b5bfd9c1d2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/es-CL/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/es-CL/firefox-153.0.4.tar.xz";
       locale = "es-CL";
       arch = "linux-aarch64";
-      sha256 = "904d62c71fdf02af86af969fcb7d164e43a664b4005e6da3284035bd7f015381";
+      sha256 = "c0f8afd26c0ce1784d381081e46577ddee6eea906c9bdefc6caa0761534513b5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/es-ES/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/es-ES/firefox-153.0.4.tar.xz";
       locale = "es-ES";
       arch = "linux-aarch64";
-      sha256 = "f2afc03e1ec68c046df0da3e221610c02e99dd11a6836731052f3ec4be9a47bb";
+      sha256 = "a2422b63027e271d7c677b7f7dfa2a9c56e52f72820ebb5327d03bb2fa6c2900";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/es-MX/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/es-MX/firefox-153.0.4.tar.xz";
       locale = "es-MX";
       arch = "linux-aarch64";
-      sha256 = "2e50530903bbfe01fdae25866c0818d5adf36c71673e3bc95b6ce0e8371f72f3";
+      sha256 = "e576b4db397781ad5396fb2d879408c129b5078453838bcad7da42556f2727af";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/et/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/et/firefox-153.0.4.tar.xz";
       locale = "et";
       arch = "linux-aarch64";
-      sha256 = "e9718e1ec39bafa419c2e4fae98425173a8e6745acce26b9bb0bb30386a4c900";
+      sha256 = "6ee5e185ebdf873d5d16d41ddb8871fc0afb55015c7538669f52c868a2bef383";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/eu/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/eu/firefox-153.0.4.tar.xz";
       locale = "eu";
       arch = "linux-aarch64";
-      sha256 = "9ff3338899fa4e9c598b04c20c251b286641d9760a4ead88c40ce4bb6f01c6f8";
+      sha256 = "42c0a1e2431642d3c351bc8a74060157ac22bb30badbba36d3ec46da755f6467";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/fa/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/fa/firefox-153.0.4.tar.xz";
       locale = "fa";
       arch = "linux-aarch64";
-      sha256 = "0f6004e8f76fb03edf8ac25aa426b593e14ad836431480cb97ccc14605f03513";
+      sha256 = "e8d00bcfaf432ab30e34b6f85415b6c86cfe074b9699e4e9e4376946b77a7948";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/ff/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/ff/firefox-153.0.4.tar.xz";
       locale = "ff";
       arch = "linux-aarch64";
-      sha256 = "686b41d43bb2f134f7d62300efb96561906c92b64ff158098398c05b16538428";
+      sha256 = "bf14beb8c37e66860cc34f267ea936955d9fcd5b33ad80c5dcb2702017ec8846";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/fi/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/fi/firefox-153.0.4.tar.xz";
       locale = "fi";
       arch = "linux-aarch64";
-      sha256 = "128fd4b54bd5191b1c541514a071ef23dc9cd9b5af0424a7b22e39dcd84916ad";
+      sha256 = "75edd8fcbac9e6ab630c2ea9848e661154dddcb1166817219a93d683cf18e810";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/fr/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/fr/firefox-153.0.4.tar.xz";
       locale = "fr";
       arch = "linux-aarch64";
-      sha256 = "46064d78e85c2324320c886d91d91468fb83fb9b53a6b2241cef5bb17e6a7224";
+      sha256 = "026bd7a2c77422bc10720b897995b919037bc1495eb3f2079405d75b35ea2794";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/fur/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/fur/firefox-153.0.4.tar.xz";
       locale = "fur";
       arch = "linux-aarch64";
-      sha256 = "de3df982130ff1f115d2a95d6fc0756293021671e23c574a915f628dcb88ba5f";
+      sha256 = "1aeb6c6a1a433bf185aafcc244c02ea4e1a806b138f2657c8336b8e089db6ccc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/fy-NL/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/fy-NL/firefox-153.0.4.tar.xz";
       locale = "fy-NL";
       arch = "linux-aarch64";
-      sha256 = "caf4e170bb7b60a3ca091f0adb91ed1ef51b0418923c132c1b0041df77414dd8";
+      sha256 = "bef6759c9e46299669e79a6e641bd043fe6c7a06a7edc26c33b1fd0098f17387";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/ga-IE/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/ga-IE/firefox-153.0.4.tar.xz";
       locale = "ga-IE";
       arch = "linux-aarch64";
-      sha256 = "6c2fc38bb82045648f32e1014c07cef745be8e8d6035b10eb3417bf1ff3238a7";
+      sha256 = "1c5c483849f79b3c54a057039640d79e4fc7402ea6ba5518b7da0808d0d8a70e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/gd/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/gd/firefox-153.0.4.tar.xz";
       locale = "gd";
       arch = "linux-aarch64";
-      sha256 = "76e6d69336aee13942d3ef141ba9359c37c9aebbfdf05c0e16e091c40c5800fd";
+      sha256 = "1b677703468e74ba6e8c3bb4c0686792bf637b54285b4fcbe1900bd26b085e81";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/gl/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/gl/firefox-153.0.4.tar.xz";
       locale = "gl";
       arch = "linux-aarch64";
-      sha256 = "18be6c59a3226f6097f6b23544251c9e363f3f757031c5832f6fdcf4ed92cf1a";
+      sha256 = "5c9ace86ae33970f050db7140da5a7715f9fab31d37d65a7e907d9f24cb50b8a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/gn/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/gn/firefox-153.0.4.tar.xz";
       locale = "gn";
       arch = "linux-aarch64";
-      sha256 = "4c5e711494926fccb6ef1c7847221252cdb37cacdcd0c9a1443257ff6fbd567f";
+      sha256 = "e90033d8f82067e70f22f8a6bf5bf860baee040789268adc218fff040e651f15";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/gu-IN/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/gu-IN/firefox-153.0.4.tar.xz";
       locale = "gu-IN";
       arch = "linux-aarch64";
-      sha256 = "0ba6079e30d4b2026bbe9dc4df14451b69e2ba7d0a5f6e0f74df89ab644355b0";
+      sha256 = "698e7db4d1e17274b0d0b33c7d6286649da0559511136f5f1593e82e227a3807";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/he/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/he/firefox-153.0.4.tar.xz";
       locale = "he";
       arch = "linux-aarch64";
-      sha256 = "adf82ea851ed965bd1589a4175d8ddaf04a11c062e3e47b15afa249d7215b8ed";
+      sha256 = "183968af2fda3a7edb9a3b29c9bb6b6b5ef75651f0e718d8ffb37ed3a56841a6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/hi-IN/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/hi-IN/firefox-153.0.4.tar.xz";
       locale = "hi-IN";
       arch = "linux-aarch64";
-      sha256 = "4819b37a926b6a98a4a09dda41025dacb3f4c631f18710c227ce98c17a24c193";
+      sha256 = "266deadd6c9eb519d2b29a98b30c10d268b1c429e9f11e2aff61f6fe2d51b76e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/hr/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/hr/firefox-153.0.4.tar.xz";
       locale = "hr";
       arch = "linux-aarch64";
-      sha256 = "f5f5c555821fb2eac83770cbea91501c5ac813e7f519ad6b253893d3253baffc";
+      sha256 = "b75be5d011b628789136025df03beefc4adb6484790d284eefbd15fdedf2ca40";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/hsb/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/hsb/firefox-153.0.4.tar.xz";
       locale = "hsb";
       arch = "linux-aarch64";
-      sha256 = "ef98da5c1c184d70682cd6444431340ef01f271562d5f4eaf88723a88e24b411";
+      sha256 = "81544448b17d03c61fde29a540607d64f33701778b310fe8a75dd1e4e6c31918";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/hu/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/hu/firefox-153.0.4.tar.xz";
       locale = "hu";
       arch = "linux-aarch64";
-      sha256 = "d89d2d035493d7bf60f56bc0945b86f77f111da5b038e4ea2ae1e58e05513b90";
+      sha256 = "7caf469bd8a21ef5abab0a33cbafb58186fceb8624185535c3625071e2695067";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/hy-AM/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/hy-AM/firefox-153.0.4.tar.xz";
       locale = "hy-AM";
       arch = "linux-aarch64";
-      sha256 = "6d80cb55e0c1674ef70efeff1423b1b499e4066388abaa4a036c1e384cf8d59b";
+      sha256 = "f20b906ab8ee183cf47a7e5254787a8289822e80e0dcc41421de5d248524b1e4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/ia/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/ia/firefox-153.0.4.tar.xz";
       locale = "ia";
       arch = "linux-aarch64";
-      sha256 = "993dfbb85a550b68f16668869f34fca09ae489a06c9ac532891a359b57135431";
+      sha256 = "099d327528ae368a5d137d8bc0a29b022e10bf6b62a1549e6fa91733c5666aa9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/id/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/id/firefox-153.0.4.tar.xz";
       locale = "id";
       arch = "linux-aarch64";
-      sha256 = "862f7776e1a9e51d982b47ba1d8697eb2b56362f299d171e590a8f37162628aa";
+      sha256 = "ebb57b486162a41825d84d9391251bebd264cca58cd22831c619179e1aceb9bc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/is/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/is/firefox-153.0.4.tar.xz";
       locale = "is";
       arch = "linux-aarch64";
-      sha256 = "cc56e772203b9ee5f3559a31b3665250ecef3c2192adf717a6720ed4bfb8e70b";
+      sha256 = "02139c939daf7d11a21a58ed5c097444b9c92f848f91b281cc8936134052b665";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/it/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/it/firefox-153.0.4.tar.xz";
       locale = "it";
       arch = "linux-aarch64";
-      sha256 = "1e8bcfb7236048181be3bc259e648303d3851ac8399239d7f94c64a3b76767ba";
+      sha256 = "0b292e3c1e9e36a3e54228ccc785062d9b4fb1c149f7e8fb7a7b8cf2bceeb65e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/ja/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/ja/firefox-153.0.4.tar.xz";
       locale = "ja";
       arch = "linux-aarch64";
-      sha256 = "e9c5a358a58e820c03e5c4b920e50dcda7af06f8268dd607cb1f7af89b87d93f";
+      sha256 = "84ac51e1f2a71312fbb1dfc175bbb58d9277339d962749adfbe4f0f9672965fb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/ka/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/ka/firefox-153.0.4.tar.xz";
       locale = "ka";
       arch = "linux-aarch64";
-      sha256 = "5e9f2ba47b62740003f0cacb8694aa433618dff2a7285259f1074c0bb1fa20af";
+      sha256 = "a8fc0ad35a6e1164c7c9909167b1884b854d3810985a5be54a11648a532b824a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/kab/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/kab/firefox-153.0.4.tar.xz";
       locale = "kab";
       arch = "linux-aarch64";
-      sha256 = "721690cd8613aa0da6f02d01dc62dd4743a80a7d9835fc87abd6cf6667465571";
+      sha256 = "48f26ce1c7d00b1b41143f73bcc9a0b50307102699e2a839f2f867594ae94fac";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/kk/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/kk/firefox-153.0.4.tar.xz";
       locale = "kk";
       arch = "linux-aarch64";
-      sha256 = "01dde58f6fc734636e2f3176baea38d5199e0f0f1f0c06d412df77b1389082cc";
+      sha256 = "022543a4990579f752265ff4b377366a6e409aa58932370bf182d6a98d165208";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/km/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/km/firefox-153.0.4.tar.xz";
       locale = "km";
       arch = "linux-aarch64";
-      sha256 = "f3748ccf7f2a9789406c9919d97056bdb2bf99619d8deeaf175593a19e6d9f16";
+      sha256 = "aa304b7b5c88a234a8858a4f1e690dfe30691a45e510742ac5d7d82e8f37c45a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/kn/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/kn/firefox-153.0.4.tar.xz";
       locale = "kn";
       arch = "linux-aarch64";
-      sha256 = "4cf9bedf1edd461ebb1b4886a546e2ee8ca856961e82076f1a08dece3ef8b57a";
+      sha256 = "ba67896f75b738b6ddcc34cd7a5134e2b084d21fcd6fa6647ed9e442e4d8a277";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/ko/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/ko/firefox-153.0.4.tar.xz";
       locale = "ko";
       arch = "linux-aarch64";
-      sha256 = "c77fd16012ada6ffb977df6a8d6986e4cc22fc5eab8b854da3a3688aadc0fd46";
+      sha256 = "40a8a23646bf15d6314c6730a82b2db16720761326773cf21a743d623629ed2e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/lij/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/lij/firefox-153.0.4.tar.xz";
       locale = "lij";
       arch = "linux-aarch64";
-      sha256 = "9ed27e795eacfac32f473169ae59a8632422e0c53df721606556af885cd19476";
+      sha256 = "e5c457b4fcc02570859d31a43b03d1fbaf06c172fdb52be2249fb5373f4cc1c8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/lt/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/lt/firefox-153.0.4.tar.xz";
       locale = "lt";
       arch = "linux-aarch64";
-      sha256 = "c8c096fbcca98c8562e3d19775f16c0ce74e0a783b32cafb29c10fa01978049b";
+      sha256 = "403b37f94896323d3e346510177d826b63652ce1f9e2163e605e8604cbeb841b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/lv/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/lv/firefox-153.0.4.tar.xz";
       locale = "lv";
       arch = "linux-aarch64";
-      sha256 = "51043a3266e745e540f1367f47811faf447b097b248821eafad8cf048bfdb53f";
+      sha256 = "73d4671f7a255acc64ebdf644832ac01b549f6d9106cb6afbbf72f4c3a741992";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/mk/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/mk/firefox-153.0.4.tar.xz";
       locale = "mk";
       arch = "linux-aarch64";
-      sha256 = "7b9e1189379c0a1cb8054f7b8db0d212a0211008902956a038ab980651980125";
+      sha256 = "ccee490dc4358da25ae062bed5d07e6eff6772a503bdcc4c53510cfe3a6ba54a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/mr/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/mr/firefox-153.0.4.tar.xz";
       locale = "mr";
       arch = "linux-aarch64";
-      sha256 = "a60871e906aa4e1af53ffc195e6aeb9ae9eb5dfe2e6776b7914e9cf882df41e4";
+      sha256 = "af92cc4c260e966a9e91eecf43d55eae8d7d7a5b33c54c2e0c1dc7b4f92f7282";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/ms/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/ms/firefox-153.0.4.tar.xz";
       locale = "ms";
       arch = "linux-aarch64";
-      sha256 = "3e31a1fcecc98e741691c3d3ff11b5849c7a9c335e8db2e011737be7a16f3f5b";
+      sha256 = "f315aa3e6d0df1db019ff674382bba2e3f480783469e31affd842229c4b57787";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/my/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/my/firefox-153.0.4.tar.xz";
       locale = "my";
       arch = "linux-aarch64";
-      sha256 = "cb5cf37961195a16005841cf2eeeb1c39e7809ac236344d77bdf515bf785ffa7";
+      sha256 = "56869ea9340fe9b048ac38d4c6db42e8b679b943b20be5d7760d3d3a7528394d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/nb-NO/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/nb-NO/firefox-153.0.4.tar.xz";
       locale = "nb-NO";
       arch = "linux-aarch64";
-      sha256 = "9742b07794dab066b7c282d465b180752684fded9d986a08beb4f0de2155d501";
+      sha256 = "7d05c4816ae4bb3e7f3cdb041d7a5fac10fd3a1635c485207c15570700f97c93";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/ne-NP/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/ne-NP/firefox-153.0.4.tar.xz";
       locale = "ne-NP";
       arch = "linux-aarch64";
-      sha256 = "e63258a00b8e21f61329cb4113501bb18a3ae33116420ed300c28ce731db4d2b";
+      sha256 = "d3b4e799aa486fa8fa46d45f17d8ccea89b211142c8e705de5ecf62233f9ab71";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/nl/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/nl/firefox-153.0.4.tar.xz";
       locale = "nl";
       arch = "linux-aarch64";
-      sha256 = "1a15c76b15527a75a13607bd0e09af4a97f7bfba95419505806baeed00de177b";
+      sha256 = "a2412ee264f4c3e55df01831abb024e2f4b51c78c80d9698951b8cb983eb0f99";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/nn-NO/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/nn-NO/firefox-153.0.4.tar.xz";
       locale = "nn-NO";
       arch = "linux-aarch64";
-      sha256 = "5984d04533a83483dfe239fe33e64d32e5704604ebe2cceaa688b593c38f2639";
+      sha256 = "1f42f06920421256f22cd8e61dad6b9a7fff1ba60f4a02d52f301af161749b92";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/oc/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/oc/firefox-153.0.4.tar.xz";
       locale = "oc";
       arch = "linux-aarch64";
-      sha256 = "c4ca1ab9af51137691e582603f46f5cb5923c774ae8f2d9dd7036fc94a98c67c";
+      sha256 = "289a369e5925f29e96ab3ab0ff8709cbc6b1a527dc0b2c1756e3078e7f323474";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/pa-IN/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/pa-IN/firefox-153.0.4.tar.xz";
       locale = "pa-IN";
       arch = "linux-aarch64";
-      sha256 = "6281bb60d3b3e41d3fba517cf332cb34874f0f3829de780763bf0559b9c6006e";
+      sha256 = "7b0d62a9b0c6574f9e1e5a7f47d2e2973e30e074c92d1b363c6d8bbeb8d44ba0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/pl/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/pl/firefox-153.0.4.tar.xz";
       locale = "pl";
       arch = "linux-aarch64";
-      sha256 = "1b37203674bbb9f115f1cebbb1db26612f1de0fa02e88718679e4364b67f0b53";
+      sha256 = "7f7fed72e2d86d71c8ea2865a02592422ca27601baf33cb12e6e68d30a62d2d7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/pt-BR/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/pt-BR/firefox-153.0.4.tar.xz";
       locale = "pt-BR";
       arch = "linux-aarch64";
-      sha256 = "075abd56eca1f5885dc05a637bebca001ec3f716592db0e02a6c32edd771383e";
+      sha256 = "87d9d6f1dd9d72bcaa98c384277a3825ad485b0a69f0ca5342d510c0a06bd1af";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/pt-PT/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/pt-PT/firefox-153.0.4.tar.xz";
       locale = "pt-PT";
       arch = "linux-aarch64";
-      sha256 = "81b2b6cfa6a98eb5eadc5faf8446233bce1b77d79e9084246c4c7f8e08b5ad66";
+      sha256 = "ea2ef4800e085c9224d10ea3b644f924e3a73fdfda95b04a01cfdd86cf31e15d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/rm/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/rm/firefox-153.0.4.tar.xz";
       locale = "rm";
       arch = "linux-aarch64";
-      sha256 = "489bdc9a1f0f442f113b6bcda1fd8fa257ecbe47335e1ecb10911545cd51f044";
+      sha256 = "b10c7a0f854e48ee29eec42df7d7952064602176e656cd5dff8ee589e527a0b5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/ro/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/ro/firefox-153.0.4.tar.xz";
       locale = "ro";
       arch = "linux-aarch64";
-      sha256 = "ed7dcefc3fb47d134f05297aa712b460937e796f47307d7cd614114b01ca0b0e";
+      sha256 = "e5f38928b5c7428b1de22c27260389f04bab04cdf5594a3bfca8c7f28851f367";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/ru/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/ru/firefox-153.0.4.tar.xz";
       locale = "ru";
       arch = "linux-aarch64";
-      sha256 = "c3ab996d0660c17b96a90dd6df59a5fcc290860aef3a0dc5b714feea307a0ea1";
+      sha256 = "e813882aef2f8f5aa458896aadc26806203de505f8440a2c16df767cfe209593";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/sat/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/sat/firefox-153.0.4.tar.xz";
       locale = "sat";
       arch = "linux-aarch64";
-      sha256 = "5d5995c9b0d94fffa574dfdecef4524f3a7ccd00c01b390063b2ce27b8c6a19e";
+      sha256 = "dbf25d9ce006c58cb44e1cfd534e3d7f50f6b6895698f762d394f5ef4bffe0c6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/sc/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/sc/firefox-153.0.4.tar.xz";
       locale = "sc";
       arch = "linux-aarch64";
-      sha256 = "6ade9a342a6d1c68548ccc69b9aa162a6f54a45aedf1c2afbdf3e405fa53f264";
+      sha256 = "00d02f87869a8228247be4aef90b8ac291420fa51ae1cfde10accec5f53169c9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/sco/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/sco/firefox-153.0.4.tar.xz";
       locale = "sco";
       arch = "linux-aarch64";
-      sha256 = "9bd9081117b4f24c614b5cb9a4dfb2adac88afb1c929ca9b7970aaf73a9b1831";
+      sha256 = "44b4d922c8ba1dac5c889cc51185487bd616867f74efbdd748d180b9e20b55d3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/si/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/si/firefox-153.0.4.tar.xz";
       locale = "si";
       arch = "linux-aarch64";
-      sha256 = "9d21cbffa3d6aa34a0fab3369b5b26c17db0161bedd4d298cfd39a44e1484199";
+      sha256 = "f387fa6b0405badc011edeb4b195ec632c570ccb215a67a6b3202eac200fd1fe";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/sk/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/sk/firefox-153.0.4.tar.xz";
       locale = "sk";
       arch = "linux-aarch64";
-      sha256 = "813c46e342857bf01d6adde7289f078d215c7271629258d1b420d10b87fba7c0";
+      sha256 = "f22ae7090d9288c3c2234c0b528cd53a38d847f29e44f0b3169393579e5d753f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/skr/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/skr/firefox-153.0.4.tar.xz";
       locale = "skr";
       arch = "linux-aarch64";
-      sha256 = "a472306abebce88b7aed1b20ebaa86cec4696aaa3208d140a0a0423b5ff1ee7b";
+      sha256 = "09cad20ab0234d710cc8c2e5135f8aee56f0ad9483a00bae1f257fb7947e4109";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/sl/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/sl/firefox-153.0.4.tar.xz";
       locale = "sl";
       arch = "linux-aarch64";
-      sha256 = "dadf2810f7fb3f84aed366133fe82fe5fb590c9c01f0f11d4a3b4ccc748fb193";
+      sha256 = "7aaf50b6c43c8e93e3310069ee419f68f38a43ce65e4048215abec25bd800299";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/son/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/son/firefox-153.0.4.tar.xz";
       locale = "son";
       arch = "linux-aarch64";
-      sha256 = "01bb5a26f3adf26f20f2f0faab570857cb03321b447c1b6489e140948d822f52";
+      sha256 = "e5d7e80165e45e32047c22fa211c088312b13d3f3ebb097747b1f327b8d76b66";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/sq/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/sq/firefox-153.0.4.tar.xz";
       locale = "sq";
       arch = "linux-aarch64";
-      sha256 = "aa1dc9d652e52794fee2f0dee6957d7414c574be658543dbd6a77259dc566c4a";
+      sha256 = "79ca8525edca4eedf68a198d66432c852eabf4713881c609377e8d920e92312d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/sr/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/sr/firefox-153.0.4.tar.xz";
       locale = "sr";
       arch = "linux-aarch64";
-      sha256 = "867b4bf2a8df6d564f7d197fc954ffccb7ee0eb4fd31fb45509b63fbb981016d";
+      sha256 = "ad88954a3556377f05133acf5e5a69f7cca701c7452088e194049a9efb9e141e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/sv-SE/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/sv-SE/firefox-153.0.4.tar.xz";
       locale = "sv-SE";
       arch = "linux-aarch64";
-      sha256 = "49c8ed4aaf89d8d1b49c21494b6925edbfa7c1b1d16634982b35b83e067ec659";
+      sha256 = "7e1cf5951e3e73701c6dd755255687c77e626acefcf3be62a6a62428f23c61e5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/szl/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/szl/firefox-153.0.4.tar.xz";
       locale = "szl";
       arch = "linux-aarch64";
-      sha256 = "7f62f279be1a6230f0eb706a43c10f5df32b16bb9455565dfbae32a918aac34a";
+      sha256 = "a0515521a8db7cde48a7ea52a049edfd36fa0ba6b372c7bcfc4d2a1dc754e647";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/ta/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/ta/firefox-153.0.4.tar.xz";
       locale = "ta";
       arch = "linux-aarch64";
-      sha256 = "7a40c5d210a0719eb0d4f22a52d6a63f2e891e1452be8aba1fe0724dd1109d3f";
+      sha256 = "f12a53b03b0b87c689a8c31f4ac9fcb566f64ddf9df3ebce0b30c3c454a2f922";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/te/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/te/firefox-153.0.4.tar.xz";
       locale = "te";
       arch = "linux-aarch64";
-      sha256 = "dc46e935b4926c3f05ed9b2c5893ec56745b092559132d1112814b422d0116be";
+      sha256 = "ec0b49834e3d3a15cffff73d01f5d481b5a5f8ce8ddabbcfbd19deb02fed8672";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/tg/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/tg/firefox-153.0.4.tar.xz";
       locale = "tg";
       arch = "linux-aarch64";
-      sha256 = "b1d389a3c9b51cd1465fababce8cd378fd480870acd0d2633da5bc6ddfd9121e";
+      sha256 = "b5b1a33973937ed1ec15210e06c983f12b3471fc061264977bb27126fa21f4c5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/th/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/th/firefox-153.0.4.tar.xz";
       locale = "th";
       arch = "linux-aarch64";
-      sha256 = "e13b90ada1c752ca693e1bb7f80ae63b3d77205a8f9135d044b9e7925705b2bd";
+      sha256 = "b6861208859c4556f8c666acf75fc30c0b84ed94d447b5464f10c9236f883630";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/tl/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/tl/firefox-153.0.4.tar.xz";
       locale = "tl";
       arch = "linux-aarch64";
-      sha256 = "f93c114a74e038ca868154041a5b803a4e430eec36ddbf1a7e78acfc6e709010";
+      sha256 = "98000622d329d66587213395357d4263ca3c9fda7c53c06c570b087b40d570a6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/tr/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/tr/firefox-153.0.4.tar.xz";
       locale = "tr";
       arch = "linux-aarch64";
-      sha256 = "dcf31a4d8f37cc8c2f36f9da1d678e0d293a68fe09ff1f069b132aeeaf90c7f1";
+      sha256 = "7ea4c17db8883d904e1f221602b6658a1b6991b9b6b8f33e0f42d0f624b974e0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/trs/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/trs/firefox-153.0.4.tar.xz";
       locale = "trs";
       arch = "linux-aarch64";
-      sha256 = "88e895c5622362cf743d1293b9d94c2d5724847097c42d0e8c6450029a305148";
+      sha256 = "fd51f129e287a82fa83d5c5f0de106d1ad1d71bf2948ebff5fa5d61a57b0db07";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/uk/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/uk/firefox-153.0.4.tar.xz";
       locale = "uk";
       arch = "linux-aarch64";
-      sha256 = "12b6f7e3e46a08e87df994a126e73dde89262c4026d3a43c064116f58de66b49";
+      sha256 = "78e86a16c92dfc2af2fa3c16dca667ada70211216c87b3183bdfaa2d8d8021a5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/ur/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/ur/firefox-153.0.4.tar.xz";
       locale = "ur";
       arch = "linux-aarch64";
-      sha256 = "5c1b50f9057c9539ba1bd03eacfcafa580a422a64fd3678a4a4b8feee2338e3f";
+      sha256 = "515adb4c08cd3c624d7cf9d4b0f787540b4028dbd5262359e98c1e2601d23d2f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/uz/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/uz/firefox-153.0.4.tar.xz";
       locale = "uz";
       arch = "linux-aarch64";
-      sha256 = "f550a116b8ecaee735e7366e007cacdd8ebe3a4c23572ece1a2d12c0ff2395df";
+      sha256 = "24d24d8cff14c352f05f324783568d30abe6f9b195f9ed0b06c5547c1c65cf5e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/vi/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/vi/firefox-153.0.4.tar.xz";
       locale = "vi";
       arch = "linux-aarch64";
-      sha256 = "1b3bfbd693fec9dc8126c7ed2455db161a65e2a24945c101944f037bfbd303c8";
+      sha256 = "87f78ffb2ec8588d681c5255c22dca0c05958a7d721aadbe33c02199d1df60cd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/xh/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/xh/firefox-153.0.4.tar.xz";
       locale = "xh";
       arch = "linux-aarch64";
-      sha256 = "768de95e7d23195c43cd399fb7edacd5370c2c7c44cf0b2a56c8091f811d07c6";
+      sha256 = "6c15777cbed68c606f35c0cd04849f2def6a04fb67a25117dbaa0e69759949fa";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/zh-CN/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/zh-CN/firefox-153.0.4.tar.xz";
       locale = "zh-CN";
       arch = "linux-aarch64";
-      sha256 = "0e918d39bb7ead7fc825aa90a38f02511dfac1e4672c57993b6068117b8b4d9c";
+      sha256 = "6f658e01c8ce7164e0516729e5151d545e68947080bf229e2e433356c6d35fa1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/linux-aarch64/zh-TW/firefox-153.0.3.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/linux-aarch64/zh-TW/firefox-153.0.4.tar.xz";
       locale = "zh-TW";
       arch = "linux-aarch64";
-      sha256 = "c3cb4c9952c5d314768bea4f6f1a6472b141229b9f259331840b1fce0bdf1b90";
+      sha256 = "21e0c8c2ff9c87e53169e4a03a5269a3e52f33c8e39fab6f2d9d28e2449bf03c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/ach/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/ach/Firefox%20153.0.4.dmg";
       locale = "ach";
       arch = "mac";
-      sha256 = "59de62a13fb6758ea567a2f55e52fc5e452cfea5d270d238ab37e2a9899408a9";
+      sha256 = "f79c2d91c1accbf5f89d647e561e3ad37373fc133313ee5c0472e62bb87fbce2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/af/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/af/Firefox%20153.0.4.dmg";
       locale = "af";
       arch = "mac";
-      sha256 = "e500c956cdfb856780c0cdebf9183b87b91a436530313dbda6b4f26022ade6eb";
+      sha256 = "432c317bea45338466eb1c557298d787de7d421a7ebb5a5e6bdd52a9229547a8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/an/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/an/Firefox%20153.0.4.dmg";
       locale = "an";
       arch = "mac";
-      sha256 = "f04eeab8a0ba072d542f4caa39c4272e220e387a1f864570eb5420b759891032";
+      sha256 = "05f18d5fb7aaebef554efbad976ec7e9143b59f35bf0897ff00862b3fcc5a15b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/ar/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/ar/Firefox%20153.0.4.dmg";
       locale = "ar";
       arch = "mac";
-      sha256 = "edff7d9cecab82be70d3e7c70c342521a13fb84d0f59151a3dac86b772c12420";
+      sha256 = "aa8da0e77f1d5b9ddc1fb4f8c27f5436adb7a36c946f499118ed2a575217a204";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/ast/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/ast/Firefox%20153.0.4.dmg";
       locale = "ast";
       arch = "mac";
-      sha256 = "e6d9355b911626394033fc9b0edebf887131e7e037f86d2d9f5cd8d5d7749bbb";
+      sha256 = "46191a8ae23ce337f80e130288758068917b5717db099d3e198a36be70752cfe";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/az/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/az/Firefox%20153.0.4.dmg";
       locale = "az";
       arch = "mac";
-      sha256 = "40609de0b8dcd8d42c6430b68ecf1108580f29de8e881e6f44e732db65b9190e";
+      sha256 = "9e7eaf829023e15e24808af3044752eabe5ead781bef0a782f9a6ec53426bf07";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/be/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/be/Firefox%20153.0.4.dmg";
       locale = "be";
       arch = "mac";
-      sha256 = "89a5bd1fc74c4cc53da0f755d0cbbf8b16fa60186809c4a5a1a6b408945f2b6e";
+      sha256 = "de39a4506d2d62e65a3463fcc92e6ed10f95f455fa41622bbde622015cce7ab3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/bg/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/bg/Firefox%20153.0.4.dmg";
       locale = "bg";
       arch = "mac";
-      sha256 = "219d291b6a30318c9c98b4ed39284643d2d436d9db854129ec039e8666bfe7fb";
+      sha256 = "6a615e1739ccef6219f9ee8789625806ed8d34c781fe75c42bba7ab54f23137d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/bn/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/bn/Firefox%20153.0.4.dmg";
       locale = "bn";
       arch = "mac";
-      sha256 = "892f54d935e06414a352b39c248653277e53db7a2311f10488ad7313a4c7615f";
+      sha256 = "935e0d0d43425e9998a7f281954976adfe58ce6d7f2ce155ede4a36b07bfc741";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/br/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/br/Firefox%20153.0.4.dmg";
       locale = "br";
       arch = "mac";
-      sha256 = "35d2c2fe9e9ff3a3eeef9cd19a153f4bcedfa9f3ffaa24e071ef70d3f54fd5e8";
+      sha256 = "188f99ae1a6a43d1db636a51366312138834a9223d2364810f5c72a6da24221e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/bs/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/bs/Firefox%20153.0.4.dmg";
       locale = "bs";
       arch = "mac";
-      sha256 = "7410f580d2e6fab08e0dd42090001b8a06df3928e2975a2f1de24389d68a2bbe";
+      sha256 = "2ecd8a4cabb6a6dd4a8b8fb6dca50c9abbcac77e09a9280edbb9e3ec208ab6e8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/ca-valencia/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/ca-valencia/Firefox%20153.0.4.dmg";
       locale = "ca-valencia";
       arch = "mac";
-      sha256 = "2deae8f05bf7ee6ec19677f3b7d2b6e1f961eb7292d36ec9e1fe9559d6e7a096";
+      sha256 = "ee6bf75565e1998b3956a445ae52e4d214d750d1cc0b8ddc4d8e57d921f693d6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/ca/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/ca/Firefox%20153.0.4.dmg";
       locale = "ca";
       arch = "mac";
-      sha256 = "9fdd7130e32b44f7789c14b69937d6c4cb72efb6a9919ee6a13021ea9989339c";
+      sha256 = "975617cc4657ef6dd9c3692822ecca429f6b07d0900a56a4bfe708a4f08e88aa";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/cak/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/cak/Firefox%20153.0.4.dmg";
       locale = "cak";
       arch = "mac";
-      sha256 = "590f3b3559f0606d2d00c59500052fe18dd7dafdf35dea902f9f61278b380bdc";
+      sha256 = "1240e64af551f6d5be2406bef471727a5277867a6955665b1fde616bf55a1788";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/cs/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/cs/Firefox%20153.0.4.dmg";
       locale = "cs";
       arch = "mac";
-      sha256 = "35663ea10acb39540745412c8afaa5e8612216691251c7778bba780a603e1753";
+      sha256 = "f8a49f20f748c4e9678b988ca5c5f84e4544314d2fbc239c071e87347f8340c6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/cy/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/cy/Firefox%20153.0.4.dmg";
       locale = "cy";
       arch = "mac";
-      sha256 = "8ff23e0cb29e510e71d467f9b3c9870518781d85a3efe889c1e6f5cd9eff6a7b";
+      sha256 = "67bbbf367ad91329b1c2aa140d49115867ed1f1d565f703fdaaa49214b11495c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/da/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/da/Firefox%20153.0.4.dmg";
       locale = "da";
       arch = "mac";
-      sha256 = "60f261b08d73087af43f49eedaa72230d0167a2d853c00b20e0d568a77848020";
+      sha256 = "efa827de8fa512de2aeb1cd91a11607e4a47713514d2d57761dcdcca146306e5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/de/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/de/Firefox%20153.0.4.dmg";
       locale = "de";
       arch = "mac";
-      sha256 = "91d8a5d33c23deafac2b9a1f75461da2aaae6c8eb216ba572e308bb0ca0b7c7d";
+      sha256 = "a775960d2d00c4193a8af3bf0df23f2a13b988d82e3bcd2678e6e3df0abd0962";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/dsb/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/dsb/Firefox%20153.0.4.dmg";
       locale = "dsb";
       arch = "mac";
-      sha256 = "8a1210047e03779c4cd95fa5cf8d33f1f3aaa226ec314ea1dace5ceb18661b93";
+      sha256 = "d1c0267d8350ba1c7d96f6498f33bf562bef6a2810fd21b5f7682a58ffad46c7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/el/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/el/Firefox%20153.0.4.dmg";
       locale = "el";
       arch = "mac";
-      sha256 = "7163e4d505a9625b99089d1956623c7c450c280d482c50a6b2e69da572c64ba3";
+      sha256 = "c0de28987e81d30c12847e36f7ab42db4af56fe48b739c18b6816bc69ed8f2d0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/en-CA/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/en-CA/Firefox%20153.0.4.dmg";
       locale = "en-CA";
       arch = "mac";
-      sha256 = "ac2401e98c1f34fe2f70dc6b77fd783af4fd94ef4c2fb17e627158a8d2589f3e";
+      sha256 = "58c59709dd73794a369d7e97c124776ae2ee1aad0d2837fc6487e7009831d7e1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/en-GB/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/en-GB/Firefox%20153.0.4.dmg";
       locale = "en-GB";
       arch = "mac";
-      sha256 = "2f08cb6236071e2348890e1d20ce6d231d03b84f03d1cb3a425cd62a48788d7e";
+      sha256 = "9ceb30bc48a52fed3315429d95bc5533ce16c2f9df49e024dc998053b32e2993";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/en-US/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/en-US/Firefox%20153.0.4.dmg";
       locale = "en-US";
       arch = "mac";
-      sha256 = "a0523b6f2f10f13c6071d8b53ed7678193d693febd8a5d4fd8d7417b3c661045";
+      sha256 = "792b313c7e2d2b1327f76f455315dd9d68c59c96935aa5e8c67ae42fe6aeea97";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/eo/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/eo/Firefox%20153.0.4.dmg";
       locale = "eo";
       arch = "mac";
-      sha256 = "5e171a6bcafdc9e905246e0035bf134e9fd0def3e63585af69d0384bc719e4ce";
+      sha256 = "286122e795ce18660fda402ba6845d17ba043485362dcce8e569ccc2f2c82a22";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/es-AR/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/es-AR/Firefox%20153.0.4.dmg";
       locale = "es-AR";
       arch = "mac";
-      sha256 = "f53db721728f55285e7010ce99e950b226ebb179e7e4df7978656cab8224f796";
+      sha256 = "96f8a65a01bba289c24ab9ec09ae5bcb5fd26dca14e35effbe671eabe597b7d6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/es-CL/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/es-CL/Firefox%20153.0.4.dmg";
       locale = "es-CL";
       arch = "mac";
-      sha256 = "7bc53583acd66129f68f8c2206da66cce331b497f05ef39db0cc576334348fec";
+      sha256 = "13c82b9362df830f7fa6bed98e5d2b5638efcbff8548cf984dc76fe74636687d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/es-ES/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/es-ES/Firefox%20153.0.4.dmg";
       locale = "es-ES";
       arch = "mac";
-      sha256 = "49ef7698316af54199cadec39da8b3b289b5bdfae85f07f910ad35762afc7472";
+      sha256 = "d535123a865c366f2286d27ce1f543c1745bed82f9740eb039f04939cab148b8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/es-MX/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/es-MX/Firefox%20153.0.4.dmg";
       locale = "es-MX";
       arch = "mac";
-      sha256 = "9765cde607bce2de8d9ea76eaf68b0658bab161843cd572ff4345ef4e41ce7b4";
+      sha256 = "52b83e9bdcb65e1b45d30a33c4d7a3dd02193653adb80a77160bf358c3e31a4d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/et/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/et/Firefox%20153.0.4.dmg";
       locale = "et";
       arch = "mac";
-      sha256 = "767d4b73b8f80a98bab7ca7f022635457893985caf676633998e13f1fe6f3605";
+      sha256 = "f259d1c9c5e06d975d60c7247b576a1de06969f351783071ff715eea03a783bf";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/eu/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/eu/Firefox%20153.0.4.dmg";
       locale = "eu";
       arch = "mac";
-      sha256 = "443a608a647461b88b17d3c540b0058ea516cdf5902225978ddaf56bb7814ae8";
+      sha256 = "0793026ec5bfeac640ad1f452c9be6358f965da169075f0e08d5a9ff2932658b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/fa/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/fa/Firefox%20153.0.4.dmg";
       locale = "fa";
       arch = "mac";
-      sha256 = "70feadfbbdc6675e12ce7611143e25e3c304232b9ab42ced9ee3816c2453414f";
+      sha256 = "21bddc8506707f5a64d162cf18f24fef20932073297efa26415e84de0f11c119";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/ff/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/ff/Firefox%20153.0.4.dmg";
       locale = "ff";
       arch = "mac";
-      sha256 = "187418b1000887b2eb9e7edf14d13165d5818e5dbdf42e2def74561b6d37e942";
+      sha256 = "5d7eb482c198f8f909e545042b582eb2838046a51de4d13193b261f4c6466b84";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/fi/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/fi/Firefox%20153.0.4.dmg";
       locale = "fi";
       arch = "mac";
-      sha256 = "75e5ac16831732da80dd39ddfc5e9b22c6d555e4d97aa570a6b46e29c624114f";
+      sha256 = "6df48afb0b0feb97d14008bb6dccace1b1b87f01543d58ecf001bd766fb38d73";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/fr/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/fr/Firefox%20153.0.4.dmg";
       locale = "fr";
       arch = "mac";
-      sha256 = "7ddc7a4f3c87c122d4cd358de0aabae034bc3ed6497c99eb4c9474065b54b9ed";
+      sha256 = "c7a8e8a2d5dbf04fabf86fad383b0ef17984c30501db2a680c9fd06597950cce";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/fur/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/fur/Firefox%20153.0.4.dmg";
       locale = "fur";
       arch = "mac";
-      sha256 = "9937f3ad556dc9442c83192c3b74a8d8dccdbfa33d2408b3bc26874ff5329b45";
+      sha256 = "477eb230501893c6ca734812483427210df9a3e1d86bd42089f29d84410bdbec";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/fy-NL/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/fy-NL/Firefox%20153.0.4.dmg";
       locale = "fy-NL";
       arch = "mac";
-      sha256 = "ad862ae6fdce67de7794f4ba8a3bf4891e01373f5716ae5014133dac9df7764e";
+      sha256 = "d1c71cd5f23def484aead639e05ef67029b9be32a1d18be8f84c9ce89e7f6e8f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/ga-IE/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/ga-IE/Firefox%20153.0.4.dmg";
       locale = "ga-IE";
       arch = "mac";
-      sha256 = "9fc1d37541f5969a8997353fec193318212f40efb1589e01391531ea40b99fa2";
+      sha256 = "fee70481d23be42563eb7444687c10d00f8aaccbde3e687470ffed622a4db06b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/gd/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/gd/Firefox%20153.0.4.dmg";
       locale = "gd";
       arch = "mac";
-      sha256 = "083c502ce09fe65af3134f389e85eff43e4d45f0fc43bcafce14502156117d28";
+      sha256 = "2a6db3172077d22a507ac6e1e61a8fcd47fd8d28de2389ca9d347dfaf8ad1fd1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/gl/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/gl/Firefox%20153.0.4.dmg";
       locale = "gl";
       arch = "mac";
-      sha256 = "d57e30a8845ea8fa00b3bfb59cfc93bbd494bfdd3eac62a301f3e77863334616";
+      sha256 = "db71977bc2c94bbfb4d6c89182854f9426d1f0678385ef1fd437670e1c0cb3c5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/gn/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/gn/Firefox%20153.0.4.dmg";
       locale = "gn";
       arch = "mac";
-      sha256 = "e3eda1b3f3a4040a850f541b29b5a29773af5d391d86d0fad55c864eb32a27ab";
+      sha256 = "491fb7061d2e639559242e26ebc0226c37d4b2e5dbe2ccf602bdf60243c20988";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/gu-IN/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/gu-IN/Firefox%20153.0.4.dmg";
       locale = "gu-IN";
       arch = "mac";
-      sha256 = "b7ef8232e82c371922e1c27ca977d36490db7b5e7836f2747583bfdae6c75a97";
+      sha256 = "8ce9136ef52624706be2d9bf739e5eb508cb225bc4cbe09de297bc92d2697588";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/he/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/he/Firefox%20153.0.4.dmg";
       locale = "he";
       arch = "mac";
-      sha256 = "ad35c3551192eee32ebc926163f32d998010c88986adc326e04581ca294ffc59";
+      sha256 = "a921be89809ea552140720c9633648a2b34d8ad27e723e4fcb6981cec3c36f12";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/hi-IN/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/hi-IN/Firefox%20153.0.4.dmg";
       locale = "hi-IN";
       arch = "mac";
-      sha256 = "01b03239c1a6f1461f393cc98e458315318083e06f97b00e45fdac1b718d07a7";
+      sha256 = "b93f950cb0a61121c7d80d4c68c3cf781c028bca872f7ace092dcd0f65cc5153";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/hr/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/hr/Firefox%20153.0.4.dmg";
       locale = "hr";
       arch = "mac";
-      sha256 = "687ad354d95ac82c464286b7b14755f2304618977eeabcf28e7b439d53c46ede";
+      sha256 = "4ba4ab36627417f8e7a5cd667a5cf4627e7ad4c70142dba62730aa17fc4e1d6e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/hsb/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/hsb/Firefox%20153.0.4.dmg";
       locale = "hsb";
       arch = "mac";
-      sha256 = "4d8ca11faf2605ea11926255e8cbecda8bf7d4a3e862c7b61afa7ae6ff9d54bf";
+      sha256 = "42719b0dfc6991e1961743eedb097c909e73492f8e6841068965eb1e2c09fde1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/hu/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/hu/Firefox%20153.0.4.dmg";
       locale = "hu";
       arch = "mac";
-      sha256 = "98619b86d0c3c4f5242e042a766f935d91bd00344b62e9b528af457cf7684ef2";
+      sha256 = "b56a759afcc58ae4b24365b9fd84835dfcb10288dc2af278afc6e6f35d85fc26";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/hy-AM/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/hy-AM/Firefox%20153.0.4.dmg";
       locale = "hy-AM";
       arch = "mac";
-      sha256 = "db54ba17d205095123b63940f9c314c5c3fe96ba876c36099b3202fe47d724e7";
+      sha256 = "1621a57a7d3d3194c37e94e2e33d917eaf28e5e9ffeea5d194eeee0aea65224c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/ia/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/ia/Firefox%20153.0.4.dmg";
       locale = "ia";
       arch = "mac";
-      sha256 = "366e547160510a6b4a69a3bc7516b46232dc1cc0ab075872b9b85270fe82657d";
+      sha256 = "a2b521890e53e76b5540a93e446c4650b34ff69724525a56de22350dac127a13";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/id/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/id/Firefox%20153.0.4.dmg";
       locale = "id";
       arch = "mac";
-      sha256 = "a709129337f55ffed9c3574e1dfba28a1be60939ca3a3a3d73353d4b3538be13";
+      sha256 = "b0eb48fe3d9a81fa59cf827d9df5d152c49f4a22f8e1f748f575e8a0689759a1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/is/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/is/Firefox%20153.0.4.dmg";
       locale = "is";
       arch = "mac";
-      sha256 = "1a16dce5151cf4b0fefd6be577ea1fc33acee54ddce5232607c8c333430e6cca";
+      sha256 = "470135201ab0cb1b68df302bc6660b17728ab99656846e7d577567ef0b8a0850";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/it/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/it/Firefox%20153.0.4.dmg";
       locale = "it";
       arch = "mac";
-      sha256 = "9a1b8cb3019859ee70cb35a90cb7051ebfaf469e4d9766dc969a6cb1c183d15a";
+      sha256 = "4c7bb255a04267791bb8d3bac744d592a60256dd8144d2ec5722500355f9711e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/ja-JP-mac/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/ja-JP-mac/Firefox%20153.0.4.dmg";
       locale = "ja-JP-mac";
       arch = "mac";
-      sha256 = "d15ecd999150a90be9fb22bd225c6c37fa7ded65a76496be999625ec57a29018";
+      sha256 = "eea92869154cd4955404adb900fa234ea0be6f2924dfbe351b12910c8bc9e9ec";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/ka/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/ka/Firefox%20153.0.4.dmg";
       locale = "ka";
       arch = "mac";
-      sha256 = "1bf07d66d934227123d6694497f031c4214402b2ce2fdbeaf3450f7fb68da89a";
+      sha256 = "77c62f54323aa5b3a9c77a69003fd552102c7e65ffc620d0433497f516859095";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/kab/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/kab/Firefox%20153.0.4.dmg";
       locale = "kab";
       arch = "mac";
-      sha256 = "5bcf41990aca039efc2d385f239492da138fbba836f7d73aecde8f9daada9d4b";
+      sha256 = "866391e1b7041270e55001fb498acd02eae35c60d891519c1806a22921f5fa92";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/kk/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/kk/Firefox%20153.0.4.dmg";
       locale = "kk";
       arch = "mac";
-      sha256 = "e1c316d10ef81d51a8208f631bc57547efedc535b76cf39b4efb5438c67137b2";
+      sha256 = "bf661347a445d26747667129cf04175ead6d0a67b56d1d76b0aec610e16f27f5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/km/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/km/Firefox%20153.0.4.dmg";
       locale = "km";
       arch = "mac";
-      sha256 = "602432d62bc74a7960dc9d35a955e2ca9123e9e20dac73b2f7226530b4a0b098";
+      sha256 = "46e638ec00cb94df1d0ff9538ebffa601ccb3cadfbd996762960afc7bc2555e5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/kn/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/kn/Firefox%20153.0.4.dmg";
       locale = "kn";
       arch = "mac";
-      sha256 = "dec19bb7cbb9c331b10a356ff4c85fcfd9502ac7ce81d54071ce460bead05cc8";
+      sha256 = "44d14e9391c280a9129ae80b716db2be105e707d52d2089131aedd7371832c95";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/ko/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/ko/Firefox%20153.0.4.dmg";
       locale = "ko";
       arch = "mac";
-      sha256 = "7229ed7865e78b101e441c864e6d2a4b48c4f409601f7c2376030a9b0662cc1b";
+      sha256 = "aad95384b3dfbc81bc78c158d8b1de2357842b3e93019a84651dd5cbb65e8f79";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/lij/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/lij/Firefox%20153.0.4.dmg";
       locale = "lij";
       arch = "mac";
-      sha256 = "3181069f34da49332e5cdf25a43524f59e9f4ece9bef5b79aecafbee7539d1c3";
+      sha256 = "5666ce6e50a4a6ce8d3d077b28eb513545e0299b80ff7140ca343860d7d35edb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/lt/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/lt/Firefox%20153.0.4.dmg";
       locale = "lt";
       arch = "mac";
-      sha256 = "4a58a939213ffd1376d073c092917c4faf2dd091a48c2c1c60fe37abed185ed9";
+      sha256 = "928e29c9475b18ce08ede3219d576da00bedcdfffa6d62e3ca54c8b56370b3ba";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/lv/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/lv/Firefox%20153.0.4.dmg";
       locale = "lv";
       arch = "mac";
-      sha256 = "d936a53bf4c94abc22b819ea5cfb4f45d6e572f44b77e3538b34ff28c5bd2601";
+      sha256 = "8044664e347de2992fdf48cc8db7edb3bb247a4538383e7e1e1403c8e5571cf9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/mk/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/mk/Firefox%20153.0.4.dmg";
       locale = "mk";
       arch = "mac";
-      sha256 = "c5ae1425f771af13843291548065887f31f51c61e32f59fe8912123294f26aca";
+      sha256 = "75077de1bb2b7162f04560f31596b1f74305b82b2aec86f7bb89d19dfd0f893f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/mr/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/mr/Firefox%20153.0.4.dmg";
       locale = "mr";
       arch = "mac";
-      sha256 = "ae4fb19cbd4981ad7c8556b0b990967d88c58e23b99347811b9a8ef516ff5095";
+      sha256 = "7a1a148997f7c5bd99569fc0ddf0d3df1e12a58e88cf46eb05e9885fb5b28e7e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/ms/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/ms/Firefox%20153.0.4.dmg";
       locale = "ms";
       arch = "mac";
-      sha256 = "f8214134f0ea0b9f741dfef906f24123c9bf1637c244fa52cf7b0064b2021409";
+      sha256 = "be99c2837589cb4ddc34d3bab46b1cc7198fa80dfe1b1f541ac29609155dcfc3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/my/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/my/Firefox%20153.0.4.dmg";
       locale = "my";
       arch = "mac";
-      sha256 = "d5304a7bb8e6757e268722a14324cb55a82640d3c57ba2760a9b23594484de19";
+      sha256 = "24404e07df9a73de7457cd68ef7ca37cb731373bfe961259cfe59b87ef70d2ac";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/nb-NO/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/nb-NO/Firefox%20153.0.4.dmg";
       locale = "nb-NO";
       arch = "mac";
-      sha256 = "a18c235cca376acc19086e68041abc9d9794aa414541d07bda653bbac2101205";
+      sha256 = "12d4db68318020c8262b23c9af5d9545bd95019cc55699d077b6aae0dd94e46f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/ne-NP/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/ne-NP/Firefox%20153.0.4.dmg";
       locale = "ne-NP";
       arch = "mac";
-      sha256 = "9b443226f9c2dcc417d50e77585dd7ae51fbb037d94b17a58345c44c3ededbd0";
+      sha256 = "e08ad2c5f3f2a034427e837b167e9f3a3db465a6b9f4e2b57abd59b29ab4d58e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/nl/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/nl/Firefox%20153.0.4.dmg";
       locale = "nl";
       arch = "mac";
-      sha256 = "382831d9f3af712436384c946af95d7001ce98f9f3a3972bbf51c98a4643b837";
+      sha256 = "1c2182a93bb7e30bc4d3cdedae064673cd1c8769d5f6df8d620097f6ee50e2a1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/nn-NO/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/nn-NO/Firefox%20153.0.4.dmg";
       locale = "nn-NO";
       arch = "mac";
-      sha256 = "b6bf39944cee88a7b9b274be5eb798ca571a46514afeba6c04dd40a004ec0fac";
+      sha256 = "dbd1704bdd966d6554034a595ea40138746f18130d18b2a4da236fdf190b0a18";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/oc/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/oc/Firefox%20153.0.4.dmg";
       locale = "oc";
       arch = "mac";
-      sha256 = "7e5d2aabb378b69f649f1e23c07a1f2edaf5cae4145eac409be512eee399671c";
+      sha256 = "980a922246a48b054f67110484664fc3fd944488e2549d15d62d7cc514b49301";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/pa-IN/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/pa-IN/Firefox%20153.0.4.dmg";
       locale = "pa-IN";
       arch = "mac";
-      sha256 = "f08a9ae7185a2d981040927b952e96f0138bcf77ef75fea487882e26d16fe0e0";
+      sha256 = "e35d4652a46e5a50c924edee5fac40b274b6603f9fa09230dd0b001eb5558528";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/pl/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/pl/Firefox%20153.0.4.dmg";
       locale = "pl";
       arch = "mac";
-      sha256 = "b8d8ef3564647ad8373f9aa4ca0d9be6d9e25f28bc4abd06ce9284123605dd59";
+      sha256 = "cfb17f090d77e1516bbe7a35a7bca9986b331a19d3a70b0b1c6653dd22f693de";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/pt-BR/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/pt-BR/Firefox%20153.0.4.dmg";
       locale = "pt-BR";
       arch = "mac";
-      sha256 = "bfb8ee31e5db98078f3f2924798998d08dcff9259fe425efd5c408de87e91566";
+      sha256 = "a310d44f92f46c6bbaeea5557b8dc38f54435a063a01be57187f32fe7d6d5d13";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/pt-PT/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/pt-PT/Firefox%20153.0.4.dmg";
       locale = "pt-PT";
       arch = "mac";
-      sha256 = "d56a965abfb387df4919a7c7cc3407474d9d389760c8f6f0eb6b0dbe5287178a";
+      sha256 = "2fb93f73688ea9d14ce96305fbfc1819db16dfa3af01f063f4c9fb202b1a3d84";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/rm/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/rm/Firefox%20153.0.4.dmg";
       locale = "rm";
       arch = "mac";
-      sha256 = "488c68b9d8b5a3ce3eb0fe5c6a52c51231ba05ec6e3dd6e59de7fc40dc972b55";
+      sha256 = "653106427bb4b8ae0cd12029bd282f8c76015cb9ba42821627ce003d9c7202fb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/ro/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/ro/Firefox%20153.0.4.dmg";
       locale = "ro";
       arch = "mac";
-      sha256 = "7e8d337071febdf4e36947fe3c88dd91295dbef2cf694cd9210cfd6afc4fd35f";
+      sha256 = "92cf007acbdd90691b8add9ca60e67ac2d39f1a90b84f2b755935a3a2a0cdcb2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/ru/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/ru/Firefox%20153.0.4.dmg";
       locale = "ru";
       arch = "mac";
-      sha256 = "dcdb0fa1962f99401df6b14dca3bfa6f213f1db066dcd5fa6c3c0b6a5df9470d";
+      sha256 = "1f012e1a87b06d71037e26ca20a85d603857232232b64402197c0beaa88a9722";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/sat/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/sat/Firefox%20153.0.4.dmg";
       locale = "sat";
       arch = "mac";
-      sha256 = "d1e55e49450215312f63f571b2b93b4352eccdd13f39d270e8e279eea4d3c068";
+      sha256 = "e970360e57077f3646cf255fc892991c0a7a4f615666490cbcbbac77484e0acd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/sc/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/sc/Firefox%20153.0.4.dmg";
       locale = "sc";
       arch = "mac";
-      sha256 = "2dba4fe3641f2dd3648394d3ca5228a2f5e55f34b7babc80ac13bab9da40d70d";
+      sha256 = "9ba01f11cd9007126d002e58ded7bdd6f8e2f615ee2a297a253e753424c1df03";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/sco/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/sco/Firefox%20153.0.4.dmg";
       locale = "sco";
       arch = "mac";
-      sha256 = "bbb1c526ebc7e5695690d5411088c7a9df7b54f1033afde50137b847b10caccc";
+      sha256 = "5567e7e91577f9ed49fe7daf0021383cbe2d934a35650b196518dc04f4f0e085";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/si/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/si/Firefox%20153.0.4.dmg";
       locale = "si";
       arch = "mac";
-      sha256 = "edd9a336bf5842925a5a89dd6152f998744e0e218e4d141c5aa9de179d8c3fab";
+      sha256 = "90e34b2af7eb670e7f9dd7c92f3549ffa8a02c0b0f03a4f4457c830ab0f7b8ce";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/sk/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/sk/Firefox%20153.0.4.dmg";
       locale = "sk";
       arch = "mac";
-      sha256 = "4754218612454aea0fe184e919efdabe1ba3a801c87bb2cbab85bab3654f0efb";
+      sha256 = "66d902c64f54716723aadb5dfd6f96dec008642210e24daf59c384f5a7c9ff79";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/skr/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/skr/Firefox%20153.0.4.dmg";
       locale = "skr";
       arch = "mac";
-      sha256 = "fb8cb07112e9189e17f50c26eed36084d87914f547a3578abe22846b4b7ed567";
+      sha256 = "c591cf269da9534a181db35b7b04bef43e3f86d731e2d4f34923499e87b84739";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/sl/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/sl/Firefox%20153.0.4.dmg";
       locale = "sl";
       arch = "mac";
-      sha256 = "c867df3f5c6f04641bf5fd52541b501f5e0bbb8072a3dc7a52736a012b3a908d";
+      sha256 = "5d1e616f434b4319b951464e29a74c7bb5696e25c6e48db2a99af9204fe9034f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/son/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/son/Firefox%20153.0.4.dmg";
       locale = "son";
       arch = "mac";
-      sha256 = "9bc81ae6c402a91860b4c0995df95be4a86e3bd222e79c1dda9e7799d89495af";
+      sha256 = "0d6cbc8590f984216ea301a3add37b01a06d69de62b9c24edcf82a9a677d8189";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/sq/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/sq/Firefox%20153.0.4.dmg";
       locale = "sq";
       arch = "mac";
-      sha256 = "edcabf82371ffa40abd42ec972bb519f66f3a2f868f0598b068c6b1d3bf88260";
+      sha256 = "8939f60963dd05de86fa58c70131dc167f52473550105abbf3f758eddb144c50";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/sr/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/sr/Firefox%20153.0.4.dmg";
       locale = "sr";
       arch = "mac";
-      sha256 = "94241ffa350696827b988aac36a37cee6a8dfa4688aed9ca24cd8fa3118ad01a";
+      sha256 = "eda25d7ccc6074408acd9d9d5c51bd6448f481135cbe47fc50e84983651d1076";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/sv-SE/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/sv-SE/Firefox%20153.0.4.dmg";
       locale = "sv-SE";
       arch = "mac";
-      sha256 = "4bfe26e82d00bf97a29a62b6654932e4eecc06d4496d651554853bc4d765e269";
+      sha256 = "6f3ba051266a6bc4157f79bc5005eafebde84bf393105a04c87b9551f289586b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/szl/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/szl/Firefox%20153.0.4.dmg";
       locale = "szl";
       arch = "mac";
-      sha256 = "724cd834b6b2ed0d1b4ec01307df8e26ee3827649064d105a4c7c9b2e3a9eec1";
+      sha256 = "1f6e780b35fe077204b7afd7588b594459df37f8dc7b48de32b852582e407fb1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/ta/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/ta/Firefox%20153.0.4.dmg";
       locale = "ta";
       arch = "mac";
-      sha256 = "8cb5e4dbe78b9a964ca84dbb3ad389676db74182bf058824bd46e589a5d7d1ef";
+      sha256 = "29aa3ffdecb5622fb6942586bb31f93ff7a9422bb48e03bde6678a0fd595e89c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/te/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/te/Firefox%20153.0.4.dmg";
       locale = "te";
       arch = "mac";
-      sha256 = "fb4e5378086c406fcfb8d9d0a1729d88798b9a119d2fff96e5ab83bdb4cfe735";
+      sha256 = "c3d0f4cee7badffd168b5b5f743383476aeb4063750dbd24a28a5040c0074ff0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/tg/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/tg/Firefox%20153.0.4.dmg";
       locale = "tg";
       arch = "mac";
-      sha256 = "c8e6e59fadf8782c16346622c4f09876047b5ff6d1e899e6230e4360dbd7dc60";
+      sha256 = "3b2765d67f4297bcda5c8282c090010d385d7e1be505e49a537f3bef44d49cd3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/th/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/th/Firefox%20153.0.4.dmg";
       locale = "th";
       arch = "mac";
-      sha256 = "7f7cd9d285885bd4d6c95720188a7cd39b61032d57d49bb3fc239547756350c2";
+      sha256 = "95ffa16dc4b64e7338ecee82952ea99fed0b30aaea5b269ca6274c1ca0e7c6a5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/tl/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/tl/Firefox%20153.0.4.dmg";
       locale = "tl";
       arch = "mac";
-      sha256 = "fefa906fa0cd7f54a295627863165cab1c21fed5f660b394ce87790579b269de";
+      sha256 = "e578492cd8972deb5704ad124e3a95f5ee8b140f15978ba93f8fd317bb90d877";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/tr/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/tr/Firefox%20153.0.4.dmg";
       locale = "tr";
       arch = "mac";
-      sha256 = "89f4ff2e6d3a4e96af30473001ec89c6bdc0375c5c7df88980a04ddb22781206";
+      sha256 = "be54564648b88fe03f42148324cb43c92b34b3d1da2ed34a027dea874fdf2ff2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/trs/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/trs/Firefox%20153.0.4.dmg";
       locale = "trs";
       arch = "mac";
-      sha256 = "ceb86e690c79ee992513e75dc0996b3ecb06a6c0832744cbb9d47dd3c1ba7085";
+      sha256 = "6e575c10c941af9093904b790ed39a38f65691586971aee971dda43bcacedbb8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/uk/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/uk/Firefox%20153.0.4.dmg";
       locale = "uk";
       arch = "mac";
-      sha256 = "4abc647f268af4e901b6e0cfe3631637584779fa2bb35d65f2f7f63ba44ef882";
+      sha256 = "40bf69cc265dbafd7bd7a2e668a1c5e21ea790153874fcb6d47edacf16bd113c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/ur/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/ur/Firefox%20153.0.4.dmg";
       locale = "ur";
       arch = "mac";
-      sha256 = "dc84eb5e9b09c3dad3c382d08033954e99a6614bcc0f9a5cb232308361414fb1";
+      sha256 = "dff9f3e522309caabe2a830b1435efeff625d714fdc21d457b5d679a0cb26223";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/uz/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/uz/Firefox%20153.0.4.dmg";
       locale = "uz";
       arch = "mac";
-      sha256 = "739a3fc0f65acc978a852f53f654abd9524ea4734f9ffa97a236bb17746c6270";
+      sha256 = "4920bafecc4d3e17bdf708ebb38302aac6d615c148ddb8d1fdc5f6681c4a663a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/vi/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/vi/Firefox%20153.0.4.dmg";
       locale = "vi";
       arch = "mac";
-      sha256 = "dee56a7d71582abaf3ab5db18f402bf24f827a491d74b90e2d2293eeb3e5ca53";
+      sha256 = "7d3bc90d03ca09e241a64cfaefe781fc5ccd456380f65b9dbc0f14ab5d0e30ba";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/xh/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/xh/Firefox%20153.0.4.dmg";
       locale = "xh";
       arch = "mac";
-      sha256 = "cf14a0267002b7adcd648e6f73f7243cecd0b64986c592e8c4ff979753709555";
+      sha256 = "9ed86089b08a6c3f5104f100180adaec8b074fcd75a5b532fb5d2eb6904754d0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/zh-CN/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/zh-CN/Firefox%20153.0.4.dmg";
       locale = "zh-CN";
       arch = "mac";
-      sha256 = "9b4c455525c29d3307d0c2801723e6dae21c7a6555d2021e671d78c74fcf96c3";
+      sha256 = "478fd938f5ee7dd5c0400f30e056ab43af17f577589a90f45f7e23170c8d11a6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.3/mac/zh-TW/Firefox%20153.0.3.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/153.0.4/mac/zh-TW/Firefox%20153.0.4.dmg";
       locale = "zh-TW";
       arch = "mac";
-      sha256 = "551483d7ec5df75d4dc3299fafd12f94ef337967d0929a323b8771a733c5d7d8";
+      sha256 = "e865cbf52501513d621eb42d668cd9a6017a1b45fb3fb5b19c4c18fd69340c13";
     }
   ];
 }

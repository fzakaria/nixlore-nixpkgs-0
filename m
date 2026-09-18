From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird-esr-bin-unwrapped: 153.2.0esr -> 153.3.0esr
Date: Fri, 18 Sep 2026 01:05:12 +0000
Message-ID: <564395.patch.d39f93fbddcd@nixpkgs.nixlore.dev>
In-Reply-To: <564395@nixpkgs.nixlore.dev>
References: <564395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564395/commits/d39f93fbddcde7b682cdaa8fed759d8ecac904a8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ef5129f3b773ad368a35f46005bc2dedbace3e68)
---
 .../thunderbird-bin/release_esr_sources.nix   | 530 +++++++++---------
 1 file changed, 265 insertions(+), 265 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix
index 44c0ef37a50d..d11d1aac0d1a 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_esr_sources.nix
@@ -1,797 +1,797 @@
 {
-  version = "153.2.0esr";
+  version = "153.3.0esr";
   sources = [
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/af/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/af/thunderbird-153.3.0esr.tar.xz";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "1fe7bdfdee68362ca40187cc0448ae2ec9f882dbec121e2b86163a67779e6898";
+      sha256 = "c76c4e550db9fff87a383a08759fe1a5e0aef66b532e7f4aef56cffd49e3f050";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/ar/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/ar/thunderbird-153.3.0esr.tar.xz";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "b5e08077d0e2851fa9e6e7ed16fde35b4e9a6cbbf3f21dcb62cb5e5c07d14034";
+      sha256 = "75d765713deef498778b381515b7e4f9476927c91bfb85d619cccecfb96d7077";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/ast/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/ast/thunderbird-153.3.0esr.tar.xz";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "e82d113a5db16f125ad293456071e7fa141b2986e4cc8e1b3a64f41a9912cc4b";
+      sha256 = "70f4bcca83df8132591d1b8818075574fcf722e300a3e3fd3b79b64daaebc6d2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/be/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/be/thunderbird-153.3.0esr.tar.xz";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "07f681d1d4329f0661a284e936314f49ee14aac4373d9735d4945a9e7a9d7318";
+      sha256 = "cdcd37ddb50a3667b7510140fdf1f508cb380ef28875e11f9d9ab3d712b07e63";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/bg/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/bg/thunderbird-153.3.0esr.tar.xz";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "9276efbc43ceb7c1c704220b365876be3bab4d822b5b376b7dfe193668e433dd";
+      sha256 = "fc56e1257d1c466336cc55b4909267a0188038bf3c02aabe244854242731f0d1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/br/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/br/thunderbird-153.3.0esr.tar.xz";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "34a808abed4db3a1ed10ddcb1300d2de26f2ef2b91a0e09d01879ae5400d3e94";
+      sha256 = "9fad678e6ccf9cdba693107cc85eb75826348e3726788a7e7f5ffba434c62a23";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/ca/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/ca/thunderbird-153.3.0esr.tar.xz";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "10f68edf61018351ac1b46181f7246510ea880aa48d15d70366722d8542941d7";
+      sha256 = "c1d40097b4ee7b549ca386f2a9865cf66f70d62cec4e88e80c4cbe96a293f51e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/cak/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/cak/thunderbird-153.3.0esr.tar.xz";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "c18f965168d4b05e14fe5df8b8941ed1d592a506b1470b804e531d707acdb74f";
+      sha256 = "e4545033f5ef92c3a79e70c08ba85d720ad441bf14fdeba159a0695005e62bc9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/cs/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/cs/thunderbird-153.3.0esr.tar.xz";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "0422caa36bf0877f81c286e82a949cf681fce619b0650aa4da2b0673d5c319a0";
+      sha256 = "f0bd0233804437111af028425a3daa4e79903f3ceb7eb999526f0606b667d5ea";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/cy/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/cy/thunderbird-153.3.0esr.tar.xz";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "0006d55c720c70063b8e164257e74246f5cd0244686ae8a685adab4be33fb74b";
+      sha256 = "b9c53df16c44dbaa463556bd57918633aff4d6db9da6246062ccd86f9289614a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/da/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/da/thunderbird-153.3.0esr.tar.xz";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "5256ea1a4357332d85ad845c0ee5b38e4cb7c34e2b368ff19edb5764e2231c24";
+      sha256 = "b2791ef456d9ffca4a0ce78ad6b682980c86a07990efc4c2c88f6ced5afc8659";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/de/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/de/thunderbird-153.3.0esr.tar.xz";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "a069e32f6d13f530f17e378b4bb7b36e46b5721fda7af002ba42f765ab741e81";
+      sha256 = "ce2628e1ebd534e270ec7840c0f21fe3eee2707716fec308a8979bc0c15675d1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/dsb/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/dsb/thunderbird-153.3.0esr.tar.xz";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "18e8d5dc217b20fa60c5ace54e31c6a245a235c68c7c409265e26ffbe506a87f";
+      sha256 = "2195d7d32f0f21b7cd3af3b5b300ba2b7faa7b99f3573cea6f00e1ecc2e4f4d4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/el/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/el/thunderbird-153.3.0esr.tar.xz";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "efa1ef527f4b5a2e68bebf121046456a13ca1f10d49afadf82411f34b433ee47";
+      sha256 = "0f452b8daef21b7f3129845d71dc6ae0423900550fb40a56a8851573f09a63d1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/en-CA/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/en-CA/thunderbird-153.3.0esr.tar.xz";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "a2a89bc55807fa9f5a5def1f74779b77e8b8b6bf1537f77228ae865424c89de5";
+      sha256 = "8b47350b4a98be047a386f1237bab301cc7f25cfb4f7a6b54f2e7ef963614c5a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/en-GB/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/en-GB/thunderbird-153.3.0esr.tar.xz";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "6f444f719f72f15e7b864f5a410aa861d480c4e34d62a714654450b452fa4059";
+      sha256 = "a8ae3049232e171a21d5a2167d07d5b1cc007d2b2b46f0aae81dd7366e7e2615";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/en-US/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/en-US/thunderbird-153.3.0esr.tar.xz";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "6902db36689ccd505e96def7c39cd16ff1c2de0ddb5e316f2c4b893295f8d0dc";
+      sha256 = "8222fe9b539a4f411f589ba60c5053396b6a9628569f14e078858a18b4bcdc48";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/es-AR/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/es-AR/thunderbird-153.3.0esr.tar.xz";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "a302ff0cadc897278acf5f854da4893588d8864ceb3a12bcc14a4a6fde8bf34c";
+      sha256 = "829f89e932bd0c6d302e5e39ed202a242bc04743986715fc5c0feaa99052a003";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/es-ES/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/es-ES/thunderbird-153.3.0esr.tar.xz";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "b71f4b21d2daa92fee7967cadee183cd65f8a35ae516d547c5985b3a02438f0d";
+      sha256 = "a9e1bb514112a35d9c76e22f66563c337c8618f626351d5d11fa2579b5fc482c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/es-MX/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/es-MX/thunderbird-153.3.0esr.tar.xz";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "56da87c76c2326144d6660d771920017295e8032e077bbf3175b6d30e8b52f52";
+      sha256 = "e4ff35518f74e72d07e560e89d1287ed5767f6348745b6f7c1851e0e43929f85";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/et/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/et/thunderbird-153.3.0esr.tar.xz";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "533301d7690fce8fda727d9ddcfc9045e780849013900d25019efa46db8ec7e2";
+      sha256 = "5a574eff3aebdda0c1b1b8ce9f593cc30b3b68c41c00e6d9524c5bba3a2d012d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/eu/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/eu/thunderbird-153.3.0esr.tar.xz";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "b51d97d4c8b9b7a9f4926fc8d06e9acfcf9a2692b2124ccdecc3426cf7be47e1";
+      sha256 = "99b0720be306cde6b033573717631195b60e57a8a1e9eb7769bc3453aa8a147d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/fi/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/fi/thunderbird-153.3.0esr.tar.xz";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "56aecf9696ed6db56acaff9cb79c985cb7f7c43b3d132e5d1864156e7ed81b1c";
+      sha256 = "584a19bed2f1e98708e42cfd265eb3dc95e9273326f5c03fdf185dbb2c7ab6e4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/fr/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/fr/thunderbird-153.3.0esr.tar.xz";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "7b7b79743d3a7cdc6e0eb1a860272b62394d5f538c393b68596e2b30ac22f710";
+      sha256 = "efc55e513b89b1ddf188e3217c0f8198e3e6880b287cd3ae44815885df46cef3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/fy-NL/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/fy-NL/thunderbird-153.3.0esr.tar.xz";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "fc2bca77165c0e7524b7f5be61520eafae9ea5dfa11427efc6f62dc1a0e0142d";
+      sha256 = "9c6e9d321029556eb553cd0adf4c23ec772813b6b0a2242fa6cd735b8decd8ac";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/ga-IE/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/ga-IE/thunderbird-153.3.0esr.tar.xz";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "9fd17f7a0e30cfa2978a751a13ea35e6a8a0ed17f1a5523e1d5ef046ec61e007";
+      sha256 = "e392d39c8213def72666f37b654a26ae0537f3601f00dc1328ec61d4bac6c8e3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/gd/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/gd/thunderbird-153.3.0esr.tar.xz";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "cf7d8d9d586c1bbd86c2a834242abca52a1349c4714216de963db54a1ec163dc";
+      sha256 = "808ee3d0dfca17b16ac3cd7f5b565ede3496f5939c248c8f0a84b6c7ac742ad4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/gl/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/gl/thunderbird-153.3.0esr.tar.xz";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "d91a493bf3604b8a3aada01cda7e9673f0a43c3956b083ea8719c02fc6a06c21";
+      sha256 = "3084151272af2e7b6d070340225bbb329ac82c49c9475bc7da342415e04d01dd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/he/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/he/thunderbird-153.3.0esr.tar.xz";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "a5e5cd527ea145d47e1664287d3b7a46b5dab12417921c0edd6d93e8be7fb6d7";
+      sha256 = "3379f056f3e4c769a641aaaecd0fa9e53f9fe6434769b1e8c3aa92eee9aaacdd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/hr/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/hr/thunderbird-153.3.0esr.tar.xz";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "2cd297dc3042de5b3c985d552bd0d0b7f47202d4b9962f941d3c9915ede2e4db";
+      sha256 = "ec99371e22af0e678d7b886ed34df382836bf3b5d1edd78a84669af690fb0971";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/hsb/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/hsb/thunderbird-153.3.0esr.tar.xz";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "8fa8db96d0e554b15f6e2bc8a4152f8a80468a47fca1523267cabca5f3c2acbd";
+      sha256 = "1c37999f505924f23065d3795d3f30c3147d18d11c2d63f992998cc7e03aa16c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/hu/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/hu/thunderbird-153.3.0esr.tar.xz";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "a3a2b1b42c31f1fd35faf2a5bdddcc5ece5a7843d650f808e3995906a3d057db";
+      sha256 = "7c1c267d9dd35610a3655e9569978e13a30d1611baf2332cca7e105f7301ae5a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/hy-AM/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/hy-AM/thunderbird-153.3.0esr.tar.xz";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "8ca3a06e5925ff14edab6c820c20a77b4e6ae7f928134a08acfd765e566cda4f";
+      sha256 = "efdd09c80bc13b4a6edec23fe46eff6f7edce2780fa69022b2a1b1dccca7338f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/id/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/id/thunderbird-153.3.0esr.tar.xz";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "1c3204c454b6f6ac9dfdd0d93f14fa5ea7ffb04e2aec338e0205d27cf732b554";
+      sha256 = "aed54c9994e6014ed417d9f836c214c743cb6a546d8fedd7e4342eb5d3b316a4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/is/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/is/thunderbird-153.3.0esr.tar.xz";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "4445a71c510f81715ebf4c7b8e378bb2a28ff148bb87c9763fd107e919c71868";
+      sha256 = "8cee1ee026bafd820fc2a96474fe82d8ad4ddcc61d956b8e1b585a893ca0336a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/it/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/it/thunderbird-153.3.0esr.tar.xz";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "efb8450038d43f4295819b869a6e13991c0ef5a3509bf55ddff4d824f6eab813";
+      sha256 = "c6af0ab3a814dfd2438cb18f9b347123b4611e11c3a9056f8bbd0be07d58d5f8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/ja/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/ja/thunderbird-153.3.0esr.tar.xz";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "2407af419db42600a5d2068d41e4e734211c878d18ed0bfc594ba281796411d1";
+      sha256 = "d436e31b8fa5b122fff1f8b8388fdaa83e84c1032ed57ba9795d027c6d8d7e1c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/ka/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/ka/thunderbird-153.3.0esr.tar.xz";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "e84e45e452841b0f11a6ef3af568b6aa37ee47a0eaa8a50fc5eacecc9b4eb800";
+      sha256 = "23789dcb2afe329ca0a7906bc84a45aea48a021eb570b87f51177725cfb3667b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/kab/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/kab/thunderbird-153.3.0esr.tar.xz";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "7849976e45d5713ee9d7f013cd36ae035c6631b81ba4506cfda435aa02ea2064";
+      sha256 = "cd065e4b9ce378a783a21ba60ec16d547f6136b0c81923f60b4e9058ded1eb37";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/kk/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/kk/thunderbird-153.3.0esr.tar.xz";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "efaa4005f55934ad6eee1609ec9bf7296fbc1aa13b4116792ff2ee79bfd20c4c";
+      sha256 = "6f2dc798c8814c610e40857d34304ace6ced06562d9710488af36bc514c6ebbf";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/ko/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/ko/thunderbird-153.3.0esr.tar.xz";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "06e826715faef05361d1bb7f307d5ebcb3665d29db2a33377b83e5b98898a09c";
+      sha256 = "6baa3681ae99efa0aed13cb61e61127ad02db123bf8558173909aacc10812342";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/lt/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/lt/thunderbird-153.3.0esr.tar.xz";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "3f5dc2741c49a1bb2c54c05f0e0d14092fce4cde7d9e2373a8c6bb731a567dfc";
+      sha256 = "088722881d12e16a9efe1c9091e2fa6d29fe76e866b0203f748910456c1d6eba";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/lv/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/lv/thunderbird-153.3.0esr.tar.xz";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "98c85158daf4ff3e77cd42a8430011d975c9fa5ed06986146f27aee7ab54ba30";
+      sha256 = "b84e429b0b592198105d9cae5c992d74f30b3e889810d9fd1d3449be1b7b4d69";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/ms/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/ms/thunderbird-153.3.0esr.tar.xz";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "d2a9700c9b6771b1774903f34ea2cbff04e12370b63556dd833272801edb0387";
+      sha256 = "983c5cdabf14117698d0d472bd5182b9c2ebd126fddb1e24370afe344df70e3e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/nb-NO/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/nb-NO/thunderbird-153.3.0esr.tar.xz";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "6138b462793ba2f3aad45425cce59ba75925acc22ee9bce13adbccf4e38bd1fa";
+      sha256 = "050777f57c0587ff190233b959081e710ab40c33957ccfd571978c815cf22b3d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/nl/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/nl/thunderbird-153.3.0esr.tar.xz";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "3a6adb51c41b900f2cd366dbfb2c9ee68fcf83174a6c9032a5ed10bc29b376bd";
+      sha256 = "ba0c1339a1f982724330699b48982d7f5a9984ab8b7e0e245ee9f64565bb2fa4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/nn-NO/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/nn-NO/thunderbird-153.3.0esr.tar.xz";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "503a5fbd5313c32eceed99dc56ed2cf8cde5f712467fc7e529b2d96e5527d099";
+      sha256 = "b057d22992187cc0e9eb5a3813e54c852103933c847aaf6f26c7c97684892090";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/pa-IN/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/pa-IN/thunderbird-153.3.0esr.tar.xz";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "8e55fb76262ca173aa7f58b34451b32498dce49b54dabc01106760e1d047c730";
+      sha256 = "2f4f08fcf157a12efd51d3ac95cfc80fc8ac1022729c72285656c010e56af9a9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/pl/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/pl/thunderbird-153.3.0esr.tar.xz";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "f69cec0ad3a8a697167a7afdc692ea9ecf271edd9c3f4b8f05269695979a53f1";
+      sha256 = "e6ef796d7a7cd960e581f1e1e74427d3d128b99e13e2d5a1b95bda4b9041dfdc";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/pt-BR/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/pt-BR/thunderbird-153.3.0esr.tar.xz";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "59245d179f1ec0740a911fbc1936c14c974b7fafba09c9725fb29622e6863630";
+      sha256 = "a67e352882cc79662193a7c6a8b801282c08589ac4e7893d0512b91e36db52d1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/pt-PT/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/pt-PT/thunderbird-153.3.0esr.tar.xz";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "712f6ed0b21caf858c3e8109d66a77e1d7f508e3461fab677d4156fb36621b15";
+      sha256 = "e1d97a16194ca0923e494fa0abb46a58e7493ef495f2a168517d75662bdf9047";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/rm/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/rm/thunderbird-153.3.0esr.tar.xz";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "92e06a0ec3aa48d40db25b97b04810dda65b2394bc1442688fb42810341cb810";
+      sha256 = "cb8b0e1ad97815b73e68b217f2bbb721ed6a84caeb7c507fc1661b0c9f2a67fb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/ro/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/ro/thunderbird-153.3.0esr.tar.xz";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "bd220b1adb435e1ebc1075ed31975727a2ab10eb2c1e69c0a396b62d0064ceb1";
+      sha256 = "193782b3d1e4ddb1a0dacb81d06af7acb28b8b858bacd9fda9a6954e31a5f640";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/ru/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/ru/thunderbird-153.3.0esr.tar.xz";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "e870ddf7e8f1b1c2c043a2c91c21bf1ab828006a77d68f1de369aae4cc2d6a6c";
+      sha256 = "10df482c4820290343c8d777a0182383a7dabe85cc1fda90cd1c1bfd62c52744";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/sk/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/sk/thunderbird-153.3.0esr.tar.xz";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "ff7db2bb5d3a9308530b14e5d7c43700d16a83b8fefe4d8488fa3f76e2dd7719";
+      sha256 = "694b9ed23b06bd9a590a1ac2a9b22206929c3eec159484d0d47260f16e2da289";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/sl/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/sl/thunderbird-153.3.0esr.tar.xz";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "6a62cba0a7696d822891d26c5ecc7f884ed591e53c3b9173ee08e599c9c33a3e";
+      sha256 = "0c4b208282953c74339afaf3579bf8a23bc47a20fcdd50d1b6ab6eab51a5f089";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/sq/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/sq/thunderbird-153.3.0esr.tar.xz";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "f395deca16f368e20c84df43561cb72899d24b140d83c35c17d32ef798c451a0";
+      sha256 = "8f4771944fe2cfa9b93fabc538f8ad532865ef924fb95e38f43b8c7f178a9772";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/sr/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/sr/thunderbird-153.3.0esr.tar.xz";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "2bc00b21dc8caa49a53163f4b6ecd475338567d67460f58546074d68c09ba64e";
+      sha256 = "e0c375fcacaa25e689067d015490a138b536b28203e687cf47dfa6e2bf603f06";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/sv-SE/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/sv-SE/thunderbird-153.3.0esr.tar.xz";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "46371a40ec88c528973196ecd6098b8065ecfa2794254b6a365cabb43d18ff07";
+      sha256 = "0e0edfe94a24906021d28df77d443f87cbc114ec604a9e615d09e127eb554dee";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/th/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/th/thunderbird-153.3.0esr.tar.xz";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "0751c9cc477b81df605bd63df3fc23bfda913b507e00399a9a876c08ea1caa01";
+      sha256 = "d811ba324b4be1e1038845c723ad8375c2fbd285419e48fef6997f7246ecf11c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/tr/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/tr/thunderbird-153.3.0esr.tar.xz";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "628672b757b9b2dd72a7ba0363ad8f811dfb096e7a62943fbe3ac702cfa7781f";
+      sha256 = "17a35d1940e76985c5df047a1eebf3956f47ab4cbc10e41636780155766b581f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/uk/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/uk/thunderbird-153.3.0esr.tar.xz";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "5a98260c92a1afe06144329aa6970e59a2fcaf407f5fcd420cc7b7e9d1cad6e5";
+      sha256 = "6ec9cccd1c9f98bd5f8cdb67e6db34457caa986fdfdcdd3b76db65c4fb84ebe5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/uz/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/uz/thunderbird-153.3.0esr.tar.xz";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "d6dae4b1b311e4c34f577fbe8ad021882d9874f3015d32af77c23c71d6e1b88e";
+      sha256 = "10853b03fd69689a0c5384fc7347192016ca9598fa81098436015f9732834d03";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/vi/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/vi/thunderbird-153.3.0esr.tar.xz";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "e22b61dd1f713fcaa8af7b15de27b6a9d4f85e7f1b0297481daf949ea32ca324";
+      sha256 = "6be32bc2b4683775ead6b1dc53a63ba477f4044cb618f3c1370f5e64a7fc4091";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/zh-CN/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/zh-CN/thunderbird-153.3.0esr.tar.xz";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "f27284c0b02cd4700981f18d69835c27019a498478afdcb50f59632e3ee6dbe9";
+      sha256 = "b9d8a0bd63ba4e7b2f2994e485e297a8d08b395f1da4d5e2b6c971ec23f58bdb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/linux-x86_64/zh-TW/thunderbird-153.2.0esr.tar.xz";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/linux-x86_64/zh-TW/thunderbird-153.3.0esr.tar.xz";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "6cacd3b7460efd23f2e1e7617340550f26a8750a5d52f5fd2cae028d0db38d2f";
+      sha256 = "1e86f3b193e2fa77a22a7365bc77cfdeaefe2d5a6b19aeb715e3dc6683fead52";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/af/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/af/Thunderbird%20153.3.0esr.dmg";
       locale = "af";
       arch = "mac";
-      sha256 = "4610834676a631c87b03bb150e427d5833ed10075bb34f3f1ea01c2e7f0bb417";
+      sha256 = "ddc93c59ef12200b76c7d05c45c2e9bfd3b064088d76821d6d143d1722d33089";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/ar/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/ar/Thunderbird%20153.3.0esr.dmg";
       locale = "ar";
       arch = "mac";
-      sha256 = "dccfdbd80e1e8fd5583c614abfdc4d1c8fd6430a8ec9653c468819d27be9cadf";
+      sha256 = "59a3094173f46922c4078dde271ffbcc9d42f70933ecff23d0d4ecfb45451962";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/ast/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/ast/Thunderbird%20153.3.0esr.dmg";
       locale = "ast";
       arch = "mac";
-      sha256 = "948d46993d8b39c6d3f59ff810557d02309f6de61a396d74f7a52c00ec4a1e96";
+      sha256 = "ea5242e7ec0ff36e056c39f9fb22a43c6748c4840474ac61070c2b8c2215acb6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/be/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/be/Thunderbird%20153.3.0esr.dmg";
       locale = "be";
       arch = "mac";
-      sha256 = "ca284efd1b96ead5cfbd6915c83e8f125a030def276acbf950bc4452828202df";
+      sha256 = "532793ca5b1f73e03474d9bec61970f1de921315d2298a5729b756e9eecc839e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/bg/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/bg/Thunderbird%20153.3.0esr.dmg";
       locale = "bg";
       arch = "mac";
-      sha256 = "b89d6ccb4124c9a0287659b9b86713d152545f47955fbf759352d8a9618857fa";
+      sha256 = "ee549f9b488dedc85f435ae683c8f2362d1ac6ec11536e8a35dea17483285019";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/br/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/br/Thunderbird%20153.3.0esr.dmg";
       locale = "br";
       arch = "mac";
-      sha256 = "ebda94a74ca60dfe6181fc5447128827da176a9890911a7ee21dd60ef3dcf42a";
+      sha256 = "ebc0d45ebd91820835ff323144a52a02b2dfb2f7e2cf8938bb8365b643da212a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/ca/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/ca/Thunderbird%20153.3.0esr.dmg";
       locale = "ca";
       arch = "mac";
-      sha256 = "37a1ee51803678108c32f28b15b6d78cdead6d949eaa70d6ea608e6d2d724d89";
+      sha256 = "a52bbfcc71e824fa0dec7b9c4b696d61d6bdc7bc2b9d49b7f97f1805063289bc";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/cak/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/cak/Thunderbird%20153.3.0esr.dmg";
       locale = "cak";
       arch = "mac";
-      sha256 = "67e3d31a8527b59c6133ad2f104bf5c98754a4f7574c955d9d9a969971ba7780";
+      sha256 = "523792172ec6a727aa584351494baf38318eff47376374e51592ee54d7c7c96f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/cs/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/cs/Thunderbird%20153.3.0esr.dmg";
       locale = "cs";
       arch = "mac";
-      sha256 = "e081da1dcfc4287a629c8cb1939be30673e0df925ce97366fdf9a205c5525bb0";
+      sha256 = "ac73ef25c5aedad87648597eb4a82a10766ee91e3d7956b97ce63e51462ca4e5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/cy/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/cy/Thunderbird%20153.3.0esr.dmg";
       locale = "cy";
       arch = "mac";
-      sha256 = "88979f33f6f6df42f09ca61cc176c4dd362b0f5bbf168bb9fbdd6d2f14814fb7";
+      sha256 = "fde9084bb1de6c9e5dc966e498f620771a280b68f26dea6d7264ded361d5ed8f";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/da/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/da/Thunderbird%20153.3.0esr.dmg";
       locale = "da";
       arch = "mac";
-      sha256 = "95976e5430ab4d33819dc28c0613289fac990b8adcb319a6d87defa18f94232b";
+      sha256 = "2d20af0366f19c8dbacd56189ef59e4a64602034b4d6d892835efaf9c2b8a4ed";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/de/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/de/Thunderbird%20153.3.0esr.dmg";
       locale = "de";
       arch = "mac";
-      sha256 = "e5267bda16c2594756b54ad36015af1f3e2b325558d60a049512946b53ec48ce";
+      sha256 = "6d5513e529cba4f95f795909ef0790229cebb7700704b1dae0c0188a9a404c6d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/dsb/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/dsb/Thunderbird%20153.3.0esr.dmg";
       locale = "dsb";
       arch = "mac";
-      sha256 = "54b43f7ccc2b2d7279c6338cdbedf3ebbfc64a8f1fdcffb749327d47283c059a";
+      sha256 = "dccee659fa255ef7911236ec017cb49119f74d136f9266d5ec1d3c29a8ace6c1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/el/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/el/Thunderbird%20153.3.0esr.dmg";
       locale = "el";
       arch = "mac";
-      sha256 = "fe91d6eae8a36f300bc00e08a5e41e2d5d5c68c3ae8c5fac10a550da2add93f3";
+      sha256 = "b03b3fb9ef370e786c912a5423fbcb4d4666668248e27fc88b3173d4f6d182af";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/en-CA/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/en-CA/Thunderbird%20153.3.0esr.dmg";
       locale = "en-CA";
       arch = "mac";
-      sha256 = "a2a0a67e370c2595354a8c199d6693c9e67c9901bd5e466b237bb2f50452f05e";
+      sha256 = "f259a6c9ca70b7b71a44492f428316e42686fd801fc5def65fc57433dacc612c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/en-GB/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/en-GB/Thunderbird%20153.3.0esr.dmg";
       locale = "en-GB";
       arch = "mac";
-      sha256 = "504c1f9536dc0f96f236a1d51b555a52700560da405c04f30eefb60b68fcb62a";
+      sha256 = "731d4e9072d6996e30e46c4c96b6889a3d6d81d1ce68a2f7422085655d0dabab";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/en-US/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/en-US/Thunderbird%20153.3.0esr.dmg";
       locale = "en-US";
       arch = "mac";
-      sha256 = "c0b3364c1bbf310aec610de9145aeab682016fd743dc8dd6e0aa1a53596beb47";
+      sha256 = "b37604ef9f8b11c58785e218887f6af015857592636658a78b02d93f9174ce8c";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/es-AR/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/es-AR/Thunderbird%20153.3.0esr.dmg";
       locale = "es-AR";
       arch = "mac";
-      sha256 = "7e31a1465b2cb1cfbe8fd23dfbd72e74b0b575142a1766ea9143e7d345369ed1";
+      sha256 = "41fc09195dfb583c769632da3b32e15807ead4bdfd5a7428b3b6a7e064bc00a3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/es-ES/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/es-ES/Thunderbird%20153.3.0esr.dmg";
       locale = "es-ES";
       arch = "mac";
-      sha256 = "019179ea483aef46b0a1f6db66454fa9e3321cc00980c4d0a54dd66cd5cb3f69";
+      sha256 = "aed7bd29c5690047a80e934fd359babdfc4280c019ae58f92873950a90e6a01a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/es-MX/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/es-MX/Thunderbird%20153.3.0esr.dmg";
       locale = "es-MX";
       arch = "mac";
-      sha256 = "35c126a3352a89ffd6c61b58c3f19636ec435b923c4a9e520062ef08efae107c";
+      sha256 = "f1e80862833e082d29e32c445cf8fd952ff4062a59bf8810ccbb260b936a7e26";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/et/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/et/Thunderbird%20153.3.0esr.dmg";
       locale = "et";
       arch = "mac";
-      sha256 = "1def993a3ece7f785c6f620c18dd327f258ba8dc4fc1cecc264a665999827e70";
+      sha256 = "45d8c64f683ac2d3c0a1abde0848393e2a1b665db740041964cbab2098ea8ac6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/eu/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/eu/Thunderbird%20153.3.0esr.dmg";
       locale = "eu";
       arch = "mac";
-      sha256 = "5a72e5bdbd365f25d5d1510bdb20365aca848164f91648ef5de17f459ef9a36b";
+      sha256 = "1b2d83f7655763a00d9bb04136c00d996396113e8c219be36da5b0ccaedeff93";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/fi/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/fi/Thunderbird%20153.3.0esr.dmg";
       locale = "fi";
       arch = "mac";
-      sha256 = "28d0bbac655815ecbc3b7ea837d5f3fcb7be8ef0a92ad2560f3e893e0041135a";
+      sha256 = "30529dbf80b606f924493e8820db6635275d248016a20f059432a2e1b45875a3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/fr/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/fr/Thunderbird%20153.3.0esr.dmg";
       locale = "fr";
       arch = "mac";
-      sha256 = "8cb9946d53fc8b45e4e1f5f3ae4d00d6227293a81195512a1ebec3e4254324d1";
+      sha256 = "9948176d61c90431015d0479bda3c8507efca4156504fefb845eda665750cca7";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/fy-NL/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/fy-NL/Thunderbird%20153.3.0esr.dmg";
       locale = "fy-NL";
       arch = "mac";
-      sha256 = "9c88ffea37cf345f7861189d1fc51e4e9b995320c0c135eeadbf9e75154e1e46";
+      sha256 = "d5580f6ad01388d63c5c550b558f592ff37705d10ad8e4192ea2dfae922a5c8e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/ga-IE/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/ga-IE/Thunderbird%20153.3.0esr.dmg";
       locale = "ga-IE";
       arch = "mac";
-      sha256 = "da97f223cfdc40e1c448dc5e2d5f46d65fbf3b0cf1e1ba8333c18abc27753ba4";
+      sha256 = "819936f5a20f7e65bd682accb95e7d64f5aac2b410d5a9ae35b8a300634c07e6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/gd/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/gd/Thunderbird%20153.3.0esr.dmg";
       locale = "gd";
       arch = "mac";
-      sha256 = "1aea716953e5d36024359129681732021ec26f3784e679239d9ef54c54367c56";
+      sha256 = "e601c50bb265b12fd7e0084c2af2b1d358d9716905554c4e9dbcc9e05cdd0dc3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/gl/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/gl/Thunderbird%20153.3.0esr.dmg";
       locale = "gl";
       arch = "mac";
-      sha256 = "c69433e06f0ea29f591abdeb433b5a5aa5e99c0a9e155430c7b8d577dfad1738";
+      sha256 = "1810393bfc91d9d690396e949f11c1c66ce9a562fe6dac8b9832622e4305f666";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/he/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/he/Thunderbird%20153.3.0esr.dmg";
       locale = "he";
       arch = "mac";
-      sha256 = "52ded866ac4c3d1ec972b23ab77a70f439cb5e48d866f36fd5df8f905e499b8d";
+      sha256 = "380857d8e353776215e9fd23ac22886853f51412394d63fb71ffe5ed853354e2";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/hr/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/hr/Thunderbird%20153.3.0esr.dmg";
       locale = "hr";
       arch = "mac";
-      sha256 = "38d6e7188c0609a0ac91f9306f88aa7e147d1d61a53d4260411170001dd38519";
+      sha256 = "c37730187a8a76b7242828a197ea74c0404a42706a010a359a197c62f7997aa8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/hsb/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/hsb/Thunderbird%20153.3.0esr.dmg";
       locale = "hsb";
       arch = "mac";
-      sha256 = "1c12f5ade32edaae8dc126d205acfda5abe5caec87634ed31defdc11e5edbf60";
+      sha256 = "b2de0f7b73041e185a4ed43a0cb75b7ab9f303fd798b3a1696c49392efede9a4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/hu/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/hu/Thunderbird%20153.3.0esr.dmg";
       locale = "hu";
       arch = "mac";
-      sha256 = "4ad897b31e2afca1a1ee202fa4fdb1337d3d18ad340ec4b71154d1d4e9e9b9ca";
+      sha256 = "d2cc481fba0facec7c2e59311440db7075f9b5db208c866a52e17056313454cd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/hy-AM/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/hy-AM/Thunderbird%20153.3.0esr.dmg";
       locale = "hy-AM";
       arch = "mac";
-      sha256 = "8bb4707c31cad83202cd25e0d695b4551ddfbf019fff6c0f0ca8cba70aa01b4b";
+      sha256 = "b8178458e732a3ba218f9c34b73a582b6fea58418c43ebd7b747da016ebeb594";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/id/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/id/Thunderbird%20153.3.0esr.dmg";
       locale = "id";
       arch = "mac";
-      sha256 = "9bae49190c90a5a9f050f129c130bd5a22e212fcc527428ccdd774e6e3e23673";
+      sha256 = "7561cfefad65f0a118ec54ce9e092227037ab4d0e01d7050c220d49fa93c264b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/is/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/is/Thunderbird%20153.3.0esr.dmg";
       locale = "is";
       arch = "mac";
-      sha256 = "aa85dd151437f303e91c987a2be930e9224d617faa12b4d0cdca49e5081021aa";
+      sha256 = "5e26139cce634a7ab3afb79120b2c9e3371dcaf2d66b4dabd761ead36aa45a89";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/it/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/it/Thunderbird%20153.3.0esr.dmg";
       locale = "it";
       arch = "mac";
-      sha256 = "755e2e9c42284c1213526d41dcc6a7c8f3cce744ceba8d1eb3b77d30ace372d8";
+      sha256 = "461f1f372f0b95a702e5d1226600594b31e43ebf9aa88614f51986dbfe0a4a64";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/ja-JP-mac/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/ja-JP-mac/Thunderbird%20153.3.0esr.dmg";
       locale = "ja-JP-mac";
       arch = "mac";
-      sha256 = "75b072d2e81ea5ccb679b551ecceccc4cec3a29c6a456d45df6e1d6985485dd5";
+      sha256 = "ee7fded813fd8a1b16e3ee6a5b4b2b8451f555b8a2fb0658aee59a18bdd2d54b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/ka/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/ka/Thunderbird%20153.3.0esr.dmg";
       locale = "ka";
       arch = "mac";
-      sha256 = "f817b7b20673504f7798aa7ba08be318e48436efa5fbd8b8999ce15c7e596b76";
+      sha256 = "de08e3b12b8ea06e30377877c4070bca5139ecdb87d12d338bd172184f96b09e";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/kab/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/kab/Thunderbird%20153.3.0esr.dmg";
       locale = "kab";
       arch = "mac";
-      sha256 = "38e2ac2ae8dfe549fa9f8b9397cb8e307d4b39645bb154ca2aedb70b48486ea8";
+      sha256 = "1e6f2655bcce6cfe58ab4064e7b35e3130f5b38e550504ae2424f518ea67990a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/kk/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/kk/Thunderbird%20153.3.0esr.dmg";
       locale = "kk";
       arch = "mac";
-      sha256 = "d1d045d802dcc6e11afc3fdd0b79b928a07b874b4834fe6a2abebf1ae9a59071";
+      sha256 = "8e1aa01ab183f159f7c940a98e86861b87c65c402dad0ff679cdd4c14d14e2ec";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/ko/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/ko/Thunderbird%20153.3.0esr.dmg";
       locale = "ko";
       arch = "mac";
-      sha256 = "6a9b04c009c999179715e9c3310b73d4eba7829ce36e7c482ee3072761ed8615";
+      sha256 = "00a29c4c9d56f6f8184266ff54f08c778d9e1dccc3630e7895e2470f0b996b83";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/lt/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/lt/Thunderbird%20153.3.0esr.dmg";
       locale = "lt";
       arch = "mac";
-      sha256 = "69748d9728c3fa825783d34fa63cef55a06f6ad4fd13099d196425bb58997d2e";
+      sha256 = "aaf1bc60d2696cc8c22915c7efa9028dd08d86508b87a4717abc418a59378af3";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/lv/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/lv/Thunderbird%20153.3.0esr.dmg";
       locale = "lv";
       arch = "mac";
-      sha256 = "5b86fbf5f5a1c65828b32bd0c5f5784bbd9c38c8234ff2ec30cdcc677ef4a0ce";
+      sha256 = "34a3de59f921f09f9efe11f5c4ef86255792349ae55968348ed5ab0e87d15e9a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/ms/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/ms/Thunderbird%20153.3.0esr.dmg";
       locale = "ms";
       arch = "mac";
-      sha256 = "e691e6593313fb1c5d64841bf7f45bbcf6f11cab5f3f04c34bad06ba74a42bd9";
+      sha256 = "6ab5a39aa008a69ea2ee4c2ac224f0485567926c0d1e95de44ef63371cdb496b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/nb-NO/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/nb-NO/Thunderbird%20153.3.0esr.dmg";
       locale = "nb-NO";
       arch = "mac";
-      sha256 = "06de45914527d8b8627ff03013c98a6918d6597ef12d4e4c85267a455a218dde";
+      sha256 = "4ffe53595dca94aa8cd988d4f9c725c921d21e36f689904531bd90e99b59078d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/nl/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/nl/Thunderbird%20153.3.0esr.dmg";
       locale = "nl";
       arch = "mac";
-      sha256 = "1cef0712304e1f47df8f6e0b40f4023cb6a925b15c1716e9c887bbe14ba801b5";
+      sha256 = "2f463b7dee857f50b97233bb691496e831e7668c6bb6674e7709c5a8e4e7832b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/nn-NO/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/nn-NO/Thunderbird%20153.3.0esr.dmg";
       locale = "nn-NO";
       arch = "mac";
-      sha256 = "a277ca27e0bbcb0cd884f6322fb609cdf16b3a439b5f342aba3538e43c17e1be";
+      sha256 = "13244ca8f3dd54529ad7369a5888ca9a275f2e3b5dcdbb57b22f492c4d9642ba";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/pa-IN/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/pa-IN/Thunderbird%20153.3.0esr.dmg";
       locale = "pa-IN";
       arch = "mac";
-      sha256 = "51ee804971a2d82ec045fcc6ceafb70d6a5db975ac04d997c694d20c3e2ab2dd";
+      sha256 = "abe4764c06f2dcc4df87d26350a582c9e8bfa764f3b7779a1b08a45ba7140086";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/pl/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/pl/Thunderbird%20153.3.0esr.dmg";
       locale = "pl";
       arch = "mac";
-      sha256 = "84848ec7fdf0150ecab874dff10c11737153a450f39738351009367d7310ce9f";
+      sha256 = "d316cfb771899756fa255ea8f2811c1d55a827fcb899b3e74f9ac0e4a18499e6";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/pt-BR/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/pt-BR/Thunderbird%20153.3.0esr.dmg";
       locale = "pt-BR";
       arch = "mac";
-      sha256 = "f4137c3efba8021a97931cd16afe1746aa1f850d9eab2abd4dffbf8b6bbce03e";
+      sha256 = "67065b8f0ff6c60b1786f689e61f95bdbd4221dfec86f406ddd2159a69354e9d";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/pt-PT/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/pt-PT/Thunderbird%20153.3.0esr.dmg";
       locale = "pt-PT";
       arch = "mac";
-      sha256 = "303e991efa56a78c55b9640af8a756e66e1f8d565becfe50d56b62ed04b12245";
+      sha256 = "39284c4e43271ad1e844d667c306fef0553dcc5e5ada9775c60325a4856335c5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/rm/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/rm/Thunderbird%20153.3.0esr.dmg";
       locale = "rm";
       arch = "mac";
-      sha256 = "fe0b79c2909ac1e3a9e46b83796e59f602250c011656f8d5632ee0fc1052d5a1";
+      sha256 = "3e3c02bd5ffbe215047cba40af67f7d754755e6fd5607a4ce937475eb3455ec1";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/ro/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/ro/Thunderbird%20153.3.0esr.dmg";
       locale = "ro";
       arch = "mac";
-      sha256 = "9508ae758432ab87420afb24ad3dc573e94e0942391342f80313194f038439e2";
+      sha256 = "cfd66f5b67f998046e016d2eb7f0b6d3c4345dab8805346d500a7e9ad739abdb";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/ru/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/ru/Thunderbird%20153.3.0esr.dmg";
       locale = "ru";
       arch = "mac";
-      sha256 = "5479fd6d23cf2d96e7035f147d1b871f9362eb7f37ca2c684f2bc3dec2e739d4";
+      sha256 = "40b81589364fa9c6a4d617f8a4bf82cdac6d334ce9c4ff1da2b2bb42ad6a16f5";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/sk/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/sk/Thunderbird%20153.3.0esr.dmg";
       locale = "sk";
       arch = "mac";
-      sha256 = "f113f845803b58354003c716f2a185002ea3dfff82257adcec8ff2d96dc81249";
+      sha256 = "0e868b5677afa7cbc0ec4f98e22bfaf046d0f3eec62a5c6427c9df74e4db281b";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/sl/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/sl/Thunderbird%20153.3.0esr.dmg";
       locale = "sl";
       arch = "mac";
-      sha256 = "14afe0bb79ab4228ce79c94e5761b784a6b7d11918d0a4e56e086b8196a269bc";
+      sha256 = "dfeaebd41e67739edb3ac3eb47a1ac96de71011ec6fbbf08921333579a9396f4";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/sq/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/sq/Thunderbird%20153.3.0esr.dmg";
       locale = "sq";
       arch = "mac";
-      sha256 = "d5bb5e8762a216a35499f2df9548c1856f8bc8650bf14d402f422603a26889a4";
+      sha256 = "668b44a69adb21dcd9db067a96d96dfed1a2d014e22ed3f98d43bb17e630fdfd";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/sr/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/sr/Thunderbird%20153.3.0esr.dmg";
       locale = "sr";
       arch = "mac";
-      sha256 = "10157e19d53b83af0b79270c62b993ba43f383189d5f8ef0e5f9540a4a22f304";
+      sha256 = "d1a950dd0f7639f38d036444b3518bd7fae6dc7f869e96f4a9928e6313139faf";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/sv-SE/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/sv-SE/Thunderbird%20153.3.0esr.dmg";
       locale = "sv-SE";
       arch = "mac";
-      sha256 = "53132084f035110e42ec241001141b3fda6a58fd9e57bfbdf76a82b6150110a6";
+      sha256 = "722cda6d6f1dc7834d90e765f3c25b42d1f1550836e9c987a3664fb3d2fcb55a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/th/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/th/Thunderbird%20153.3.0esr.dmg";
       locale = "th";
       arch = "mac";
-      sha256 = "186004f0b082d1f3f75c01cac3236b723712a7b3c1a189a9b620a03bc6c9f0aa";
+      sha256 = "bbaf0a1a53541a9a02696e56f8798d0b3161bfc9e93c0ecda11d8f546ca01f32";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/tr/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/tr/Thunderbird%20153.3.0esr.dmg";
       locale = "tr";
       arch = "mac";
-      sha256 = "dd4955be051a6144afd36ddea796d5286df268bb5cbe03b31cdc1c18b051920b";
+      sha256 = "4ccfc8ad37bbd8d15741acdbcc6c6650aca156b02f3418ab40dd04cace8cd814";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/uk/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/uk/Thunderbird%20153.3.0esr.dmg";
       locale = "uk";
       arch = "mac";
-      sha256 = "ff1b259081f23a564c438359eddce8f8544f0eb171ba3b02a2665d553c5b0a5b";
+      sha256 = "5f3d5e1dd9c48e7021bf2cd57ed54a91fcbef5a7ca2a4f30e9061fac386c89df";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/uz/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/uz/Thunderbird%20153.3.0esr.dmg";
       locale = "uz";
       arch = "mac";
-      sha256 = "7fd499ba73334dab87c240bb427c371a54b4c957947c94e8942a5df6f4f1f938";
+      sha256 = "6d3cea1ba85af1acdefccce84aa3f3bbb3776f6cbf9a27c25b8765fe0e9c704a";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/vi/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/vi/Thunderbird%20153.3.0esr.dmg";
       locale = "vi";
       arch = "mac";
-      sha256 = "12581eee82fd7de4ecb864558e221fb4ba6e7ff617f140558c47390cb0f48885";
+      sha256 = "6a9f1257eac536d26978daf5b5ecfa0453f70d6b304d758cad9ffad6cca56ed8";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/zh-CN/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/zh-CN/Thunderbird%20153.3.0esr.dmg";
       locale = "zh-CN";
       arch = "mac";
-      sha256 = "f0eca6b2e5a4cb5a0efb94e85ddff0adeae4716561454dd5ff81d60fb1d2b03e";
+      sha256 = "b0f5f81289373f711b13a9c97d0907a28206d9a77d80ff54419bbca5894b90f9";
     }
     {
-      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.2.0esr/mac/zh-TW/Thunderbird%20153.2.0esr.dmg";
+      url = "https://archive.mozilla.org/pub/thunderbird/releases/153.3.0esr/mac/zh-TW/Thunderbird%20153.3.0esr.dmg";
       locale = "zh-TW";
       arch = "mac";
-      sha256 = "323a7e25132abff783528a81ba044a90e1ec118803015ac366f0915cafd533a9";
+      sha256 = "c2e838bf8721eaaccd3e05d9a71e47bd4a392bab6db26a835d33c356f1c25d10";
     }
   ];
 }

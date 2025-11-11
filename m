From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] firefox-bin-unwrapped: 144.0.2 -> 145.0
Date: Tue, 11 Nov 2025 12:50:56 +0000
Message-ID: <460657.patch.04593d3cd272@nixpkgs.nixlore.dev>
In-Reply-To: <460657@nixpkgs.nixlore.dev>
References: <460657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460657/commits/04593d3cd27248c71e7297ce2dc4e008cd4f706a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.firefox.com/en-US/firefox/145.0/releasenotes/
(cherry picked from commit c4252a173f2904cc730bbb8d3b2ac63ca1cce0f4)
---
 .../browsers/firefox-bin/release_sources.nix  | 1856 ++++++-----------
 1 file changed, 619 insertions(+), 1237 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
index ce4c0c84701f..6ea427975c1a 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
@@ -1,2477 +1,1859 @@
 {
-  version = "144.0.2";
+  version = "145.0";
   sources = [
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/ach/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/ach/firefox-145.0.tar.xz";
       locale = "ach";
       arch = "linux-x86_64";
-      sha256 = "7e45794db35ddf1413c56e095d0d49a41c4edf458c3173f15525aa6d93ffa220";
+      sha256 = "4d15f661721929921ea248448a2e0c4dda567bc68efde771d4fea670ef235947";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/af/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/af/firefox-145.0.tar.xz";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "550f1996154e0f56c674f83c384b312f99aea4a517be1c0741a1afa6e4089b42";
+      sha256 = "7af7aa9e47724db2249c33fc92553236b826b7b507d9eea8f41bd16e62950f65";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/an/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/an/firefox-145.0.tar.xz";
       locale = "an";
       arch = "linux-x86_64";
-      sha256 = "ea0199428b3ee2ca105d58741746b434dfbc1930b58e52c4106d193677f2d536";
+      sha256 = "2829ecba769bafea59ee74e50dd3fd357cef2f4dd4dd529f4d7567be7d75c41e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/ar/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/ar/firefox-145.0.tar.xz";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "cd666dea75d9cfa9feb2d477e69435703347552ca943dd143d6e4957fb1becb6";
+      sha256 = "15c195f03dcec6132f7fa1ee748e1466d53040b3605dfad5aa7abd66de547ac8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/ast/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/ast/firefox-145.0.tar.xz";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "dc055903b566aef91ddd6908b93d46231795f7604ae74bc89b17083ef91c72e8";
+      sha256 = "550477bfe7da8aec98ecc33d8564669edbed42f3861c18cb59036414bc788639";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/az/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/az/firefox-145.0.tar.xz";
       locale = "az";
       arch = "linux-x86_64";
-      sha256 = "4fa4ed8d2bb0734ab3d562d0784a4c8e1d049b381361598bbc8cb50bfb4c36bf";
+      sha256 = "a9ef233c6534d465bec08c8baae3da804c7e0c87baf0fbadbff42f8969e7da25";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/be/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/be/firefox-145.0.tar.xz";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "b56cb8e5d82ec4ded34448177044e3244ee8fa1c3b29f5671a263e56aae95223";
+      sha256 = "10bbee0a87bd1ea5db06f5cc9b1a6c230aacdc9d93b994e0a1307646e9ebf03d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/bg/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/bg/firefox-145.0.tar.xz";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "8e94d5ebb9ad9e29abd2ee1ec263225fdc72b51beccc61686431ea7a570093c5";
+      sha256 = "06168583ea016b97e4d56a358182bd2fa3a0b1fbec7f55fcb0c09eaabad5eee7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/bn/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/bn/firefox-145.0.tar.xz";
       locale = "bn";
       arch = "linux-x86_64";
-      sha256 = "94aad140d24f47b16272ddf780d68e214dd95ed865e4bdf16808e07773a4a728";
+      sha256 = "99c189041b673caa6fd0e936e8807ea35e9c8ad5168c71be9efdfa1b4c8c139c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/br/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/br/firefox-145.0.tar.xz";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "1a95629d4603e2fe2486cce81d6be7df8de8e451cc95a3333e795d4ef4853378";
+      sha256 = "f9e6139cb944cc8d634afb01a9be05cacba22a9f92875a30a819d1f969576cd5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/bs/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/bs/firefox-145.0.tar.xz";
       locale = "bs";
       arch = "linux-x86_64";
-      sha256 = "8c1882f2fddc4dd6cdd9ed51e0b594cd7fb6a87196e70b28c1be1e253e43a62a";
+      sha256 = "b7cacf9ae51fed418d905343c6593e52f5c2a9081b61760ae8c2ab78a90c1514";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/ca-valencia/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/ca-valencia/firefox-145.0.tar.xz";
       locale = "ca-valencia";
       arch = "linux-x86_64";
-      sha256 = "a26c623ce88560f6e5d2375fa06550369d8234c3f4d02bf9e266759d279068fd";
+      sha256 = "abb20338452f4dc17c681be6fce48ecb83241afb3d0653e69515e2fbbf707ca9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/ca/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/ca/firefox-145.0.tar.xz";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "636edf0457323271f043ad473d05613f9ad5bb759ecf888ffff1cae5a0522fdc";
+      sha256 = "c87063dfc38a405f7217877f9e902b480b44e504ac1c6232a2ec11daf3a95513";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/cak/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/cak/firefox-145.0.tar.xz";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "59367101a287b02b802610b932456258cabe6553e61054d8549ea0265b4d029a";
+      sha256 = "4f573023f56eaad2341873b57b9963ffc6b4855135a9d03a5431b21332555bb7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/cs/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/cs/firefox-145.0.tar.xz";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "4ffa115b5fc7b6f15398d11377f92857023b0b8fa09c06ff3795cf164f3e8c34";
+      sha256 = "b10b0e113bbb61b90534b2162d3f64a5384fbfd0885ce96190189d87f10b3a94";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/cy/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/cy/firefox-145.0.tar.xz";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "27387bc01562958a6eb2e38ead13aa3a1d252b5e3c1c7c67a707170c26c09096";
+      sha256 = "fe7f20adadd98234b1a9470b1db76e4070b5b521077d55702d722b7b9929649f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/da/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/da/firefox-145.0.tar.xz";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "6a1c63862d99822655804ee9a0879d0c8aabf735ed4a1ebe70662325c1cbec6b";
+      sha256 = "d0272a18cb8e8c10813f0a8e595562e60be973c908463d710fe39dce142a796f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/de/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/de/firefox-145.0.tar.xz";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "ba9c3a60300e3f29f36338ceb786ebb7d2ee1770bc42c2a5232f7e4565c38f00";
+      sha256 = "69e3e761445b3b3a7da4a9604d01de2ecfee5c8715409a3093d5de1ae2150367";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/dsb/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/dsb/firefox-145.0.tar.xz";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "e4e5bf0a216ec5ce0783314010497ecd7c9dd5aa633ae6dfdf4ebc6b33fee327";
+      sha256 = "3586b36c609a52e89b66d67af9ed16f1831234ddb79ebbd07828b405150ee67a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/el/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/el/firefox-145.0.tar.xz";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "e7f876dda346ee86eecd119035d175f8c0f08c3218b0e74cd525e02efcb41d85";
+      sha256 = "60ab0c79e0f8bdf281009c0ada81c9ae4e613819a23a6b66f0ff9b62ab37d9b0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/en-CA/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/en-CA/firefox-145.0.tar.xz";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "1d342ffd6b2fa8ba7dcd5f44b530cc6bf8b844c56f1a40eae8f04dc15464b9c0";
+      sha256 = "033c42a59b4f9363ebc3011a52bbc1181d2bf4f627af60cff0e3e06ff6815333";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/en-GB/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/en-GB/firefox-145.0.tar.xz";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "f9045b1748fec6f315a1fb915a6a396ad39720980beeed9f3042b9204a7393bc";
+      sha256 = "ddc6edce610b853d1472eb83344d7cba6c0f243c09e700c16dce561361ddbc45";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/en-US/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/en-US/firefox-145.0.tar.xz";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "19cada8e7b6f4f00c450411578b4c241d2d50a0a566a1cbe8181fa950b6c0ad4";
+      sha256 = "00fb922cda6bab971e02bcbfb77923b0a234388ed7d77c23506ca0a1a61d4a86";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/eo/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/eo/firefox-145.0.tar.xz";
       locale = "eo";
       arch = "linux-x86_64";
-      sha256 = "77e8fef411b7f6d62d17c6767ef2a24fb29bec7d7dea8cb6961441f96be9e7d1";
+      sha256 = "3116fdf9c7b7ac34bef39a7b72d5e8bd0c86f6feb40cf86cf3a8f6361a57134d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/es-AR/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/es-AR/firefox-145.0.tar.xz";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "d34a7501644715db101c91da6a82ce2a44f33acf6b26cf425fc4939cd0471f9b";
+      sha256 = "66611a74df0cef048af0939849339056174aa7f0f01626a2afa2efd14d9aff63";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/es-CL/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/es-CL/firefox-145.0.tar.xz";
       locale = "es-CL";
       arch = "linux-x86_64";
-      sha256 = "e022d3542480bc182c610164974b1f5f7e0a2e65d49fc12e7fab2081ecf89c6e";
+      sha256 = "bb0e14c079fbca4b50c9c6b59a95ec94911bfcde9c42a70e6231128d213fa4db";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/es-ES/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/es-ES/firefox-145.0.tar.xz";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "4dc4c0126139e6ea1a0b3106e8d48e588c6686af553939897eed7456ce02ff79";
+      sha256 = "65bb855be8a32e44dfb5b2906a121c121eaf33ec9cca9e0ee6b494f91192027b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/es-MX/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/es-MX/firefox-145.0.tar.xz";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "5df3a223ccc615d199d675888df57062245c9da4838f17f0fa5c33a5068a7eb4";
+      sha256 = "5d5522fcda87dd5ca043994cd0c02ef790303d30905aba1827bd501e38d7427f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/et/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/et/firefox-145.0.tar.xz";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "6cfdb806d7b9f2340d70f03f9aeecd0ca0bf7d80ff0ab3cda49daf163d0f887e";
+      sha256 = "494db46f42e4cccc509d042aebcb74d5addde5c36c065e23541d31ab5a619f47";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/eu/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/eu/firefox-145.0.tar.xz";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "a40c96c721d6df8cc0eb64d0b416ef0f671ba764a3f3b722e19f943ebd4acf81";
+      sha256 = "54fd2956ffe041f60bbcb7df033684ffe797588773be3baf94666896956948bb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/fa/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/fa/firefox-145.0.tar.xz";
       locale = "fa";
       arch = "linux-x86_64";
-      sha256 = "131e402bacecc004a6a1315c7f04979b0dd1cc9e9f42f0daa0ef69d0341a3d56";
+      sha256 = "dfccae1a48250a60fa6fe1461fc0e40c279c773108be34fd636095c462831efb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/ff/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/ff/firefox-145.0.tar.xz";
       locale = "ff";
       arch = "linux-x86_64";
-      sha256 = "73ba6eeea0b27cfe195bfa6dc1d8240385b71900c5615494ecb3f2ad975a5fd4";
+      sha256 = "2ad7ec000027df2773381a7fb12ce8217b67924043faefa1f5a5470652584fcc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/fi/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/fi/firefox-145.0.tar.xz";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "c04e53e58435bfd68aba287c554c552f75e43d7477c1715427161135e8177b33";
+      sha256 = "6685ae93abcffb9b61cbf91ab0069acd7d353960d07ab542208cfa07d0d8698a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/fr/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/fr/firefox-145.0.tar.xz";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "db6a56735af0fe0a63b86fcbb83dd4e1b6db9381f74327105cd0f3c0e76eb2a4";
+      sha256 = "c62c13743a096df13a1144a7eb702bfb05bcd8a1d942ebc8407f00074de4e52b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/fur/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/fur/firefox-145.0.tar.xz";
       locale = "fur";
       arch = "linux-x86_64";
-      sha256 = "b432475a2672f18b0ba8f5c603118f0ed4f2c66c98f811219e6bf7f4fa7bf78d";
+      sha256 = "338b2d9ede247e9e1a3beafdd91e365a0d4e7a72c92045651dada05d8baf8d89";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/fy-NL/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/fy-NL/firefox-145.0.tar.xz";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "bfc2faf0abe3ed44defea419823b08d972363a46db2802a38f609a7e19427596";
+      sha256 = "ff54ad48623d46d1c85f3facec499be70c09b177a11fa1e23f0ffc92b492fbf0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/ga-IE/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/ga-IE/firefox-145.0.tar.xz";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "ec5d53eb8adbdc9956d5f70bb4e5592bfc89dece55f1f0a1ce88aaf0649a0fa7";
+      sha256 = "c325c6cbdc80838b19982bc5ec32765b6c842b784e17690680e0c31ff3f7214a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/gd/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/gd/firefox-145.0.tar.xz";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "7c300672d9adeacdc56c39c0a153fe4eaa181b41d32ef724affa021dd42b2a55";
+      sha256 = "2984a0d4f0524636fc1932a4d01ae902c5ebc78f54d8f6dbbda194eae1135fe1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/gl/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/gl/firefox-145.0.tar.xz";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "c67d19f9cabe8b99e45bf40c5def74b8a8ad7bd35ac37d4c3bd2c2bebc30b906";
+      sha256 = "49f8bed9ed7794049b94cd6b4c13caf3e2db46774ded00bd87a7f53997fc1187";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/gn/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/gn/firefox-145.0.tar.xz";
       locale = "gn";
       arch = "linux-x86_64";
-      sha256 = "3b4eb76cf6aae9457c9607965fbab83978e452e1423886e74f5ba37a23a8553b";
+      sha256 = "cd738ad854281cb4edff8676430e79bd2dd83256164bfcc3fe652ff35df9fa8d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/gu-IN/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/gu-IN/firefox-145.0.tar.xz";
       locale = "gu-IN";
       arch = "linux-x86_64";
-      sha256 = "5aaf7873735a9680404246583ccaec89a6bb10203a6348b9a45d85addf7bb426";
+      sha256 = "10a353ece6ea7650e80b77d96197880b3f7dd5e1efac1b9a2cf49f60ba95d6aa";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/he/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/he/firefox-145.0.tar.xz";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "0ea295cdab9db2c5cdd1b4130eeca030674702d7beb8337a77793e637e9e6730";
+      sha256 = "c41d68ea658cc3c5505c0d28a2f94238e96cba47af1027ba1d784c481d8ae20a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/hi-IN/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/hi-IN/firefox-145.0.tar.xz";
       locale = "hi-IN";
       arch = "linux-x86_64";
-      sha256 = "de17f4171bb06a809c88e847180fec1f9623faeb08d3446726c535a10cbf21c6";
+      sha256 = "af6a8bf344b6e906917729c5afc73f9c8d1b47a8549a9e6022341549e0791136";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/hr/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/hr/firefox-145.0.tar.xz";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "dcb72bcceecd709e7d108ae7add24d7b6778d51d5b2c6fcb6626c9be1db71122";
+      sha256 = "af1d87669880c6e458f13f1412b083c6742f4d1363dddeae07ffbe61bdd3649e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/hsb/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/hsb/firefox-145.0.tar.xz";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "626720c530f780f76a4b85bfcda0efc95111ddddecfe9a6c9b51e9069f303f86";
+      sha256 = "91b7813b2e818146c74b14409652b2ee217ab1c8d913ae3ed9fdf791a1d5a912";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/hu/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/hu/firefox-145.0.tar.xz";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "3421a30ffa161a1b53226c71b840261c929740faa9afefc10257615ddce82856";
+      sha256 = "0fd8bad6fb56819e11a6cd4776a034a6b9c0690023870808227104f008f84435";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/hy-AM/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/hy-AM/firefox-145.0.tar.xz";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "b91cf0cecde24b0df85e08fd4a16da8807a0b17b22617b58e694f44c5ceb5e99";
+      sha256 = "1c701ee14dc09f3a4a803594a9ee052fea33cd7240338d327b1ec4a44440dd7d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/ia/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/ia/firefox-145.0.tar.xz";
       locale = "ia";
       arch = "linux-x86_64";
-      sha256 = "be3692e5e768314323b5fb91d1580b4393518cca11fa0ab3ce955cae846bc216";
+      sha256 = "684428eea2b1483dc7fa9fcdfc944843cbc5e896860602a0a2325e1387fa8af0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/id/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/id/firefox-145.0.tar.xz";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "f3f0777d5dc18accbe01b0482655d99fbacdb06dfc950efc9e270b8aa965455a";
+      sha256 = "836b8b188bab7eb8eb14aeb3ca336b4023ee91f968e41ded2a974714313a5c2b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/is/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/is/firefox-145.0.tar.xz";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "a7ce692c905ae4f21851ee87cf47629d6f5dac9815570fb2ad66b663bde614fd";
+      sha256 = "b8cab4bb7063cdc5be201e319bae96e357ab93ad46fafba68b4a59b6c4ceee26";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/it/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/it/firefox-145.0.tar.xz";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "5af46b899c60155352918163234e2b9f7c350d33f0286e1f66d4875b8fc1034e";
+      sha256 = "f7cbf267e295f8544e987298f6c1b7ee77d10f1e5b3ec2b14143970c78babc4e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/ja/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/ja/firefox-145.0.tar.xz";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "08a924da54992e394f2593cca82ae2fff78f0ee8bc7924331b4405534f155078";
+      sha256 = "69496b17d6409a7fe800f6666e298038b2222a50c86da79d6ef83959bb57326a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/ka/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/ka/firefox-145.0.tar.xz";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "319f77233c56ac7759c136b12b074e8203d4ce62a64348cb57b8655959b3f874";
+      sha256 = "9a1af04b34020bb36f59533feeb7fb411c451641c2b488b3ac918321a2774c3a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/kab/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/kab/firefox-145.0.tar.xz";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "2fbab95d7d83b506ed62a157f8260db7177fb1e19906a6b44b36d4a35420fae0";
+      sha256 = "3c576319b1fbe68a295efe6d2fe4110735c906bd14a29fc56c6e35f584164cbf";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/kk/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/kk/firefox-145.0.tar.xz";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "af9049f19742948d707f0f3b82587307bda66f051b03370d78afa3aceeda131b";
+      sha256 = "c0776da07bddb90f9c835671c92524a2e3d2e376c12479b9430c9cbadc678ed7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/km/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/km/firefox-145.0.tar.xz";
       locale = "km";
       arch = "linux-x86_64";
-      sha256 = "2e424fffca692783a50ba570edb30c9e26bd8917427145e741799d9eeedf0a42";
+      sha256 = "308e7627038f1126499109491a765b37d8200f08d7850c78648ec4c3c4bac8e0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/kn/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/kn/firefox-145.0.tar.xz";
       locale = "kn";
       arch = "linux-x86_64";
-      sha256 = "3636c150313f13a04a4fe5032385fa98afb6aa7704edabd8acc6882082bb0bdb";
+      sha256 = "766ec76c86c13dc006e4e3ed3e2af46b8688e182b2491829fc257ca5a972a75c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/ko/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/ko/firefox-145.0.tar.xz";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "dcda0089ecc7f122f295b4935fff81529c80109610eac2badbbac11e4bbc5317";
+      sha256 = "64fab1af84d70a930c3e74cc474e2a874145f14764df60eecaed04921eedeb76";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/lij/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/lij/firefox-145.0.tar.xz";
       locale = "lij";
       arch = "linux-x86_64";
-      sha256 = "6c4db883c3deaffa774c0993d6db3dded3366f01c9f0124ee0837b7104ae19ca";
+      sha256 = "65117c44ceea26106cdda87d6243b2a448f107c18b9621964f2ceceb4c27a560";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/lt/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/lt/firefox-145.0.tar.xz";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "9d2b558ab824ab2dea88b11acba5990f2e8a0fcae2daab27728d8f9555145404";
+      sha256 = "a98870c48442a5c8cd6e1939d7a9de300663b26bb22793e6a3438f9106bef91d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/lv/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/lv/firefox-145.0.tar.xz";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "1e77f42c42200645c2a4e4f4ac21945caaa922e8f52b51f598392dfdf45a02f4";
+      sha256 = "8571588cc2e91381ec6cb6afc4703e9b86d26b2209bc14b6ffb5b3a8ce59f283";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/mk/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/mk/firefox-145.0.tar.xz";
       locale = "mk";
       arch = "linux-x86_64";
-      sha256 = "3ec9a4456c39c0476a586c1f6c1ad9ec3a8a44f53e872f9497ab5908228eafed";
+      sha256 = "200afed0f2478c74546c5bd4692edaa2c75bdb899a1c75f98a58035a7a42bf06";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/mr/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/mr/firefox-145.0.tar.xz";
       locale = "mr";
       arch = "linux-x86_64";
-      sha256 = "a02e1653a141f5d47ba366d067cf982e6a6e775d3df426625fb79ef9f74cbf40";
+      sha256 = "57a3e565ab195b6c800cfab0409e5090736c81682f4f54a89492c4854304a9d1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/ms/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/ms/firefox-145.0.tar.xz";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "7414325720e6bf0ea71ce8287f003d21ef8d727130fea95e33427e5248c9c113";
+      sha256 = "7bc9e23dd121f5671d4417f9034145c3eb7750256adb87441dcd812467d05139";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/my/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/my/firefox-145.0.tar.xz";
       locale = "my";
       arch = "linux-x86_64";
-      sha256 = "6567e01178377dcd4b99d8436ed91d3a3b981ec807f6e837eb8f3492f1bb2912";
+      sha256 = "c7fb98233d9bb27c9ace033322eab86716ee22917b32424cc4f978ca2ae6a4b2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/nb-NO/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/nb-NO/firefox-145.0.tar.xz";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "a808557c7c43dadbd8b47544d6d2fdc6cafe00f6cdceab81e1b3389d779ab07b";
+      sha256 = "b0f874cb90c258a0f007f5e278c15bfc61f69263f14fc0d2c7eb673031918542";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/ne-NP/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/ne-NP/firefox-145.0.tar.xz";
       locale = "ne-NP";
       arch = "linux-x86_64";
-      sha256 = "b462561412d9a976b5c97ec6f68cae7a2cd5a4489ed542288cb6525c109c1833";
+      sha256 = "d5475daf221264734c9a567a1bf3cee826699ab031529ca4353e40a1f70d3cf4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/nl/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/nl/firefox-145.0.tar.xz";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "40e56ae3e7ab86b392c902cda465f8de50ae26f4060c2517faa6c715690037d2";
+      sha256 = "96c07699a1b8a1b632ddf12646809d594c906e3646781f91511721f43574a50f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/nn-NO/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/nn-NO/firefox-145.0.tar.xz";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "2ce7c2375cfc076cf9434c671eb6d7e9231f6e2100c395ecc7ab0169e249cb84";
+      sha256 = "11afee09dfb383d43975701fc2a69f65898cfd7f162144557fd96b29e4fb49b2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/oc/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/oc/firefox-145.0.tar.xz";
       locale = "oc";
       arch = "linux-x86_64";
-      sha256 = "2031a489accc3b3e0fe173d55bbb0894b30e566143357d2fbf5a5796f8d62e55";
+      sha256 = "170091be8454b3ee5e5748c9b035f1508131e75b8fd01b8abaca606ecfe2d0a3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/pa-IN/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/pa-IN/firefox-145.0.tar.xz";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "893bc03dfc5c0373051b3730c986cf3a6445a5bdb63ea821e9c69120eaa336aa";
+      sha256 = "f0c6a4a4c22d29ec922debcfc0392cff18598d70a775c823b7f350205a57105a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/pl/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/pl/firefox-145.0.tar.xz";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "6610c954f80923fc5880c6501ecb5753612d2cf65f7ddf6bbc99aa8fa4006a4b";
+      sha256 = "d381efcfcfe3e674a1fdb5ab7ef55c962fa2aec44bd7e2628a6f09c60c443a72";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/pt-BR/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/pt-BR/firefox-145.0.tar.xz";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "e8a65ec70a395527e47e4c758140bffac7ead085503c41685fd69f4c3e0e01b6";
+      sha256 = "bcd92a55af30b7d090281c5a387d5ea043ebb99ea981e23b537027e59bc5be97";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/pt-PT/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/pt-PT/firefox-145.0.tar.xz";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "4752f5cd1b731b541f9756ee4b13f519aec6f7246212c4ad612563b3c6b6bf16";
+      sha256 = "eeb9fa85ddfd22b22834392b7cd493f73476de6faef27668e63fc8913b2c6ee3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/rm/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/rm/firefox-145.0.tar.xz";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "84d896edd16b19802e1215cf1504d4d83734cd68f545a3bbd261d9b1d0705a41";
+      sha256 = "0076aab55046ecd58d385147674f6707ba92b9549f30e6b7316f2a310a5232c3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/ro/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/ro/firefox-145.0.tar.xz";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "80f072a8b791fc4a2341ebeb0c93235e384cbbf8dad17d0420297eaa1dc5bd45";
+      sha256 = "ef52f9510cad8b1ac27ce61f7facb55a49893cec2e3e0e7113f327fe0aeb3afc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/ru/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/ru/firefox-145.0.tar.xz";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "cc51ac11860edda1ec99aace92df84b6e5560afeb0bf8048d2091f2c5635011d";
+      sha256 = "fa6377b2306928b1b53138348616aef8870f88f85c32f39406e5d56a8010d483";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/sat/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/sat/firefox-145.0.tar.xz";
       locale = "sat";
       arch = "linux-x86_64";
-      sha256 = "c4d47f92537e48b03cdc530b20400d29c831f7f2da5720a5f7ef7126c1f83e7c";
+      sha256 = "836e0a84d7f3afd59fc3ccd9292751c474036205cde290c25ca63320c6b99e4d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/sc/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/sc/firefox-145.0.tar.xz";
       locale = "sc";
       arch = "linux-x86_64";
-      sha256 = "7a01d54992be2184b5d3fb94e70666d2482258eb38a600889a504a1ed90467ee";
+      sha256 = "0a3706632caac321d77631c357b0e20e61260bbf33954670d67e534148ed599c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/sco/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/sco/firefox-145.0.tar.xz";
       locale = "sco";
       arch = "linux-x86_64";
-      sha256 = "247d8489f7214326d20aa94aa9b762fea29022662d73f1f878d8f0a1ee828226";
+      sha256 = "23aeb109afd785430efcbc4f6b4ad419053d6be3e88d158e427d11ea988aa829";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/si/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/si/firefox-145.0.tar.xz";
       locale = "si";
       arch = "linux-x86_64";
-      sha256 = "4d4e4ed53d9115db40359eca310835eaf52f1965f3c240f29fd6493f7a3f5854";
+      sha256 = "b008f731a647cc2280022cbd82c7197b26679238a1cfb8c19f813cdc24207e88";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/sk/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/sk/firefox-145.0.tar.xz";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "c2d9371e56ccbbcc1e6bd5b19d2beaa1c2c29373a158accbbb273b713a09a985";
+      sha256 = "7e082cd94fe59730968695699fd06ccfd68ed6c42209fd13dae47c6b2fbfef36";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/skr/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/skr/firefox-145.0.tar.xz";
       locale = "skr";
       arch = "linux-x86_64";
-      sha256 = "95d178307507d0b64e7a6aa3a69a7237489abdc55da934453d7b1dad4102922d";
+      sha256 = "545a79004372b54461259531a7d88802ad0d9813281d146abf44dffdfa2e3eec";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/sl/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/sl/firefox-145.0.tar.xz";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "2b8804ce516065930145bf3c90a6b6fe1e780bc5e89b386bc7ea044aeb6f1ef4";
+      sha256 = "a4125c14305a95e71dd5f8ab226de22385e3c3f5e8308314bf78ce34bea02eec";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/son/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/son/firefox-145.0.tar.xz";
       locale = "son";
       arch = "linux-x86_64";
-      sha256 = "751edd86d6f5202947d89950322cd0cc19b256ed38847f0da6687cb3f4105a69";
+      sha256 = "ff020916c51669b35564b6326e1e1fa372695897c4282dd2a0c24699b9b71d6b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/sq/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/sq/firefox-145.0.tar.xz";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "ea96f34dbc754b77fe49cd6672c129efac397979e8f010178bf7b146ba9ab9fc";
+      sha256 = "3f103488773a02bda2f7ffb8089006a8004c633dac8e12d0e95162b724394808";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/sr/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/sr/firefox-145.0.tar.xz";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "d3500b8094c20f3473f5f579a6a3816c6ef9e02a8b1b9e45071d3d883a1c9f86";
+      sha256 = "7483d866801d674dbf319e6c03fe4fce00d23ef4d4f5670de56c0e81f6f9affe";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/sv-SE/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/sv-SE/firefox-145.0.tar.xz";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "29ef15a65eec545488c89c52e5bc0f049455fef00f2b5ad40021f63f5ce8f07f";
+      sha256 = "b9c5aafad13ca9ef0c2e1e879b461b68f3a6d06d66cf455e034dfb3ab839d2c7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/szl/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/szl/firefox-145.0.tar.xz";
       locale = "szl";
       arch = "linux-x86_64";
-      sha256 = "7b82227c5acf5ecc35140763a0ae7f1e46c35e489be9dd1ee758a59b2ffdcf8e";
+      sha256 = "fc13f0123b7c6e4f84a5e5a8430471c72f2a7b45b5641eccb4bf494adfc94f4e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/ta/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/ta/firefox-145.0.tar.xz";
       locale = "ta";
       arch = "linux-x86_64";
-      sha256 = "0b792958ab94f2bf0f34ad210878c0ece850bbe1e5ec7e509bc038670fa0bcdb";
+      sha256 = "2299f56aa81b78a9e8c6a9c448a4e173030a823de73acdbe6b9c84bb260b745c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/te/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/te/firefox-145.0.tar.xz";
       locale = "te";
       arch = "linux-x86_64";
-      sha256 = "bed6a5dbec4b1b1575521016e844a7184b27228a03344d3d478873e7429830ee";
+      sha256 = "1a066d9d01b476c975055c9727400b0c831975511f243389fb1898026fc5eeb5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/tg/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/tg/firefox-145.0.tar.xz";
       locale = "tg";
       arch = "linux-x86_64";
-      sha256 = "7299c4b3d3195849539b6bcbf75d72ac60020012d50c8cbd70f4d9145ecb3a76";
+      sha256 = "2ea149b32f7a179a6ed89b87f565872dff9a68134f6cba8cb65343360b3f132b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/th/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/th/firefox-145.0.tar.xz";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "307b8a89aab146adc47be50e0f6edbbe11c0810d086a71d4c595c008f6a59bd5";
+      sha256 = "4ca150c8111273fb921238beb5aedb5c023af9860f57578055fbb03727153a8b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/tl/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/tl/firefox-145.0.tar.xz";
       locale = "tl";
       arch = "linux-x86_64";
-      sha256 = "7c1af9bda50ed54b78478907031daf86bb230fd859d57a315ddf3f6363661e4a";
+      sha256 = "80a7464f6f8fa235af81c88e280996406b86c5ca5fbad774bc8c58f35401c6de";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/tr/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/tr/firefox-145.0.tar.xz";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "2f917f19f2ad6700faad72db136016b924e7ada721fbd5bef874f7bb2cd6d67d";
+      sha256 = "ea8d0bde88e4dfa170a2fdb0cca2732782b5702008c72e6173e71785e40430ab";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/trs/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/trs/firefox-145.0.tar.xz";
       locale = "trs";
       arch = "linux-x86_64";
-      sha256 = "e98313cf291ab1faf0163999d5f9dbf3d100c98592b6e6a1f200c848ef0c3ac0";
+      sha256 = "4a2a6a67f667d7d23ca69eec54ed894e7625ff1cd65f5b0a54bc176ad6046a5f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/uk/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/uk/firefox-145.0.tar.xz";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "4e0924cead5c2945b06668137bc185f09f52ff53c6b91fc2c73b355dbd2b6ae6";
+      sha256 = "abd16c1dc83547d26c4f0e2ee0740e357effa71b224d863427b3e20f32c4b4df";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/ur/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/ur/firefox-145.0.tar.xz";
       locale = "ur";
       arch = "linux-x86_64";
-      sha256 = "c850b863e2a39d396f7ed9192f6638ada1f3156159bb3d3eb4360910b6480f66";
+      sha256 = "65ac8df440d1c390dcd184c95b29cc582a6e6972da0fcb9e2c8ad98f9813918d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/uz/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/uz/firefox-145.0.tar.xz";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "281d0f78c7c2d56d053038d8dccdabfb1735aa1192b97344f20449bc24324ebb";
+      sha256 = "9f4549d3689511db976b5cac62b2397ef10bab0101fd8314cb2bf61bcaf03c58";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/vi/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/vi/firefox-145.0.tar.xz";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "274b5e1c392a627f5af0dfefe08c201a5785612b4a95d63ecb15131166f28a05";
+      sha256 = "d527cbc046cce8628bcd7a3e9777f3e6b2bbbb2c685a383c8661d2dc0ec02d23";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/xh/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/xh/firefox-145.0.tar.xz";
       locale = "xh";
       arch = "linux-x86_64";
-      sha256 = "b8604821fbcd4d4f2017a9d52beea18053273e3ce301a6d28499f6e92ba9cc97";
+      sha256 = "8060835564b86835846a15a476bf69afbed7998c392603b18502b9b92e5f2e4e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/zh-CN/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/zh-CN/firefox-145.0.tar.xz";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "181038eaf941ae282e3b62de2dd3da98612592993331ab9c84e2e0520da3108c";
+      sha256 = "03f7cff02e6693fdc46cae338adb4db274be7af6aa29f2dad87308bddbe21b67";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-x86_64/zh-TW/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-x86_64/zh-TW/firefox-145.0.tar.xz";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "20736e75d4099a2899660cb347381ba442088bf355aedbaccf4a74e1ee6631e1";
+      sha256 = "ff613fe08961f382d7f5ec66691fd24aeeb2ef3b86b03aa577a0cf3bdf97662d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/ach/firefox-144.0.2.tar.xz";
-      locale = "ach";
-      arch = "linux-i686";
-      sha256 = "7b39806600029498d6f28c6ac5f371625838819e05e8bbfe3f3daa72eb186d82";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/af/firefox-144.0.2.tar.xz";
-      locale = "af";
-      arch = "linux-i686";
-      sha256 = "6829e00e5a55f1e5d8013f210a9932de2d4c75d600de816eb35379cd13f60dd8";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/an/firefox-144.0.2.tar.xz";
-      locale = "an";
-      arch = "linux-i686";
-      sha256 = "a611d5bfc8805ec751a8dc88dc2f107dc9716bcac9ccc6f3e2cf1b0a95151b71";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/ar/firefox-144.0.2.tar.xz";
-      locale = "ar";
-      arch = "linux-i686";
-      sha256 = "605041c0962a533a7ed7ecd3712c93f4725f92eb469e45348a2e7bbe95c7206a";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/ast/firefox-144.0.2.tar.xz";
-      locale = "ast";
-      arch = "linux-i686";
-      sha256 = "5f6192dcc095a99aa1f3314184b14e7ca20ebf40430d786948870c376fab0f57";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/az/firefox-144.0.2.tar.xz";
-      locale = "az";
-      arch = "linux-i686";
-      sha256 = "48279f92ef20b353b66bbd19ab612cdd48736983949e2f5e913189443b7fcec5";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/be/firefox-144.0.2.tar.xz";
-      locale = "be";
-      arch = "linux-i686";
-      sha256 = "ac0d61c4c77dc9a874c2e2c252e20c2c8258b4cd66ac032a3c47f777745eac13";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/bg/firefox-144.0.2.tar.xz";
-      locale = "bg";
-      arch = "linux-i686";
-      sha256 = "161a820d3e22e87c0ad4890a1ca81298af26fe66e72f1860de8428d3b8918a9d";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/bn/firefox-144.0.2.tar.xz";
-      locale = "bn";
-      arch = "linux-i686";
-      sha256 = "7e9ab5597134ee92bb126363918a249d6bcd83b728571d97ee973a60c3e82d69";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/br/firefox-144.0.2.tar.xz";
-      locale = "br";
-      arch = "linux-i686";
-      sha256 = "f57b8f13b6715b0ec2e9b36f5f96fc4e8ab098c8e206c8792d644644bc12353e";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/bs/firefox-144.0.2.tar.xz";
-      locale = "bs";
-      arch = "linux-i686";
-      sha256 = "102117546666381824c38718f625f8ff202f9c25bdb2ce3de52dc1bdcd78e159";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/ca-valencia/firefox-144.0.2.tar.xz";
-      locale = "ca-valencia";
-      arch = "linux-i686";
-      sha256 = "32dab2c72f8344db1d724e5c70b98cb00ed4d344605eb439db5a6df27cb44040";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/ca/firefox-144.0.2.tar.xz";
-      locale = "ca";
-      arch = "linux-i686";
-      sha256 = "66d955990cc8f88b6d4c248854e2800a6d584f1a8c5e5625720a6dcd1f4c41e2";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/cak/firefox-144.0.2.tar.xz";
-      locale = "cak";
-      arch = "linux-i686";
-      sha256 = "4c79ee03e898a4b23a168164003a0be88d023e63bea5d1f387b17dd5eaf86398";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/cs/firefox-144.0.2.tar.xz";
-      locale = "cs";
-      arch = "linux-i686";
-      sha256 = "71510f758802d552d8cbd8df29464b0f3c54d409970b3788902f2dcd37ffbb01";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/cy/firefox-144.0.2.tar.xz";
-      locale = "cy";
-      arch = "linux-i686";
-      sha256 = "1ca7e8f48a1c62c2ab70b8b8b322d5bf99068bc7da5f4183ba4d8be51a21d977";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/da/firefox-144.0.2.tar.xz";
-      locale = "da";
-      arch = "linux-i686";
-      sha256 = "fbd24bac75bf1fe5ea8405b154a316d0517ccf7f9ebc2749bed81e67479ab6cb";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/de/firefox-144.0.2.tar.xz";
-      locale = "de";
-      arch = "linux-i686";
-      sha256 = "cb4e0b1808a53f05b5b25b03373e24c5bae2223c37064408defbb1961e2f6999";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/dsb/firefox-144.0.2.tar.xz";
-      locale = "dsb";
-      arch = "linux-i686";
-      sha256 = "cae50c1efc9fb41482cfb501b2983481127096d4a0b73bd3f9dbb3bd55d2dd35";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/el/firefox-144.0.2.tar.xz";
-      locale = "el";
-      arch = "linux-i686";
-      sha256 = "eb26bbb640efcd9495baa3ebf49cd138e7ca454b9a11802546f7124fb594e8a5";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/en-CA/firefox-144.0.2.tar.xz";
-      locale = "en-CA";
-      arch = "linux-i686";
-      sha256 = "e750294777493004f572d9071112fb16ab29ee053ee4240bd7daabc79ec307fc";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/en-GB/firefox-144.0.2.tar.xz";
-      locale = "en-GB";
-      arch = "linux-i686";
-      sha256 = "16309d074480b266aa515e2d85c315cd75700a22b2baadf9d43b5f161ec6fced";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/en-US/firefox-144.0.2.tar.xz";
-      locale = "en-US";
-      arch = "linux-i686";
-      sha256 = "ca5e152d9413163f1c4e1a2f674a72643a22c12b1e167e5a5c93166ed0612aec";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/eo/firefox-144.0.2.tar.xz";
-      locale = "eo";
-      arch = "linux-i686";
-      sha256 = "ffefbbc63df45c978e7e44f33b0bef7e2439171cd4ac8e6217588f673df8e354";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/es-AR/firefox-144.0.2.tar.xz";
-      locale = "es-AR";
-      arch = "linux-i686";
-      sha256 = "e8a5cd8e9377a1f70c6396ead4c7f2b3a45367259a2c7c21880534f27552474b";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/es-CL/firefox-144.0.2.tar.xz";
-      locale = "es-CL";
-      arch = "linux-i686";
-      sha256 = "ac2f9b548be3756da028d0697ec2999e10fe02d49a57867d0b4e2934a36319a7";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/es-ES/firefox-144.0.2.tar.xz";
-      locale = "es-ES";
-      arch = "linux-i686";
-      sha256 = "f0bcb6e96ae74eaf804fa0913798ce665fb5f6b8a4d6d172305c16af375e4ef8";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/es-MX/firefox-144.0.2.tar.xz";
-      locale = "es-MX";
-      arch = "linux-i686";
-      sha256 = "a480b132546a912fb7821455b24151a51a9722a55905bffac397b3fabf5c177e";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/et/firefox-144.0.2.tar.xz";
-      locale = "et";
-      arch = "linux-i686";
-      sha256 = "063fbbaa120db7f99547f2be78ae55fc1ee3413c66069a627e60db3b68eb9e7b";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/eu/firefox-144.0.2.tar.xz";
-      locale = "eu";
-      arch = "linux-i686";
-      sha256 = "cee23b86c63280932182228774e0a3340580f6ac9a161ef31ff248401cafbd33";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/fa/firefox-144.0.2.tar.xz";
-      locale = "fa";
-      arch = "linux-i686";
-      sha256 = "88fafbaa3d9c57399ad62b7e5e914ea468c7d952d10c7039fdcbc28e42380645";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/ff/firefox-144.0.2.tar.xz";
-      locale = "ff";
-      arch = "linux-i686";
-      sha256 = "53e2869a5595bf5931161681078e46f277d354c6f99263c1073b223fa56df195";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/fi/firefox-144.0.2.tar.xz";
-      locale = "fi";
-      arch = "linux-i686";
-      sha256 = "020d9e13002b6f6294219320d3fa20f4b71bebc46e0aa70890da7f6fb77ab58e";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/fr/firefox-144.0.2.tar.xz";
-      locale = "fr";
-      arch = "linux-i686";
-      sha256 = "8cc2b5cb74929faa90c3f311159622d0734d936c6b40e843cec292969975ef3b";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/fur/firefox-144.0.2.tar.xz";
-      locale = "fur";
-      arch = "linux-i686";
-      sha256 = "949b3d57eadea30b6ae2b33e2613c705954e239f3f18e2795391396c40ddeee5";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/fy-NL/firefox-144.0.2.tar.xz";
-      locale = "fy-NL";
-      arch = "linux-i686";
-      sha256 = "c88fc015306d758a39ed588f029b1e9e2315d247edc461fac2f197849a21aae6";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/ga-IE/firefox-144.0.2.tar.xz";
-      locale = "ga-IE";
-      arch = "linux-i686";
-      sha256 = "e44c978632e912ba8b99b657dab61d5d702cc723cb26fda33ee608a128de2825";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/gd/firefox-144.0.2.tar.xz";
-      locale = "gd";
-      arch = "linux-i686";
-      sha256 = "1c98d1a876614a701047ad06b1b112b3f9a71671b74e031f6b7e6263ac96952d";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/gl/firefox-144.0.2.tar.xz";
-      locale = "gl";
-      arch = "linux-i686";
-      sha256 = "ad3b0afeb730fa902fcbd8e36b97be83fa4b5e7c12b8f892a60706914c8e7ac9";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/gn/firefox-144.0.2.tar.xz";
-      locale = "gn";
-      arch = "linux-i686";
-      sha256 = "60017d4518161585ac9df2f7a3cce4281b8e9c0fad3f59597984a12bc2a49d82";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/gu-IN/firefox-144.0.2.tar.xz";
-      locale = "gu-IN";
-      arch = "linux-i686";
-      sha256 = "d6ee3f920e8fa6d50d92050e08a35d361d3898a00cd8005267847032f3a6114c";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/he/firefox-144.0.2.tar.xz";
-      locale = "he";
-      arch = "linux-i686";
-      sha256 = "64e6eabf5693bfad0afac3535f10f20a8fd8f2bae53f6e67c39825f51c40a69c";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/hi-IN/firefox-144.0.2.tar.xz";
-      locale = "hi-IN";
-      arch = "linux-i686";
-      sha256 = "1d7b475b0456aad5b0e75db4284c5614f11491dcb2239192715dd4b0b192225c";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/hr/firefox-144.0.2.tar.xz";
-      locale = "hr";
-      arch = "linux-i686";
-      sha256 = "4adbde9ae8da1ff36c460bedcc1b822ed5c549940e5c06a638ee17b5d62d4243";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/hsb/firefox-144.0.2.tar.xz";
-      locale = "hsb";
-      arch = "linux-i686";
-      sha256 = "5757b883bb505ab7ec45564412d268f4edc3f8c55d537dcec8621303dc911f5a";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/hu/firefox-144.0.2.tar.xz";
-      locale = "hu";
-      arch = "linux-i686";
-      sha256 = "1e1835822f7537573db4444a6b2b1d7405098b9062fa850c7041eef64a5ea330";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/hy-AM/firefox-144.0.2.tar.xz";
-      locale = "hy-AM";
-      arch = "linux-i686";
-      sha256 = "3fc0e6b65ce4d3dba9d8e72f3f6a604daee66a84668ec9a4908e6841a7ab8855";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/ia/firefox-144.0.2.tar.xz";
-      locale = "ia";
-      arch = "linux-i686";
-      sha256 = "400ff72b0708b197e946d7e8abd711b99c9c9911d13fe73f404ebf89fae2c031";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/id/firefox-144.0.2.tar.xz";
-      locale = "id";
-      arch = "linux-i686";
-      sha256 = "4e5efbef2adc58be98c5e36733068027b358c98f6932a9e82b24a183a048ee72";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/is/firefox-144.0.2.tar.xz";
-      locale = "is";
-      arch = "linux-i686";
-      sha256 = "43bde968368a63c32275ab7019c02232d9200f3f21c042fcdf2ad91c94176620";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/it/firefox-144.0.2.tar.xz";
-      locale = "it";
-      arch = "linux-i686";
-      sha256 = "3d558aa80380bee0ac81ae7f35cba77e09ca9e1e73fadcc245f595d12d97ed7e";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/ja/firefox-144.0.2.tar.xz";
-      locale = "ja";
-      arch = "linux-i686";
-      sha256 = "49cc0d04c38a504dbe9214560493cae03b0d4e9825a5564a09f29af61d38e6a4";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/ka/firefox-144.0.2.tar.xz";
-      locale = "ka";
-      arch = "linux-i686";
-      sha256 = "e7681e399042d47ac3a15794093901d3f986c75309221938d475edfb8b417f09";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/kab/firefox-144.0.2.tar.xz";
-      locale = "kab";
-      arch = "linux-i686";
-      sha256 = "376e98a4699c0cdca2e554dc562aad6d3decbaf5e8f30717a1e66c24728e66c6";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/kk/firefox-144.0.2.tar.xz";
-      locale = "kk";
-      arch = "linux-i686";
-      sha256 = "eb34c13e17c87808e7e5c25fdee5e339bd53176e0a245da012bf4d7a19a7e3b2";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/km/firefox-144.0.2.tar.xz";
-      locale = "km";
-      arch = "linux-i686";
-      sha256 = "8a438855f9bf282cee760b4b9a9fb76e2f07a825e27c6192137d6346b44ac8e5";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/kn/firefox-144.0.2.tar.xz";
-      locale = "kn";
-      arch = "linux-i686";
-      sha256 = "86bbc6bae4064464aa2634d3be45b9afd1d174dee5fb9f0a718dd014040818ce";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/ko/firefox-144.0.2.tar.xz";
-      locale = "ko";
-      arch = "linux-i686";
-      sha256 = "b1407a96e6c7e5b52d51d8658e9b08d365807366a25d549d39ad0c1f30b8b6e1";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/lij/firefox-144.0.2.tar.xz";
-      locale = "lij";
-      arch = "linux-i686";
-      sha256 = "2a620434d1478642128f9822082c68ba1c1a1894749e3bdc191425c07d35ee59";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/lt/firefox-144.0.2.tar.xz";
-      locale = "lt";
-      arch = "linux-i686";
-      sha256 = "4da70978d044db5f8fcff53b92d65becf1dc332fcea97eda4ed5b34ef6b62075";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/lv/firefox-144.0.2.tar.xz";
-      locale = "lv";
-      arch = "linux-i686";
-      sha256 = "c6c7d90cf8943c9e6be37f9a51ba91899e8a3b61169fc983d6cfed9dce45391b";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/mk/firefox-144.0.2.tar.xz";
-      locale = "mk";
-      arch = "linux-i686";
-      sha256 = "9611d0500e8a59977c958b4e4da72b774ef3be89eb0aa29d0a65412da861b8b5";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/mr/firefox-144.0.2.tar.xz";
-      locale = "mr";
-      arch = "linux-i686";
-      sha256 = "b83ea428ef39ae7c39a6252bccb786ddaf5a254bd0859b1676a5a5383355c4fc";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/ms/firefox-144.0.2.tar.xz";
-      locale = "ms";
-      arch = "linux-i686";
-      sha256 = "7999d3685972d6d6ab3f6f8d1ba5423677c15990afa2efb6a8bf16948fbb2fb6";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/my/firefox-144.0.2.tar.xz";
-      locale = "my";
-      arch = "linux-i686";
-      sha256 = "46228bed0be400a766ec01af64ec525cd46150e22f06f2da8f846256450cdddb";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/nb-NO/firefox-144.0.2.tar.xz";
-      locale = "nb-NO";
-      arch = "linux-i686";
-      sha256 = "53a1c7761fc37229eb168d71243249278e6bb5f6bbf6de11d3b71546a04a952a";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/ne-NP/firefox-144.0.2.tar.xz";
-      locale = "ne-NP";
-      arch = "linux-i686";
-      sha256 = "6d49c881e82f563bdd89b991540b6db98101c5d84b164a029353fa2f4b215c3a";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/nl/firefox-144.0.2.tar.xz";
-      locale = "nl";
-      arch = "linux-i686";
-      sha256 = "0584812b1bcf47e9ecdf640b76586547d7e1558302ada5dd0c4e1c12078bf70e";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/nn-NO/firefox-144.0.2.tar.xz";
-      locale = "nn-NO";
-      arch = "linux-i686";
-      sha256 = "7398023d526ba8b4541e9116fc4682fdf46567e86328fc4007fe828e0ac75c7d";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/oc/firefox-144.0.2.tar.xz";
-      locale = "oc";
-      arch = "linux-i686";
-      sha256 = "6b6e59dfe45edd4eb594660a3ec2fcb15b98ca9abad5120fd2e13ef1a489cc82";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/pa-IN/firefox-144.0.2.tar.xz";
-      locale = "pa-IN";
-      arch = "linux-i686";
-      sha256 = "8dd14d1e7eb65e0734bf9fc9abbe8f61d688947e374f0afd60dc23c94b7f8b40";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/pl/firefox-144.0.2.tar.xz";
-      locale = "pl";
-      arch = "linux-i686";
-      sha256 = "5401e903267427d89e0993b8065b7073a99da0096e2a4f1bd9ae6add2d411b1b";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/pt-BR/firefox-144.0.2.tar.xz";
-      locale = "pt-BR";
-      arch = "linux-i686";
-      sha256 = "92bfc4f59b5a8941e6b56c44451e309963efa9770b154aec1b0eb2e1905c4a53";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/pt-PT/firefox-144.0.2.tar.xz";
-      locale = "pt-PT";
-      arch = "linux-i686";
-      sha256 = "51601c5f5a7ca0ef722c2b5ae58dfabec5be43d185f2cbe7bbbb4bf1cbdf8c49";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/rm/firefox-144.0.2.tar.xz";
-      locale = "rm";
-      arch = "linux-i686";
-      sha256 = "fb679d3e2344e8ebe6e4f847d80075b17f3eccdbc842fabe87f0d81f17de91f9";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/ro/firefox-144.0.2.tar.xz";
-      locale = "ro";
-      arch = "linux-i686";
-      sha256 = "d59c196e0d58ccdb6ca5860ef5ea4a47325fed37b0d15fb0445a1faa0ccf4e54";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/ru/firefox-144.0.2.tar.xz";
-      locale = "ru";
-      arch = "linux-i686";
-      sha256 = "676c164ef9c057c3f3a036dfa7daa92072084650a329bea73299bb4b4df78730";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/sat/firefox-144.0.2.tar.xz";
-      locale = "sat";
-      arch = "linux-i686";
-      sha256 = "335c2a78fa39496183886ec76d972386b8978c02c2aaceade8e1e3ab2639a05c";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/sc/firefox-144.0.2.tar.xz";
-      locale = "sc";
-      arch = "linux-i686";
-      sha256 = "5acab2be3edfb7527f817b68f7c4dd79c302ee4b9dd50610a8a436453bbb4485";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/sco/firefox-144.0.2.tar.xz";
-      locale = "sco";
-      arch = "linux-i686";
-      sha256 = "a05965f5a422e99c62aac63f31a16fe9b8ecf14b13712a9eb585e9d6336774e6";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/si/firefox-144.0.2.tar.xz";
-      locale = "si";
-      arch = "linux-i686";
-      sha256 = "ad085502904d55d84865d42db4ae503420a049ea131f3a8b4d8f43f8fdf2b767";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/sk/firefox-144.0.2.tar.xz";
-      locale = "sk";
-      arch = "linux-i686";
-      sha256 = "2d3cd5a3b33222770697e394ecd688720667a726bdba9aca7512c8873f379d9f";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/skr/firefox-144.0.2.tar.xz";
-      locale = "skr";
-      arch = "linux-i686";
-      sha256 = "7822098895520cb420f226ce2ec083b9eb30bd6c1b34c00d4da1d5bbe60407c2";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/sl/firefox-144.0.2.tar.xz";
-      locale = "sl";
-      arch = "linux-i686";
-      sha256 = "061d1f685cc629b60fe3893ce4d4400a32573b1e2a42e9d9ef51f3b1ddc0f1bb";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/son/firefox-144.0.2.tar.xz";
-      locale = "son";
-      arch = "linux-i686";
-      sha256 = "22152c6865574e00c274eec47e0dca5689c7ef3b53711a4c7ffdb5e6d26e890f";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/sq/firefox-144.0.2.tar.xz";
-      locale = "sq";
-      arch = "linux-i686";
-      sha256 = "e68e14298bd89f3432de3629baf3a646a796b741ff7fcbc430f3029f026730fc";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/sr/firefox-144.0.2.tar.xz";
-      locale = "sr";
-      arch = "linux-i686";
-      sha256 = "179991eccdfb8949f28462cc885daf29cff1ca708b462feaedf76222efb2ad96";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/sv-SE/firefox-144.0.2.tar.xz";
-      locale = "sv-SE";
-      arch = "linux-i686";
-      sha256 = "84c5898d6724ce3fc7eaa4c12b3071f1739caced9b1d99b41d2596343806bf99";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/szl/firefox-144.0.2.tar.xz";
-      locale = "szl";
-      arch = "linux-i686";
-      sha256 = "2a07f8031917f2c2e26d7f2c47600f560da4e8495194756163be4611b9c18b75";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/ta/firefox-144.0.2.tar.xz";
-      locale = "ta";
-      arch = "linux-i686";
-      sha256 = "b2665383ddadbd324cde72d08c483cabfbb581fd57d6d13bfacaaf7fd6007006";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/te/firefox-144.0.2.tar.xz";
-      locale = "te";
-      arch = "linux-i686";
-      sha256 = "3dc65e4d8d866e8f055b34e7afd4bd9f3efc069c5c00d47422b265cf5f2092bf";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/tg/firefox-144.0.2.tar.xz";
-      locale = "tg";
-      arch = "linux-i686";
-      sha256 = "f94650f8a08103e393f458f7405022a0eb43843613ebb129e9dc8b2ed294664c";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/th/firefox-144.0.2.tar.xz";
-      locale = "th";
-      arch = "linux-i686";
-      sha256 = "3fb5450d8b5f9cfd03ce6bc7b09b4eee8ff0ef2e9ffcbd7538c1c26a8009d316";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/tl/firefox-144.0.2.tar.xz";
-      locale = "tl";
-      arch = "linux-i686";
-      sha256 = "7528eb73e2983efb90ded2f92583a9c0bdbcba62ea37fc6ecfcf9363ec5e73fe";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/tr/firefox-144.0.2.tar.xz";
-      locale = "tr";
-      arch = "linux-i686";
-      sha256 = "ae9b472de5befda28c03656dd85196a63e0532db5c850b4eb6661bb5e57d8f90";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/trs/firefox-144.0.2.tar.xz";
-      locale = "trs";
-      arch = "linux-i686";
-      sha256 = "379662316f3d4e9ecd0974e3dfbb0b2394fc8aca317f06688d87f921be7c7884";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/uk/firefox-144.0.2.tar.xz";
-      locale = "uk";
-      arch = "linux-i686";
-      sha256 = "b27207ed4b16fe5bd1a315ada9264b9763462d047277cb1e6bb71c7cceb54060";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/ur/firefox-144.0.2.tar.xz";
-      locale = "ur";
-      arch = "linux-i686";
-      sha256 = "50180daedf6e2f1aa24a05094d5d6dcf0ca0f0f1f33f5a8a735b0a9ae4f0e2dc";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/uz/firefox-144.0.2.tar.xz";
-      locale = "uz";
-      arch = "linux-i686";
-      sha256 = "34942e61850abc56b367e38e4a46d61d8d7aff0876290ac7e3c890b3c41b987a";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/vi/firefox-144.0.2.tar.xz";
-      locale = "vi";
-      arch = "linux-i686";
-      sha256 = "b9e06af98a1e1092db57096b0615569ca8d1381a45482d9c0729c43400532576";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/xh/firefox-144.0.2.tar.xz";
-      locale = "xh";
-      arch = "linux-i686";
-      sha256 = "2c40080a642634e96e59a17fa3667bce17b3e6299ac2866082b5d15d918d39b0";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/zh-CN/firefox-144.0.2.tar.xz";
-      locale = "zh-CN";
-      arch = "linux-i686";
-      sha256 = "8c3e12e6cce8bfdab7bd829448aef9f6965ce591495aac59a14eae5c4f1338f2";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-i686/zh-TW/firefox-144.0.2.tar.xz";
-      locale = "zh-TW";
-      arch = "linux-i686";
-      sha256 = "d0eb482258ade0045d342d66152e005b4ad56621bc1270cc81e004796d3427c4";
-    }
-    {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/ach/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/ach/firefox-145.0.tar.xz";
       locale = "ach";
       arch = "linux-aarch64";
-      sha256 = "7c2555837c2888059a63a5075fce76073927229472f55d2093069f3d58e42583";
+      sha256 = "2c61cb2afdbf0ba08923ca909df95842a527c2fea914c7c2794bd8b7fdc81432";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/af/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/af/firefox-145.0.tar.xz";
       locale = "af";
       arch = "linux-aarch64";
-      sha256 = "5a44f2452ea484ebc462bfb54883f496be58c9eda975b5388f9b56f309f90ab8";
+      sha256 = "d1047b9033b08339d9934ede5d656b1a25845b49d8a9315ff52443e1b7b1a8d1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/an/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/an/firefox-145.0.tar.xz";
       locale = "an";
       arch = "linux-aarch64";
-      sha256 = "808f20c408e35e36bb78c9054c90e9c4a20243890466cd4705558de072a1a0bb";
+      sha256 = "02070d52497266dda84a3e96136c2cbf02f62997650770612a9016fdb39c1ae8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/ar/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/ar/firefox-145.0.tar.xz";
       locale = "ar";
       arch = "linux-aarch64";
-      sha256 = "ff60d8471f4df7deb20de7eaf3284ec2b373b730095179349b7c771208ef0286";
+      sha256 = "c98e8a6af772f4b87438687fee1d684093113a6a2f0a46d4d434b13e0582101c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/ast/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/ast/firefox-145.0.tar.xz";
       locale = "ast";
       arch = "linux-aarch64";
-      sha256 = "337a7908aec3b42f7ad1c32c542ef3bf26f227a691f889f85c4e9a6cf045de0f";
+      sha256 = "7c5c336b1c7b57b18b299c85084e913db39854c6a587dfba3dc2d04fb5f9de2c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/az/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/az/firefox-145.0.tar.xz";
       locale = "az";
       arch = "linux-aarch64";
-      sha256 = "640cfd65c84569022798e10cc0905fe76d5f8a0460274248176c0eeb1dfeaeca";
+      sha256 = "d6ef2100b916dc2318adb7d25eace34f52e8ac94b36f2a619861ac09f4c44127";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/be/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/be/firefox-145.0.tar.xz";
       locale = "be";
       arch = "linux-aarch64";
-      sha256 = "d3e87b7cdb7270df9b874d4ca1fe385c871522928163cfa3c66b2d174fc8bf20";
+      sha256 = "870486811a3bc790eb60bb2f8317d063aeb8dde2bd3f9287c188542aca81b8c3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/bg/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/bg/firefox-145.0.tar.xz";
       locale = "bg";
       arch = "linux-aarch64";
-      sha256 = "43167969b585cf5bfbff7584ac547ac1af1d9220f2407b64dfdec0331fcb9ac3";
+      sha256 = "57654146a5b7a9e1c8d5eca8ab637969e415f3ad9d3b7a0627821044bcbf23b1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/bn/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/bn/firefox-145.0.tar.xz";
       locale = "bn";
       arch = "linux-aarch64";
-      sha256 = "dc2f24f0205798cd1774475449da40c74e0b37c99d9810fcbf29fc025582028f";
+      sha256 = "4712dc26d5f3f6fa2aff4a670925f09ae8a4775f402626837a1002a866effc35";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/br/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/br/firefox-145.0.tar.xz";
       locale = "br";
       arch = "linux-aarch64";
-      sha256 = "cd4c5110d7a0a1faee62516671ca47f9c3078e4bae4b3546886e1b4f522bf452";
+      sha256 = "b1f43a0344fa96e3be9746c946bca6966018ddf16d4ad9b19b1a581a4c5d4a2c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/bs/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/bs/firefox-145.0.tar.xz";
       locale = "bs";
       arch = "linux-aarch64";
-      sha256 = "77b8bcca21d816840d5b951979911a22e923557958f5423cba113e149dc6a641";
+      sha256 = "4638bc53be65785e8a49b93a2cbe3297633d7bfa2a6c815835ec8331efb60887";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/ca-valencia/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/ca-valencia/firefox-145.0.tar.xz";
       locale = "ca-valencia";
       arch = "linux-aarch64";
-      sha256 = "26380615ef64560e13a3fd1e7eb6c11a2ce5a07fb7008abec90be09ecee32b97";
+      sha256 = "1a71ddf1a3af349e3be58d6eb227f1bdda1f67df737c59c82d429ad39d91597c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/ca/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/ca/firefox-145.0.tar.xz";
       locale = "ca";
       arch = "linux-aarch64";
-      sha256 = "363fc40bafc6fe8b71358a49b35d2c86ef7b58a28cd12493fb14884da56cdfed";
+      sha256 = "08be23159e46150de4c29dee1b912d784d3250507d83a31e07e8da20f0576f01";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/cak/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/cak/firefox-145.0.tar.xz";
       locale = "cak";
       arch = "linux-aarch64";
-      sha256 = "08d42711c8cdf338db538b106631bf0c531c61854aaa04c9c4bd5d7fc3d312e5";
+      sha256 = "6a78cf59262ab2aa29ad7596460ac77439967fa136f3efce981284ca405987c3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/cs/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/cs/firefox-145.0.tar.xz";
       locale = "cs";
       arch = "linux-aarch64";
-      sha256 = "a53e52a79785aca06054b06fb118bcbf972f71f3a8abdab5fcabfe34cf98a68a";
+      sha256 = "2f1f325c649c13bf10509ff6e48510b024ad9b51fbdc8906b4b73114f880c4cb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/cy/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/cy/firefox-145.0.tar.xz";
       locale = "cy";
       arch = "linux-aarch64";
-      sha256 = "a66c1dacdc0fa49353eb5a4a7e06ce974babd128769dfb7d3e7430f4f051475b";
+      sha256 = "b18b2103255d4ef2a26cb91207056e6d77d7c9cc6bd2f9595aa4b77cc21fce45";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/da/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/da/firefox-145.0.tar.xz";
       locale = "da";
       arch = "linux-aarch64";
-      sha256 = "8abe1a1e2d978d6bdaccf85be3bc9b1a526ad8853f104d6ac630df3e8f2e606a";
+      sha256 = "68f65d222b3342c4f0697ffd99418f954704b0a0194d7983b0406a72f6cad60a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/de/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/de/firefox-145.0.tar.xz";
       locale = "de";
       arch = "linux-aarch64";
-      sha256 = "f0aab54f9d57812fdfbab4288240604efe938f397bc9680ade57ffdcba1f2763";
+      sha256 = "e61690d873af08d08c942b0857d69e25154993ae1cfdd6502cadb7a27348b5ef";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/dsb/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/dsb/firefox-145.0.tar.xz";
       locale = "dsb";
       arch = "linux-aarch64";
-      sha256 = "4fd77b40e1f13238e749b9a35b6589cc16b8e6ec8e7ea18ed8ca06124e0b9fed";
+      sha256 = "18bfce4251c0f0f5a1633ca169ae7455fc08f0bbb8e68b53f0eb8825a4ed0262";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/el/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/el/firefox-145.0.tar.xz";
       locale = "el";
       arch = "linux-aarch64";
-      sha256 = "1bd67f05938fffc3eb5b12bef39c5907a27a33a269f422f79cd4ae1d6b7e131a";
+      sha256 = "f30214f1f7b43e16354cb87bc825ec26e64ce854bd62e26d6aff321854a9df44";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/en-CA/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/en-CA/firefox-145.0.tar.xz";
       locale = "en-CA";
       arch = "linux-aarch64";
-      sha256 = "f1962db369ffbae87a6ce01e1067cd0984ae990bcedbb5d8c0fc48aa4bc818fd";
+      sha256 = "d5d9269979f0b21c1577d21b59acb4b5e9846b8069cdb8b202ce17c4529e7dec";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/en-GB/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/en-GB/firefox-145.0.tar.xz";
       locale = "en-GB";
       arch = "linux-aarch64";
-      sha256 = "ad92239c1d5e9e24a4f7e3d96e226283699f7250f1b5429282d2d86a57f296a5";
+      sha256 = "6cf92e78ec876dc79e987ffaed2226d5708b027e85065094435f66ffe98fa455";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/en-US/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/en-US/firefox-145.0.tar.xz";
       locale = "en-US";
       arch = "linux-aarch64";
-      sha256 = "2206979f709bccc687193c5238cb299c7e0b16d0bc56cdd5326740adb8e324e3";
+      sha256 = "72ac5a3ea3c1bbedcfb95e9a4ed15b0e15ba3fa60845e46e4c9ea0b87eba3213";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/eo/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/eo/firefox-145.0.tar.xz";
       locale = "eo";
       arch = "linux-aarch64";
-      sha256 = "48f61836a0aaa25e263e395245de0cf556e368682c4cbe74716156478d10b4a9";
+      sha256 = "1b77f62f3086c28a6bb5249be12888e9b3b4dd773fa857f8f52c42f402673841";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/es-AR/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/es-AR/firefox-145.0.tar.xz";
       locale = "es-AR";
       arch = "linux-aarch64";
-      sha256 = "4038c0528d1d7852af8b402f54d9c817ff7859536f7753887c36f150cc8fb2fe";
+      sha256 = "808ce79df54971c5d3260b3cd230676fa4b9fb4299275391070a90287f5263b7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/es-CL/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/es-CL/firefox-145.0.tar.xz";
       locale = "es-CL";
       arch = "linux-aarch64";
-      sha256 = "6fa9affd9c99aa98843882cdd63458f60bbbf965b8c8eb3c404f27469967993c";
+      sha256 = "f4693a19c1f9009ad3a065a9572446596b35f0a2bc0f72d78643ff0437979ee4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/es-ES/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/es-ES/firefox-145.0.tar.xz";
       locale = "es-ES";
       arch = "linux-aarch64";
-      sha256 = "ad850af7f9cff924ea48c8fecf5ff97b0cf4aed7f763a9802797610dd903c9b8";
+      sha256 = "ac592bc65ed1cd4cd5d613d462e62f2543e13e52fbc0bfc43ecd63c8fffda3b0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/es-MX/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/es-MX/firefox-145.0.tar.xz";
       locale = "es-MX";
       arch = "linux-aarch64";
-      sha256 = "365f61676faf611b15862febac8ff176ddff8fa79dd4e0f2bb04f3221e07b018";
+      sha256 = "4314cb1213d06ddadc44fb4c17efd55abc9ea9abdbdf1b4e1ee6316e45d8e678";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/et/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/et/firefox-145.0.tar.xz";
       locale = "et";
       arch = "linux-aarch64";
-      sha256 = "e72df1edfc99aa3e9e39dcff27db54ce55f39cb6cdd6ec9fd0e8e42d9405a1eb";
+      sha256 = "e05130531229ae15a222674fb64cf6ea3a69f9f5e6e937b694f6a72082ccaddf";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/eu/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/eu/firefox-145.0.tar.xz";
       locale = "eu";
       arch = "linux-aarch64";
-      sha256 = "4450a44c0f4e229b739ff2e3c1085f254a2b7f826f16017f4ac654e1f668efcd";
+      sha256 = "3470e390415cd1c98c017acfe190ce0d8e8075a96d654a3d277105bc28042d0d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/fa/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/fa/firefox-145.0.tar.xz";
       locale = "fa";
       arch = "linux-aarch64";
-      sha256 = "2f058dded29d181a1b5ac97de227369cc3ec74e84fab06614777065246193544";
+      sha256 = "baa3eeeee38c3d6c03c4a016e25ac1dbd2b7716314ab4b9483f43a147335c342";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/ff/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/ff/firefox-145.0.tar.xz";
       locale = "ff";
       arch = "linux-aarch64";
-      sha256 = "a15965d38a97347f00b7ab2c7e2cd7fffe12adbf91d4e6b2aa1e8e7583bfd24b";
+      sha256 = "916356e99e8ab2ab71a8d7013c7fbfc043e5916d39777d64d05f534ea8fbaf52";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/fi/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/fi/firefox-145.0.tar.xz";
       locale = "fi";
       arch = "linux-aarch64";
-      sha256 = "5c719d0e332cc47c4cb7c3cb84f07808c8382fb71d2cfea5b96583c8ab8f5b88";
+      sha256 = "d797ef88471e272bf93016723db0f398dbf87f3afd010d90c77925df1d8011e4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/fr/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/fr/firefox-145.0.tar.xz";
       locale = "fr";
       arch = "linux-aarch64";
-      sha256 = "d3340d892081d122179624384c3a97bea9c30af769bc12ad12fef8d08cf40d22";
+      sha256 = "5b8d18aa74697fb0cb7749594a3346e73bcdcd7fedb4c4665a060945bbe77172";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/fur/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/fur/firefox-145.0.tar.xz";
       locale = "fur";
       arch = "linux-aarch64";
-      sha256 = "3bd30e834673c7ac89435b59645a00944d6b4034b6639124bcd4d3ec34dd35b6";
+      sha256 = "2980979fec072f72cd19b295709e7e8e738a05f52a403450cd6f76b9c77ed3bc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/fy-NL/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/fy-NL/firefox-145.0.tar.xz";
       locale = "fy-NL";
       arch = "linux-aarch64";
-      sha256 = "7f4ada0986dcb7c6d08be19c68cb8234332aa3c4efa2c8478ae14bbca3365b0e";
+      sha256 = "51ab39efcc5e810d3065e420c59f35292f62b760fcfd3ac91e26d94e30e58f4c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/ga-IE/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/ga-IE/firefox-145.0.tar.xz";
       locale = "ga-IE";
       arch = "linux-aarch64";
-      sha256 = "1b2605055a52a23ef6e8971dd5ddd50433158f9cc37ebfdf6f14fb36adbbeaa6";
+      sha256 = "275d2b6d45922e12500f0d35ad549b4e4b3e24440564ce4e5c0d37eda3d2a263";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/gd/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/gd/firefox-145.0.tar.xz";
       locale = "gd";
       arch = "linux-aarch64";
-      sha256 = "bf897afeaf9d1b5d8b770c639f53cc14b0f46a9080dcd222d8e674ca81b4770f";
+      sha256 = "dc89c09e9f63757063353103ef28927ac6069e1c4893a47708966d1967a3518e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/gl/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/gl/firefox-145.0.tar.xz";
       locale = "gl";
       arch = "linux-aarch64";
-      sha256 = "e02ec017aaaa135e38e4219941603589aacde9ac1e28861b7bef3b90f897ba42";
+      sha256 = "e593c94fdbc6ab2b1f6ec3824205abbd75201461175e534eaaa40755240f8af6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/gn/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/gn/firefox-145.0.tar.xz";
       locale = "gn";
       arch = "linux-aarch64";
-      sha256 = "ada1b5d56386eff6c8de047e153576acb31ed6f61f8faaffdbc7798100f421ad";
+      sha256 = "268f8e39a11d3db68ff09b98adee51208b4ed59390ed756a7dc6dc0a028fde96";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/gu-IN/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/gu-IN/firefox-145.0.tar.xz";
       locale = "gu-IN";
       arch = "linux-aarch64";
-      sha256 = "48f4b1875e81598db4bb9a7429232f03d75298e36aaada8238c6f608ef26d581";
+      sha256 = "b7d63cc7242cfb224bed29e7b6b371792a93e0500986343f5c4afbc6bc3a497a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/he/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/he/firefox-145.0.tar.xz";
       locale = "he";
       arch = "linux-aarch64";
-      sha256 = "37ad4cba65ae77673fb8f825bdd8c81d0ad35450da2f026b11d355b4e996dd52";
+      sha256 = "531a15c05d39e6d16e0b9d06a2fdf76e6ad6ad9a063b83c71d3e7dcfea15868a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/hi-IN/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/hi-IN/firefox-145.0.tar.xz";
       locale = "hi-IN";
       arch = "linux-aarch64";
-      sha256 = "9314f27f0e2f7645f512101a57437f8dc1d3473114297bf1cfe658b95499223d";
+      sha256 = "e2617d43981dbf24db51727f38d2a19e63b103541c7a1dc4cfa18d4fb894708c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/hr/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/hr/firefox-145.0.tar.xz";
       locale = "hr";
       arch = "linux-aarch64";
-      sha256 = "c5fa96303a4705d405a589e4067ca92d946308afefa815a8902e32ba5b347b91";
+      sha256 = "7431c404f64986bd9ca1604e4e6aba4c16638c8098b62014ed7816aa2ae6964c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/hsb/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/hsb/firefox-145.0.tar.xz";
       locale = "hsb";
       arch = "linux-aarch64";
-      sha256 = "dfdeb6d88379e22b9d17a7b7851fe35ceae2b343c160cc5d8eff0c34376ef77d";
+      sha256 = "acbd132d9d1077d75dbcc1a15a9c29191eb0b13b2349b9a514b861cfc9e7d601";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/hu/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/hu/firefox-145.0.tar.xz";
       locale = "hu";
       arch = "linux-aarch64";
-      sha256 = "74d50886eb50d7d127ace85c8007e1e417a18e50053a804dab3a5abd9497df2a";
+      sha256 = "421f3f1ac1ab3d33c4b4d2ac3a565003a232f97e49b0fc4152416b4d539bb200";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/hy-AM/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/hy-AM/firefox-145.0.tar.xz";
       locale = "hy-AM";
       arch = "linux-aarch64";
-      sha256 = "a55a0e50e12c7521c176fe70b13c4dbd9370b326b3519638afca181d5914978a";
+      sha256 = "19a8ab4982d89c83de6ad712565e194b3ac84e3b7f80071f46d1285bfb03d670";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/ia/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/ia/firefox-145.0.tar.xz";
       locale = "ia";
       arch = "linux-aarch64";
-      sha256 = "749f237834b6780f9b6266d9cc64a84c0370839006f787ffd0fddddf4444131a";
+      sha256 = "a230ecf1e251409178658d37b86b42b07c79a9c44e12edae27c752e352cfcd50";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/id/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/id/firefox-145.0.tar.xz";
       locale = "id";
       arch = "linux-aarch64";
-      sha256 = "622678dd1c86cd7d2f62555896256abc494f19f37ef9c71acefc5d13e64ad709";
+      sha256 = "feddb46bb123281792b194907845661f8adaa97539d1ecaec085a4f2e6547c3f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/is/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/is/firefox-145.0.tar.xz";
       locale = "is";
       arch = "linux-aarch64";
-      sha256 = "36c7b6e0ee07fd3d51d151f5ce2537f2f93cd2f2e172143cdde2cf9c48b96211";
+      sha256 = "1986c979f40e008fab123e7c6b7b208c3e75055840a534ac39963c715ed730aa";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/it/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/it/firefox-145.0.tar.xz";
       locale = "it";
       arch = "linux-aarch64";
-      sha256 = "8d7928ecc4c353f6d89e0eee6badd26d4b1252e00e9dcafe2bc1dfc03a5b8ffd";
+      sha256 = "a0e2fbe33bc16c18b3dc6d9a3ba1be28476b6da4a85ddefae93f1b88fe2e80ab";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/ja/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/ja/firefox-145.0.tar.xz";
       locale = "ja";
       arch = "linux-aarch64";
-      sha256 = "a1cd0d20229ceb468a3a902d08f44f47930e03ba4831033c3386296d2b60f13e";
+      sha256 = "b9d0af0ee8c53c84a825b64582dc56d5dfbeafe214c5f2aa21a7a3e52d2f6e42";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/ka/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/ka/firefox-145.0.tar.xz";
       locale = "ka";
       arch = "linux-aarch64";
-      sha256 = "20852aefa99c2f156238fc22bbd0bde27e5667fb21da4d20fe19d0565565ad79";
+      sha256 = "ad439d8c5f9d784a0cf188b82a8613046789341ed59d67c506f0633b6ce520cc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/kab/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/kab/firefox-145.0.tar.xz";
       locale = "kab";
       arch = "linux-aarch64";
-      sha256 = "443a672ef160170593fac4834b390fe64bea9f66e440cad06b9772f532c3b69e";
+      sha256 = "bf2de7581a09fa981494787b8e8ea61ee1afa4d46b63b815b696cbc9185abab5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/kk/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/kk/firefox-145.0.tar.xz";
       locale = "kk";
       arch = "linux-aarch64";
-      sha256 = "64e0b26a4a306ffcac30f3481cf93f81ceadbb880b2df6f82714f07f226f1da9";
+      sha256 = "520453e007ef4b571e91607889963f45943fec52fb2f64ab7505def94ce9a060";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/km/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/km/firefox-145.0.tar.xz";
       locale = "km";
       arch = "linux-aarch64";
-      sha256 = "baff9398eae07c75b59073c13c8808142bf82946381ca599491b1ac7de6eb6e4";
+      sha256 = "d8ff53acd6435da4aa8ab7238398983ea57c195927d41b6332fa12162a237a28";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/kn/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/kn/firefox-145.0.tar.xz";
       locale = "kn";
       arch = "linux-aarch64";
-      sha256 = "3a90204a0cd82455854e531823438f9653d6164e11f19dd7dd3f6efdd2ee9456";
+      sha256 = "05827d15fa2610eeb34ad8756da1aa39774f77184aaf910b7d2e75cdeedd1540";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/ko/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/ko/firefox-145.0.tar.xz";
       locale = "ko";
       arch = "linux-aarch64";
-      sha256 = "7fc3de510e9d77df6890214c2423724f6430adfca4618dd41974e200444012f2";
+      sha256 = "18d609192a02777e936443180803f726ba64f8c850ce73cc4d3f2033671b3068";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/lij/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/lij/firefox-145.0.tar.xz";
       locale = "lij";
       arch = "linux-aarch64";
-      sha256 = "fe72000de02e168e1842c8b358d0e79b83027c4ca0b483ed961c677c8799a568";
+      sha256 = "112fb7f3e2daf925db7d8fe5781472f22ce0ffed634de5cc44fe47694ad6771d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/lt/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/lt/firefox-145.0.tar.xz";
       locale = "lt";
       arch = "linux-aarch64";
-      sha256 = "8cd0a3904280044ac27be7f7a41f213d3615e9a944280fc99022fbcad2db9739";
+      sha256 = "2b195d9df798b6c1e7d7b0ea6217802f2264874a3f710085a6d94622ff20181c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/lv/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/lv/firefox-145.0.tar.xz";
       locale = "lv";
       arch = "linux-aarch64";
-      sha256 = "bac75641e144591aec642ed9d7f43baa225bed8e8dfe2f18b030b2297de6307d";
+      sha256 = "cc78e8747f0d50e9da6b838fdf16f1cb34ac33e7e8f534b808a3fd71f6a5420f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/mk/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/mk/firefox-145.0.tar.xz";
       locale = "mk";
       arch = "linux-aarch64";
-      sha256 = "5ff8ec59af2c4a4372f7d464f3349ae20eefaddc0fe240cc4dd6413de18d05ad";
+      sha256 = "82eb791a1ff0e52bdc170ed9e7f3125fcecd8985966c6d5f57a74981dbc5eaba";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/mr/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/mr/firefox-145.0.tar.xz";
       locale = "mr";
       arch = "linux-aarch64";
-      sha256 = "c2b35e8d3b65b8f135e32e99e9ec4dfc6e34f1e618eb0b8f9818d4446f34cfab";
+      sha256 = "193dda2f3ed336aeff26c49fc1f15bef307120ea7c7d40b4cbf2f1c6e3deda7e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/ms/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/ms/firefox-145.0.tar.xz";
       locale = "ms";
       arch = "linux-aarch64";
-      sha256 = "6a2e16593d9878fed8cc9ad3586a4ae3621aa146b1bf06eb5309b5e62edfcbaf";
+      sha256 = "c3bad4b566dce4b934017e01521e81fb1d2432114b01b5bf4b479d2ff9f4f3ec";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/my/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/my/firefox-145.0.tar.xz";
       locale = "my";
       arch = "linux-aarch64";
-      sha256 = "740baaaf886fc64150880c403d88ef068bf3eb17dcc4a178c281db47fccbf261";
+      sha256 = "54efb4cef10bce6b64da8f69c2927b35f96cc6a7ed269d5f0c3495deeafdcf59";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/nb-NO/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/nb-NO/firefox-145.0.tar.xz";
       locale = "nb-NO";
       arch = "linux-aarch64";
-      sha256 = "6d56cec362cb924ee7f76d4b8bec19a714e0ac79214e7ed2787da67881de71c9";
+      sha256 = "b929654dc9ead0883fc8ad10664380767da436d91ac7913fc21ae55b8d3a0dc7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/ne-NP/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/ne-NP/firefox-145.0.tar.xz";
       locale = "ne-NP";
       arch = "linux-aarch64";
-      sha256 = "e270e47111cc4395ccc068a5f1594d784468b5bc3f0cce120ac88abd31dc3eac";
+      sha256 = "b7d763f3c509c401dd2a9b3342318b0dd25177b4ab3408ea386b5dc44dc3288a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/nl/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/nl/firefox-145.0.tar.xz";
       locale = "nl";
       arch = "linux-aarch64";
-      sha256 = "0b8be00e56be50fde136d96992e5e564be10233de6ad90b2ea3356af2d09e56f";
+      sha256 = "dbf81c949227a96788baf94542b6edc5fabd2c9d8dcb5837926133335cc170a8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/nn-NO/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/nn-NO/firefox-145.0.tar.xz";
       locale = "nn-NO";
       arch = "linux-aarch64";
-      sha256 = "0a1dd7574e494243e1b401adeb786a92c5259fd5affbdc7ee4703d8fa3d0949e";
+      sha256 = "54bad38c51ed69909dcf8bc0a5795f49e0a07ab592104acbf0d11035a60b7bec";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/oc/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/oc/firefox-145.0.tar.xz";
       locale = "oc";
       arch = "linux-aarch64";
-      sha256 = "0a4f22f941aa56fadcc5533b9312f1cfae340f9a62335cafa8e47783747a0fc0";
+      sha256 = "382faafa1fa379d6e11cae155bb2832958e4e7674a632a9727f62c051ba424da";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/pa-IN/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/pa-IN/firefox-145.0.tar.xz";
       locale = "pa-IN";
       arch = "linux-aarch64";
-      sha256 = "321f7bbb801d6d2aec74a9a3549671849c0eac473a526f9494f2c76950243bbb";
+      sha256 = "67bec995a3e985c991ed612f43a7cd52ce459a24ad3f0b9af621431a7143a719";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/pl/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/pl/firefox-145.0.tar.xz";
       locale = "pl";
       arch = "linux-aarch64";
-      sha256 = "75acf6189febeacbaa7ed3b03fe16db0ca1a9b6f10c88012cbacf24e3adf4bdb";
+      sha256 = "3b9e0faf25eddf8d396b082ad3022c1791afeb26f5045f95d6a984d1bc66cd6b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/pt-BR/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/pt-BR/firefox-145.0.tar.xz";
       locale = "pt-BR";
       arch = "linux-aarch64";
-      sha256 = "bb1a100bacfeaa1d906f552b799861b4bf752b64334813269afbb650df841fc2";
+      sha256 = "d7b350f31eb8c7597f4b99e5a26f875c722fb0756cd3278f4e7a1bef09b44b8d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/pt-PT/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/pt-PT/firefox-145.0.tar.xz";
       locale = "pt-PT";
       arch = "linux-aarch64";
-      sha256 = "4cef73eb6bd8dac6660a15b413c8545168afcb700a441a5004ff47bf43744116";
+      sha256 = "e7c0b4898f55c675f42209fa5ef9d238f7edaf999a09e5f80cd204c60191dbfa";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/rm/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/rm/firefox-145.0.tar.xz";
       locale = "rm";
       arch = "linux-aarch64";
-      sha256 = "3f34c4814b434a97c07be2efbfa48eeef78eacae80e67aad87f73c9b19956bff";
+      sha256 = "79e26ab913589aadb4c8c262b0ac94c1348ffcbef172f3a0069952964435f0d3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/ro/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/ro/firefox-145.0.tar.xz";
       locale = "ro";
       arch = "linux-aarch64";
-      sha256 = "0f2d5b75c50a923427c88992d698a411d754c7e8f531da972ab42326aebaca98";
+      sha256 = "d98d3cf2905e23645b12bc61aad8dc92587d392fb07ee69e29ad8df05839b453";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/ru/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/ru/firefox-145.0.tar.xz";
       locale = "ru";
       arch = "linux-aarch64";
-      sha256 = "5a51d3234a56c7a4bf56671f4d7828b9690ff14d3f6a025685a22d022ee805c2";
+      sha256 = "f1ac1764f5507db9eae841593d5cac761d6be45f6a8437d04edc0e3067d5b660";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/sat/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/sat/firefox-145.0.tar.xz";
       locale = "sat";
       arch = "linux-aarch64";
-      sha256 = "c8571a71dc975c60af0232c8542065f401deac714d6f7bb8fc9ce846ab34b229";
+      sha256 = "f5c6dd1c99ed4210b37ccda798458ee0ea2fc4aea01940672cf391bbda6058e8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/sc/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/sc/firefox-145.0.tar.xz";
       locale = "sc";
       arch = "linux-aarch64";
-      sha256 = "5dbb848fae2294e1265f79f70aecc88b4940398e9935c1d8310892f233369288";
+      sha256 = "1c59cb5deac124925962ce24025aac70f998ecda32c7ed37bb7d92ed279a09b9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/sco/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/sco/firefox-145.0.tar.xz";
       locale = "sco";
       arch = "linux-aarch64";
-      sha256 = "ed05a7743123632c945153226a4976c49c7b891eb27b11695f67058e8c379c07";
+      sha256 = "a1e42ba9a58cf569a044829d4ca941277fab29091c1aa04d97fc5e17ae3782ae";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/si/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/si/firefox-145.0.tar.xz";
       locale = "si";
       arch = "linux-aarch64";
-      sha256 = "97aa03f4dc9c0b761c68af64ca7aa3623afb7f38ed9994eeb573360e803dc510";
+      sha256 = "75bf350f65b78784e12031cda1db4dfbdeff84d2492f446869f01033dbad6727";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/sk/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/sk/firefox-145.0.tar.xz";
       locale = "sk";
       arch = "linux-aarch64";
-      sha256 = "0c6d4af97b31a355f8c9104bbb57df4e94f3640b4c329d560c28b96eebb76991";
+      sha256 = "6563f8f1f3f1b3466f579c07d845d89ce10bd8f605de589217470f9aa978bb75";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/skr/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/skr/firefox-145.0.tar.xz";
       locale = "skr";
       arch = "linux-aarch64";
-      sha256 = "4f73ead3ce7f65e282b03ef99f3acc4a812530640b4950bfd79b4daaff2c0c26";
+      sha256 = "0b1c4c9c2980c361ee9c9f876bd4829039337f87ccf41befd77e8bbbba1ed07b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/sl/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/sl/firefox-145.0.tar.xz";
       locale = "sl";
       arch = "linux-aarch64";
-      sha256 = "af79294db660a209a97c9abb7cfdd2fa6638e9be92fc3b104c1495547c0a3d96";
+      sha256 = "ac09acbefa20010b0c6072277e5039b4d0c404c82845b5b33be9b0fa2bf4445f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/son/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/son/firefox-145.0.tar.xz";
       locale = "son";
       arch = "linux-aarch64";
-      sha256 = "55388851e113f1b2bb4572faf4bed5f4e940a33a4c6e9ca021900ab198aca5af";
+      sha256 = "50a765862c27be212d7e13a12688562c2e0a825567f642af6066a21a9c7a0bef";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/sq/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/sq/firefox-145.0.tar.xz";
       locale = "sq";
       arch = "linux-aarch64";
-      sha256 = "359bacaaf2d2b22d3775fea9c5c370c700a0e75ba6f982c4df00381adf8f9138";
+      sha256 = "040fa7544304c44ccd37831caa203bafdcf00f6ccb3c889485a3eb8e55157029";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/sr/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/sr/firefox-145.0.tar.xz";
       locale = "sr";
       arch = "linux-aarch64";
-      sha256 = "82da85b20b9d073101182c77474d4b72fb0a714f93c96e2b5faa1debd32c2160";
+      sha256 = "f47c1b342dbaf2947c6915a9d14bddbf7c375ca044e4a7a796fd62ce45ce2871";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/sv-SE/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/sv-SE/firefox-145.0.tar.xz";
       locale = "sv-SE";
       arch = "linux-aarch64";
-      sha256 = "49c8135c26b17439669211570342034d0d2014c9ef51ad0928d47ed13a7c1e62";
+      sha256 = "208f16a055aec374940b5ed71c4676a7c1f6391f962c52fbb26ccfae17037634";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/szl/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/szl/firefox-145.0.tar.xz";
       locale = "szl";
       arch = "linux-aarch64";
-      sha256 = "45ac47e291ef9ab2a62a7d6e98f88bf322fc87025d1b218cc1c71fa73db6cf35";
+      sha256 = "208577012cc7a410f1dd0a0cce1a9f2a12d004eb0a4102cd31548bf8d3f6cc37";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/ta/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/ta/firefox-145.0.tar.xz";
       locale = "ta";
       arch = "linux-aarch64";
-      sha256 = "0ff47ccd6e495865cfb22eef3df1114cd8c73102aaf1ddfb437fb994c40c3794";
+      sha256 = "1359d0d0f0c7c6c4641d976b5239598b94563f2faba1818c25bd20262d50e1f1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/te/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/te/firefox-145.0.tar.xz";
       locale = "te";
       arch = "linux-aarch64";
-      sha256 = "fe876921a313a6bf3b1204bcbb3765ba5491467862ed2963823935f4bbea248b";
+      sha256 = "6b104e1e9927b376cd8ba2ad76c718a639dca9d86f9b3f6cab16b7e168de16d8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/tg/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/tg/firefox-145.0.tar.xz";
       locale = "tg";
       arch = "linux-aarch64";
-      sha256 = "c6dc6eaa11851f1b0987840faa140e552844abf936eb22f8b7c3726843c25390";
+      sha256 = "4febb767fcb1a51c5ae3ff84c4709c34feeb94b7a66c59f99d9b98da4373c6bc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/th/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/th/firefox-145.0.tar.xz";
       locale = "th";
       arch = "linux-aarch64";
-      sha256 = "9c146b5997fe2ff2d3645cc2196480e63d7021a89f75e114d4f477d469ab6a9e";
+      sha256 = "e37d542254eb00ea1ad081ca64185484e6b432c8abfe65388ba98817059e988c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/tl/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/tl/firefox-145.0.tar.xz";
       locale = "tl";
       arch = "linux-aarch64";
-      sha256 = "b930af8df1eb8f7f3725b92e926fd841ffc13f24af5a17aa6e88082bfacaf081";
+      sha256 = "b7196774b215b645592d724cab7762080131a3905885f3c822fc0efa83bd46c0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/tr/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/tr/firefox-145.0.tar.xz";
       locale = "tr";
       arch = "linux-aarch64";
-      sha256 = "2dac88705bd1c8e68998dedc426883b3625816f23bd5c544e5ec5c362fa4eaec";
+      sha256 = "e83f442cd3cfd713c02bc63abd1b6c6c485414bddecbe53ee248fe56d57ef267";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/trs/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/trs/firefox-145.0.tar.xz";
       locale = "trs";
       arch = "linux-aarch64";
-      sha256 = "f74ee12d8d2e177cc1163f7d6ccab6c9fa07d0ff588ac4fac7b7434d4eaf5d06";
+      sha256 = "e44f5e9d6b77f3f6d7f5a3371dabfcf232e9139be8f8adc6203fd4fad2241f87";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/uk/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/uk/firefox-145.0.tar.xz";
       locale = "uk";
       arch = "linux-aarch64";
-      sha256 = "fd985ad21dca19a790434240af067e822aa089a1bfc148c26e06aa44a84a5a9e";
+      sha256 = "8c3fc8b8468afc65a0505c4d960cd35620b30c5e809c38f84184ba397126abaa";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/ur/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/ur/firefox-145.0.tar.xz";
       locale = "ur";
       arch = "linux-aarch64";
-      sha256 = "487c28f6cc97e275f8aef94138c8561787ed49904f88e16c4b4df59c22908fcd";
+      sha256 = "4f9c1a3913f14ac67f3a9c098bbcc56cc0d332e0c1053d9b54df85fe5520609c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/uz/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/uz/firefox-145.0.tar.xz";
       locale = "uz";
       arch = "linux-aarch64";
-      sha256 = "72ce0909f74e9ef9a48dda4c86d8e5693771c818765dd86ae52bbca8252f5f67";
+      sha256 = "06b13357ac28ef1c85874da24b42ae5b3721eae2b37f70f1f595c0ece58ba45f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/vi/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/vi/firefox-145.0.tar.xz";
       locale = "vi";
       arch = "linux-aarch64";
-      sha256 = "b303b06fa58de68d591f5e9de9796425de9fd7836916087591499be5110d5869";
+      sha256 = "3b565c780fdf7a5445c79e9b1a2f2d84c44669354a3660b9fe9bd612a1e41fa3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/xh/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/xh/firefox-145.0.tar.xz";
       locale = "xh";
       arch = "linux-aarch64";
-      sha256 = "a8b5968c3fd7df7c999f900d2fecdf57c3c2e5791730c8d112ce7b60dfc79e3c";
+      sha256 = "73a2ad9eefb184fa5b2f1e2d522491415e5fb50a4c1e1509f32e2a6382c96582";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/zh-CN/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/zh-CN/firefox-145.0.tar.xz";
       locale = "zh-CN";
       arch = "linux-aarch64";
-      sha256 = "651b38321cfcf9c1e787d6b500f9c5bc1386cbbdfc1799ba69ab82fe53ff58c2";
+      sha256 = "40d01268ee6903b2127350259e3192b4ff72a2ed1113d6c1e2e78f044704e0de";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/linux-aarch64/zh-TW/firefox-144.0.2.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/linux-aarch64/zh-TW/firefox-145.0.tar.xz";
       locale = "zh-TW";
       arch = "linux-aarch64";
-      sha256 = "f4b7d0de26eda1c1cb6079d84cc5416d2406928cd0cdd87aa2e4f76f8b85f001";
+      sha256 = "4d38ce2d5912cb00731d41176611ebcacdfc7fb1319ae6355525a9f308ae384a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/ach/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/ach/Firefox%20145.0.dmg";
       locale = "ach";
       arch = "mac";
-      sha256 = "7a9ce1bb8395f49647e691632e3d32d779f99eb1623b561812ed43d26d8be3a5";
+      sha256 = "a037261014e6f200af193ca34dc84fcce94777e9bd2cf9c8f2c92315cf1e8ba6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/af/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/af/Firefox%20145.0.dmg";
       locale = "af";
       arch = "mac";
-      sha256 = "c7dfcfc6e62f11abf00fab9f2093ec0601a5a8066911bd33c24c5a936d538e8f";
+      sha256 = "30450656ceee66ad1c0f51a8fbe54da937630b0ad20dbaa106f16e7db7f7d4ff";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/an/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/an/Firefox%20145.0.dmg";
       locale = "an";
       arch = "mac";
-      sha256 = "693cdac108fe7680a676d4fdf36f63a8cbcbf4dfde51c2bc3e27157ec815f90d";
+      sha256 = "2b4b936f0443bfaa44cb2547234cd54ce7884de8175b85d2debc99706026919f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/ar/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/ar/Firefox%20145.0.dmg";
       locale = "ar";
       arch = "mac";
-      sha256 = "959b68b21517d9d1e8192be25611de1424b725f99f995c709763a36db3755854";
+      sha256 = "76d4f6f62108c880786690e3a9e094fb97306a9a9b1611bc70f39373815e7acd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/ast/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/ast/Firefox%20145.0.dmg";
       locale = "ast";
       arch = "mac";
-      sha256 = "4ebf24cff0c330f01edec369663fd5baab7eb0c5bf3dc7e1fbe43a2adcdd039c";
+      sha256 = "b85bc43341c4023b54b9e63fde94cb51ce627537180e0e43cc470f9bde8fa447";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/az/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/az/Firefox%20145.0.dmg";
       locale = "az";
       arch = "mac";
-      sha256 = "a65dfe53524352938256f8b805b8aafa5e7197a3cf5a3400ec8bbd8e435dbfaf";
+      sha256 = "995fdca5366ece1c2c507e10c9832ed7b60afa0717ea17935bc885f5dce4db13";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/be/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/be/Firefox%20145.0.dmg";
       locale = "be";
       arch = "mac";
-      sha256 = "058a574583b7bbec515695e3f898bae96319ec9940ee871a033b2abb4d84c587";
+      sha256 = "351ff104ca8a6cc8859bab176b403f6ecd0998b5928f866ebddee3e0f2699c46";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/bg/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/bg/Firefox%20145.0.dmg";
       locale = "bg";
       arch = "mac";
-      sha256 = "d0c5f95fa371bd163cd02207744c26d39b1b3339360156396dfb5532d498eb8c";
+      sha256 = "ffe6aac37fae4d6a2b39b638150e52bf9873b929514bd09e3eb34932e923c50a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/bn/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/bn/Firefox%20145.0.dmg";
       locale = "bn";
       arch = "mac";
-      sha256 = "c3f90353e9ac074160432072fec14aea4b4d09efcd1ac9fd459c3065c204d67a";
+      sha256 = "7b25df343dabeacb34ff18d3c38b3e12b7e2db06a733903a8ff9aea9e1f98ed4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/br/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/br/Firefox%20145.0.dmg";
       locale = "br";
       arch = "mac";
-      sha256 = "dd5a4a324b2f314fd1d5644c395e37873e898b7621b29bdae5992bf3f1df17b6";
+      sha256 = "f88fc36dde4122172716790dd639bf3f405475476c2a12e2ae79ac05caf7d37b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/bs/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/bs/Firefox%20145.0.dmg";
       locale = "bs";
       arch = "mac";
-      sha256 = "948226df4c000ff7c4604d67e5b097a7415c977413f16314acdae621ca51bb46";
+      sha256 = "b192c00a3ab7db7ae8fc7a7dc431ce8f8fcdaf39ef3f45ae66077980c124ced0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/ca-valencia/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/ca-valencia/Firefox%20145.0.dmg";
       locale = "ca-valencia";
       arch = "mac";
-      sha256 = "38bc2b0650e150c0681e32e799406dc4541edc79e3f1f1b0157bd3db07e26767";
+      sha256 = "eba46fd6fd74b92d8dbb01f197c96f304164128540e66bd1c7dc2858369a120c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/ca/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/ca/Firefox%20145.0.dmg";
       locale = "ca";
       arch = "mac";
-      sha256 = "e6b1c9c5f108769820f8cc42421b79c786716e4ddef85c71455f4c09aa976a7b";
+      sha256 = "68dc4f776815cf316317db2003c39983509fd8d81d496d5e57bd8dba5ce946d2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/cak/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/cak/Firefox%20145.0.dmg";
       locale = "cak";
       arch = "mac";
-      sha256 = "eec02351b2b1f78954fb1c9334cac67d13d45889e9522d4bc565bfe45334a7bd";
+      sha256 = "89d30114091ab34b20afe63df2eecdf87f9ee523d7cf98f79b534dfbc0f0754c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/cs/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/cs/Firefox%20145.0.dmg";
       locale = "cs";
       arch = "mac";
-      sha256 = "62e1c999f3f9d94f7a91f49db871fb06c6bc9d2685e243765eb7dc2c81902ed0";
+      sha256 = "e7834280ee5978c4dc33f6de5f3b8a6035d435a1385fdc5cf7b6487eb0bd329b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/cy/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/cy/Firefox%20145.0.dmg";
       locale = "cy";
       arch = "mac";
-      sha256 = "1e3ee62c6ed2c9f0fcf6bf87520451d60ece74b050fd5f9d118873ee3a4517cd";
+      sha256 = "484158a0f2d166a97f93763f7b68454b2e74fbfa98489d4c8361e9f4e3616ec2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/da/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/da/Firefox%20145.0.dmg";
       locale = "da";
       arch = "mac";
-      sha256 = "61b653dac4e3bdc41475a37b2bf013dd6b1a7229c16a4037c97098172da69ab8";
+      sha256 = "8dba280b19d7a01a78f851c5ed9e29931425f3867d1fe8c13c98a747353f0a41";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/de/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/de/Firefox%20145.0.dmg";
       locale = "de";
       arch = "mac";
-      sha256 = "3804296264d2b3eebd8b882d8065da45060edd738b9fbef39295e852463230e2";
+      sha256 = "211b40700fc1e6edffa1c4d19659494a4588075d07ac93534c273522a9455577";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/dsb/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/dsb/Firefox%20145.0.dmg";
       locale = "dsb";
       arch = "mac";
-      sha256 = "45374fcacf60d97ece40360e3c9301737fa5e30de089446b1e0b78164d2c7069";
+      sha256 = "aa571e579eaa69ce99855e5f97f15d83ae68fc0f25af7e374864483b809fb1c5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/el/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/el/Firefox%20145.0.dmg";
       locale = "el";
       arch = "mac";
-      sha256 = "1d946b84b13915b56e1ca58d2a91e2e31a560ff3d987e2d71094101e66faba55";
+      sha256 = "89e8534a6530695858b2dea2fd0bbcbe297173d365d529f250c04ee9e2d9bee1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/en-CA/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/en-CA/Firefox%20145.0.dmg";
       locale = "en-CA";
       arch = "mac";
-      sha256 = "7611eede075757116e5e10e1986e4d26bbcddc2d5c710261f65be1b99050fa47";
+      sha256 = "557e79da8246bf17e5075fb6e09119f3820f008a3dd6bb13f2ac09b0e2d0f23a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/en-GB/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/en-GB/Firefox%20145.0.dmg";
       locale = "en-GB";
       arch = "mac";
-      sha256 = "b3fa73254a255372da7ee7803f7680715b9d0edc8916268779d92495aeefc81c";
+      sha256 = "8caec01e5a6bc81146ca48e9b41973caf85400b1f029c4ee08ee67220e8eae74";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/en-US/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/en-US/Firefox%20145.0.dmg";
       locale = "en-US";
       arch = "mac";
-      sha256 = "c67e649a9ef2d23c929ca1b9a87b10591e06303cdf0d9e2395e64bcf7bc0f673";
+      sha256 = "1c4556480deac8424049f3081a6de1e2c6de619bab3e8ce53e5a497b8d6d919e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/eo/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/eo/Firefox%20145.0.dmg";
       locale = "eo";
       arch = "mac";
-      sha256 = "cd52fdaa3ff67a7e2b32e028cdf8ebe3c5257d28a7d6f10d31532fa0f0c1469b";
+      sha256 = "6b5b9aa81668d7fcdf6b4de8945e8cdddd7ba2f8a3d65ee3a92556890d62b3cb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/es-AR/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/es-AR/Firefox%20145.0.dmg";
       locale = "es-AR";
       arch = "mac";
-      sha256 = "6f21eb46f02ab9e531c2296c81e9498e9e361360d6ed1415d81b634ce87e8081";
+      sha256 = "c0e84566b711d43d1162baa35cdd2096e677a6100d2aa7ab11ab5f48d3a254c1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/es-CL/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/es-CL/Firefox%20145.0.dmg";
       locale = "es-CL";
       arch = "mac";
-      sha256 = "8581f22c0c8800a16568b1468311438c9756511cf5f4e8c0980434734bda1d46";
+      sha256 = "26a92be96822322415bf85ddb0f31642535972aead3bba867db2c8ae14488279";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/es-ES/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/es-ES/Firefox%20145.0.dmg";
       locale = "es-ES";
       arch = "mac";
-      sha256 = "4aeb90c31abf0641205730e43171e76b53bc01f13addfc6f463e6c48a4ce949a";
+      sha256 = "d9743bb75228f87e92339dee6cf0e6134411615b13828a7cf64a8dc32104366b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/es-MX/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/es-MX/Firefox%20145.0.dmg";
       locale = "es-MX";
       arch = "mac";
-      sha256 = "9a1be5e56bed32527a9fb1d7f507346c75e32826625f4fc11d771064a87dba45";
+      sha256 = "8ff3ca6ec75b512180088f673f9872cb42c1eec82f7b67618b7157ebdb90d135";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/et/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/et/Firefox%20145.0.dmg";
       locale = "et";
       arch = "mac";
-      sha256 = "d2ea753f8fb71ffe24d4d53f92daffcf82c6a4b50843db629ee1af7b815942ef";
+      sha256 = "4925267eedf13df1e90f5ad56059c6dd079709654f5aca887b0c43b8bc94fb2e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/eu/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/eu/Firefox%20145.0.dmg";
       locale = "eu";
       arch = "mac";
-      sha256 = "d1fc326e7434b5436eee91f9f570f4c22529bf7cd846599181452ba171407944";
+      sha256 = "9f9331c0e3a669cbc76bb9f9a6179ff2342271cf22e7af8af63e7ea7d02d662c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/fa/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/fa/Firefox%20145.0.dmg";
       locale = "fa";
       arch = "mac";
-      sha256 = "56377e11aca9742783afa0c726ba341bb5e9cd643e3c40b4a05ebe7a830292cc";
+      sha256 = "6fe0c1d00eb6a6110b6b0cbb4124fb01f49e35c945b1cd95681b4283652d61a0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/ff/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/ff/Firefox%20145.0.dmg";
       locale = "ff";
       arch = "mac";
-      sha256 = "cc0e79905312f4ddb7b1099db346302f4fd389cb891d48db6cff9385250983ec";
+      sha256 = "3684349721e034f9c2263cd07c910b555f34452469f5bb1a3346608dcf36f7f9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/fi/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/fi/Firefox%20145.0.dmg";
       locale = "fi";
       arch = "mac";
-      sha256 = "99b86c8a4d6dd173886c9261e450133b0f6844143c1fb96f4732b20de627af70";
+      sha256 = "851e56995cbe32e8b1e475eef641de9a20fa03fa836311572c6e94133c6a58f5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/fr/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/fr/Firefox%20145.0.dmg";
       locale = "fr";
       arch = "mac";
-      sha256 = "a83d4387f5899b428bab86c21402f44ed19476ed58f4e1f97d875dabdfb8f0e6";
+      sha256 = "79f5cf5b075330bbf7f6bcb48c16e2db239fdbe8742144ac88ad6823b4ab8238";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/fur/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/fur/Firefox%20145.0.dmg";
       locale = "fur";
       arch = "mac";
-      sha256 = "a32e215c3ebef1592a940fdb7e525c547dfa0bbd589c49fd0b1d2deef4047e4a";
+      sha256 = "268b18142e081d95614b08d6afd7bf8d732d966241c8708b1b62d1e063545753";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/fy-NL/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/fy-NL/Firefox%20145.0.dmg";
       locale = "fy-NL";
       arch = "mac";
-      sha256 = "0637899c4fdde5992a9aae2e0e18bcd6386032af80441701d2d46ec081255d1f";
+      sha256 = "0ec0eb87542144ea3b73c3fc40bc8a797504e1c9a1bcc2902e5682805f50dc32";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/ga-IE/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/ga-IE/Firefox%20145.0.dmg";
       locale = "ga-IE";
       arch = "mac";
-      sha256 = "b0b79d284fbe4ad1566e1217ade5c0b1a48b6812d323a328d2bb4b3c5d25fe63";
+      sha256 = "a7e963ae983116d84d9e8d1ef2facf81f2ef95bfd9608dd71eace4e4dfbdd86f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/gd/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/gd/Firefox%20145.0.dmg";
       locale = "gd";
       arch = "mac";
-      sha256 = "120f76abcfdb684f0ce0aab8265ca8858343d4f3842740a3742745905cedf192";
+      sha256 = "3616a9ba1ae8670ba4acfa419dcf03cfa4db040dc71d76c0c50abb8c2cbfea92";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/gl/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/gl/Firefox%20145.0.dmg";
       locale = "gl";
       arch = "mac";
-      sha256 = "ff15e91f72512d9c4230f0e16bb811547d92716f7bc2662cfb6d06cda3d17969";
+      sha256 = "03d5c9141b468d83c8099abfc00822171602d51b329458c98c6a55c6ab0db4d7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/gn/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/gn/Firefox%20145.0.dmg";
       locale = "gn";
       arch = "mac";
-      sha256 = "8f0bc7a86d28f5cf692005af7fc77f9fa64ade5ff454d482ec1093a9f96b4fcf";
+      sha256 = "690953bd7d00ced6d20f5d8e5f6ccb3270425b8813a0632a9ba9122baa571a4d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/gu-IN/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/gu-IN/Firefox%20145.0.dmg";
       locale = "gu-IN";
       arch = "mac";
-      sha256 = "232d555624bb3e817c2b6bc192929e82c7dd560fc5a0cffc332f5cd910df8d5b";
+      sha256 = "9acce4cd7c581c54441d53d3df519272b3deb84f1e0880286fbd41880e8ed162";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/he/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/he/Firefox%20145.0.dmg";
       locale = "he";
       arch = "mac";
-      sha256 = "a0beaecfe477ed4775d802091c56f6e4c43b6afff0bb992ef00aaf107ae33f5f";
+      sha256 = "94e9f5af32a609a1db9e67680443940022a59c437f6b346e2460735ff41d5b8f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/hi-IN/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/hi-IN/Firefox%20145.0.dmg";
       locale = "hi-IN";
       arch = "mac";
-      sha256 = "5d8ed923974930d2e1e0940ae5569cb4e4d4b37f2158ebc2c9feafbdc5e65869";
+      sha256 = "732e935908197644ba4bdbf4620b2ac4ab40ca9c3e4ad2746600f4916515500b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/hr/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/hr/Firefox%20145.0.dmg";
       locale = "hr";
       arch = "mac";
-      sha256 = "78f50233724f210915d44ec5fbc2161a6bdf1080c8c73efdf44e813ab2414650";
+      sha256 = "a16ad330fc0160ea8737cb56328cc83b94f2d0f0d3be1d2b0f4e3cc374ce7142";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/hsb/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/hsb/Firefox%20145.0.dmg";
       locale = "hsb";
       arch = "mac";
-      sha256 = "8b3fb11a118f22d8b866bf31a501f5f22165f6b1eebb818867858469350f64ac";
+      sha256 = "7024684b6ff98f13da7e23c99ab6705a099a603746d3a0196d20ebed9cc98dec";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/hu/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/hu/Firefox%20145.0.dmg";
       locale = "hu";
       arch = "mac";
-      sha256 = "26855be8cec28cf4432ab24e10d39d461dee658f1e50b9f5cc86d9acd6c06806";
+      sha256 = "373a6f6d9ea86ff0bfc0e0d7f462c2e0a1d4a29cc26d4bce4ef5ee7695f3e0be";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/hy-AM/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/hy-AM/Firefox%20145.0.dmg";
       locale = "hy-AM";
       arch = "mac";
-      sha256 = "009c380ccc9de0d5e939d02d220122a77bba6bb448006bf0f572886e807eaa3b";
+      sha256 = "a7f5e3b690e4fa3980850004874a5807dcdfb7ce74c54991daba2ea8d593993f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/ia/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/ia/Firefox%20145.0.dmg";
       locale = "ia";
       arch = "mac";
-      sha256 = "e078f44af56f2e070293600940e199e8e569fa665f55fdd06673d18e1b5682a8";
+      sha256 = "49119e07a471ecdfac8b1679ef7304b47253ff2e8b57399ed3140cc72b75a5e6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/id/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/id/Firefox%20145.0.dmg";
       locale = "id";
       arch = "mac";
-      sha256 = "97d8417d2a84ff3cbd9552baed29f729b51c9534f1912ca4134b24feb758b6a7";
+      sha256 = "470eebdbb406c8ef73b8b6dda8f8ffa00d640366d488916dcb3060363fca68fd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/is/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/is/Firefox%20145.0.dmg";
       locale = "is";
       arch = "mac";
-      sha256 = "7204c7a2773d68f3270625c5f668c601c85a9a5b31128b3bd5f36d34c48d2681";
+      sha256 = "c1f7fa897a44cf234a92e6dee85ab90c5c863883358a598b888b11193feebea0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/it/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/it/Firefox%20145.0.dmg";
       locale = "it";
       arch = "mac";
-      sha256 = "e633ccda088721a891a56100a7962f299a8982535705f7259c41ac3f843e92b9";
+      sha256 = "0c2c7efbee5815b519777e41be3fecbb84e21f0b4fb8f18362de9ead96d8b4ea";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/ja-JP-mac/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/ja-JP-mac/Firefox%20145.0.dmg";
       locale = "ja-JP-mac";
       arch = "mac";
-      sha256 = "63aa3419071b7d7fa7ec722f5f7c615148b98a6f5c78f7e2f21eaf82a6262eed";
+      sha256 = "8a6850b32423d9817fb106dc17290e757464a448a780467bc42798af0da8e6c9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/ka/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/ka/Firefox%20145.0.dmg";
       locale = "ka";
       arch = "mac";
-      sha256 = "a94e53608f565512b3549a1204710f920683a3d80b6fcae833ff5b421349cfc2";
+      sha256 = "32a78aaa0058c185773a8a967d1501ad5fbb646d83964fc159307a7fbd4a3c0e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/kab/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/kab/Firefox%20145.0.dmg";
       locale = "kab";
       arch = "mac";
-      sha256 = "b1f4555a2997e8ace91dd2e092adeab920338e2d0f506801e7cae0fbdf0054ca";
+      sha256 = "758956a86146941f6f3cdbf9800a84b57cd160d69842a6d87592b25c1cb1f459";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/kk/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/kk/Firefox%20145.0.dmg";
       locale = "kk";
       arch = "mac";
-      sha256 = "5280acd5bdd00f985a578e9b0573f83c460f2a91a64bfab70dfd7f04143a7dca";
+      sha256 = "bb67860cf60443f4f822185ed47220553a3bf757a4d46e8e5a01abdd43307755";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/km/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/km/Firefox%20145.0.dmg";
       locale = "km";
       arch = "mac";
-      sha256 = "e72cd6553f4c995be36f7d3cfdfc219c74934604e4ae9520b0ae55a037810002";
+      sha256 = "a090dc32dd234f3f3384412b48039eb4110422c995d06c2037284c14815fed25";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/kn/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/kn/Firefox%20145.0.dmg";
       locale = "kn";
       arch = "mac";
-      sha256 = "aed6abdf8ac8a933f4c07a6cdc82a5e5e71bdb0aead65831a687307b0d006911";
+      sha256 = "db63fa80bb27f1a8e591533c8581cb4487ccbfc5c44c66a613e1897cb2f53247";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/ko/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/ko/Firefox%20145.0.dmg";
       locale = "ko";
       arch = "mac";
-      sha256 = "440d17a6653a7c715bfaaa6fbb1e8f588d17c808c3b2e51ddd8548946c0b90c2";
+      sha256 = "8fbfa6009737f101fdd384c979cbd92085df743c459879dbd017e49abbcce1e0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/lij/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/lij/Firefox%20145.0.dmg";
       locale = "lij";
       arch = "mac";
-      sha256 = "85cd057cadbc76c195aabbf7dae470723cbc07672f523d338864b1d269b38fb7";
+      sha256 = "12848fa6858be853a539c77943ed5f91939713d747fb34a91a61ecbda7abb317";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/lt/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/lt/Firefox%20145.0.dmg";
       locale = "lt";
       arch = "mac";
-      sha256 = "9f4b0cb079f3cebf8794afe23164e684ab75fd4ee90d019fdd588a2f646c183a";
+      sha256 = "79ad64edb2f67cf052453871fdedda0b50dda0038421ff891f3581c3307b3a3e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/lv/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/lv/Firefox%20145.0.dmg";
       locale = "lv";
       arch = "mac";
-      sha256 = "d7c427bac9d58c388469d7ccd0da86f6b8318ae90fedf773cc8462a7227a51f2";
+      sha256 = "874c69101cf8c5d29058959f4a12ed55910d55cbb26bb436f281f9056924aa10";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/mk/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/mk/Firefox%20145.0.dmg";
       locale = "mk";
       arch = "mac";
-      sha256 = "6fb61929c542d4cf85ab746f3cc4a94f9a119c5e90ca1a4694aa037f109466ca";
+      sha256 = "c060d497fe61c226771d654a290196d3b294a38d899781b9b6d2fcd1d963cedd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/mr/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/mr/Firefox%20145.0.dmg";
       locale = "mr";
       arch = "mac";
-      sha256 = "ed72fba45951d2b52ff3c4cd2c9b7c6a8d2b3dc829fb28b908262222672021e0";
+      sha256 = "32e1194814e9ac2369689523dbe4c49a67c96b22325c4bbdff278e0ffd523537";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/ms/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/ms/Firefox%20145.0.dmg";
       locale = "ms";
       arch = "mac";
-      sha256 = "ce642d00e1e7e92646d4fe6e61b88056b23f7583b066c4594270c983eea3f2c6";
+      sha256 = "bed7508f438f1eaed5df3ddec448f6e7f9683aa988eea207b7be4e735a4c2ce3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/my/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/my/Firefox%20145.0.dmg";
       locale = "my";
       arch = "mac";
-      sha256 = "a1564ab56a04d335bf0678bba8853b759eea2a1e29452d818c6f03c1983f304b";
+      sha256 = "07e37716831512cb03b3ba4108aa8fe2ab8640dde05ac9f4b93665a3e8c6a8ef";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/nb-NO/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/nb-NO/Firefox%20145.0.dmg";
       locale = "nb-NO";
       arch = "mac";
-      sha256 = "c0d4d5bdaa7929c8142cbb7afec863e623d926897a90d16898a721fb477880b0";
+      sha256 = "73989f5098ea1551346ba5e52977e2369f91726e631a98a36d8f508460a572fe";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/ne-NP/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/ne-NP/Firefox%20145.0.dmg";
       locale = "ne-NP";
       arch = "mac";
-      sha256 = "097fade524b0e3d91fde5f3784051d72378073d99551ff5b1b8354715efa75ba";
+      sha256 = "e3056b27c0be1967095b2aa82117952ee5f083699bcda0b8add9ac215078e5d2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/nl/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/nl/Firefox%20145.0.dmg";
       locale = "nl";
       arch = "mac";
-      sha256 = "d60d706c96649ae46843580c03c1958c01ce2f224f3560bfc3174a84ededd988";
+      sha256 = "08934c4458ad1b6d514cd0bfbd6aea991a028dba6a7e20d3629158e5d68368bd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/nn-NO/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/nn-NO/Firefox%20145.0.dmg";
       locale = "nn-NO";
       arch = "mac";
-      sha256 = "d2ef83f90c3eb26bf631548f4a6ab0ce0cc0e8fbd83c095e24e524c8300be6ac";
+      sha256 = "52005e712a502c3eb1d2bc57aec1697459f3ae795377ba4aa2021d40c6fc21c2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/oc/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/oc/Firefox%20145.0.dmg";
       locale = "oc";
       arch = "mac";
-      sha256 = "ee56c979f776ec5c16e791b10ec3890e0038f63a3e92729653181856decfe932";
+      sha256 = "24ab3149e184e89e1e4495d49fd9006bc9d564dc7ce175241dddcce2dbc6a6f9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/pa-IN/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/pa-IN/Firefox%20145.0.dmg";
       locale = "pa-IN";
       arch = "mac";
-      sha256 = "50c6c2e27645c912e53929aeebf204e65253b5d8acdb445cf646a67fbea6bb95";
+      sha256 = "af69687470172862b9e42946c27ed7f46987f98c9cc9f300b10da656cd7ac850";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/pl/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/pl/Firefox%20145.0.dmg";
       locale = "pl";
       arch = "mac";
-      sha256 = "e91e76f76e64b3e78f7a58fa7a34b8b4abf6be441e1d56f47a9f911c2f792b69";
+      sha256 = "657148164791b98422d1302be9aba0887514d578addc652b2135030cd2f83b33";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/pt-BR/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/pt-BR/Firefox%20145.0.dmg";
       locale = "pt-BR";
       arch = "mac";
-      sha256 = "0913be45b7148d972e8646071876b2187861ce9ed1cccf67a7856255ae12dbd7";
+      sha256 = "299113c50ba9e5d8d85f39c52b28722ae6fa074e8df2c0ee93d6633f57566981";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/pt-PT/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/pt-PT/Firefox%20145.0.dmg";
       locale = "pt-PT";
       arch = "mac";
-      sha256 = "a1e08dba05a83790f5ad63a52a8913c8b5036739debc0925b81b99badccd4256";
+      sha256 = "362ff05e22317ba4c459c77366b03fe551f49e64c7fe68dce8794c2ce389d341";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/rm/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/rm/Firefox%20145.0.dmg";
       locale = "rm";
       arch = "mac";
-      sha256 = "12b3d413e7227248fe502c1eca88df32c09cbf84c732ac65cbaa0239cd9d6d64";
+      sha256 = "ca0330d3193fd62e1c9cb4d0e3c39c74572def986e0bb19712ce805ece891ade";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/ro/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/ro/Firefox%20145.0.dmg";
       locale = "ro";
       arch = "mac";
-      sha256 = "8701dd604404640abd26bafd43782705d8a9a2cd8263e1ed580de53ed30572a3";
+      sha256 = "2853943db242efec2d4a1b2dac01857615026c693844a401caa4599dfa6bb495";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/ru/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/ru/Firefox%20145.0.dmg";
       locale = "ru";
       arch = "mac";
-      sha256 = "4f9279a41916bae0f22d8c4c2161b5ca08dc073f0585d964c33d696c7d34fbb3";
+      sha256 = "66c048e9031c1f8eec573dda31694c9dceabd08aa81f8493914ed0bcac8e95f5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/sat/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/sat/Firefox%20145.0.dmg";
       locale = "sat";
       arch = "mac";
-      sha256 = "240993509d9a95fc9da0f02cb412ce0031dc0c8d9ec1ba92d29d673af19cbe02";
+      sha256 = "f49e3af977484970ae14ccb9eef1a6ffe9faa82ee25028198d45224c1b6a1da0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/sc/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/sc/Firefox%20145.0.dmg";
       locale = "sc";
       arch = "mac";
-      sha256 = "5f0fc83e96029766f706775a54a6025240278ffcae2d5489e84c1822d1b8b53d";
+      sha256 = "cc67beca2459eae72770d3857db872a6631de50a972ee0b5b6e66bc0d85694c8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/sco/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/sco/Firefox%20145.0.dmg";
       locale = "sco";
       arch = "mac";
-      sha256 = "e4318148ab4d190de351a639cfd50696adf3bd95eca666163f3226ce57470167";
+      sha256 = "0489ab38b74a1874ccc2e4bf23bbda3e2bec74cbc2cdb66f4be266abc44e0cbb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/si/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/si/Firefox%20145.0.dmg";
       locale = "si";
       arch = "mac";
-      sha256 = "fbc3ef939bfb5aea12122ff275b9427ecf03ce18d21dc31e631a1c3d51b71e11";
+      sha256 = "18d3e5aa16c4640325030f7c88078fb75680511f10a476641103e5de797b3f7d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/sk/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/sk/Firefox%20145.0.dmg";
       locale = "sk";
       arch = "mac";
-      sha256 = "e4c5886d978d5efcbe34aeeb9688ff6d9d3cc98730b153cb5d9ba98e02cb5352";
+      sha256 = "f3dd41e5f37fa0074090b4b6b6bc2bf81ca85fbecf9f2086b6d222af87f02dc3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/skr/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/skr/Firefox%20145.0.dmg";
       locale = "skr";
       arch = "mac";
-      sha256 = "395772a5e7bd42d46283a9b443bcf959ee57bb90a49ada511c1805b32c18908a";
+      sha256 = "21c182cfd3fb9eb39f89a8ed240e552cde6b1657b8d35574514f48db3561d3be";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/sl/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/sl/Firefox%20145.0.dmg";
       locale = "sl";
       arch = "mac";
-      sha256 = "9bf967196cb7152b014a55bfec6f2fbdcd5eba9445f858cd0340974ce069eb95";
+      sha256 = "30407d12ad3cec42c572d53e5adf6b0447fc0da55aa61a59c27d1b9cb635ef33";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/son/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/son/Firefox%20145.0.dmg";
       locale = "son";
       arch = "mac";
-      sha256 = "2dd1e18f1d757eaecf6c930bf88bedcbc6b3bf733f5e101237e78c5df7b36ab3";
+      sha256 = "e0b6cc9cd8ff89ca4f840ae23f0b9b590f0422c83d1575c5746bbb6040d08a25";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/sq/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/sq/Firefox%20145.0.dmg";
       locale = "sq";
       arch = "mac";
-      sha256 = "6adf1095aaef4dff690875ec7da5ca1b8b9cc67d504b8fbe74a98dbf9e97b3cd";
+      sha256 = "fba7270eb1112ba849e1c61bd8219b3bf3fb7c70bb3e828dd8cedae6eec46fdd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/sr/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/sr/Firefox%20145.0.dmg";
       locale = "sr";
       arch = "mac";
-      sha256 = "0caefa89b22fdcb323f0c24c519d139127ea5cc79ef2a68ebe5c0eadde3df621";
+      sha256 = "97d335cfe6b5e792785a282b2f61855610dd9b774e332408d6ef70be82d8cc95";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/sv-SE/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/sv-SE/Firefox%20145.0.dmg";
       locale = "sv-SE";
       arch = "mac";
-      sha256 = "fe652cc5adeb6902f6efe78fce0eebce6fb9c5f487e8444fc8b3e3e13b8d007b";
+      sha256 = "c19a066116312494f39ff2ace7b395b2f18caf382f81ce239740e40c4126b2cb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/szl/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/szl/Firefox%20145.0.dmg";
       locale = "szl";
       arch = "mac";
-      sha256 = "fb3a8d69b00b869eae9f69645163ef2733d28144d670b6f371bc00b6e321dccf";
+      sha256 = "8c86046bab9633c3d042befe19737223d4366efafa0d318d48622fc64f26b914";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/ta/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/ta/Firefox%20145.0.dmg";
       locale = "ta";
       arch = "mac";
-      sha256 = "36caf69dd0a35c5e5bcf09ba44a9abbe4191cc46862322a6e56da5b46dc7018c";
+      sha256 = "eda094b8eaa0d4f909e664640299c2d281869c20af34f17f1238d205e67f23a8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/te/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/te/Firefox%20145.0.dmg";
       locale = "te";
       arch = "mac";
-      sha256 = "c2038ee75753d0323fc64f929a70cc13998c702429fa8efd988e1283868ffd22";
+      sha256 = "629366f724d61909371ff2f5975e3e1d01c26e22ff0463a1ddb2c54fc72f74ba";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/tg/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/tg/Firefox%20145.0.dmg";
       locale = "tg";
       arch = "mac";
-      sha256 = "36f97c166e88eb9ca7c4521cb22e5f6b0b69aa98a93568a023e114cc61e813b7";
+      sha256 = "e91d4d639d266f340047cb21480aa6589a278b7d5a52e4839fbc877cb356faa1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/th/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/th/Firefox%20145.0.dmg";
       locale = "th";
       arch = "mac";
-      sha256 = "9182a0d15c9482243f03766fa0bde4f6a1b7ce994b0a39bbd6d4c6f3376c5a70";
+      sha256 = "e507c783a5bc9bd9535c8a44f4d2773ed4bb4007a6c629b0c7709e95ab7b8e6f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/tl/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/tl/Firefox%20145.0.dmg";
       locale = "tl";
       arch = "mac";
-      sha256 = "1a70e01dca9e0c9cf9729ab55f3c81abdcee8339b97e8ed21adb085763c273ae";
+      sha256 = "bc0146055dab2acc2a74d75cf9441ff0a4c5e6153badf2c3037afbc04be07ef4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/tr/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/tr/Firefox%20145.0.dmg";
       locale = "tr";
       arch = "mac";
-      sha256 = "8a9f393371faa0cad41aa412faa2019b3e03777bee7c66e89ccfe5c5f2735b32";
+      sha256 = "9a16252638c62ea427c9bcf5878f4b9bd2bdbf1d3515c8f03a38f2746c03152b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/trs/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/trs/Firefox%20145.0.dmg";
       locale = "trs";
       arch = "mac";
-      sha256 = "972668d4c01fbbea3150436cffd932874943b6e565c89d841eca12ded3a46715";
+      sha256 = "4d6a75b366617ddb8fa21d5af55f2c17ed8a305120631cf47f926985b2e1871c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/uk/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/uk/Firefox%20145.0.dmg";
       locale = "uk";
       arch = "mac";
-      sha256 = "ea53b9ee7ba12338375b5e5b9bf5d1d0f3ffffece0ab0c79b435778fc793e6e4";
+      sha256 = "7136f8a028e57508f00086508a37b7c071288f1cadcdf36a4163eaeffebcdfc9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/ur/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/ur/Firefox%20145.0.dmg";
       locale = "ur";
       arch = "mac";
-      sha256 = "3b5f0e2fa45f4f1184ccc67ef499afba51e7fa55977eba7e83dee3f4bdcc9441";
+      sha256 = "03b3f378c38ad59a722382ac969594450999767d657bb6aef141e78069aebb4b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/uz/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/uz/Firefox%20145.0.dmg";
       locale = "uz";
       arch = "mac";
-      sha256 = "3f76b49db69eeafb97d4f038a1e52fdfdd450df1e98fda48a22f48c5e2a82a95";
+      sha256 = "dc107021af47b3c9d9de785e057be7122f2872468c28ae74a4034ccf0e29752d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/vi/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/vi/Firefox%20145.0.dmg";
       locale = "vi";
       arch = "mac";
-      sha256 = "6f1b2e8e87439b8330cec73a9ea76259c3a1adca3a7d2081acea66766c4d689d";
+      sha256 = "2b3d24aae1d2ba15e494c40786931bcc90ffb5ecb82881962d9144858beac788";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/xh/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/xh/Firefox%20145.0.dmg";
       locale = "xh";
       arch = "mac";
-      sha256 = "14fdb87d01dcaa0938c3c22901b6387b1d334eac07fad2b70d6e1409f09497e8";
+      sha256 = "598a260b6151068af794909f4f200b4faf170c701ef5407636802613d0410d1b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/zh-CN/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/zh-CN/Firefox%20145.0.dmg";
       locale = "zh-CN";
       arch = "mac";
-      sha256 = "adb2af0387752f7af7f86e6556e78dd9c91ea8fa710304a3e2e3e50ae2dce929";
+      sha256 = "753f2e330c7abb20144134547199f818d402c7d404279c17eb500e4e6872f9c3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/144.0.2/mac/zh-TW/Firefox%20144.0.2.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/145.0/mac/zh-TW/Firefox%20145.0.dmg";
       locale = "zh-TW";
       arch = "mac";
-      sha256 = "1eef9697bd2e14233ee5ea6324522585967a7f8a5770f11bc72f98ebe4aa71d5";
+      sha256 = "32cfb586d8cfb47533890ed24b3deef7aab59449dff4f5931f85e5b00999c18f";
     }
   ];
 }

From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firefox-bin-unwrapped: 157.0 -> 157.0.1
Date: Tue, 06 Oct 2026 11:55:10 +0000
Message-ID: <570852.patch.eb865a93d0b9@nixpkgs.nixlore.dev>
In-Reply-To: <570852@nixpkgs.nixlore.dev>
References: <570852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570852/commits/eb865a93d0b901e1badff42657dc96381ffa5f6c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.firefox.com/en-US/firefox/157.0.1/releasenotes/
(cherry picked from commit 8a1e16cf6f3c125ca710981b2b37a75c1c2bfd44)
---
 .../browsers/firefox-bin/release_sources.nix  | 1238 ++++++++---------
 1 file changed, 619 insertions(+), 619 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
index 7a88f0fe8ac4..6b0dc8839e63 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
@@ -1,1859 +1,1859 @@
 {
-  version = "157.0";
+  version = "157.0.1";
   sources = [
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ach/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/ach/firefox-157.0.1.tar.xz";
       locale = "ach";
       arch = "linux-x86_64";
-      sha256 = "116ef092a1c62e0e6eb51e7ed9a2c948e9f6d1b948440ae6bc89893d6fd1da66";
+      sha256 = "1a8c5e7903b152603bb1824f05fb5c6839485a185155c5298eade84d601d45b8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/af/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/af/firefox-157.0.1.tar.xz";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "9560d35f4794eb4b317c7ad645efca130c79663f22325afbde155219262e30c6";
+      sha256 = "80e340dc1fe187e5d80a742da6fc262ba02ac54c090b1841af49fe604bb73c62";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/an/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/an/firefox-157.0.1.tar.xz";
       locale = "an";
       arch = "linux-x86_64";
-      sha256 = "8463fd522dd13a8c49b1e3b299849391389560184d7c99fe0a5b48ae5fa25b2a";
+      sha256 = "c29c99a606a486c724b567e8ea093e92f0b9750ebaab0ea3184596add8e8a4e0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ar/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/ar/firefox-157.0.1.tar.xz";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "90a644c1a6c719533621129ac69778f4435ae211e969c26a35b9816d5106cd0d";
+      sha256 = "08179ee8877f54b1614766b491bc639209b614317ce88fa9af663d813678353e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ast/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/ast/firefox-157.0.1.tar.xz";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "e37d7b224d9c07e49e2ec45e1ea2cc754c7b2a4ede38ef113c8be41a81140613";
+      sha256 = "33494a047e37050cd9a3bae57b21700eddeb118d11d7082bdd97bc359bfcdac5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/az/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/az/firefox-157.0.1.tar.xz";
       locale = "az";
       arch = "linux-x86_64";
-      sha256 = "621eb9eca478a02e54e7d38eeb6db59cfbad5fc6f81356a76d9acf5d3f81d0d9";
+      sha256 = "e487e16240d5e3f3f27ffcf84c85b869555e179d137210d337be4ead2ec76dc0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/be/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/be/firefox-157.0.1.tar.xz";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "afed7f9718912010a4b2942179c424d6e5c66ec34d6fcdd24cda7234a0e78e4c";
+      sha256 = "d483ff87917e848044c43cb823d43e7a72909fda021868eb3ced389bd8a1f13d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/bg/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/bg/firefox-157.0.1.tar.xz";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "ec6f59e861835b152e934ff82e6f8112eff36aec158098b30ae77e4664ccf89f";
+      sha256 = "7f108cff4eff5203f45b7a66d69dab86b1601c4f2cc52cad6d4db6185a0410df";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/bn/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/bn/firefox-157.0.1.tar.xz";
       locale = "bn";
       arch = "linux-x86_64";
-      sha256 = "a37c7851bc4a7a6e25a5d3614534410c774b669028b6ff3bc3b4c56cddcbc7a7";
+      sha256 = "b83e3bd7a12c2cdfb70b8d986abcc6c3fa74c64358208bc5886ddcc5768cd228";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/br/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/br/firefox-157.0.1.tar.xz";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "3896c907b7c221a7ca289cd36cfafded9bbcd8842f873017f3def0f54aa06a0b";
+      sha256 = "2916aaba008d136c4120f92a3bc2bde575153ec2961fb0455b0ee215bc072a50";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/bs/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/bs/firefox-157.0.1.tar.xz";
       locale = "bs";
       arch = "linux-x86_64";
-      sha256 = "18248b16c24789a99f486e85b50a30ac5e521ceb296d3ccf3fc0a71ffef4b9a9";
+      sha256 = "cd9d6ad6e42eaa8d77dd241266c9f865c3bf10045d0cf68b3a92bec7edb6b7e2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ca-valencia/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/ca-valencia/firefox-157.0.1.tar.xz";
       locale = "ca-valencia";
       arch = "linux-x86_64";
-      sha256 = "e3ceecef055be0c86dc49d3666c67509ee98bd56661f839cdefd4a3e0b844359";
+      sha256 = "f161e2f1811fd9353866298d7133c09f63dfaee5a5d333d6f1b0e1030072774e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ca/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/ca/firefox-157.0.1.tar.xz";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "7127baea5c9a7da27f9403545d01e92b9ca0265cdc39be1e4ad9ea2fae4dd28e";
+      sha256 = "c30f6ff38ed9c6fdedfdf71f2409030e7635828bc2acf7d553c24c3b4fbe5a76";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/cak/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/cak/firefox-157.0.1.tar.xz";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "dc4b773ef78d9dcad4134ea775abc7c1c75af4e5114fb06c913e7f04ed198eef";
+      sha256 = "bb27e9ce69fa8d3bb3492c3b4eadfb8fc2dc239a5a75fdbb1d5deb38def9423b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/cs/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/cs/firefox-157.0.1.tar.xz";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "67bc45023e67de1483ec7b635d59830cf581258d269cff2dcb6ec50865127bc6";
+      sha256 = "eeb38d5d659669f55645ceb5c47f3f57d4d9a12c83db3a0fde7b070aad7f2eac";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/cy/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/cy/firefox-157.0.1.tar.xz";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "0887686bb236f5f312a5a26442f4d70a6517a3d0598dba5dd078e0b3802ca4ea";
+      sha256 = "ed04e490ae444121a213330e80ec67200f434ea1adaad70c065cd40aa39b1331";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/da/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/da/firefox-157.0.1.tar.xz";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "970abadd2c9cd42e7d9cf2109b43a4817ae38aa589fb7829f4cb215c1c1f847b";
+      sha256 = "759bc893e7e87959819bd082c154ab960d674de8c703154f49290b7c3393a9a3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/de/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/de/firefox-157.0.1.tar.xz";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "e34bdb6806e4ee6c9c600171d0a7be6c9a75270cf69b3938848f0653b8383935";
+      sha256 = "87b9d0c9cfd686c1a94bb5d393ebd1a93912410ef55ce7b7f5e53da4f8432bfc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/dsb/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/dsb/firefox-157.0.1.tar.xz";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "0d4f3d32abc65041b926140c843f281495e62a77b48f262205efc72e3f4e9c4e";
+      sha256 = "64dc0a74e33068e73a0f9b0d79cbec201b43f91b8faeb7af066a8f79bbee2766";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/el/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/el/firefox-157.0.1.tar.xz";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "c8da36bf08d1df479e18e0d336eee57350eb5460f785c6f1e3721d49201c5393";
+      sha256 = "047cd7bdc897c3c083d81bf4077149474ecfa9b93d4901c9a809d85c6f3f830a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/en-CA/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/en-CA/firefox-157.0.1.tar.xz";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "f7c2960d09ae75b5890b88d35dd7e2cba29195bba2671b2a6f642f92c35abe73";
+      sha256 = "b4f80c1af55de2f7ef817c5ee7c864a269cf3e45d8cb5b097084968d99273c87";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/en-GB/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/en-GB/firefox-157.0.1.tar.xz";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "e3056a33efd4a28d7e366850fd6117db42b84c5e9fda6399ebb39c27688cdfb1";
+      sha256 = "5157239fb2923974f7cd1bc6e14276833413d6c53d55d4f4886fb43d95f124c6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/en-US/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/en-US/firefox-157.0.1.tar.xz";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "42f2c62a562316982ef5a796738c57602bf84a984f5c616e80bcff4627f78fff";
+      sha256 = "0d92bf39cdd174f5f361008509310bdefbce72a57ca10523a43b32d62dc699b6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/eo/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/eo/firefox-157.0.1.tar.xz";
       locale = "eo";
       arch = "linux-x86_64";
-      sha256 = "e8cfde4756ad5f85f78227e943d9d9e5aadf616cc49b66f9dedba718ccd08432";
+      sha256 = "baae76e8ba8849db00931f8b453004fa400c1a1fd1975655099efcdb9b91909c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/es-AR/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/es-AR/firefox-157.0.1.tar.xz";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "ef323ff0a3176bf90ea9643f546f12d2e21843be953b18347ed8a0d2bbbda560";
+      sha256 = "275e34bae76e51da4f8e5e0a9f16ec1d6431ed0d582be0f30df127e088897a45";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/es-CL/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/es-CL/firefox-157.0.1.tar.xz";
       locale = "es-CL";
       arch = "linux-x86_64";
-      sha256 = "acd6e2bd7d708adbfaaf7279c6b0df3b604b41dec8720b65a90b0ca910e99954";
+      sha256 = "d3b1d1ae265eadc8d28f4d25c5d83c6bc8397367c964bf7df6ca06abd688332c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/es-ES/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/es-ES/firefox-157.0.1.tar.xz";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "3c46c223352d46950a8b6cf2f109c233afbafd60bc728aff91ff835fb3721e16";
+      sha256 = "f7bbab5b6ae50ecf07d6c2545f64395ac878982c20e827f8a5ab55dbff059946";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/es-MX/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/es-MX/firefox-157.0.1.tar.xz";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "268d437d99a6dc59972a97e3d7fc074632b1ba077b699a20dd8b3fdd7225e17c";
+      sha256 = "97e778e874f09ff57c9d126456eada5ed21ea1fdd4bb9f2ebfbca9599f3d7402";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/et/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/et/firefox-157.0.1.tar.xz";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "bb39b550d0a759c64827d399d3023a8821353a21bac26180991be860ddaf27fc";
+      sha256 = "d2bb854c87025773189dd4a455611391713ca22fa1f40bcfabd69d4322f94366";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/eu/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/eu/firefox-157.0.1.tar.xz";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "9c9c26e7638b881db94adee9ff667b6efbd16579fd4608b857ec78376597f8d8";
+      sha256 = "6e94a13f030d4e1c0dd97599f7139f57bcfa022567886fa600872a53ed679297";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/fa/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/fa/firefox-157.0.1.tar.xz";
       locale = "fa";
       arch = "linux-x86_64";
-      sha256 = "68fce13821d1ce5ffc1d28239267466eb1f6e2c114adbec8fc8519fdc49ce8f4";
+      sha256 = "7dd971060ded6e7deb8a1e6d64a3e5e78069b9800bb167103811ea12f87c18e6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ff/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/ff/firefox-157.0.1.tar.xz";
       locale = "ff";
       arch = "linux-x86_64";
-      sha256 = "00a3c91e548555ee12d471baad42d3ab0781954d485cd097e11a8103ef5f9264";
+      sha256 = "af669236e85b78803fdfec7c24ee932c35590e615275cc39bc82c46cc2d9cc14";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/fi/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/fi/firefox-157.0.1.tar.xz";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "c0d518cee4e320b18a14061b20f832e435a8b66d2453566ab902f3d8e349e36c";
+      sha256 = "17896640f960ac481c9f6513f0910d1332e6f33536e9a42f515b6dd691c28e7f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/fr/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/fr/firefox-157.0.1.tar.xz";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "07032c7f900a84889a0114339e045178b0ff3190409042284f68e13597887b4a";
+      sha256 = "a8e1df8b64b1d2193d04b1ba5f043fd5d45b20c170a295d48ff9785d37a29e8e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/fur/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/fur/firefox-157.0.1.tar.xz";
       locale = "fur";
       arch = "linux-x86_64";
-      sha256 = "59d9383ee19958309c1a4805a4678502ff7ab53b04dfbf94ee001c8240e3f13f";
+      sha256 = "97a6c2d9a155d04a794fa6159fcaff07c53e1ac0b10f9d26e8e266840a6cfb39";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/fy-NL/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/fy-NL/firefox-157.0.1.tar.xz";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "3b6710b790376a1109fdb6544d55f035e89a5133fc09458f708c854814056244";
+      sha256 = "5cccdc8611c616b0bf95967c91b7f708d6bb68538e92c2587340f2f1dded38b6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ga-IE/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/ga-IE/firefox-157.0.1.tar.xz";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "95b855a78f8de8dad2a0b51eb6c3bb4693182c86bb3ae48c576440bdf624d3e1";
+      sha256 = "65aa6cd90e03f93cd483dc4cd6ca79d07c0d2384a95ebc9757764c9f9dcc9535";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/gd/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/gd/firefox-157.0.1.tar.xz";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "3e3e8070f034a3548c8b3e38d8c16014e0bea54f300ac87991929bd0bd8c0e0f";
+      sha256 = "45e54cd8bb1ef2755e4531d6442f08b224b6d84eaed02fc6a47779baea33fa2d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/gl/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/gl/firefox-157.0.1.tar.xz";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "f99c2ea4cdb42c29d0289947acc61b8d2b2ffaaa1b476e30bc668e6c2d90a448";
+      sha256 = "77fab7c8cfa98c6f59aad97d0107a6611ca0fdd69d8d71aeed0ccf455fb551a8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/gn/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/gn/firefox-157.0.1.tar.xz";
       locale = "gn";
       arch = "linux-x86_64";
-      sha256 = "b015b372d0dc570445e2890fe793cf31e2e3121055e9ece0e1f14a13fbef8b2d";
+      sha256 = "0bb491ec0ab34e46287c928b338b4da52af543c6cfe5054d4eebf3c6e7291aca";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/gu-IN/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/gu-IN/firefox-157.0.1.tar.xz";
       locale = "gu-IN";
       arch = "linux-x86_64";
-      sha256 = "b7d8fc9c189cef9a3a1b2408d95e6f76c488a6e466bf777133593c4388e9d056";
+      sha256 = "d6b32d1cd797e58b99e1c0ec07463732d3cbc8ed02b862fdf536c2bf2eb451aa";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/he/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/he/firefox-157.0.1.tar.xz";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "0b3e4dd030f1ac658afb48232f1e06eb65c566f882ef8c6a1ecd8e6174f63d19";
+      sha256 = "3568e2b4321a5f5475be722921964c6adf7214e55eec66abca5a2ebd4a11066b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/hi-IN/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/hi-IN/firefox-157.0.1.tar.xz";
       locale = "hi-IN";
       arch = "linux-x86_64";
-      sha256 = "da8b0624fedea67e94610db229dc7c1bc8e64d1d6ba10ff1cf171e675609e4a9";
+      sha256 = "4571965a8e5e4e69140b1339beada9b6c78273785e06cc64406ffa5413992730";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/hr/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/hr/firefox-157.0.1.tar.xz";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "2be712f12a7591e053489009577d823f012703320d2ae3f3c5f9d2dc6b8eb4d7";
+      sha256 = "87fa1e727625fce98f9063c57d7d016935cf80e01908083b4eaee01dd65faa49";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/hsb/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/hsb/firefox-157.0.1.tar.xz";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "5a5c32ddc7762e2f0e2f19498bfc5f94b0ace770784774ce9219566d01955591";
+      sha256 = "5b085e231e148a7cc2f6d116718b75160d4d1aea1d9947fd990379d2377a99cf";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/hu/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/hu/firefox-157.0.1.tar.xz";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "a2cdd4274db1350d38fa44bf6e6ed1cdeb61b8f6948a9bc9246868411fa5eb7f";
+      sha256 = "7c64d42d92a3b30d3461172844ae03d48eea4ff4f54c25d68bb6348f2e13b11b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/hy-AM/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/hy-AM/firefox-157.0.1.tar.xz";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "f2f73e9edac19a66c3e4ab96c8c89a0d43a0523d87a54856277fe470ad9a26f9";
+      sha256 = "aedef4f1abb0a339fa027db32a93e72f53d3dab2e452fb67f87f37995aed424f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ia/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/ia/firefox-157.0.1.tar.xz";
       locale = "ia";
       arch = "linux-x86_64";
-      sha256 = "6ba6127b1b7c54c985eb4a375a46454ab238b6b900f3c21e567c8b3bfc35c6f2";
+      sha256 = "9cf7251a6724adbc72ee65f0f813e268ee82102e1b0db3a63dc169a4028ae0ac";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/id/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/id/firefox-157.0.1.tar.xz";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "26f7083093bb0af37e5a66a241944b3550d86c80f0b5d338781e11a04def1abf";
+      sha256 = "e839e89896ce021336235ced03bcefc392038922ad4354cb870a159b522b9e58";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/is/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/is/firefox-157.0.1.tar.xz";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "e1fcb39fc030425874272569d6872e58ad45a648435bb50b2902d5f88c3247ed";
+      sha256 = "13c72f89312552cbbd6f73684db4eb2c477c28be64b3bf11af85361dd63d7cee";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/it/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/it/firefox-157.0.1.tar.xz";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "4de2bf2dac88c0af2f6632a3f1ad2d2240257c0a1f7d90fb449eaf8c4920b8f2";
+      sha256 = "714303fe0930fbcff2bf193f3299c560aa2971c693b554975db88a48751dccd1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ja/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/ja/firefox-157.0.1.tar.xz";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "9feb53f5490cbfb2c8c56b9ee0989bbbcedd4d68044b48073c192e2508f6c392";
+      sha256 = "6528e01c27fb0a8eb99ddf82c68b91c66daafd8823f0e1364f5245e2b157839d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ka/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/ka/firefox-157.0.1.tar.xz";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "2302b3e91aa8c5587191c5164c27117f67f517fd0973e9e408723180fb89e580";
+      sha256 = "21bfde25301904a17a747b616dd91e2a60ef5f4128c6e9bd47b25ddc962aac5a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/kab/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/kab/firefox-157.0.1.tar.xz";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "27fddddaf08ac87ad64ea551121c80351ff70aba47f7710a9caf57ae727535da";
+      sha256 = "ed68e577f451f3bca441124b3ae2453849ae5ab52708e2cfdd4f05791ce8b91c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/kk/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/kk/firefox-157.0.1.tar.xz";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "02ef1866aad80df375e4a3e8202b5a4ceb964ff40b5324171adca6931e668f65";
+      sha256 = "71972b0d29a14bb380d2e48572d7d3d2aaac59efc84ffbd4b088c84173b08718";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/km/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/km/firefox-157.0.1.tar.xz";
       locale = "km";
       arch = "linux-x86_64";
-      sha256 = "99add744ea3793678f147bb6c0fcdefc94fbeaa59f9df4e4466f0e5479f54f9b";
+      sha256 = "632805346f09140dabe089334775e45d1c433a7ffd1c95dd25dcd8fdcb50b7a7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/kn/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/kn/firefox-157.0.1.tar.xz";
       locale = "kn";
       arch = "linux-x86_64";
-      sha256 = "986343d881861ae22860f5d01b6840daeb0d0d66e15704c31af51b6946173701";
+      sha256 = "3d72a787fc5781871576323e90ef799598bc2f212e315a65ac98c83e3eb23d8a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ko/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/ko/firefox-157.0.1.tar.xz";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "753dd09286c77733b948d6421abab013b9dc06b5a4b8eb395d3073be1dbf3c01";
+      sha256 = "f31f88516b6583d1c579f5acb3d6da8979faf8c17f0d2cadda7ad355c2aebc37";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/lij/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/lij/firefox-157.0.1.tar.xz";
       locale = "lij";
       arch = "linux-x86_64";
-      sha256 = "4f27fd4b64cc26d93839e68c5ce535cf82838c137f26868bd5dbeb3e4288e50c";
+      sha256 = "f442ef137bea8619fff48518ace1e9912088eb5b95c59dfbed6ccfff557dda98";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/lt/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/lt/firefox-157.0.1.tar.xz";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "bb543c8a9075f3c5531db15ab2d14809f712a3e3de48fccd765a5b7b5c4915ad";
+      sha256 = "8188c9d063f1f69318ad4a65db5d98a4bde2562e5f8c71bfa2ce3ab4d5fcf9c5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/lv/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/lv/firefox-157.0.1.tar.xz";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "092bda91fa1f286d27dc4c0185d5a9e50dae3ea574a810bf03a2a8c3c7a8653a";
+      sha256 = "456a6612967ff2621a5787a3f3e03fc19c8bbef7b5f6705366eab3bf8ed345b6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/mk/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/mk/firefox-157.0.1.tar.xz";
       locale = "mk";
       arch = "linux-x86_64";
-      sha256 = "a5c154460520d0c2edb173bb250593da5d7105c67ea9a98edbd066d45c601b40";
+      sha256 = "b54cd3552c735d5d0836bb34494045cbd8c90336731e8ef56adfe6543184c3e9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/mr/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/mr/firefox-157.0.1.tar.xz";
       locale = "mr";
       arch = "linux-x86_64";
-      sha256 = "cb2ac6b486599001991b812094ef6ebb31de2ef0638270784f5a1c7c35a6cf9d";
+      sha256 = "1c0b68ae3c30a1dd28b293f79ef559512ec22f5bcf1cfecc1af8c73408860f30";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ms/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/ms/firefox-157.0.1.tar.xz";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "c8d92ec3249986b0ad5cea7ec30832e52d236d4825f37f1ff0ad8d8de12b8c59";
+      sha256 = "0bf0f47a8a8b8ef69627b9d159e69374232e54aed65daf4d07c753e2d48b26b6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/my/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/my/firefox-157.0.1.tar.xz";
       locale = "my";
       arch = "linux-x86_64";
-      sha256 = "07e8bfb493da7b3a55f31bf1fa49cb8fd19bfb1830bece6a76f6f3615503273f";
+      sha256 = "7dd4644d90ef1a0a4266043b72c607a88efd54297eaefc6761528e2566d17cd3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/nb-NO/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/nb-NO/firefox-157.0.1.tar.xz";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "c12428736bd7261f3f91ace375ed6d486d4f372251ea7ca3a2ed1651e5c2ea8a";
+      sha256 = "dd798ce1bcff10449bf79f5bcfa7a346661f160b750868db828708675caf5110";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ne-NP/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/ne-NP/firefox-157.0.1.tar.xz";
       locale = "ne-NP";
       arch = "linux-x86_64";
-      sha256 = "b8a72460af2d976a3dd239507ce6d155cf9fde933b60b9aec67a412bcb93d3af";
+      sha256 = "13a13d288ce73dbdd2aff6fd3edc29559c554e0c6e2ca9180ce30e9c9274d85c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/nl/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/nl/firefox-157.0.1.tar.xz";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "ed98abd32f172c32d90f5c76e9f3727d7c643a3c4a54d6561b4190001ee67489";
+      sha256 = "624224a9200ac7ba278fcada309ac1d5ca59453a1a157003bd343b3099a0fd19";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/nn-NO/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/nn-NO/firefox-157.0.1.tar.xz";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "6a9dbca743b8072908d5cd0eb47d2d09ce74ebfcd3ed302d1cdfc01b6c3815cc";
+      sha256 = "6b9aea0be0e637703fc19db8c6d316784a90586218c06ea5ecb00cd179bf76de";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/oc/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/oc/firefox-157.0.1.tar.xz";
       locale = "oc";
       arch = "linux-x86_64";
-      sha256 = "817a33aa3fc4126c1ac3c261d6679814c8a7093bb943b208fceb3e99b2661181";
+      sha256 = "daf6a1160650a4a4c73a73b2961d0f67fd5f8d1eacfb97eb0e43fa9e6cc06535";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/pa-IN/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/pa-IN/firefox-157.0.1.tar.xz";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "c71001aaf118777e3a13855c6eaa3d19ad58fdf5492cf569bd1a8bbf5b52e460";
+      sha256 = "bef8997e2c35bdc2b4110ae48e51ad3fe883572e7e78c9e8b4223db4ab592e7a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/pl/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/pl/firefox-157.0.1.tar.xz";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "7fb1dbc6f1d999490b1618763c705088d930df5ada635d219d9a3587c30db438";
+      sha256 = "d6ec126a2c35abc7cebe87e24ea1e08190b7fb3b7e5e6e1132c2592526b12dca";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/pt-BR/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/pt-BR/firefox-157.0.1.tar.xz";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "4d5b5639ad714593330c462b2e03efe455539bfc26df76092a3a9468f72f9d15";
+      sha256 = "67fa3be4823069960f95bbe0a9b99eccbd5f518418022b43376d3f3ccd284ec8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/pt-PT/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/pt-PT/firefox-157.0.1.tar.xz";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "57ebadefa88384eae5a69088a189d9142a2269585511b3d84db368016359eeb4";
+      sha256 = "66eecf01d54c37523bb0c25ede705dffd267423de84ecef2156b70eb53204146";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/rm/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/rm/firefox-157.0.1.tar.xz";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "62d8a8c1af64b647fcd02a7a59de81d6e8c117ca704a95137489b95f21b9bc7e";
+      sha256 = "8c0f25c4b53bfc73f7711dc9eefd0475a39d3486706ecba4f26701a921e069e3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ro/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/ro/firefox-157.0.1.tar.xz";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "e7205710c0499b04974c26a445ce35843080527238e378fef882742e5fed45d3";
+      sha256 = "b4b1f529888e95ed344e58ca61e00a89f02aca68214d85c2d4ce69344b46773a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ru/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/ru/firefox-157.0.1.tar.xz";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "1aa8625dde0f3b981ffa608151fec083dcb743d0df9f77b87d5d26eed0c5b2cc";
+      sha256 = "a937153fffc2ce3561f6c10d477da7a0687faa5d0ae374a9d7dcf0d8f9dd2422";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/sat/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/sat/firefox-157.0.1.tar.xz";
       locale = "sat";
       arch = "linux-x86_64";
-      sha256 = "f1ba18d81bd4f7f96724126b880b0e62933f6ca3122442f2eb47cfa8b9f9e55a";
+      sha256 = "bd6c0b3f27ab4a4579a91ffda6ddd233d4898c1e071dedf26e5d80e01969c847";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/sc/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/sc/firefox-157.0.1.tar.xz";
       locale = "sc";
       arch = "linux-x86_64";
-      sha256 = "939d5b2af952418fec88afeee03332815d8b1c10e66e23d0fba9db324b70326b";
+      sha256 = "7bf59f928646d601b6d8ddea128b744b18a8ce53065df64d8388181c53ccdd83";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/sco/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/sco/firefox-157.0.1.tar.xz";
       locale = "sco";
       arch = "linux-x86_64";
-      sha256 = "ac48616fa1c90d1a703a4024599175e60dce4d368c3cb97ff857cc79375c60f6";
+      sha256 = "5cc8d29fea7625bff10a102639cc4abb919a4ba10d81c703d526574e89f4cce6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/si/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/si/firefox-157.0.1.tar.xz";
       locale = "si";
       arch = "linux-x86_64";
-      sha256 = "6b7eed4f547e42119994fe5892976afbc2e873246ba6ea8331e9f369f8fd783d";
+      sha256 = "d8c097968e870e7bb7096b0bbecfe731928139865a8be13d217462f5627b7e76";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/sk/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/sk/firefox-157.0.1.tar.xz";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "28d96949e295d0937237238792e3bfbcf5a824942b48070715e0b825b33c7612";
+      sha256 = "e3827ba60ab2f5526bfd087c89e9da7a7be81ca6e3ed7c8a5b629dc9580d311b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/skr/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/skr/firefox-157.0.1.tar.xz";
       locale = "skr";
       arch = "linux-x86_64";
-      sha256 = "ecd81849cf7d6c33097eac91306992a5ccc055cf7553ac9b6d4f4895ec1f4855";
+      sha256 = "8df96df149ea908da0e584cf2c61189199770b67dc6e689eb0012059ead9d319";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/sl/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/sl/firefox-157.0.1.tar.xz";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "cb68b6a98671e56749d35dcb4c0c98672eb7fd38932cb5d0a62d904b6b796741";
+      sha256 = "f97ce3adaad5907db19455dc1d46eba24eb1b732ae478aad48939ed2526849ac";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/son/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/son/firefox-157.0.1.tar.xz";
       locale = "son";
       arch = "linux-x86_64";
-      sha256 = "345035efc9aaebdc709a5d234734bce615b26906e62c7ac9111e568e927a8810";
+      sha256 = "ad8c4cba5eb8d2119b641e2141152faf2d2eb96158a799a1816352b7b12b5ab3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/sq/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/sq/firefox-157.0.1.tar.xz";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "a6a6bb0816833f950f3f9b0372d30d8ba596ecd7c0efd09181d8d6d99d407c97";
+      sha256 = "7dd83b3cba1fe715167accbbf34fe997833726a0448a9462eda968016f0e44d0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/sr/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/sr/firefox-157.0.1.tar.xz";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "c3fa44d77278c60d8013ac20a2c463e75d2015c5d5b0dd0da3150bad2ea92877";
+      sha256 = "235c8ce281a451b0e92c285bb452941fdc7fcce8b9b595832848448948693dca";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/sv-SE/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/sv-SE/firefox-157.0.1.tar.xz";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "82c6d48ea178e2686c8720dca75884d45af49ef3d400b7342ce1ab52f10a1b1d";
+      sha256 = "a3849071a0d28ec343fb1532b4d63c9d6e44e4117a2551fe1c136600e4ce4e29";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/szl/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/szl/firefox-157.0.1.tar.xz";
       locale = "szl";
       arch = "linux-x86_64";
-      sha256 = "9ff16abb81374d7b3c4dbf6643dd5b4caa717bfe3e7fc3d143c0ce1540347335";
+      sha256 = "f20c13c346fac709f6ead654619b97c0606628a52fd85821aaf081332c437568";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ta/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/ta/firefox-157.0.1.tar.xz";
       locale = "ta";
       arch = "linux-x86_64";
-      sha256 = "9ab1c7abfd130578811f7385a315c956a343244966f1cc1fe0e2db3886945618";
+      sha256 = "79df88bd4bf7992ceb599ce9abe7e94858c4970544d696e6155e47a7e1b7b921";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/te/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/te/firefox-157.0.1.tar.xz";
       locale = "te";
       arch = "linux-x86_64";
-      sha256 = "84593a3bde87423b40176dc296df6a87ca29df6bf68fd78f313330d0c8212cee";
+      sha256 = "d3f763da5b29327b0e12e02d382d8ea50b225e0d7a876b5e4686acdef0feea30";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/tg/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/tg/firefox-157.0.1.tar.xz";
       locale = "tg";
       arch = "linux-x86_64";
-      sha256 = "39aa4ef5af01ec255196c25f5f15c104956a832428477217e5687a5ae92e59bf";
+      sha256 = "1ae7bf3cb8863b9b44a089b57709be81281a0fa7228687c64fedfd526c34f9b5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/th/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/th/firefox-157.0.1.tar.xz";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "b5814d60b106df6ec9ad96bef17dbf9a93c1fe455bc302011085389c86095131";
+      sha256 = "c4a55bae543a470311cc39cb850196597f57e5bf2f693dac6cef4cd4ce353226";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/tl/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/tl/firefox-157.0.1.tar.xz";
       locale = "tl";
       arch = "linux-x86_64";
-      sha256 = "bbed13050e59e43ea170bfb2d8726551f1e5fda993c0604cd188a04ca327c4dd";
+      sha256 = "956e172a73072d338e54404cd1f888370d9850797f6495023ba3b13b93407bbc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/tr/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/tr/firefox-157.0.1.tar.xz";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "54055d01a325ac0c1dd2e968d01549d9ae697da0a1ddfc6cf45c879970686046";
+      sha256 = "041fec001b0f4b267710202a2a1d68cc016f3bbb2f4e3afd5d64721d51aa46ba";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/trs/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/trs/firefox-157.0.1.tar.xz";
       locale = "trs";
       arch = "linux-x86_64";
-      sha256 = "79462d992f9173c79fe776ab9a44ae914d9cebc3587d910f72499250b372a2b0";
+      sha256 = "468941154277ba6db825dcc8ed0d5cef3ed0d13f3bcf6240c269fbc846bcb9d1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/uk/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/uk/firefox-157.0.1.tar.xz";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "f97332d96c3e1acdd6df3a220662ad4bf5bbfb9843f0df213beed8b2c0e18b53";
+      sha256 = "7843ff5bd22caa80a5afc6bc5e1418e96a670f5b83093e2c7e59f30d34b21228";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/ur/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/ur/firefox-157.0.1.tar.xz";
       locale = "ur";
       arch = "linux-x86_64";
-      sha256 = "85aadb7f16172a35b2921301dc7178e2277cc4f6d1c26abebc9174a7b1d208ed";
+      sha256 = "a34d033d0022e19a8a331a879a5f586cf37bb58fdd11791cc5ff3c51f5bc0a00";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/uz/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/uz/firefox-157.0.1.tar.xz";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "9648c686ccfbf8d54899f904daa897c5b418cc1bb0adae76b352770a819e22e9";
+      sha256 = "a129280034951c1e1fbd2b86e17f6b5f6b0319ef0b96a421e620800eb50b6584";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/vi/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/vi/firefox-157.0.1.tar.xz";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "8d1fdafd4e34d3adf6e8cea045940c88b4bb99e0b36c3e9b73eace5f488d64b2";
+      sha256 = "8ef1417693e7d7748907a2d592fd4366911e1de74e032c823e81575d5e243dd3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/xh/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/xh/firefox-157.0.1.tar.xz";
       locale = "xh";
       arch = "linux-x86_64";
-      sha256 = "c3469041bd5fd58ec39a3c9293dc15fe34bb20ca54c9be5fc28716357a2d1d04";
+      sha256 = "36502f39a8a584e091daeba223db06a0c21dfdc3e0a2520cb34bb6b8ca0af903";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/zh-CN/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/zh-CN/firefox-157.0.1.tar.xz";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "27306f3e5a14030292787e355218e65b2890d585a185f23265fd38e542cbc1d8";
+      sha256 = "3ea0fc7d4a8c2f83e4e28e30c2303134574151a1d6af4f4ae1fd07b9f67d9454";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-x86_64/zh-TW/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-x86_64/zh-TW/firefox-157.0.1.tar.xz";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "b1d32ec86f9eccabff6bcb580690e83f4b29520d5684e078eca07507a579fab9";
+      sha256 = "58f8b1752de1d13bccbf852c1e9fb394f42f793c0b1c2487535aacc45e7b9e34";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ach/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/ach/firefox-157.0.1.tar.xz";
       locale = "ach";
       arch = "linux-aarch64";
-      sha256 = "1e3b0a0396b938f9aa461663b66351655b3c4026736094cf9cb1a37bb7bdf7f7";
+      sha256 = "a3dae4561d7d5140376a98d3c74a1fe68b716ea84b3322ddc1492637f9ed47c9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/af/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/af/firefox-157.0.1.tar.xz";
       locale = "af";
       arch = "linux-aarch64";
-      sha256 = "3fe85cb6c1d6ec8d477835ad6a856dc537c6dbe25efcce39658b41c640a4217a";
+      sha256 = "515c9f62324b86fcce818f3217313a3caa2516375548f44d31fa7b1dba15f2b9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/an/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/an/firefox-157.0.1.tar.xz";
       locale = "an";
       arch = "linux-aarch64";
-      sha256 = "42112e3d8cef186caf61770154daf7d4fa0696cdfb8e5991dcad260bbf1e3135";
+      sha256 = "73cceb90aa7750eec65c99acabcde9eaf4b11d543d71ff420f2e5b133da1c76d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ar/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/ar/firefox-157.0.1.tar.xz";
       locale = "ar";
       arch = "linux-aarch64";
-      sha256 = "cd1052bfeec4ad8c57f95108339a55da531cdd1dec2440feae89f57203c7a5d2";
+      sha256 = "fff33e183059e86b9dc1dbf74a22aa283e6ee8ccd4f1888cabbc0a14a449cd0f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ast/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/ast/firefox-157.0.1.tar.xz";
       locale = "ast";
       arch = "linux-aarch64";
-      sha256 = "66ff422c19607d1ce5dede36b5b12e686695dc1d8b78b224dc0488579d7b0080";
+      sha256 = "97137e4864a906300bd7605916f20d95ca163aee2f1d4e97254186cac67d174f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/az/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/az/firefox-157.0.1.tar.xz";
       locale = "az";
       arch = "linux-aarch64";
-      sha256 = "2937fe6a57161951a6f23296ed1d9e8fabaed1320bbb8eaf5852092db26826a3";
+      sha256 = "e39859d4453c57f91115b17a6ce0b47d4001a93b6bcb9fd3553fe3e0577da660";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/be/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/be/firefox-157.0.1.tar.xz";
       locale = "be";
       arch = "linux-aarch64";
-      sha256 = "6ead53e4e9f61816e4c23d17ca718cc94decd207ea402a23a684b54ee25af4d9";
+      sha256 = "2868ee9f1d5dd2fa0dd8b0a6e88a399ac32cd64914fae32ecb85c36d1ca6ffa1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/bg/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/bg/firefox-157.0.1.tar.xz";
       locale = "bg";
       arch = "linux-aarch64";
-      sha256 = "68cb727ddcb369078fa69a7715cbc8498960caaea06e9080fbcb4bb119610fe7";
+      sha256 = "c968d4c27dedf0833860c68d803fba65a2d0145b9d0aec236670e9dc29508148";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/bn/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/bn/firefox-157.0.1.tar.xz";
       locale = "bn";
       arch = "linux-aarch64";
-      sha256 = "5b4c2e0f3b4f788f51cc42ce9ea37b1392cb21e8e8f50242c9b29cbdb8494091";
+      sha256 = "1c6363a76c70add5676411cc8c0d4b07d65d063060560d09f9844312be9110ed";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/br/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/br/firefox-157.0.1.tar.xz";
       locale = "br";
       arch = "linux-aarch64";
-      sha256 = "4e781b7bccb2a4a0bce512c7767b553576249e6334305331910f5dd23e52e471";
+      sha256 = "cb2549a34067a236bebd449daac203fba8f9cb66e20b47f174675596ea9470ff";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/bs/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/bs/firefox-157.0.1.tar.xz";
       locale = "bs";
       arch = "linux-aarch64";
-      sha256 = "419233b7cd6dd63bde437da56d0a3087ccd31081cf4bcdb2ee49be75aabf90f0";
+      sha256 = "2afa3de7aca2a49fb3fad3bb20aca658551f795cd9112f2b3639d1326624c07e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ca-valencia/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/ca-valencia/firefox-157.0.1.tar.xz";
       locale = "ca-valencia";
       arch = "linux-aarch64";
-      sha256 = "d8b132438c2405674acd893bce2261f9dc950971730092a7e2cc92bcd218e62a";
+      sha256 = "ece53824f8061c430feb4e227bcc963af3cd0afe4804adc35eb99a262f6aec14";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ca/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/ca/firefox-157.0.1.tar.xz";
       locale = "ca";
       arch = "linux-aarch64";
-      sha256 = "c17c527034f1a1206aaeb3f0ea7d8c1f9cb1b0f572b76e8979eaf0ad55bd3991";
+      sha256 = "1833d0f92e928c50ad2b253dde2c9ac6045f1bc44553e15bf2eafa95b0f68044";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/cak/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/cak/firefox-157.0.1.tar.xz";
       locale = "cak";
       arch = "linux-aarch64";
-      sha256 = "da495b3258298e75d9673d4ba6e2ac7c989cb717ed4e01018499f0fb6b3c75e5";
+      sha256 = "7f0160b89c65365446eef5f7c3f28da04bbeac98018653a9b831d41159a3148e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/cs/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/cs/firefox-157.0.1.tar.xz";
       locale = "cs";
       arch = "linux-aarch64";
-      sha256 = "423cef8c49e736a7b26a6b698efc2f48d528a2b17b157af3b6dbe539a09b1174";
+      sha256 = "017caf5018e418ff9d66eb4150e91c13a2681443ef1599152b2261fe85b299d2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/cy/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/cy/firefox-157.0.1.tar.xz";
       locale = "cy";
       arch = "linux-aarch64";
-      sha256 = "701b1c04186eacdd290c5323567f17ba07dad198d1f75a3ef16145f2c649498f";
+      sha256 = "edd4297063fa248e6a18c76eac16bd3f418d65946dc368952277729882db00d0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/da/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/da/firefox-157.0.1.tar.xz";
       locale = "da";
       arch = "linux-aarch64";
-      sha256 = "f7f1d8043e3cfa801c39f0b3de99bc1a896f22c086f9ac36aa9eae0a2e075d2e";
+      sha256 = "e0ba15c353dae719b7e91f5f8c7f8679dee5419c42c5e84aa08717bc33a9e036";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/de/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/de/firefox-157.0.1.tar.xz";
       locale = "de";
       arch = "linux-aarch64";
-      sha256 = "1e0a34b4f73283eb4fe88c877b2f770fa83a1e14f820b28cb3399d41af04d444";
+      sha256 = "4025fd11aa5d05d7b60316782b5e7027cd55e58a6eb7b450debbdf35adc7045b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/dsb/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/dsb/firefox-157.0.1.tar.xz";
       locale = "dsb";
       arch = "linux-aarch64";
-      sha256 = "2a54edebff4306c5feec6eaf39651bc50aa6686223808c1dfc5dd1d1cb52f865";
+      sha256 = "684d0ef48d35744c2279a291af0799e99e3287be5b000e6b3a0bb518aab0f4ab";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/el/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/el/firefox-157.0.1.tar.xz";
       locale = "el";
       arch = "linux-aarch64";
-      sha256 = "6766c01e9547073ce3d80cba99c06dfea9a2e64dc4f32cab42ddd66279be37f6";
+      sha256 = "ebdd47ac369813e420a5209458b0945f7f5e2b16f2eb05757fe9543ea4d2c1cc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/en-CA/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/en-CA/firefox-157.0.1.tar.xz";
       locale = "en-CA";
       arch = "linux-aarch64";
-      sha256 = "48ed929e17f5c03b4e4ba3de7805cc0773afb09a8a3e6f87e1bc7d1f0d1d522e";
+      sha256 = "f7324e76648107ddb4c3c4f10b441c18cd8388c702b7f7ba191dcd8ac834c4d9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/en-GB/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/en-GB/firefox-157.0.1.tar.xz";
       locale = "en-GB";
       arch = "linux-aarch64";
-      sha256 = "a6d512c064fbc3d5052e219a551eede38b3294d3f1aab65fb6135470efae07c0";
+      sha256 = "e2086c6ed72248cd5666677726f7a66009f6934c78d40ca16d63ecbacd35ebc8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/en-US/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/en-US/firefox-157.0.1.tar.xz";
       locale = "en-US";
       arch = "linux-aarch64";
-      sha256 = "73fc3d6f6f4d3fcdeee59db90156568af9959405120ad686e535f572995074d0";
+      sha256 = "b99d44d1d64bf8133db1c28e77cafdf82216af90c0a94802f0f6578c9b722d7d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/eo/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/eo/firefox-157.0.1.tar.xz";
       locale = "eo";
       arch = "linux-aarch64";
-      sha256 = "83dbb70f5d9517a51ba417aafcf2872a43e9a83bd4218819c0103a432e4294f9";
+      sha256 = "539bd0b9accde2ad5139b82bc946ecc6edcc2d9757430a4f6f4b84ab4a9c7d2a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/es-AR/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/es-AR/firefox-157.0.1.tar.xz";
       locale = "es-AR";
       arch = "linux-aarch64";
-      sha256 = "c64ec4aa69244db2c879863749d6f6de9300ad359ac73026352de025522d0b1f";
+      sha256 = "55273858185614a716453289ba51c76326092b10f6090690a9da0a05bff191d8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/es-CL/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/es-CL/firefox-157.0.1.tar.xz";
       locale = "es-CL";
       arch = "linux-aarch64";
-      sha256 = "21da233cac7d278bf0f5d407362970b22fb2a9b3407bea103e112059050c7be0";
+      sha256 = "9a08a1ff3562e83530034893cf99628e7259a3ba8bffcaf45f05c1549fb8f451";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/es-ES/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/es-ES/firefox-157.0.1.tar.xz";
       locale = "es-ES";
       arch = "linux-aarch64";
-      sha256 = "cb703b7c29390bb34a35f192ecff192142cb104561c083c8a4aa76a6223cc794";
+      sha256 = "97bd86e967c9ac1be24f156441e2eb69bfac4aa5b2adf0a8664a5199cd3fe8a0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/es-MX/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/es-MX/firefox-157.0.1.tar.xz";
       locale = "es-MX";
       arch = "linux-aarch64";
-      sha256 = "0bf581e2393ce02d8f53dc283a71efda7d5df209087be97aeb6f0f8539540637";
+      sha256 = "fa98108cc3f5d9c08f175be0c7e392111b50f036fff598c77ce6fe078cec58e5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/et/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/et/firefox-157.0.1.tar.xz";
       locale = "et";
       arch = "linux-aarch64";
-      sha256 = "f8adf2f265e0a8b8c3a4e3761c6d70a2df3006d7752eb9ed8702c0c151fcc442";
+      sha256 = "11818c56dcaff41ca78652d252e198b40a2eae26b04ec8027ec2728b8bbf9cc7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/eu/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/eu/firefox-157.0.1.tar.xz";
       locale = "eu";
       arch = "linux-aarch64";
-      sha256 = "9ccf80964010bf0c23d2d1ccf410f6bbd933df7e140da6cfc6407c4ba9f0f00c";
+      sha256 = "fdef4ac2066fa57bafeb5e2d762691ab87088be0e35dda8243e1c8423124c633";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/fa/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/fa/firefox-157.0.1.tar.xz";
       locale = "fa";
       arch = "linux-aarch64";
-      sha256 = "68b954aab00d85c1906a9de67b8d61292ddcc46eb608b23363d6ba5bf7da1350";
+      sha256 = "2d1b65e8d11100320aeb262027dd1d6820f27ec7e4366562d026e68bf0f16229";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ff/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/ff/firefox-157.0.1.tar.xz";
       locale = "ff";
       arch = "linux-aarch64";
-      sha256 = "c3c2094f9bdc92cacc805328ceff767bd9ebd5926eb8c259692612342cdfff0b";
+      sha256 = "5652d293ce4fcb7f6e0835bd0bffe2502635deda8e1d2662187cf0222fde2444";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/fi/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/fi/firefox-157.0.1.tar.xz";
       locale = "fi";
       arch = "linux-aarch64";
-      sha256 = "38cc6faf808cbed5ccfb528ff5f46579f9743ab802cf1fed92682f8b72b12f36";
+      sha256 = "4add212e8ea776b20d914dcece94c8a14921c7a683471553c3b007619ad9752e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/fr/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/fr/firefox-157.0.1.tar.xz";
       locale = "fr";
       arch = "linux-aarch64";
-      sha256 = "85271b4c304982e9a073a7d6f4608656ed2fda022c3dfb6bcfa6fe1adca83f08";
+      sha256 = "932c72f9a1614fc26fd1b690afce554baf65d3aad0d1ad5cefb883412320d61d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/fur/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/fur/firefox-157.0.1.tar.xz";
       locale = "fur";
       arch = "linux-aarch64";
-      sha256 = "033f1f981e362585e5447ed2deacfb121402544974b5661da83b9a65ae080224";
+      sha256 = "127f6c6c5bddc867abaff1e052907ec874d01946d7844f71b583eae52600c0fe";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/fy-NL/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/fy-NL/firefox-157.0.1.tar.xz";
       locale = "fy-NL";
       arch = "linux-aarch64";
-      sha256 = "166f7ee6a9b0df54adab4c54539e44a002cd483ccb15d9accc09d903242d3c88";
+      sha256 = "df8487589396cf55bb87831b2d3918973c571147caa6569bcb23f00595168cd0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ga-IE/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/ga-IE/firefox-157.0.1.tar.xz";
       locale = "ga-IE";
       arch = "linux-aarch64";
-      sha256 = "793b452c457e64275810e41ebf425a8cf7087c86691a1e51f14eec7fadf02c91";
+      sha256 = "b11777059504fe5a3194380c8d1275db9b28dab7a8eabdd09b2ab168179b407a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/gd/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/gd/firefox-157.0.1.tar.xz";
       locale = "gd";
       arch = "linux-aarch64";
-      sha256 = "384630b6574df95219b27fad734edc670fe6813900d4218f4807567af6782ca6";
+      sha256 = "d4a0722e4d9b31a1bb2e40ac5a8b7f097d6e135174a0642d761b55b59f4c9ccb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/gl/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/gl/firefox-157.0.1.tar.xz";
       locale = "gl";
       arch = "linux-aarch64";
-      sha256 = "cc4d0c702dc915422247e654936add05b63b3086cf23d440e949ad959339d9dd";
+      sha256 = "bdacac4c27408517b4a308ebc73a3e4dbe849904eb2a09072cc65b58f80543b7";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/gn/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/gn/firefox-157.0.1.tar.xz";
       locale = "gn";
       arch = "linux-aarch64";
-      sha256 = "46cee9eae8b83ee25aa0806c33ae214601c2ad630805bd57e72f688778eb2cdf";
+      sha256 = "fe90a8fcc5c1bf5c9f4feab7ef204c7a6b996198e42c9125894faf4ed3b67fed";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/gu-IN/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/gu-IN/firefox-157.0.1.tar.xz";
       locale = "gu-IN";
       arch = "linux-aarch64";
-      sha256 = "259cfd3343b4a869eb283dd7a57b342a76840b3d8f308a1dbb49e8179bf9a8ca";
+      sha256 = "c47616b873f43b65d1b47ce7a91a6f3b91cd61318440a62acd1811807218f58c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/he/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/he/firefox-157.0.1.tar.xz";
       locale = "he";
       arch = "linux-aarch64";
-      sha256 = "ed82674ae6fbf3661e914a58730374bf30a781568cdc63ae1c6abfb0a7db76a3";
+      sha256 = "0688964ff98acfc8d5803f59f0307726cfb8f091b8bdc159b112a427030dd3c1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/hi-IN/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/hi-IN/firefox-157.0.1.tar.xz";
       locale = "hi-IN";
       arch = "linux-aarch64";
-      sha256 = "1c935dac6c62952f6ffa0f7d9d880ff26a0158b449d149f7540b51ed1bdd9c89";
+      sha256 = "b9960b734c420b1cf68adc9378d66f4e418b0a56bef0fc54096a62a48d01c1df";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/hr/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/hr/firefox-157.0.1.tar.xz";
       locale = "hr";
       arch = "linux-aarch64";
-      sha256 = "b23197083317d9b0074491cd5fe9c065d5ba4a78a036617c3b07e175143cbadc";
+      sha256 = "953d26e77dbc57d9c86144d88133997a07e7d649f5a1ae0c6b4c991cce744267";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/hsb/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/hsb/firefox-157.0.1.tar.xz";
       locale = "hsb";
       arch = "linux-aarch64";
-      sha256 = "187febf4f2a1fb1ee86e8899bfa24a70dff58d866f125794639d0b9cffd3453d";
+      sha256 = "4421b95ae6688a2a2b5bdb7d43a7027a4eb04bd5718ecfada55d502da095e000";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/hu/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/hu/firefox-157.0.1.tar.xz";
       locale = "hu";
       arch = "linux-aarch64";
-      sha256 = "73d9b74e4d0db16dd6c15750e5bd961d54bb5e4a67cc917e77c2deec9857e281";
+      sha256 = "fae6b38495ae6e7657010837cf8a33e1cb9b5772512adfb4773364bd0c363aeb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/hy-AM/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/hy-AM/firefox-157.0.1.tar.xz";
       locale = "hy-AM";
       arch = "linux-aarch64";
-      sha256 = "3016cbb7aa66c1e4c2602e55e52d6ea90d347e7fba0a1fe4778725ab0c4a63d7";
+      sha256 = "13254b2803e46f61158021bcf7cd2dc5af7ca7048822b3efc871e2d7d320c2ac";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ia/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/ia/firefox-157.0.1.tar.xz";
       locale = "ia";
       arch = "linux-aarch64";
-      sha256 = "743d1ff57853daebe88d96c4e2d0ba31b2b1bdfe32c0ceec191141b8afce0aec";
+      sha256 = "0ddeeac700506ebef1a15c34b3ea44eb840a20ee9e3ea35f93577230f63d013f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/id/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/id/firefox-157.0.1.tar.xz";
       locale = "id";
       arch = "linux-aarch64";
-      sha256 = "4aa0ac85e5a2f3f0d51b8f0c623d7391662c1eb694780ed11b09638ca6ad8712";
+      sha256 = "515ac0b6cbe12268fd100fcdf7b3d424e482d93b43e261ec50ea4d49c85c9610";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/is/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/is/firefox-157.0.1.tar.xz";
       locale = "is";
       arch = "linux-aarch64";
-      sha256 = "8701a5f330d98db9e4210d42851e8fd9ea634a4b81316b82784e2211b6ce183b";
+      sha256 = "3d102326e2bf38f284a5ea3841cbce3fad96da181ca6e222914e7ea8f8f26833";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/it/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/it/firefox-157.0.1.tar.xz";
       locale = "it";
       arch = "linux-aarch64";
-      sha256 = "85f064e948e7cfc84466b81210db7a2f266cc17944db5a383fdc0e5c0e1e7201";
+      sha256 = "35dd5e22d46641f047e3840c7a9ec317058a2a6b003da6da1cc5c096940dca6c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ja/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/ja/firefox-157.0.1.tar.xz";
       locale = "ja";
       arch = "linux-aarch64";
-      sha256 = "960ec92946edc093e5884f9fbe0a06710c68d7e7db9b0773b3ac8c4164bdd837";
+      sha256 = "78bc164f2b16f9f066718576ecbe1b6a59b004aa9a0ab7766878c76a9b8e627c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ka/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/ka/firefox-157.0.1.tar.xz";
       locale = "ka";
       arch = "linux-aarch64";
-      sha256 = "fbada6c7d85e5a870e323d8227f88599807606a5f4768d46f959493461fa595e";
+      sha256 = "ea217771d1bc5ece9b2b0bfc330cfebe861f3dcf44fd332bd4dbe84d883425ef";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/kab/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/kab/firefox-157.0.1.tar.xz";
       locale = "kab";
       arch = "linux-aarch64";
-      sha256 = "4a2d9b61132c5dd4255b0744d17451f37535c3b0dc6429674ada6573b4221a02";
+      sha256 = "0357bbf1abfd461da3e31c06c5aeeee5bb27e51920e20eaa0173ff1ce0183588";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/kk/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/kk/firefox-157.0.1.tar.xz";
       locale = "kk";
       arch = "linux-aarch64";
-      sha256 = "151b6ee6f395da3c15508f0d9650edbe2be3ca708fc312f453851419ed54a41a";
+      sha256 = "921eacef61e4962e3f54aa9f92b34fef02e456d73282f7b313de13a4c6346520";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/km/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/km/firefox-157.0.1.tar.xz";
       locale = "km";
       arch = "linux-aarch64";
-      sha256 = "4b43404622923fc2ab4c9791ffbfee18e8a916e09b98b5efe2e0e602d4fedb7f";
+      sha256 = "f62c9110d703c814e106eba11d67ad818a3a9525eb0cfc08d92f5ef6b2965b15";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/kn/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/kn/firefox-157.0.1.tar.xz";
       locale = "kn";
       arch = "linux-aarch64";
-      sha256 = "941b4dacf57f20936891d142bade90c09143a95bf42b59ddb5fb10c319089cc4";
+      sha256 = "146a170e189aeb09cc2c49f08663ad87659a6b2a612073234dd6e230ca54f237";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ko/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/ko/firefox-157.0.1.tar.xz";
       locale = "ko";
       arch = "linux-aarch64";
-      sha256 = "6a14544fe6a93015a3e8f18bb3d924f7c4bdeb71b651c358bb7e1035a571998b";
+      sha256 = "1ebc06c9e4e8110f0454f609bdff519d7d8e6fe171e8907950d967938a99d718";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/lij/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/lij/firefox-157.0.1.tar.xz";
       locale = "lij";
       arch = "linux-aarch64";
-      sha256 = "32469c7189b965473d3e018bac56244a3594ae9901e68d9d4abc9546d45d9154";
+      sha256 = "14678af7b6812cdfd86feaacbe0341513bca52716e65ec152b3ade09988a8944";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/lt/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/lt/firefox-157.0.1.tar.xz";
       locale = "lt";
       arch = "linux-aarch64";
-      sha256 = "fdc8dab7e20ca6af5a7b4f8995a798553f80d0d3d6c84113c6ba83d7174e060a";
+      sha256 = "5584440152ddea661f28b805ab2b86d6a66c4a66c0bfee744fe6a5149616f8f4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/lv/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/lv/firefox-157.0.1.tar.xz";
       locale = "lv";
       arch = "linux-aarch64";
-      sha256 = "d79d9c2418cea7585ca16ba716821d8b867460b4408b7dd77422feec2baf3001";
+      sha256 = "5d1d8c35e61d10f4b1a592e85597dea32a6acfb5fc860dedb84f7251915f400f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/mk/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/mk/firefox-157.0.1.tar.xz";
       locale = "mk";
       arch = "linux-aarch64";
-      sha256 = "1f4e0dc0cdcf80aed2c42259e7b71a11faccd21948d29be481974361d05f7754";
+      sha256 = "fc84705424b42792f0591e88dc4c473c4018d16d64a6e836214a8f1d01c39c00";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/mr/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/mr/firefox-157.0.1.tar.xz";
       locale = "mr";
       arch = "linux-aarch64";
-      sha256 = "bb6dd299af53d62e325cb976ec19c210d89aff7e9c88ff9c4e26bccdf3fa83de";
+      sha256 = "bc8d73e90945c215dfe8be8a4af8c57b2aa2d56cd0677faefc6290b2f7ac05d3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ms/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/ms/firefox-157.0.1.tar.xz";
       locale = "ms";
       arch = "linux-aarch64";
-      sha256 = "656b37ce0129a6ba0ef7f872a023c7c47ccb676d5a47f97e2610d9abe4aafa60";
+      sha256 = "a210be5887654e14a31c49de2095e62b4c169ea9584defa089a06a4127971c7c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/my/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/my/firefox-157.0.1.tar.xz";
       locale = "my";
       arch = "linux-aarch64";
-      sha256 = "aa1e5c30e65d8507c9ff3180962fe2d053e0e1cac5c07ac00afa5ff4e3942607";
+      sha256 = "eb008aaf53202d25d8871c715a1bc74c46c9667958c5f052b7257181839b095c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/nb-NO/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/nb-NO/firefox-157.0.1.tar.xz";
       locale = "nb-NO";
       arch = "linux-aarch64";
-      sha256 = "12284f84cb3a8517bdcb1c94fd2ff8e1b716bcf7ae017e170425c4d249f85016";
+      sha256 = "f271c1cc0096b23e2294e160eed869a131550c80b55f5fc1a61b4471f9e3c120";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ne-NP/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/ne-NP/firefox-157.0.1.tar.xz";
       locale = "ne-NP";
       arch = "linux-aarch64";
-      sha256 = "9bb849c8268241fe52c65e9910978c5d99253ff1831ae6bb364760edafae4a59";
+      sha256 = "d64ea5607d7153afa7b301c4069b38c494b04e05c94d4c955a6ba7e47592e5ba";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/nl/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/nl/firefox-157.0.1.tar.xz";
       locale = "nl";
       arch = "linux-aarch64";
-      sha256 = "be34de3a2b771396073265195a79ccd7e3581664105357849c0c751263462f62";
+      sha256 = "4279977e7aa5e78864594f20346dca5d13d30d35823c65593b57480228f526e3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/nn-NO/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/nn-NO/firefox-157.0.1.tar.xz";
       locale = "nn-NO";
       arch = "linux-aarch64";
-      sha256 = "a7a0037454d829d70890b94e50c888ab528a4958dae43a7976ad6cc58946cdfb";
+      sha256 = "77689b5b7ec4a8f893fe47b4c2e938209a63cb318c3b750a11cf7750ca415ec8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/oc/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/oc/firefox-157.0.1.tar.xz";
       locale = "oc";
       arch = "linux-aarch64";
-      sha256 = "0abc33778ba2a95c39b829d8fe3adf3c6dcf5eccf59ad9c1e4e4e209ec5d2dca";
+      sha256 = "fa0f8a80b12ba244fd4a82a4b69bccd9cabba8c1d8c4681e383d3720004aeda4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/pa-IN/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/pa-IN/firefox-157.0.1.tar.xz";
       locale = "pa-IN";
       arch = "linux-aarch64";
-      sha256 = "7af548eb54f4adefbac26285483e92f2ca7e95cc2ee9f5e26f518cfc04f247d9";
+      sha256 = "c589fc45b104b71113a67577faed615bee8ca3bf9d380837d46e5c1fbf11cd48";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/pl/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/pl/firefox-157.0.1.tar.xz";
       locale = "pl";
       arch = "linux-aarch64";
-      sha256 = "a98236d1400208145a8f5b325f0df78ec7aaf74c23fad3e16a9e85df57ba0dd8";
+      sha256 = "7014811a3d5cacdacecaf7a29ecfb0f5bd92be57c4440da0d588cbe98e76e6b0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/pt-BR/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/pt-BR/firefox-157.0.1.tar.xz";
       locale = "pt-BR";
       arch = "linux-aarch64";
-      sha256 = "e2ae1eef4a4699715ed3e86f0afa28646907b70de25b9ac43262c4d403cdc6f8";
+      sha256 = "116f84acabab0350bb2a29a15e8f4830956f11a173d02facedbde1a1f7762869";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/pt-PT/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/pt-PT/firefox-157.0.1.tar.xz";
       locale = "pt-PT";
       arch = "linux-aarch64";
-      sha256 = "6328d17ea0a4b173b9cb06e791be7031eb2cbdfaca6527339ce05aa29334a09b";
+      sha256 = "c7d4439e8d88a6ad338578aab0df2d50087afc3f11d4bea5a913d5ba31b44303";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/rm/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/rm/firefox-157.0.1.tar.xz";
       locale = "rm";
       arch = "linux-aarch64";
-      sha256 = "8b434ee418847fcc70bedc32eee1bb3d363499335b998d46f1691a89889b7858";
+      sha256 = "df9504e1d19df61f0b6f5d04203bd860cda14a10207b9a439358d7e7f67cbe52";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ro/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/ro/firefox-157.0.1.tar.xz";
       locale = "ro";
       arch = "linux-aarch64";
-      sha256 = "8c9a0a34dd6f2d73fa346eacd7785c983d57c74a8daa757f2d7c49a1f4792c09";
+      sha256 = "3e2d8828cb3e5bfcced1f4de63ea0f40cb084a18eb134caa5d7144c43615d1de";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ru/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/ru/firefox-157.0.1.tar.xz";
       locale = "ru";
       arch = "linux-aarch64";
-      sha256 = "73608f2a141084aba8a9909092146371b6693b70bb786720a03d40385f752bd2";
+      sha256 = "1af94d13ac8fe10cf28330eb614196784b2face05018da470f8c03adf010f83f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/sat/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/sat/firefox-157.0.1.tar.xz";
       locale = "sat";
       arch = "linux-aarch64";
-      sha256 = "c48ea83631098c0c1b641b8a7d684f989a3cb1cbf80b4853289575ad3f5c9747";
+      sha256 = "6862e0a2fa5b3291b7443b983eba77cf0f5455484ba6d709bfb8c38bcfb6ec65";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/sc/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/sc/firefox-157.0.1.tar.xz";
       locale = "sc";
       arch = "linux-aarch64";
-      sha256 = "cb4264149d49890622d3e95a48ba9d653eba615a19c6cf362c9a8428377bf271";
+      sha256 = "856d423825d33cf0b0c266a657ae20b38fcdf44f97bd2ab5d8eaf104dcbcdd84";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/sco/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/sco/firefox-157.0.1.tar.xz";
       locale = "sco";
       arch = "linux-aarch64";
-      sha256 = "dade2bc080d7530282cb490760e01378e2921bc825cc4b770f366b2b809c3f98";
+      sha256 = "8687e54cf67412dafe57a79d24ded21bbb5a16e2793a9f74dfd84e9fedeb15fc";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/si/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/si/firefox-157.0.1.tar.xz";
       locale = "si";
       arch = "linux-aarch64";
-      sha256 = "b03c143d0bd58e9df1d9c7f0023b3874b6142c58caba11c8c1bcebd486a11976";
+      sha256 = "26ed6508c0fe9c3cd3d08f60e3c5ecd147ad8c792fb655094ba647b1646d2e11";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/sk/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/sk/firefox-157.0.1.tar.xz";
       locale = "sk";
       arch = "linux-aarch64";
-      sha256 = "4f6513d1f1465693298aabdbc87d917fcccfb96cae4a9bba7d594284bc4d03d8";
+      sha256 = "47630cb089991ada7f8e816c957737fdb8dc2ed6260fb8ed758b0ee7aaec55f0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/skr/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/skr/firefox-157.0.1.tar.xz";
       locale = "skr";
       arch = "linux-aarch64";
-      sha256 = "bbdcd8dfef5805d1e1e976a110cde5e12be7ad66658d76a28794d2bbe6f08621";
+      sha256 = "ea96d48368f02357e29c2f43ed8f5ebf3c295c43d01628d08bdd45e6a557c68f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/sl/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/sl/firefox-157.0.1.tar.xz";
       locale = "sl";
       arch = "linux-aarch64";
-      sha256 = "0eaa78db66d3a3ed7c805c2bae4ef781cbaa552062a6c09369b3fcf24c52971b";
+      sha256 = "dbab2ed452176a24c9633c8ab14d81b7d2b2ebe9a09d7357175bb797c93f09ae";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/son/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/son/firefox-157.0.1.tar.xz";
       locale = "son";
       arch = "linux-aarch64";
-      sha256 = "094ae6411cfe4e62dcb81615aa833d1f8090ea4352afa41e032eca23ba54d7e8";
+      sha256 = "0ea80bf11f28e362254e62f9ba5123e12ff4d0ee71e4f26d843c1a0b5de4e6d3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/sq/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/sq/firefox-157.0.1.tar.xz";
       locale = "sq";
       arch = "linux-aarch64";
-      sha256 = "178ff1cbd33f21078ac07789a6b922b9de8ac4eaf6808935f9cfc9380a66cb62";
+      sha256 = "6bfa5c799c761be56b06d88bcc8c6dd90291937688d552587f00456622d2e539";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/sr/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/sr/firefox-157.0.1.tar.xz";
       locale = "sr";
       arch = "linux-aarch64";
-      sha256 = "ef60adc03e28df3d7c2344c201f937cbf8bb3fd6ebc64d3000df02b02c5395c2";
+      sha256 = "2c33dfc83fa02795f49e16d7ce2e90a3b44921a4e9d3498d986d64d80e7617bd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/sv-SE/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/sv-SE/firefox-157.0.1.tar.xz";
       locale = "sv-SE";
       arch = "linux-aarch64";
-      sha256 = "2c5e1450cd97325bbb32e6db153c323f00534d205c078fc2ddd2c5d813e79b0b";
+      sha256 = "06db8537a03aa76c127804cc4291a97ea9d9d025a176585666b5b17da52718a2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/szl/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/szl/firefox-157.0.1.tar.xz";
       locale = "szl";
       arch = "linux-aarch64";
-      sha256 = "db8c56cf98031ba1138dd994df446a7dff75b507abcb34e5e92f2ecffffd243c";
+      sha256 = "160670ae647b287c50b6d293036c74456b441f9121987063b0073aff8bd6b4e0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ta/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/ta/firefox-157.0.1.tar.xz";
       locale = "ta";
       arch = "linux-aarch64";
-      sha256 = "eac6786f6d9308924a3c418b0f9c797818a9a1339a4956c0b32573024cab809b";
+      sha256 = "d76853b8329b0e15dc24dfed2d1048d994e444c5c2459a2d78e3840314dbee0e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/te/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/te/firefox-157.0.1.tar.xz";
       locale = "te";
       arch = "linux-aarch64";
-      sha256 = "3d631e6365fd6eed53f9642c66334f66695d85e6ee1f176521d43d739fff5768";
+      sha256 = "47b52bd01b89df0acbca32dfb215d94ef5a7bda1802d80d73c4a63d0db8a4440";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/tg/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/tg/firefox-157.0.1.tar.xz";
       locale = "tg";
       arch = "linux-aarch64";
-      sha256 = "6c36e94ce5873b72ef3629b9421aaa6873ac15f279197eca45ac6a9baa3db162";
+      sha256 = "7a9d910437085e8cf4b3905b72ef4394db1e695249b4a38596f03529399b1a7e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/th/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/th/firefox-157.0.1.tar.xz";
       locale = "th";
       arch = "linux-aarch64";
-      sha256 = "3d18c322668e25711eaf5e4afbe4d95d586b1458808bc8131879a6c74a872cb4";
+      sha256 = "afd387aa8567c297f714349e8695a2927805d0590ae86f490ddfcc660a43ad57";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/tl/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/tl/firefox-157.0.1.tar.xz";
       locale = "tl";
       arch = "linux-aarch64";
-      sha256 = "455927cc760d02cdeb58180541649f51769807097164247f65ffabd209d43aaf";
+      sha256 = "8d8ea2a2ed69582b17aac4be90662df04ff4c9029dbdf8741b579c301771d013";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/tr/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/tr/firefox-157.0.1.tar.xz";
       locale = "tr";
       arch = "linux-aarch64";
-      sha256 = "92397773c09cb15f2e123e5e21d130ba6836183c4c079de8510abaa28ad793e0";
+      sha256 = "b183766ad3fa5f0edf5432692f0448841d2e3f8621243c87528a7f40bcaa136e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/trs/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/trs/firefox-157.0.1.tar.xz";
       locale = "trs";
       arch = "linux-aarch64";
-      sha256 = "e6d2ed1cca2995365c60114fb1dc4ee47b3f86bbb97567ee498c883358a1e53e";
+      sha256 = "781911b35020dadc618384ab320da2648535905da7a76526dc671b94ad0d3594";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/uk/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/uk/firefox-157.0.1.tar.xz";
       locale = "uk";
       arch = "linux-aarch64";
-      sha256 = "0395a3a11878af8c938294e04703e15ab78779dd8388811dc939f03505721a2f";
+      sha256 = "a6fbbb8a9e0752935773fa8c81f819ded5477dd99646af69ead4aace92b90b80";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/ur/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/ur/firefox-157.0.1.tar.xz";
       locale = "ur";
       arch = "linux-aarch64";
-      sha256 = "4a301b89e0af7e4b66f90c675d01ec08c437073c31c508238ec3702df78c76ee";
+      sha256 = "39448e57e92efa63a18e186dfe0ebd98b619bd40bc9618cd4592840a1a78f7b1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/uz/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/uz/firefox-157.0.1.tar.xz";
       locale = "uz";
       arch = "linux-aarch64";
-      sha256 = "81ad8f954cfc33ab95a735d55347ed22cdb32ac1fabb0e38ad4321b0a17f8356";
+      sha256 = "49ae467dafd15f48236198dfc2350f968a1f4920482597d424996a94e8ec894b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/vi/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/vi/firefox-157.0.1.tar.xz";
       locale = "vi";
       arch = "linux-aarch64";
-      sha256 = "269011a547758506041a2fe3c22327dfa78f2db9c97f19df2846e2ab36d9e36d";
+      sha256 = "e4e0f9c6014ea979858c054cc4e6f28eb762f4a47c8b789ce8411c1803d360f8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/xh/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/xh/firefox-157.0.1.tar.xz";
       locale = "xh";
       arch = "linux-aarch64";
-      sha256 = "6e179b04251f38ed69317a976e59ad2bebec51ca0c9324ab9f333fc86feed648";
+      sha256 = "288daeef054848d2403908ceaf100da75077ebde86580696065fb539d7d2b241";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/zh-CN/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/zh-CN/firefox-157.0.1.tar.xz";
       locale = "zh-CN";
       arch = "linux-aarch64";
-      sha256 = "a9c2dee1c1f0bcd495c7cf9f63cec88da32728e03e98a62cb0410ad0a6096845";
+      sha256 = "2f5c93f3539069f0f5b8000fc2037e1522ff0515813bee23024882d8062c68b8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/linux-aarch64/zh-TW/firefox-157.0.tar.xz";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/linux-aarch64/zh-TW/firefox-157.0.1.tar.xz";
       locale = "zh-TW";
       arch = "linux-aarch64";
-      sha256 = "1f7a396aebc10514930f70a1b1f6ad6a71edcdc88929900203bec9a90ec3cf07";
+      sha256 = "f9bbd86bf12cf03c227ca8cc3b1f66abe723730e492860d29f7a4d10aaaa9df3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ach/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/ach/Firefox%20157.0.1.dmg";
       locale = "ach";
       arch = "mac";
-      sha256 = "8e478415571428159de7451eab9ecf1426430ccb9686612cda4977af29f23b41";
+      sha256 = "899c960cc9512001fd302f1ac7878ead1f685464b8bc4f5286b0f2bd9a9606a9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/af/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/af/Firefox%20157.0.1.dmg";
       locale = "af";
       arch = "mac";
-      sha256 = "5194d84bcad993e8001b73c6a3bb7083a5ad656213a2fd730a1384d40a3037d5";
+      sha256 = "7b7afa3668778e9e172fb5f19f4f8c3a458cf3819e7c938eaef71d78a350266c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/an/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/an/Firefox%20157.0.1.dmg";
       locale = "an";
       arch = "mac";
-      sha256 = "7865911fedeaf40027b6f7fa0708b1aefdd1f327093c278a9db80754e42bfce4";
+      sha256 = "12ba7760605cbb7f27e14722640abe23c43df978c5b0cda28b911ee8e4ed69f8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ar/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/ar/Firefox%20157.0.1.dmg";
       locale = "ar";
       arch = "mac";
-      sha256 = "127ae6168fa65d517bf845b7ce4542b8b31f8def5295de15c630bfcb0331bb1e";
+      sha256 = "ebc40cfc23ec5eff16d17cbc762e2e4a3d64f290ac9eb433eddc4a8fecc979d3";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ast/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/ast/Firefox%20157.0.1.dmg";
       locale = "ast";
       arch = "mac";
-      sha256 = "66c524a5d0e23b215466aad165a273787267dfbb85dfdb0d883223129abf1b03";
+      sha256 = "ea34e4898bf517fb6321d87b39ea487f889f7deccfb4131bb0b191f9e93bb46f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/az/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/az/Firefox%20157.0.1.dmg";
       locale = "az";
       arch = "mac";
-      sha256 = "e1ee5454d9e23fad4b0173e196adab98f68a7978b9098373a7925485d4bae67f";
+      sha256 = "ce0c8665c371cc139f62b6c286a0c206854cb234d3334d4bf52284cab68f59dd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/be/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/be/Firefox%20157.0.1.dmg";
       locale = "be";
       arch = "mac";
-      sha256 = "05bc73c71b6041ecf078ef4ac55445e1cb9997c75893ee8a9dc37ddfc0208c11";
+      sha256 = "fa66564e63ac24be951e65164e6ffa5b6f15b71edae9470dbd3bc7f6abc589f2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/bg/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/bg/Firefox%20157.0.1.dmg";
       locale = "bg";
       arch = "mac";
-      sha256 = "890c86be3156275b9ff0b3936deec018f0309511c8d10d711ae08b47d6b34ace";
+      sha256 = "fcf475f52dfd37ed51dc6979d2a11f6e7b9091b1b3fcde9e486e93fa0f31b845";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/bn/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/bn/Firefox%20157.0.1.dmg";
       locale = "bn";
       arch = "mac";
-      sha256 = "b5de910e09802b36c2a8711dc5a02a6f42581a61c5beb293ada4fd92d7699212";
+      sha256 = "f6619040eb3b014b19b179a70bdd18d95995cc0c5a9c7b3756790c701802912d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/br/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/br/Firefox%20157.0.1.dmg";
       locale = "br";
       arch = "mac";
-      sha256 = "961b134f6bc5f7655b077feb04a2daafa5632b64f1be4a1aeaf6035c40f4f5c8";
+      sha256 = "649158c60699b7a1780083412943098f4dbaef785d6602924b9f12176a09baec";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/bs/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/bs/Firefox%20157.0.1.dmg";
       locale = "bs";
       arch = "mac";
-      sha256 = "1b7e03fa6407b8592d689ce666b84d2ec10f500bbb6f214a8658659efcf4d4e0";
+      sha256 = "8953c23189c5fb1ad52f5f472719cee24784445049917659e11447ae067332d2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ca-valencia/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/ca-valencia/Firefox%20157.0.1.dmg";
       locale = "ca-valencia";
       arch = "mac";
-      sha256 = "96c0437447e3f683e7167e4db4d6839c2ba44f83ed71eaea92b44fc5c1801bac";
+      sha256 = "6097d7f038ac8c7d4988ca6b5b677ab3377cff09d4d5b74798fa7b32f1177147";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ca/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/ca/Firefox%20157.0.1.dmg";
       locale = "ca";
       arch = "mac";
-      sha256 = "ecb1114dabf7e4d36e5dcf646175d9ccd667192894f7c0a9fd38c564b0fecdd4";
+      sha256 = "d0b569176e18cb34132ffaa9bfba02ee92df403bd4a44a8efe05eccd8ece5295";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/cak/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/cak/Firefox%20157.0.1.dmg";
       locale = "cak";
       arch = "mac";
-      sha256 = "3c29578eb3958c40f927238cf603c69d8c4431caea8d14b1625f53050f4eeb63";
+      sha256 = "5d5ca4a256d968818e4bd1123aa31245663b62007e61a2b15e619dbef905412c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/cs/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/cs/Firefox%20157.0.1.dmg";
       locale = "cs";
       arch = "mac";
-      sha256 = "0ceca68a173c89497d18d556b356e1f604b08c18395d436842a96a64534837ed";
+      sha256 = "900ed50251f6c1b1825595ec18aefea716edc585f9d81cb44bcc88e34082c857";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/cy/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/cy/Firefox%20157.0.1.dmg";
       locale = "cy";
       arch = "mac";
-      sha256 = "057d24155e7ee8a89edcba80858476ec6303173af0b305d57bfffa4a5613a07c";
+      sha256 = "d160db5321ee630820f39df305010aff3c6348636e4c224ccd543c84396d4dbf";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/da/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/da/Firefox%20157.0.1.dmg";
       locale = "da";
       arch = "mac";
-      sha256 = "d9b4cb4085d2cf744758f051cf132da77520cf1c3ff2886fd984b350764a3dff";
+      sha256 = "7499d5dbe6171eedde549771a1f4348c5574a4ae8f0a2b41a0d78614a8df6e3e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/de/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/de/Firefox%20157.0.1.dmg";
       locale = "de";
       arch = "mac";
-      sha256 = "5334c43a25e38d2e823adf68b8b2e72a25fa222610ec7a6e908f81c5942305f4";
+      sha256 = "fd97bd556de50c56a2d642c272e41626d32de7df0afec8cc5bef71786208032b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/dsb/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/dsb/Firefox%20157.0.1.dmg";
       locale = "dsb";
       arch = "mac";
-      sha256 = "f303044131598175b70116754ca4fcad66cdb19113890bdf8cac332e5938250c";
+      sha256 = "6c2ea8ccc22d27539d8cb59057ee86d99502b7c8a225c048d0b00e9e9341a1d0";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/el/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/el/Firefox%20157.0.1.dmg";
       locale = "el";
       arch = "mac";
-      sha256 = "5fd506c094076419127d4c7a72e1b374d878b4b1e748391bd21717c82da956db";
+      sha256 = "e5f3931fd9158991c4c6a5f956b32f308b9a8c74664ea688752b574aad07a390";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/en-CA/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/en-CA/Firefox%20157.0.1.dmg";
       locale = "en-CA";
       arch = "mac";
-      sha256 = "176c969e1af050e4967a29650978da1eb39431955a1d8d41deb5d5265ec405b7";
+      sha256 = "13914be1b24772e72fd62de3650f781f57aa37b6c2bcde167dffbe1a3315882f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/en-GB/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/en-GB/Firefox%20157.0.1.dmg";
       locale = "en-GB";
       arch = "mac";
-      sha256 = "9185cda3643e5cf86a2885821fd1f185240623163e3b6c52ff4f627f3fb2b19a";
+      sha256 = "f7709e35f2a87bd07e3281a357470c189b49970fad652f7f4ee7ad77c465f1ac";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/en-US/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/en-US/Firefox%20157.0.1.dmg";
       locale = "en-US";
       arch = "mac";
-      sha256 = "df6d8c79b6126bcf24cb70ebab9371916a662028e2d706e462d432e78fdf396c";
+      sha256 = "40a0a649120635460256dae9ad63e40377f77326cbc9c449a5d0a1d7f5dd7982";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/eo/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/eo/Firefox%20157.0.1.dmg";
       locale = "eo";
       arch = "mac";
-      sha256 = "8d8568d2fa0e65bc2b0c26450dc7c49d73b15c210a1a29700a5b93763dacd86f";
+      sha256 = "24209f75c8197017b6ac8c5435823642c48df7e350c9baa9b189598030e74490";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/es-AR/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/es-AR/Firefox%20157.0.1.dmg";
       locale = "es-AR";
       arch = "mac";
-      sha256 = "1d628363e614e4792d09cea140a0d8e8b14f7f70f8ae1389639e693434e5323b";
+      sha256 = "e6d935a3d7872951db90c40f9c566aa3b6dfece23a5cb4f89e1931f40b062be9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/es-CL/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/es-CL/Firefox%20157.0.1.dmg";
       locale = "es-CL";
       arch = "mac";
-      sha256 = "b387eea5e450e1e38472c77cfed2a5bd13adcdc32045fd4fdfbdf1968caaa74d";
+      sha256 = "4056055be06aa405a05b8e251a8bd8515f6d3e5ee24a4d238d63d98fcbbf2e18";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/es-ES/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/es-ES/Firefox%20157.0.1.dmg";
       locale = "es-ES";
       arch = "mac";
-      sha256 = "b9b536e0b88cfc2c60d84c273e982196b3477f09502c3f908097a88679d53327";
+      sha256 = "d0280f13be7b27b95a6be34a7fb4b26692e43c1807c10826f59e7cbdc3bb39ae";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/es-MX/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/es-MX/Firefox%20157.0.1.dmg";
       locale = "es-MX";
       arch = "mac";
-      sha256 = "1b0df1df2e81fb33483e70c7396a9e751e292900769ff05c48828bf83dc019be";
+      sha256 = "1031d5bacb1cb36da77bd6e4f6261a19a0e3bebc89e0d07b15cd063055b29f9f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/et/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/et/Firefox%20157.0.1.dmg";
       locale = "et";
       arch = "mac";
-      sha256 = "578bb8cf40bc489ea38fda58a7e90596e828a67e11977506ebc594f581ef82cd";
+      sha256 = "6441c16ee214fd1b31704ce513528f14fd7e0e2a9ffb4ccd5d63fba4d74c18ae";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/eu/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/eu/Firefox%20157.0.1.dmg";
       locale = "eu";
       arch = "mac";
-      sha256 = "3e9aa4970b6fa992df3919a609cc62919665e44c541cf7b23b7a168ca902f9cb";
+      sha256 = "f37f29bf27305e844b9a64b2c37aa5c5830f54abef36a3022785f0f8489f78ea";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/fa/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/fa/Firefox%20157.0.1.dmg";
       locale = "fa";
       arch = "mac";
-      sha256 = "1bae076bf560122241c824e29511f5ccafb41020ecf7d93555554a373a5ad201";
+      sha256 = "7dcb1cd06070dd7c5bd23bf3f9ca866103401f2fc074bfe01324e437df6803b1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ff/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/ff/Firefox%20157.0.1.dmg";
       locale = "ff";
       arch = "mac";
-      sha256 = "34f4a140fb9f55040b9f7cc7ab9e5509001aa680dce13b6bb4d6653e5816c912";
+      sha256 = "28af20f9036d4f3b8ed5ed7c216df0bf4931e7b003873e80e80dd4a5095aaad1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/fi/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/fi/Firefox%20157.0.1.dmg";
       locale = "fi";
       arch = "mac";
-      sha256 = "ff68824653b89acab9410efd490afb1dfc6d8de2b2e9988eb40402d14c5e77b0";
+      sha256 = "09b24d49a644291d5f38c483c2ad7a8f7ea9a4107c0a477170570e5ca95843ac";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/fr/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/fr/Firefox%20157.0.1.dmg";
       locale = "fr";
       arch = "mac";
-      sha256 = "e6f491f3d2e13100b0323b46a755f46a925795a0790f45bbdcc15ede9265096f";
+      sha256 = "48e4f401c0b68c2adc947ba5e7049cab18057242242d135eb3d2cf9f139d0a67";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/fur/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/fur/Firefox%20157.0.1.dmg";
       locale = "fur";
       arch = "mac";
-      sha256 = "2f9702c21db370a8a717b00c06b3c0f9146a48ab07b5d06077b066e9f6baf1b9";
+      sha256 = "59f6feeed4581e3a0128fa3fdf07ca959618d097d11b8db3da2c9b8a26293f69";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/fy-NL/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/fy-NL/Firefox%20157.0.1.dmg";
       locale = "fy-NL";
       arch = "mac";
-      sha256 = "2b278b907dd3082df3d3745ca92f80b6a67ceab6ade573983a5a8f3f86a144ec";
+      sha256 = "205d67656be91dfe92aa01c142c058a619357fcb180aa1c1cdc8313e0bbc0a69";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ga-IE/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/ga-IE/Firefox%20157.0.1.dmg";
       locale = "ga-IE";
       arch = "mac";
-      sha256 = "72d32a8b44225b6353e6816a76e552ccd5447fac0399670301b08f1a731cfc59";
+      sha256 = "b086e320246213e76eb4c7a7724b3a00da9fba7f02624bd80050ccc4a4166594";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/gd/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/gd/Firefox%20157.0.1.dmg";
       locale = "gd";
       arch = "mac";
-      sha256 = "ead58904e56e19c37a31a444fb3131712891a097393be538d83fa2ba7961f542";
+      sha256 = "dadf2c0a6e11e51a5613ddfd660ea7a12ca6d5e10301085d71747b5abad0d0b2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/gl/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/gl/Firefox%20157.0.1.dmg";
       locale = "gl";
       arch = "mac";
-      sha256 = "51cb30e7d01553d2e1fa9e69e39c5ac79253e90192830a89b9b666cf608738d6";
+      sha256 = "4aa918db717ce11f9c51d745b2a793da9c468676b89e72a25bc88af6dc6977c8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/gn/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/gn/Firefox%20157.0.1.dmg";
       locale = "gn";
       arch = "mac";
-      sha256 = "623b229e942e6422b50ff3ef388aa54680b5c6d56b72e94b02264ebd50fe2eb5";
+      sha256 = "18abcf1adacc7a7086f38e8e6738e393acb47772b71481b58f1aca0fbb94a92f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/gu-IN/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/gu-IN/Firefox%20157.0.1.dmg";
       locale = "gu-IN";
       arch = "mac";
-      sha256 = "4e175def88b4fe6d40da2c52d7a46a8308207e6d8ef77c9728ea5cabae2aacb5";
+      sha256 = "b8d39780ddc7756d8416f73709443f9c050b18d035ecb45e7ef681bd8814acb4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/he/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/he/Firefox%20157.0.1.dmg";
       locale = "he";
       arch = "mac";
-      sha256 = "98d766b7e9180e64d4caf22840e66a943b5939c58bad519bcbd66328d604942b";
+      sha256 = "c18d579b31596eac6c3a94dd48512c13b44b8ea44c935f057246a03cdf0b0bc5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/hi-IN/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/hi-IN/Firefox%20157.0.1.dmg";
       locale = "hi-IN";
       arch = "mac";
-      sha256 = "c867104f687be2abcb5bb0648f2d8835b98bbf1d9fb5ac1e15ce86c2b2dad3ee";
+      sha256 = "f926118d40a68f23faab7447afb52c0a8ff417abb246762940d0223ff8579c40";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/hr/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/hr/Firefox%20157.0.1.dmg";
       locale = "hr";
       arch = "mac";
-      sha256 = "0aea95f103c109e59d27f909a9c06b846a47bc8df0f19a06fa593434d5097560";
+      sha256 = "a60335ac70b4fa4e43319b305d1767d93d40d11a629581ef357d7179471acffd";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/hsb/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/hsb/Firefox%20157.0.1.dmg";
       locale = "hsb";
       arch = "mac";
-      sha256 = "477660888bce297e3f428df502444ed6da961c09b18fe261f3c56714d4588741";
+      sha256 = "68ed5197daf05ca0debe3d05d4bac3c77033f4b718e4f9e0c1929f02f2638115";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/hu/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/hu/Firefox%20157.0.1.dmg";
       locale = "hu";
       arch = "mac";
-      sha256 = "f80effdbf2957d140d2a9bedbd8bf311850f61f6a3a8cc86e2eacdf8c2ee2fc2";
+      sha256 = "ac93ecad23f06f130e4d5612b824320dd27d5c53a633fce2b3ea397ac312dc15";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/hy-AM/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/hy-AM/Firefox%20157.0.1.dmg";
       locale = "hy-AM";
       arch = "mac";
-      sha256 = "2a2e616de432b9b12150882fc85c1fa8fcec6671b358546a3d858303326a524b";
+      sha256 = "c736681d11e089058b06900025d83fb870caf5ea022ab8dc54aaa02172a62043";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ia/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/ia/Firefox%20157.0.1.dmg";
       locale = "ia";
       arch = "mac";
-      sha256 = "5fbc6c1ee83325159e5ddce9b57816af234a3b6f6540ea4fbbbe5772820286c3";
+      sha256 = "ff5296aeb65742980465ae065521c55723f07b950004016cfe30b9bb0c48fb83";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/id/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/id/Firefox%20157.0.1.dmg";
       locale = "id";
       arch = "mac";
-      sha256 = "0f70f6c2ed3197541f41edbc6a7fb47698325925995707878361b77c5659b59d";
+      sha256 = "1991760333da969225a7fd88fec1e4bda5947cb71994df30bd257450d47290a4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/is/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/is/Firefox%20157.0.1.dmg";
       locale = "is";
       arch = "mac";
-      sha256 = "d9ed18cec786734c3b5bbf6536c5480de1ecfcdecf2df5abe39c3127c6b0827c";
+      sha256 = "07605e95480e6b0e34308c4b0b32d25f87576a18295849ab6e8ef2d990690ad4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/it/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/it/Firefox%20157.0.1.dmg";
       locale = "it";
       arch = "mac";
-      sha256 = "e86088d11659c2787d074dbc76eac936f6a271c7e338ef02f7b95fbe9489e58d";
+      sha256 = "fb9165a6679f6765ff7c0db3a3101b0f09281b435323677a95bbbb39f20d95c1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ja-JP-mac/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/ja-JP-mac/Firefox%20157.0.1.dmg";
       locale = "ja-JP-mac";
       arch = "mac";
-      sha256 = "9ac2036250ec29b0e544bef37e1a9f43048e534974b69b084c2979c43fb571d6";
+      sha256 = "9ad338e29a7430165a7baded2707d3fe093516d443db490db03f08d2aba09754";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ka/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/ka/Firefox%20157.0.1.dmg";
       locale = "ka";
       arch = "mac";
-      sha256 = "0c269374b2821613debb9e755fa48bd046dabd170df080bc0861a28cab590bfd";
+      sha256 = "ac547b73c8e57274b3cf7520fff4a97b584252d52c10541e9f1b39d49e549167";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/kab/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/kab/Firefox%20157.0.1.dmg";
       locale = "kab";
       arch = "mac";
-      sha256 = "bce5b6514722fbaf104af2b71297dc4c931ef8168ee7260e1e66291136cf174f";
+      sha256 = "03da6f7e90e9e5d4c363688548335341ea2d4f187aec71e6b9ad63b7fd84289d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/kk/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/kk/Firefox%20157.0.1.dmg";
       locale = "kk";
       arch = "mac";
-      sha256 = "5bbdec125ca40c0396e486c434975d4573a07738507bdc792446edce35a5276f";
+      sha256 = "a24744ac2ef11bb6273ad002ef7aabfa39a4ae6af6e24b522330336bc9f73db2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/km/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/km/Firefox%20157.0.1.dmg";
       locale = "km";
       arch = "mac";
-      sha256 = "605850ceeeade3b54b51fd56debf8c6ec6fe2edabc8377699a64034ad822bbcd";
+      sha256 = "768fd0fc9921cd71297cee02e3bd95ad745603464284111ae03e8c0792bb07c4";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/kn/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/kn/Firefox%20157.0.1.dmg";
       locale = "kn";
       arch = "mac";
-      sha256 = "cedaca0c1ab36a6ce062bf9270f30eae76fb22ac884207978e8384e8dc221a27";
+      sha256 = "f8828c3777ce8f31d384a7366d365eb9dbbe6e7df362469360d4ffbd5db2d510";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ko/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/ko/Firefox%20157.0.1.dmg";
       locale = "ko";
       arch = "mac";
-      sha256 = "489ed37939f23be0e8701b26fdf3aeb42c3438852d048d6a0a9fb6af0fc060c8";
+      sha256 = "ac8e0b13956a3a519e0878fa09f3b4dbcf7b62a00f79c1f31190aee635edccb1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/lij/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/lij/Firefox%20157.0.1.dmg";
       locale = "lij";
       arch = "mac";
-      sha256 = "106e2497095b4eea875abb878eb008bcd4e3da6556b88744b4a65fd75dc182a4";
+      sha256 = "2080e4d097edafef3e08f8d72b22e5cf9fde1f0c2a33dc493e033dd14954a79e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/lt/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/lt/Firefox%20157.0.1.dmg";
       locale = "lt";
       arch = "mac";
-      sha256 = "84b86e1805d7935e25b670ccd1d62faff0426fcdfcd1358d6336049236998dab";
+      sha256 = "c7fccf68d14bc6298d50b1b23b692f679c1b42e1b095b34388797e36c58547c5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/lv/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/lv/Firefox%20157.0.1.dmg";
       locale = "lv";
       arch = "mac";
-      sha256 = "aa16346c038aff4bebed89b5dc85227ea0e8edbd08d91856d702e00284d74b53";
+      sha256 = "80d181d7bb47b088e56d05aa93e0ca1f6d351c523490568fdeecd8c207a7707a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/mk/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/mk/Firefox%20157.0.1.dmg";
       locale = "mk";
       arch = "mac";
-      sha256 = "26cc350181af2687459f883bc3a0d4f9caf79c1a60d7af532b25dd58fe9ffa97";
+      sha256 = "b13f8eb1106559dfbca5dd88212569f392a6ffa0c6ff033eaa0eed2cfea0509a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/mr/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/mr/Firefox%20157.0.1.dmg";
       locale = "mr";
       arch = "mac";
-      sha256 = "51153b79160fe0240e9ddd74108fda5b3269086ed9af7c19d7c5be4398b18dc8";
+      sha256 = "5a9c759eca06820f227f9d0d23102696b68e934e3842461decb4c3eaaa8c050d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ms/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/ms/Firefox%20157.0.1.dmg";
       locale = "ms";
       arch = "mac";
-      sha256 = "a2fd4ad8f63e4e7989c8f3adeb47e62925f558e17d5e4d6dc9b1f0a7dfb1feea";
+      sha256 = "ccc942c5eea8a58ecf45a9b69d0a282929ecbf834343f01f587f0d7196043dfe";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/my/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/my/Firefox%20157.0.1.dmg";
       locale = "my";
       arch = "mac";
-      sha256 = "02ec2c07d308d3c76fd53ef66e06ee8e0e30919f2adb2f01d3df2b2318357ada";
+      sha256 = "c3dd80770c689d9e9bfa0779ba66012cfc777a4a6497f61b25c9e4e7ba092448";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/nb-NO/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/nb-NO/Firefox%20157.0.1.dmg";
       locale = "nb-NO";
       arch = "mac";
-      sha256 = "e83e330312e08618bf5a413c020d670d168635b42816ee890f715036432e7b0b";
+      sha256 = "73a7a95a4d1fd417ece1862d55442138bf32f4bb2a9ebe644cd7748aee80808e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ne-NP/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/ne-NP/Firefox%20157.0.1.dmg";
       locale = "ne-NP";
       arch = "mac";
-      sha256 = "74c2e255fae98ef4a4653108f1a0e45613a370c31b742e3d0bfd44fe0a34c633";
+      sha256 = "2b76c781db6b036a2c9bef2b18ef2f13ea9847d78e2b2e965d5859626df84bfb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/nl/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/nl/Firefox%20157.0.1.dmg";
       locale = "nl";
       arch = "mac";
-      sha256 = "8f2562ed624534e559bc7ca1553e2e8b1d13c1355df411ee8d78bdaa5e6ba490";
+      sha256 = "c2b8162d87760809c7425e8344023b634c62a7f3430d0026203c2ee9a49053b6";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/nn-NO/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/nn-NO/Firefox%20157.0.1.dmg";
       locale = "nn-NO";
       arch = "mac";
-      sha256 = "c874707a564ca6bcad08d39c8808abd286d1ddc8dd91fc8a627f576c25f4a6dc";
+      sha256 = "14594f330adc260ec0c8aaef38a507eb3ec442b6b42e5f05c9394fccd19f0d3e";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/oc/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/oc/Firefox%20157.0.1.dmg";
       locale = "oc";
       arch = "mac";
-      sha256 = "74d18e5b92ebf26b0eccf97a321152ae4105c8664331553657862698cb192d4a";
+      sha256 = "fed17d5fe6a4fce84ddca30027f53780558a528cd57b60e06aef664fe42ac35f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/pa-IN/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/pa-IN/Firefox%20157.0.1.dmg";
       locale = "pa-IN";
       arch = "mac";
-      sha256 = "9a38529ccc61610923395cb85327a1c1fc581adee07c9539ac485056360e722c";
+      sha256 = "cf19411c4452987ab3f3c9c00f3b358e562dc9dde71c2076abdf00d2441405a1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/pl/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/pl/Firefox%20157.0.1.dmg";
       locale = "pl";
       arch = "mac";
-      sha256 = "bd1bf63b7c75da2cc370729879c9cf937552d3768934b3af7dde28b1ae5f6ae7";
+      sha256 = "80be1bf8dc916f59a103407029c9001a281fbd9a9d223b1ea46aa0757be5d3eb";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/pt-BR/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/pt-BR/Firefox%20157.0.1.dmg";
       locale = "pt-BR";
       arch = "mac";
-      sha256 = "dd905faf274e4ace417fbbd89a31742d08dae547418744c2c7dc14c20c7754f1";
+      sha256 = "75d8ad68ef90aa72a4a6f0f43bdc85144f2edd79a43aa1b939a2e8c4d318e21c";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/pt-PT/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/pt-PT/Firefox%20157.0.1.dmg";
       locale = "pt-PT";
       arch = "mac";
-      sha256 = "262e8f45babcd21a6353610cf1b8a013bf9551f581997f075d91fd8f8c0c4209";
+      sha256 = "862982f8891e78613939347cc0c2bc3a69cd881d3dede44c0e0e26582e852430";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/rm/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/rm/Firefox%20157.0.1.dmg";
       locale = "rm";
       arch = "mac";
-      sha256 = "0c1907fd0f040db623970b37a2e9657d29cd9cb1677bf61a3657761882d1cb56";
+      sha256 = "e7e1dd6d861085017ab8669ad6dc012953a6d8e0f56eae95ed3d27ba480faa04";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ro/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/ro/Firefox%20157.0.1.dmg";
       locale = "ro";
       arch = "mac";
-      sha256 = "8c22f8053c2eb802f89084ff1a8bb0a15c9cf8b52eda54c74c8df6ef75a30c35";
+      sha256 = "317caec72712fae6834bd0c8878d3ff46abf005b036255d4f4f4c6b0ac638697";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ru/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/ru/Firefox%20157.0.1.dmg";
       locale = "ru";
       arch = "mac";
-      sha256 = "2a7cbf9dca9f99b7c1c998632fa811563a8412b3d44e207e00f47beff2aa1921";
+      sha256 = "146a0ab541dbe2d18ac87d80ab2fc7cb79b03948f05ac10124f069370bb87373";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/sat/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/sat/Firefox%20157.0.1.dmg";
       locale = "sat";
       arch = "mac";
-      sha256 = "801d437625094194aa974a4977b61d91fa94fb753b18ddfe522631bb300e75e3";
+      sha256 = "b092e145fef3def98c86ed41d7071a79948619af1bddaa494838d5fcbc85e065";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/sc/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/sc/Firefox%20157.0.1.dmg";
       locale = "sc";
       arch = "mac";
-      sha256 = "5d494b6df4f0cb79b129ddca35b97e87f3298bb02cd557b0d53071d94fcceb00";
+      sha256 = "5ee1f6cb18338a3c7b68ad94b94b825c0307b21b0af216bc6dae04bdf9e5b782";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/sco/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/sco/Firefox%20157.0.1.dmg";
       locale = "sco";
       arch = "mac";
-      sha256 = "7ccca47ad68c5b415d14d802eb65bb763253bd1c68ddce51b7f61d7ae1e4b7c8";
+      sha256 = "5b9db262a01015bd8539e9d94e6cb86425271c21e347e8c178e766f8a6770170";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/si/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/si/Firefox%20157.0.1.dmg";
       locale = "si";
       arch = "mac";
-      sha256 = "55f2b4a28c44cf12c851cfe3939a1544adb869a40d73e21a1c5f9e9506827680";
+      sha256 = "834d3d44ba6e9b0cb43b12464258f240b0d4db644c6b1b851d8cb31a2dd3dc83";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/sk/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/sk/Firefox%20157.0.1.dmg";
       locale = "sk";
       arch = "mac";
-      sha256 = "cb242a390762aca377dfc1c7487671878ba72b012ccbefe8d38891e07356498e";
+      sha256 = "a3cac3ca3a1ead4f30bfa31f4b390d4a5f344f58d8e8cdf143a85d6807894fd5";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/skr/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/skr/Firefox%20157.0.1.dmg";
       locale = "skr";
       arch = "mac";
-      sha256 = "a65f479c0524256ae795a3ce9eab6987f185ae42b381f0c3bb85097dcf15a779";
+      sha256 = "24e9e651398f380fcc30ca330b0bffca939b25e51c8ee20ced1ebd54adf643ad";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/sl/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/sl/Firefox%20157.0.1.dmg";
       locale = "sl";
       arch = "mac";
-      sha256 = "9e2e9c47423f7e5f0a38b54feb8c34d1ec767a5e9168c0c87900d9038c61ea7d";
+      sha256 = "28ba60c2fa8bdae9841ba0e41ac94652584488707213590a8c084089b5dcff99";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/son/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/son/Firefox%20157.0.1.dmg";
       locale = "son";
       arch = "mac";
-      sha256 = "febb7bf36f450ea376179daa17b803031a63fe63dd97eb9148fac20497d2a307";
+      sha256 = "b9b75e3c8495023b7e0929b51c708dce3eeebc2a3b5e72fd637371f3a22e4860";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/sq/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/sq/Firefox%20157.0.1.dmg";
       locale = "sq";
       arch = "mac";
-      sha256 = "f7b87cde2ebe54f8e4a3b1479b9b89a34ba7661d978a96da5044fbc10de74b2c";
+      sha256 = "8a81516d38633bcc9366c33dd0ebccfd5274c3a29b9b49b1bfe0d1bc80a4f815";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/sr/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/sr/Firefox%20157.0.1.dmg";
       locale = "sr";
       arch = "mac";
-      sha256 = "7b8bf5745fa49e7380a57f076ad3700d00437549d39e8c804452f6891dfd5d2a";
+      sha256 = "acf3795dabb05e32440c3939a8b3c3e58fdb6f6a94129f062d555dec3d80374d";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/sv-SE/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/sv-SE/Firefox%20157.0.1.dmg";
       locale = "sv-SE";
       arch = "mac";
-      sha256 = "f33bc99f9710f647a7aea3df73c86e2aff6ea316757254ed765f7ab9c59ccd39";
+      sha256 = "935f3f6a64e3cdc7f454b3825b75b6ad125339c85cb85c40da76325dd2ead6a2";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/szl/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/szl/Firefox%20157.0.1.dmg";
       locale = "szl";
       arch = "mac";
-      sha256 = "4e69a8b1a6a319b45a10cb7ddaa43889bb26657d5f8fd1f30f642e2aa339cc7c";
+      sha256 = "059b4815aa35eaff913947be97e41967181f22d23ffb19cd37995aaac6631e1f";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ta/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/ta/Firefox%20157.0.1.dmg";
       locale = "ta";
       arch = "mac";
-      sha256 = "4621e2aa737223c4e5858c4924916a6a0ecafc6ae65994647abdc20abad9f29f";
+      sha256 = "44322c7e36c813f5cde9838f9364e76fbe5903994346a0e866ba67f03c200a95";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/te/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/te/Firefox%20157.0.1.dmg";
       locale = "te";
       arch = "mac";
-      sha256 = "4e4d1e1a15a599ecfc3da90357a40b18806eb0623f902a5ac47774f3aea696c9";
+      sha256 = "4d383ea8ce50c0ff8635c633e02999374d9cc8cf6675abe1027174a812b5550b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/tg/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/tg/Firefox%20157.0.1.dmg";
       locale = "tg";
       arch = "mac";
-      sha256 = "e0ca2ab9c9444cbd6a01b39eee0e0c62a88d90c0f0fd77ef66612b050d412a1f";
+      sha256 = "886838a4a11f25e28c751e081d29c331acba5b24b855c9a5080553d5e1eb4f17";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/th/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/th/Firefox%20157.0.1.dmg";
       locale = "th";
       arch = "mac";
-      sha256 = "e5571f888d34859e49942470c3a9bffbe17b2cc9676b67f20da1a9a32455685c";
+      sha256 = "19f139a00b109f1651ca1eee3a9f20a6a3ba12b95b4e760ea8c84b536df2e7a8";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/tl/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/tl/Firefox%20157.0.1.dmg";
       locale = "tl";
       arch = "mac";
-      sha256 = "bd59172a0d4a3b7997474a7d2d98f60e9b8d6b043b520aea75e42b6ab94d22f5";
+      sha256 = "c72ad3a372f7f4fe11e9b5683af2cbeb2752d101d6269f2a2b29adb46c102971";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/tr/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/tr/Firefox%20157.0.1.dmg";
       locale = "tr";
       arch = "mac";
-      sha256 = "5b759db7bca0575bbd434a8b43df6ec1293e07868d97ef3940e0dc69dc172248";
+      sha256 = "65970fa94ff247fa36037bb6e5dccebfb27c56a8f808a564286421d1eec68f84";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/trs/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/trs/Firefox%20157.0.1.dmg";
       locale = "trs";
       arch = "mac";
-      sha256 = "0ae15ef3cc86c41f29dce6d53f66cfbb11bff405ece53b181e77075a8ae67a04";
+      sha256 = "e4ebc94a49a979e63021f71bcc3de7caa26c6605a79a40bbf2c3f2bcc6b6fb49";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/uk/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/uk/Firefox%20157.0.1.dmg";
       locale = "uk";
       arch = "mac";
-      sha256 = "eb733186be335da8357a9da4ce9afe97f7c71aac65f658145e3d801935e5bf87";
+      sha256 = "cfae6606ae302bbb6708b379c631f3db10ea518261f9c19e60c5ef96b3a7364b";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/ur/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/ur/Firefox%20157.0.1.dmg";
       locale = "ur";
       arch = "mac";
-      sha256 = "b1a2930f7eb556c891b9b72c4b21f288d767880f6dcbefb53b184c139f64c665";
+      sha256 = "d6a85b50ed5ac9c2325867a545fbfa00063d203a7ab76064c8d53a6dc4775e45";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/uz/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/uz/Firefox%20157.0.1.dmg";
       locale = "uz";
       arch = "mac";
-      sha256 = "28efc06efe1a0ea33fcc1cfeec49d64cdea0089e3ba97f43c289e870418aa9cb";
+      sha256 = "cecd5284512b46596c1c388b1beb5427b50455f8e51477822ccb7350830597e9";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/vi/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/vi/Firefox%20157.0.1.dmg";
       locale = "vi";
       arch = "mac";
-      sha256 = "d9f19abdf49de1fc494f0048a51c09987487a5c02d7476dcad2ff750378e65a7";
+      sha256 = "1c89397807e365e131ff105c80c838f626ee165d1c67998adbf9f0b3cdef8b1a";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/xh/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/xh/Firefox%20157.0.1.dmg";
       locale = "xh";
       arch = "mac";
-      sha256 = "4976efae6197ce09da5024f047050a76e2a724b940ce18550ecd04c2fa5d2909";
+      sha256 = "bdc0500b07c08d23deb55289ac104aa11dbe2857c93fc67433769c67f89b5ee1";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/zh-CN/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/zh-CN/Firefox%20157.0.1.dmg";
       locale = "zh-CN";
       arch = "mac";
-      sha256 = "1602cfb59db41807d1ede326d76a954139db03cf865f7f320232576be766717d";
+      sha256 = "9b8c2b9ced2805219d940e394ab2e3c3537662e8af4c4771f5702e1638fa2396";
     }
     {
-      url = "https://archive.mozilla.org/pub/firefox/releases/157.0/mac/zh-TW/Firefox%20157.0.dmg";
+      url = "https://archive.mozilla.org/pub/firefox/releases/157.0.1/mac/zh-TW/Firefox%20157.0.1.dmg";
       locale = "zh-TW";
       arch = "mac";
-      sha256 = "0aea59800442c59e58ea655871334f5ee5d64994116622e6ba33dc91c6960503";
+      sha256 = "589343108208de8deb3b634b1de60dce02aecd4380e1f166de6266bda08292fb";
     }
   ];
 }

From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars: fix version attributes to follow nixpkgs conventions
Date: Thu, 19 Feb 2026 15:19:34 +0000
Message-ID: <492132.patch.277470c60751@nixpkgs.nixlore.dev>
In-Reply-To: <492132@nixpkgs.nixlore.dev>
References: <492132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492132/commits/277470c60751f49bef81bc55a14e53fcdeba3d88
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tree-sitter/grammars/grammar-sources.nix  | 135 ++++++++----------
 1 file changed, 58 insertions(+), 77 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index d034b612a02d..ddd1e0082771 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -72,9 +72,8 @@
   };
 
   awk = {
-    version = "0-unstable-2024-11-02";
+    version = "0.7.2";
     url = "github:Beaglefoot/tree-sitter-awk";
-    rev = "34bbdc7cce8e803096f47b625979e34c1be38127";
     hash = "sha256-MDfAtG6ZC0KttJ5bdW71Jgts+SAJitRnwu8xQ26N9K0=";
     meta = {
       license = lib.licenses.mit;
@@ -126,9 +125,8 @@
   };
 
   bicep = {
-    version = "0-unstable-2024-12-22";
+    version = "1.1.0";
     url = "github:tree-sitter-grammars/tree-sitter-bicep";
-    rev = "bff59884307c0ab009bd5e81afd9324b46a6c0f9";
     hash = "sha256-+qvhJgYqs8aj/Kmojr7lmjbXmskwVvbYBn4ia9wOv3k=";
     meta = {
       license = lib.licenses.mit;
@@ -148,9 +146,8 @@
   };
 
   blade = {
-    version = "0-unstable-2025-08-25";
+    version = "0.12.3";
     url = "github:EmranMR/tree-sitter-blade";
-    rev = "cc764dadcbbceb3f259396fef66f970c72e94f96";
     hash = "sha256-3/gY68F+xOF5Fv6rK9cEIJCVDzg/3ap1/gzkEacGuy4=";
     meta = {
       license = lib.licenses.mit;
@@ -224,7 +221,7 @@
   };
 
   capnp = {
-    version = "0-unstable-2024-04-20";
+    version = "1.5.0-unstable-2024-04-20";
     url = "github:amaanq/tree-sitter-capnp";
     rev = "7b0883c03e5edd34ef7bcf703194204299d7099f";
     hash = "sha256-WKrZuOMxmdGlvUI9y8JgwCNMdJ8MULucMhkmW8JCiXM=";
@@ -263,7 +260,7 @@
   };
 
   clarity = {
-    version = "0-unstable-2025-11-17";
+    version = "0.0.5-unstable-2025-11-17";
     url = "github:xlittlerag/tree-sitter-clarity";
     rev = "cbb3ffe8688aca558286fd45ed46857a1f3207bb";
     hash = "sha256-iylkAIBEpMPzRYHXyFQKMIEZJbqij/8tLdq9z/UPgN8=";
@@ -354,9 +351,8 @@
   };
 
   csv = {
-    version = "0-unstable-2025-03-13";
+    version = "1.0.0";
     url = "github:weartist/rainbow-csv-tree-sitter";
-    rev = "fbf125bcedb15080980e8afaf69c4374412e5844";
     hash = "sha256-caWf6cIx0CcDP2u84ncfdTSlWvhVawnYAIW4m5bzRQY=";
     meta = {
       license = lib.licenses.mit;
@@ -385,7 +381,7 @@
   };
 
   cylc = {
-    version = "0-unstable-2025-09-08";
+    version = "0.2.0-unstable-2025-09-08";
     url = "github:elliotfontaine/tree-sitter-cylc";
     rev = "6d1d81137112299324b526477ce1db989ab58fb8";
     hash = "sha256-jgQCTM36S8UwSyT4LAfcX4DUIl2OYVMeQdDg3zRrw00=";
@@ -398,7 +394,7 @@
   };
 
   d = {
-    version = "0-unstable-2025-06-29";
+    version = "0.8.2-unstable-2025-06-29";
     url = "github:gdamore/tree-sitter-d";
     rev = "fb028c8f14f4188286c2eef143f105def6fbf24f";
     hash = "sha256-Xi8out5j4L5pAArA9zmLA7aGhma++G+AaVLgFW+TEAo=";
@@ -421,9 +417,8 @@
   };
 
   dbml = {
-    version = "0-unstable-2023-11-02";
+    version = "0.1.0";
     url = "github:dynamotn/tree-sitter-dbml";
-    rev = "2e2fa5640268c33c3d3f27f7e676f631a9c68fd9";
     hash = "sha256-IxxUW6YYxP1hkwA9NEojEEE3c8pwvAI6juX8aF7NfMw=";
     meta = {
       license = lib.licenses.mit;
@@ -456,7 +451,7 @@
   };
 
   dhall = {
-    version = "0-unstable-2025-04-13";
+    version = "1.0.0-unstable-2025-04-13";
     url = "github:jbellerb/tree-sitter-dhall";
     rev = "62013259b26ac210d5de1abf64cf1b047ef88000";
     hash = "sha256-4xbz7DDUlLGgLW5V6Yyvo7dkE9MOk3mCQEBTYyRbNuM=";
@@ -469,9 +464,8 @@
   };
 
   diff = {
-    version = "0-unstable-2025-10-29";
+    version = "0.1.0";
     url = "github:the-mikedavis/tree-sitter-diff";
-    rev = "2520c3f934b3179bb540d23e0ef45f75304b5fed";
     hash = "sha256-8rYLNGgoZSvvfqO2++nAgFKmvbkKJ3m+9B8bTXp6Us4=";
     meta = {
       license = lib.licenses.mit;
@@ -720,7 +714,7 @@
   };
 
   fsharp = {
-    version = "0-unstable-2025-07-05";
+    version = "0.1.0-unstable-2025-07-05";
     url = "github:ionide/tree-sitter-fsharp";
     rev = "5141851c278a99958469eb1736c7afc4ec738e47";
     hash = "sha256-cJpbO9PjGtJu4RCDsmQ0qjys765/z397y/wbfGxTY9Y=";
@@ -733,7 +727,7 @@
   };
 
   gas = {
-    version = "0-unstable-2023-09-15";
+    version = "0.0.1-unstable-2023-09-15";
     url = "github:sirius94/tree-sitter-gas";
     rev = "60f443646b20edee3b7bf18f3a4fb91dc214259a";
     hash = "sha256-HyLNnmK4jud2Ndkc+5MY9MlASh/ehPA/eQATsCVGcUw=";
@@ -777,7 +771,7 @@
   };
 
   ghostty = {
-    version = "0-unstable-2025-11-27";
+    version = "1.2-unstable-2025-11-27";
     url = "github:bezhermoso/tree-sitter-ghostty";
     rev = "c2f7af6d7250f63f01401a6d84b3e353e71ff3c3";
     hash = "sha256-d9cJWhEHiAMxyNhUt7VR5IU5z/5oXn3m9aMsknexaNM=";
@@ -829,9 +823,8 @@
   };
 
   gitcommit = {
-    version = "0-unstable-2025-03-13";
+    version = "0.4.0";
     url = "github:gbprod/tree-sitter-gitcommit";
-    rev = "a716678c0f00645fed1e6f1d0eb221481dbd6f6d";
     hash = "sha256-KYfcs99p03b0RiPYnZeKJf677fmVf658FLZcFk2v2Ws=";
     meta = {
       license = lib.licenses.wtfpl;
@@ -976,7 +969,7 @@
   };
 
   gren = {
-    version = "0-unstable-2025-05-03";
+    version = "2.0.0-unstable-2025-05-03";
     url = "github:MaeBrooks/tree-sitter-gren";
     rev = "c36aac51a915fdfcaf178128ba1e9c2205b25930";
     hash = "sha256-XtLP2ncpwAiubHug6k4sJCYRZo5f+Nu02tho/4tVD/k=";
@@ -1078,7 +1071,7 @@
   };
 
   hoon = {
-    version = "0-unstable-2024-12-17";
+    version = "0.0.3-unstable-2024-12-17";
     url = "github:urbit-pilled/tree-sitter-hoon";
     rev = "1545137aadcc63660c47db9ad98d02fa602655d0";
     hash = "sha256-RkSPoscrinmuSTWHzXkRNaiqECDXpKAbQ4z7a6Tpvek=";
@@ -1113,7 +1106,7 @@
   };
 
   htmldjango = {
-    version = "0-unstable-2025-04-16";
+    version = "1.0.0-unstable-2025-04-16";
     url = "github:interdependence/tree-sitter-htmldjango";
     rev = "3a643167ad9afac5d61e092f08ff5b054576fadf";
     hash = "sha256-sQV7olTaQ68wixzvKV44myVvDUXXjBZh9N3jvDFUSvE=";
@@ -1135,9 +1128,8 @@
   };
 
   hurl = {
-    version = "0-unstable-2025-09-13";
+    version = "1.7.0";
     url = "github:pfeiferj/tree-sitter-hurl";
-    rev = "597efbd7ce9a814bb058f48eabd055b1d1e12145";
     hash = "sha256-sQjjx3DGfi0l8/XNOIoyFYAcDpaQOkD4Ics3g6vkgjM=";
     meta = {
       license = lib.licenses.asl20;
@@ -1170,7 +1162,7 @@
   };
 
   ini = {
-    version = "0-unstable-2025-12-08";
+    version = "1.4.0-unstable-2025-12-08";
     url = "github:justinmk/tree-sitter-ini";
     rev = "e4018b5176132b4f3c5d6e61cea383f42288d0f5";
     hash = "sha256-8WCyIaApsLPOybe+cntF4ISyQKN41L2IRAATd9KmzL0=";
@@ -1183,7 +1175,7 @@
   };
 
   ink = {
-    version = "0-unstable-2025-02-05";
+    version = "0.1.1-unstable-2025-02-05";
     url = "github:rhizoome/tree-sitter-ink";
     rev = "3bafa20b888b97a505164fa9ee3812c331b2b809";
     hash = "sha256-i+e+eaiAzTx2n9A0mlQ1SStGTbcS4LQJfmK8uNpzNiI=";
@@ -1196,10 +1188,9 @@
   };
 
   inko = {
-    version = "0-unstable-2025-12-06";
+    version = "0.5.1";
     url = "github:inko-lang/tree-sitter-inko";
-    rev = "20e2842680dd0d47dd2ee976bc320e4399f65fe1";
-    hash = "sha256-qgB2s/ghmOGjJ+MH7p3ZQKa+RMxx58642Z9lYC1wlq4=";
+    hash = "sha256-bt/T6O/7of8r9DrA6DU8pM4vWlBCgWWzw89GZbDyJnw=";
     meta = {
       license = lib.licenses.mpl20;
       maintainers = with lib.maintainers; [
@@ -1360,7 +1351,7 @@
   };
 
   koto = {
-    version = "0-unstable-2025-11-17";
+    version = "0.16.0-unstable-2025-11-17";
     url = "github:koto-lang/tree-sitter-koto";
     rev = "f8b3f62c0eed185dca1559789e78759d4bee60e5";
     hash = "sha256-vv5HMDXMcSi91loIppsx/5Hu6jJ7/cedtTyahOBP780=";
@@ -1561,7 +1552,7 @@
   };
 
   matlab = {
-    version = "0-unstable-2025-11-22";
+    version = "1.3.0-unstable-2025-11-22";
     url = "github:acristoffers/tree-sitter-matlab";
     rev = "1bccabdbd420a9c3c3f96f36d7f9e65b3d9c88ef";
     hash = "sha256-V7GOXiR//JgxjTOxRi+PpfRGvunX4r3C0Bu1CrN+/K4=";
@@ -1669,7 +1660,7 @@
   };
 
   nim = {
-    version = "0-unstable-2025-07-29";
+    version = "0.6.2-unstable-2025-07-29";
     url = "github:alaviss/tree-sitter-nim";
     rev = "4ad352773688deb84a95eeaa9872acda5b466439";
     hash = "sha256-dinMmbD36o1QkcLk2mgycgHZ9sW5Mg6lfnxssynaj58=";
@@ -1736,7 +1727,7 @@
   };
 
   odin = {
-    version = "0-unstable-2025-01-12";
+    version = "1.3.0-unstable-2025-01-12";
     url = "github:tree-sitter-grammars/tree-sitter-odin";
     rev = "d2ca8efb4487e156a60d5bd6db2598b872629403";
     hash = "sha256-aPeaGERAP1Fav2QAjZy1zXciCuUTQYrsqXaSQsYG0oU=";
@@ -1775,7 +1766,7 @@
   };
 
   openscad = {
-    version = "0-unstable-2025-11-25";
+    version = "0.7.0-unstable-2025-11-25";
     url = "github:openscad/tree-sitter-openscad";
     rev = "09ed1478aa98a11df06367e91f2d310e334e39fb";
     hash = "sha256-tRBUGfcEdEnym1mrpPs7YdWvbBgeLQoZLgb47XtoGd8=";
@@ -1788,7 +1779,7 @@
   };
 
   org = {
-    version = "0-unstable-2023-06-19";
+    version = "1.3.1-unstable-2023-06-19";
     url = "github:milisims/tree-sitter-org";
     rev = "64cfbc213f5a83da17632c95382a5a0a2f3357c1";
     hash = "sha256-/03eZBbv23W5s/GbDgPgaJV5TyK+/lrWUVeINRS5wtA=";
@@ -1811,10 +1802,9 @@
   };
 
   pascal = {
-    version = "0-unstable-2025-05-17";
+    version = "0.10.2";
     url = "github:Isopod/tree-sitter-pascal";
-    rev = "5054931bcd022860dd5936864f981e359fb63aef";
-    hash = "sha256-+5HzlNL54/Wdr7b1vRwZzIU3Z8vqFP9FzmEO1qwxJrk=";
+    hash = "sha256-jqpY3g19YzX5T2rD4EFUAs594XrUdmk5DjkgGO6MC2g=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
@@ -1859,9 +1849,8 @@
   };
 
   pest = {
-    version = "0-unstable-2025-10-06";
+    version = "0.1.0";
     url = "github:pest-parser/tree-sitter-pest";
-    rev = "c19629a0c50e6ca2485c3b154b1dde841a08d169";
     hash = "sha256-S5qg/LLPlMmNtRTTi7vW8y/c+zcId7ADmMqIt0gqJBo=";
     meta = {
       license = lib.licenses.mit;
@@ -1902,7 +1891,7 @@
   };
 
   php-only = {
-    version = "0-unstable-2025-11-24";
+    version = "0.24.2-unstable-2025-11-24";
     url = "github:tree-sitter/tree-sitter-php";
     rev = "7d07b41ce2d442ca9a90ed85d0075eccc17ae315";
     hash = "sha256-XEKlsqC7HJ3mShmcwmfpezNP9DHE8f73f7/ru4MuxEo=";
@@ -1925,7 +1914,7 @@
   };
 
   pkl = {
-    version = "0-unstable-2025-12-12";
+    version = "0.20.0-unstable-2025-12-12";
     url = "github:apple/tree-sitter-pkl";
     rev = "ac58931956c000d3aeefbb55a81fc3c5bd6aecf0";
     hash = "sha256-R0p9ceNjd9xnikxaCjDFwN4HkfRr+4ezVSlXqLP/YuQ=";
@@ -1965,9 +1954,8 @@
   };
 
   ponylang = {
-    version = "0-unstable-2023-03-13";
+    version = "0.0.2";
     url = "github:mfelsche/tree-sitter-ponylang";
-    rev = "cc8a0ff12f4f9e56f8a0d997c55155b702938dfe";
     hash = "sha256-/Qyr6TPmYPVQuWUmkb/77k94DK7nzlAA3hjSjeF6MeI=";
     meta = {
       license = lib.licenses.mit;
@@ -1978,9 +1966,8 @@
   };
 
   powershell = {
-    version = "0-unstable-2025-12-08";
+    version = "0.25.10";
     url = "github:airbus-cert/tree-sitter-powershell";
-    rev = "7212f47716ced384ac012b2cc428fd9f52f7c5d4";
     hash = "sha256-xzDM1CdBY95XgLsEjqKWrwuIf/s6/2Q0XbxJRvOuL2o=";
     meta = {
       license = lib.licenses.mit;
@@ -2000,7 +1987,7 @@
   };
 
   prolog = {
-    version = "0-unstable-2025-03-23";
+    version = "3.0.2-unstable-2025-03-23";
     url = "codeberg:foxy/tree-sitter-prolog";
     rev = "d8d415f6a1cf80ca138524bcc395810b176d40fa";
     hash = "sha256-SEqqmkfV/wsr1ObcBN5My29RY9TWfxnQlsnEEIZyR18=";
@@ -2013,7 +2000,7 @@
   };
 
   properties = {
-    version = "0-unstable-2025-07-14";
+    version = "0.3.0-unstable-2025-07-14";
     url = "github:tree-sitter-grammars/tree-sitter-properties";
     rev = "6310671b24d4e04b803577b1c675d765cbd5773b";
     hash = "sha256-LRutvpXXVK7z+xrnLQVvLY+VRg8IB/VK572PNgvsQfc=";
@@ -2059,9 +2046,8 @@
   };
 
   purescript = {
-    version = "0-unstable-2025-06-17";
+    version = "0.3.0";
     url = "github:postsolar/tree-sitter-purescript";
-    rev = "f541f95ffd6852fbbe88636317c613285bc105af";
     hash = "sha256-tONS2Eai/eVDecn6ow4nN9F7++UjY6OAKezeCco8hYU=";
     meta = {
       license = lib.licenses.mit;
@@ -2183,7 +2169,7 @@
   };
 
   rescript = {
-    version = "0-unstable-2025-03-03";
+    version = "5.0.0-unstable-2025-03-03";
     url = "github:rescript-lang/tree-sitter-rescript";
     rev = "d2df8a285fff95de56a91d2f8152aeceb66f40ef";
     hash = "sha256-yNZrihl4BNvLu0Zqr4lSqvdZCeXU3KnCY7ZYC1U42R0=";
@@ -2206,10 +2192,9 @@
   };
 
   robot = {
-    version = "0-unstable-2025-05-01";
+    version = "1.1.2";
     url = "github:Hubro/tree-sitter-robot";
-    rev = "e34def7cb0d8a66a59ec5057fe17bb4e6b17b56a";
-    hash = "sha256-fTV45TQp2Z+ivh2YWphlJjyuBh0iMCpaNDyKoHrNAh0=";
+    hash = "sha256-M0Um0JYvxQDYC3kqIENCiEIdEPOPNa05/2idih/fWas=";
     meta = {
       license = lib.licenses.isc;
       maintainers = with lib.maintainers; [
@@ -2219,7 +2204,7 @@
   };
 
   ron = {
-    version = "0-unstable-2024-05-05";
+    version = "0.2.0-unstable-2024-05-05";
     url = "github:tree-sitter-grammars/tree-sitter-ron";
     rev = "78938553b93075e638035f624973083451b29055";
     hash = "sha256-Sp0g6AWKHNjyUmL5k3RIU+5KtfICfg3o/DH77XRRyI0=";
@@ -2300,7 +2285,7 @@
   };
 
   slang = {
-    version = "0-unstable-2025-09-01";
+    version = "0.3.1-unstable-2025-09-01";
     url = "github:tree-sitter-grammars/tree-sitter-slang";
     rev = "1dbcc4abc7b3cdd663eb03d93031167d6ed19f56";
     hash = "sha256-UsZpXEJwbKn5M9dqbAv5eJgsCdNbsllbFWtNnDPvtoE=";
@@ -2323,7 +2308,7 @@
   };
 
   smali = {
-    version = "0-unstable-2024-05-05";
+    version = "1.0.0-unstable-2024-05-05";
     url = "github:amaanq/tree-sitter-smali";
     rev = "fdfa6a1febc43c7467aa7e937b87b607956f2346";
     hash = "sha256-S0U6Xuntz16DrpYwSqMQu8Cu7UuD/JufHUxIHv826yw=";
@@ -2354,7 +2339,7 @@
   };
 
   snakemake = {
-    version = "0-unstable-2025-09-18";
+    version = "2.0.0-unstable-2025-09-18";
     url = "github:osthomas/tree-sitter-snakemake";
     rev = "68010430c3e51c0e84c1ce21c6551df0e2469f51";
     hash = "sha256-jcMNh+pHjYEvTdShp3o6UlgXRM2AuZMp4KE0uXfNMqY=";
@@ -2376,9 +2361,8 @@
   };
 
   sourcepawn = {
-    version = "0-unstable-2025-06-13";
+    version = "0.7.8";
     url = "github:nilshelmig/tree-sitter-sourcepawn";
-    rev = "5a8fdd446b516c81e218245c12129c6ad4bccfa2";
     hash = "sha256-TfLCG2Ro3QnGStyCNqHwO54HQMR2fEOV6FjBv+0LjJ0=";
     meta = {
       license = lib.licenses.mit;
@@ -2487,7 +2471,7 @@
   };
 
   sway = {
-    version = "0-unstable-2025-09-02";
+    version = "1.0.0-unstable-2025-09-02";
     url = "github:FuelLabs/tree-sitter-sway";
     rev = "9b7845ce06ecb38b040c3940970b4fd0adc331d1";
     hash = "sha256-+BRw4OFQb7FljdKCj5mruK0L9wsZ+1UDTykVLS9wjoY=";
@@ -2512,10 +2496,9 @@
   };
 
   t32 = {
-    version = "0-unstable-2025-12-19";
+    version = "7.2.2";
     url = "github:xasc/tree-sitter-t32";
-    rev = "5b5e4336731bda5ea2e6b78b6a2d9e7a89032b75";
-    hash = "sha256-dAbjM+wlKtJ3cY3zdRgsdsjJ0ZYDZxTL0mcunqqNbvw=";
+    hash = "sha256-BUao6oveuWWPn2jDUWAjzoi9YMsDEA5B+hKJHvCUtD0=";
     meta = {
       maintainers = with lib.maintainers; [
         aciceri
@@ -2537,7 +2520,7 @@
   };
 
   tact = {
-    version = "0-unstable-2025-05-01";
+    version = "1.6.0-unstable-2025-05-01";
     url = "github:tact-lang/tree-sitter-tact";
     rev = "a6267c2091ed432c248780cec9f8d42c8766d9ad";
     hash = "sha256-2AUN/VYor3K0hkneLYa6+LjE+V8EJogFqBTgdfvOiKM=";
@@ -2585,9 +2568,8 @@
   };
 
   teal = {
-    version = "0-unstable-2025-05-14";
+    version = "0.1.0";
     url = "github:euclidianAce/tree-sitter-teal";
-    rev = "05d276e737055e6f77a21335b7573c9d3c091e2f";
     hash = "sha256-JDqWr895Ob1Jn3Kf44xbkMJqyna0AiMBU5xJpA6ZP7w=";
     meta = {
       license = lib.licenses.mit;
@@ -2630,7 +2612,7 @@
   };
 
   thrift = {
-    version = "0-unstable-2024-04-20";
+    version = "0.5.0-unstable-2024-04-20";
     url = "github:tree-sitter-grammars/tree-sitter-thrift";
     rev = "68fd0d80943a828d9e6f49c58a74be1e9ca142cf";
     hash = "sha256-owZbs8ttjKrqTA8fQ/NmBGyIUUItSUvvW4hRv0NPV8Y=";
@@ -2849,7 +2831,7 @@
   };
 
   vhdl = {
-    version = "0-unstable-2025-12-18";
+    version = "1.3.1-unstable-2025-12-18";
     url = "github:jpt13653903/tree-sitter-vhdl";
     rev = "7ae08deb5d1641aa57111342218ca1e1b3a5d539";
     hash = "sha256-IJ6Gqq+3YJlL4n4cjtCLUCZKpLVJQa81nQrLsJBCccs=";
@@ -2999,10 +2981,9 @@
     };
   };
 
-  xit = {
-    version = "0-unstable-2024-03-16";
-    url = "github:synaptiko/tree-sitter-xit";
-    rev = "a4fad351bfa5efdcb379b40c36671413fbe9caac";
+  xit = rec {
+    version = "0.2";
+    url = "github:synaptiko/tree-sitter-xit?ref=${version}";
     hash = "sha256-wTr7YyGnz/dWfA5oecRqxeR8Unoob6isGnQg4/iu+MI=";
     meta = {
       license = lib.licenses.mit;
@@ -3071,7 +3052,7 @@
   };
 
   yuck = {
-    version = "0-unstable-2024-05-05";
+    version = "0.0.2-unstable-2024-05-05";
     url = "github:Philipp-M/tree-sitter-yuck";
     rev = "e877f6ade4b77d5ef8787075141053631ba12318";
     hash = "sha256-l8c1/7q8S78jGyl+VAVVgs8wq58PrrjycyJfWXsCgAI=";

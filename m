From: "Cris Nguyen" <camnm.youthplus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add CrisAutomata
Date: Sat, 22 Aug 2026 19:57:12 +0000
Message-ID: <555489.patch.409ce731592d@nixpkgs.nixlore.dev>
In-Reply-To: <555489@nixpkgs.nixlore.dev>
References: <555489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555489/commits/409ce731592dad96f898a8411ef739a813e0aabf
X-GitHub-Login: CrisAutomata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 173 +++-----------------------------
 1 file changed, 13 insertions(+), 160 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 29055c774f38..7bdf38e6fb5e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -891,12 +891,6 @@
     githubId = 6055037;
     name = "Alexander Hirner";
   };
-  AhmedAmr = {
-    email = "ahmedamr24680@gmail.com";
-    github = "AhmedAmrNabil";
-    githubId = 43810060;
-    name = "Ahmed Amr";
-  };
   ahoneybun = {
     email = "aaronhoneycutt@proton.me";
     github = "ahoneybun";
@@ -4885,12 +4879,6 @@
     githubId = 543423;
     name = "Alex Wied";
   };
-  ceridwen15 = {
-    email = "me@cdwn.gay";
-    github = "NonsensicalNickname";
-    githubId = 118519066;
-    name = "Ceridwen Weaving";
-  };
   cfouche = {
     email = "chaddai.fouche@gmail.com";
     github = "Chaddai";
@@ -5194,11 +5182,6 @@
     githubId = 1103294;
     name = "Christopher Rosset";
   };
-  christo-auer = {
-    name = "Christopher Auer";
-    github = "christo-auer";
-    githubId = 15138131;
-  };
   christoph-heiss = {
     email = "christoph@c8h4.io";
     github = "christoph-heiss";
@@ -5623,12 +5606,6 @@
     githubId = 327028;
     name = "Cole Mickens";
   };
-  colepearson27 = {
-    name = "Cole Pearson";
-    email = "colepearson27@gmail.com";
-    github = "colepearson27";
-    githubId = 113060096;
-  };
   colescott = {
     email = "colescottsf@gmail.com";
     github = "colescott";
@@ -5913,6 +5890,12 @@
     githubId = 1222362;
     name = "Matías Lang";
   };
+  crisautomata = {
+    email = "camnm.youthplus@gmail.com";
+    github = "CrisAutomata";
+    githubId = 132472609;
+    name = "Nguyen (Cris) Manh Cam";
+  };
   criyle = {
     email = "i+nixos@goj.ac";
     name = "Yang Gao";
@@ -7799,8 +7782,7 @@
     matrix = "@dvdznf:gitter.im";
   };
   dvn0 = {
-    email = "devan@informatics.coop";
-    keys = [ { fingerprint = "E0F4 87C6 6298 7353 A7D0 E997 8203 BD5C 41D8 29DF"; } ];
+    email = "git@dvn.me";
     github = "dvn0";
     githubId = 10859387;
     name = "Devan Carpenter";
@@ -8029,12 +8011,6 @@
     githubId = 63352906;
     keys = [ { fingerprint = "922F CA48 5FDB 20B1 ED1B  A61F 284D 11D3 33C4 D21B"; } ];
   };
-  edgarpost = {
-    name = "Edgar Post-Buijs";
-    email = "github@edgarpost.com";
-    github = "EdgarPost";
-    githubId = 488221;
-  };
   edlimerkaj = {
     name = "Edli Merkaj";
     email = "edli.merkaj@identinet.io";
@@ -8726,11 +8702,6 @@
       { fingerprint = "2E51 F618 39D1 FA94 7A73  00C2 34C0 4305 D581 DBFE"; }
     ];
   };
-  ethanthoma = {
-    name = "Ethan Thoma";
-    github = "ethanthoma";
-    githubId = 4424467;
-  };
   ethindp = {
     name = "Ethin Probst";
     email = "harlydavidsen@gmail.com";
@@ -8827,12 +8798,6 @@
     githubId = 330292;
     name = "Evan Richter";
   };
-  evanwporter = {
-    email = "evanwporter@gmail.com";
-    github = "evanwporter";
-    githubId = 115374841;
-    name = "Evan Porter";
-  };
   evax = {
     email = "nixos@evax.fr";
     github = "evax";
@@ -10155,11 +10120,6 @@
     name = "Kirill Samoylenkov";
     keys = [ { fingerprint = "955B 97C5 78A3 DF03 D818  25EB 8E40 5DD2 CF84 CCE0"; } ];
   };
-  gefla = {
-    name = "Gerd Flaig";
-    github = "gefla";
-    githubId = 56790;
-  };
   genga898 = {
     email = "genga898@gmail.com";
     github = "genga898";
@@ -10206,12 +10166,7 @@
     github = "gepbird";
     githubId = 29818440;
     name = "Gutyina Gergő";
-    matrix = "@gepbird:matrix.org";
     keys = [
-      { fingerprint = "hEzYpII9pUMfbhhr1LbUaLoGKGKX7UJQ1i9QU5SIssQ"; }
-      { fingerprint = "MnieeyZ1Y02OB4PMrkM5xrk3ZXq3XTahcSocDyqzmFg"; }
-      { fingerprint = "YfsHXlTvwc3HmLzQPi4g9nn4bKCj/mV/xgg9dxxxdnU"; }
-      { fingerprint = "2NGbD6uF4OYtqjaYvN4foZFooT7XTAHODUaNxGVuJdk"; }
       { fingerprint = "RoAfvqa6w1l8Vdm3W60TDXurYwJ6h03VEGD+wDNGEwc"; }
       { fingerprint = "MP2UpIRtJpbFFqyucP431H/FPCfn58UhEUTro4lXtRs"; }
     ];
@@ -10436,12 +10391,6 @@
     github = "gkleen";
     githubId = 20089782;
   };
-  gl1tchxd = {
-    name = "Felix Buchsteiner";
-    github = "gl1tchxd-git";
-    githubId = 92686452;
-    email = "contact@gl1tchxd.at";
-  };
   gleber = {
     email = "gleber.p@gmail.com";
     github = "gleber";
@@ -12549,13 +12498,6 @@
     githubId = 7558482;
     name = "Jack Gerrits";
   };
-  jackoe = {
-    name = "Jack Wines";
-    email = "nixos@winesj.com";
-    github = "jackoe";
-    githubId = 3060163;
-    matrix = "@noiobeforebedtime:winesj.com";
-  };
   jackr = {
     name = "Jack Rosenberg";
     email = "nixos@jackr.eu";
@@ -13675,12 +13617,6 @@
     githubId = 32305209;
     name = "John Children";
   };
-  johnhamelink = {
-    email = "me@johnhame.link";
-    github = "johnhamelink";
-    githubId = 101739;
-    name = "John Hamelink";
-  };
   johnjohnstone = {
     email = "jjohnstone@riseup.net";
     github = "johnjohnstone";
@@ -17029,13 +16965,6 @@
       }
     ];
   };
-  lunkentuss = {
-    email = "peter.hansson17@gmail.com";
-    matrix = "@lunkentuss:matrix.org";
-    github = "lunkentuss";
-    githubId = 9850798;
-    name = "Peter Hansson";
-  };
   LunNova = {
     email = "nixpkgs-maintainer@lunnova.dev";
     github = "LunNova";
@@ -17782,11 +17711,6 @@
     githubId = 29855073;
     name = "Michael Colicchia";
   };
-  Masrepus = {
-    github = "Masrepus";
-    githubId = 6538121;
-    name = "Samuel Hopstock";
-  };
   masrlinu = {
     github = "masrlinu";
     githubId = 5259918;
@@ -18983,12 +18907,6 @@
     githubId = 54669781;
     keys = [ { fingerprint = "293B 93D8 A471 059F 85D7  16A6 5BA9 2099 D9BE 2DAA"; } ];
   };
-  mishushakov = {
-    email = "mish@e2b.dev";
-    github = "mishushakov";
-    githubId = 10400064;
-    name = "Mish Ushakov";
-  };
   misilelab = {
     name = "misilelab";
     email = "misileminecord@gmail.com";
@@ -19150,12 +19068,6 @@
     githubId = 104795;
     name = "Marek Mahut";
   };
-  mmclinton = {
-    email = "nixpkg.concur071@simplelogin.com";
-    github = "mmclinton";
-    githubId = 96266047;
-    name = "Miller Clinton";
-  };
   mmesch = {
     github = "MMesch";
     githubId = 2597803;
@@ -19361,13 +19273,6 @@
     matrix = "@motiejus:jakstys.lt";
     name = "Motiejus Jakštys";
   };
-  Mowerick = {
-    email = "oliverhagenauer@gmail.com";
-    github = "Mowerick";
-    githubId = 102822250;
-    keys = [ { fingerprint = "6472 901A F0E7 F983 4893  042F 5F76 361C 2EF9 C95F"; } ];
-    name = "Oliver Hagenauer";
-  };
   mpcsh = {
     email = "m@mpc.sh";
     github = "mpcsh";
@@ -19478,12 +19383,6 @@
     githubId = 15896005;
     name = "Vladyslav Burzakovskyy";
   };
-  mroboff = {
-    email = "mark.roboff@bluecircuit.ai";
-    github = "mroboff";
-    githubId = 81203001;
-    name = "Mark Roboff";
-  };
   mrsmoer = {
     email = "mrsmoer@protonmail.com";
     github = "MrSmoer";
@@ -20661,12 +20560,6 @@
     githubId = 70602908;
     github = "nikolaizombie1";
   };
-  nikp123 = {
-    name = "nikp123";
-    email = "nikp123@e.email";
-    github = "nikp123";
-    githubId = 4696350;
-  };
   nikstur = {
     email = "nikstur@outlook.com";
     name = "nikstur";
@@ -21935,12 +21828,6 @@
     githubId = 4908217;
     name = "Paho Lurie-Gregg";
   };
-  paige = {
-    email = "paigely@tuta.io";
-    github = "ssalggnikool";
-    githubId = 235818692;
-    name = "paige";
-  };
   pakhfn = {
     email = "pakhfn@gmail.com";
     github = "pakhfn";
@@ -23698,13 +23585,6 @@
     github = "rachalaraj";
     githubId = 124191100;
   };
-  rachitvrma = {
-    name = "Rachit Kumar Verma";
-    email = "rachitverma1122+nixpkgs@gmail.com";
-    matrix = "@rachitvrma:matrix.org";
-    github = "rachitvrma";
-    githubId = 155641117;
-  };
   RadxaYuntian = {
     # This is the work account for @MakiseKurisu
     name = "ZHANG Yuntian";
@@ -27417,18 +27297,18 @@
     name = "Steven Allen";
     keys = [ { fingerprint = "327B 20CE 21EA 68CF A774  8675 7C92 3221 5899 410C"; } ];
   };
+  steeleduncan = {
+    email = "steeleduncan@hotmail.com";
+    github = "steeleduncan";
+    githubId = 866573;
+    name = "Duncan Steele";
+  };
   steell = {
     email = "steve@steellworks.com";
     github = "Steell";
     githubId = 1699155;
     name = "Steve Elliott";
   };
-  stefanboca = {
-    email = "stefan.r.boca@gmail.com";
-    github = "stefanboca";
-    githubId = 45266795;
-    name = "Stefan Boca";
-  };
   stefanfehrenbach = {
     email = "stefan.fehrenbach@gmail.com";
     github = "fehrenbach";
@@ -27547,12 +27427,6 @@
     githubId = 4340859;
     name = "Stian Lågstad";
   };
-  stig = {
-    email = "stig@circleci.com";
-    github = "stig";
-    githubId = 45407;
-    name = "Stig Brautaset";
-  };
   StijnDW = {
     email = "nixdev@rinsa.eu";
     github = "Stekke";
@@ -29340,11 +29214,6 @@
     githubId = 47905926;
     name = "toyboot4e";
   };
-  tpansino = {
-    name = "Tom Pansino";
-    github = "tpansino";
-    githubId = 2768420;
-  };
   tphanir = {
     github = "tphanir";
     name = "phani";
@@ -29756,11 +29625,6 @@
     githubId = 12422133;
     name = "Chromo-residuum-opec";
   };
-  ui-1 = {
-    name = "ui-1";
-    github = "ui-1";
-    githubId = 134524800;
-  };
   uku3lig = {
     name = "uku";
     email = "hi@uku.moe";
@@ -32074,12 +31938,6 @@
     githubId = 3449926;
     name = "David Costa";
   };
-  ZariTen = {
-    email = "ZaritenProt@proton.me";
-    github = "ZariTen";
-    githubId = 48529745;
-    name = "ZariTen";
-  };
   zatm8 = {
     email = "maxis1191@gmail.com";
     github = "mourogurt";
@@ -32178,11 +32036,6 @@
     githubId = 39456023;
     name = "Mike Yim";
   };
-  zeusec = {
-    name = "Cole";
-    github = "zeusec";
-    githubId = 65095161;
-  };
   zevisert = {
     email = "dev@zevisert.ca";
     github = "zevisert";

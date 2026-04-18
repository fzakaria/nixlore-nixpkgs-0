From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] google-fonts: 0-unstable-2026-03-13 -> 0-unstable-2026-09-23
Date: Sat, 18 Apr 2026 10:27:24 +0000
Message-ID: <511127.patch.23856a71509f@nixpkgs.nixlore.dev>
In-Reply-To: <511127@nixpkgs.nixlore.dev>
References: <511127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511127/commits/23856a71509fe9bfd6c91d14ce97a5649bed50de
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-fonts-full/fonts.json  | 288 ++++++++++++++++--
 pkgs/by-name/go/google-fonts-full/package.nix |   6 +-
 2 files changed, 263 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/go/google-fonts-full/fonts.json b/pkgs/by-name/go/google-fonts-full/fonts.json
index b33851369cfb..d87a478b6d2b 100644
--- a/pkgs/by-name/go/google-fonts-full/fonts.json
+++ b/pkgs/by-name/go/google-fonts-full/fonts.json
@@ -81,7 +81,7 @@
   },
   {
     "name": "Acme",
-    "designer": "Juan Pablo del Peral, Huerta Tipográfica",
+    "designer": "Juan Pablo del Peral, HT Fonts",
     "minisite": "",
     "category": "SANS_SERIF",
     "license": "OFL",
@@ -207,6 +207,14 @@
     "license": "OFL",
     "path": "ofl/akshar"
   },
+  {
+    "name": "Akt",
+    "designer": "Dmitry Grenev",
+    "minisite": "",
+    "category": "SANS_SERIF",
+    "license": "OFL",
+    "path": "ofl/akt"
+  },
   {
     "name": "Aladin",
     "designer": "Sudtipos",
@@ -217,7 +225,7 @@
   },
   {
     "name": "Alan Sans",
-    "designer": "Raphaël Ronot",
+    "designer": "Raphaël Ronot, Samar Zureik",
     "minisite": "https://typeface.alan.com",
     "category": "SANS_SERIF",
     "license": "OFL",
@@ -265,15 +273,15 @@
   },
   {
     "name": "Alegreya",
-    "designer": "Juan Pablo del Peral, Huerta Tipográfica",
-    "minisite": "https://huertatipografica.com/en/fonts/alegreya-ht-pro",
+    "designer": "Juan Pablo del Peral, HT Fonts",
+    "minisite": "https://htfonts.com/en/fonts/alegreya",
     "category": "SERIF",
     "license": "OFL",
     "path": "ofl/alegreya"
   },
   {
     "name": "Alegreya SC",
-    "designer": "Juan Pablo del Peral, Huerta Tipográfica",
+    "designer": "Juan Pablo del Peral, HT Fonts",
     "minisite": "",
     "category": "SERIF",
     "license": "OFL",
@@ -281,16 +289,16 @@
   },
   {
     "name": "Alegreya Sans",
-    "designer": "Juan Pablo del Peral, Huerta Tipográfica",
-    "minisite": "https://huertatipografica.com/en/fonts/alegreya-sans-ht",
+    "designer": "Juan Pablo del Peral, HT Fonts",
+    "minisite": "https://htfonts.com/en/fonts/alegreya-sans",
     "category": "SANS_SERIF",
     "license": "OFL",
     "path": "ofl/alegreyasans"
   },
   {
     "name": "Alegreya Sans SC",
-    "designer": "Juan Pablo del Peral, Huerta Tipográfica",
-    "minisite": "https://huertatipografica.com/en/fonts/alegreya-sans-ht",
+    "designer": "Juan Pablo del Peral, HT Fonts",
+    "minisite": "https://htfonts.com/en/fonts/alegreya-sans",
     "category": "SANS_SERIF",
     "license": "OFL",
     "path": "ofl/alegreyasanssc"
@@ -335,6 +343,14 @@
     "license": "OFL",
     "path": "ofl/alice"
   },
+  {
+    "name": "Alien Block",
+    "designer": "Kensuke Uchida",
+    "minisite": "",
+    "category": "DISPLAY",
+    "license": "OFL",
+    "path": "ofl/alienblock"
+  },
   {
     "name": "Alike",
     "designer": "Sveta Sebyakina, Cyreal",
@@ -601,8 +617,8 @@
   },
   {
     "name": "Andada Pro",
-    "designer": "Huerta Tipográfica, Carolina Giovagnoli",
-    "minisite": "https://huertatipografica.com/en/fonts/andada-ht-pro",
+    "designer": "HT Fonts, Carolina Giovagnoli",
+    "minisite": "https://htfonts.com/en/fonts/andada",
     "category": "SERIF",
     "license": "OFL",
     "path": "ofl/andadapro"
@@ -810,7 +826,7 @@
   {
     "name": "Arapey",
     "designer": "Eduardo Tunni",
-    "minisite": "",
+    "minisite": "https://etunni.github.io/Arapey-Minisite",
     "category": "SERIF",
     "license": "OFL",
     "path": "ofl/arapey"
@@ -900,8 +916,8 @@
     "designer": "Steve Matteson",
     "minisite": "",
     "category": "SANS_SERIF",
-    "license": "APACHE2",
-    "path": "apache/arimo"
+    "license": "OFL",
+    "path": "ofl/arimo"
   },
   {
     "name": "Arizonia",
@@ -975,6 +991,14 @@
     "license": "OFL",
     "path": "ofl/asapcondensed"
   },
+  {
+    "name": "Asap Sharp",
+    "designer": "Omnibus-Type",
+    "minisite": "",
+    "category": "SANS_SERIF",
+    "license": "OFL",
+    "path": "ofl/asapsharp"
+  },
   {
     "name": "Asar",
     "designer": "Sorkin Type",
@@ -1231,6 +1255,14 @@
     "license": "OFL",
     "path": "ofl/bizudpmincho"
   },
+  {
+    "name": "BJCree",
+    "designer": "SIL International",
+    "minisite": "",
+    "category": "SERIF",
+    "license": "OFL",
+    "path": "ofl/bjcree"
+  },
   {
     "name": "Babylonica",
     "designer": "Robert Leuschke",
@@ -2367,6 +2399,14 @@
     "license": "OFL",
     "path": "ofl/bytesized"
   },
+  {
+    "name": "Caacupe One",
+    "designer": "Magdalena Alonso Rebollo",
+    "minisite": "",
+    "category": "DISPLAY",
+    "license": "OFL",
+    "path": "ofl/caacupeone"
+  },
   {
     "name": "Cabin",
     "designer": "Impallari Type, Rodrigo Fuenzalida",
@@ -2441,7 +2481,7 @@
   },
   {
     "name": "Caladea",
-    "designer": "Andrés Torresi, Carolina Giovagnoli",
+    "designer": "HT Fonts, Carolina Giovagnoli, Andrés Torresi",
     "minisite": "",
     "category": "SERIF",
     "license": "OFL",
@@ -2473,8 +2513,8 @@
   },
   {
     "name": "Cambo",
-    "designer": "Huerta Tipográfica",
-    "minisite": "https://huertatipografica.com/en/fonts/cambo-ht",
+    "designer": "HT Fonts, Carolina Giovagnoli, Andres Torresi",
+    "minisite": "https://htfonts.com/en/fonts/cambo",
     "category": "SERIF",
     "license": "OFL",
     "path": "ofl/cambo"
@@ -2911,6 +2951,14 @@
     "license": "OFL",
     "path": "ofl/cinzeldecorative"
   },
+  {
+    "name": "Clarity City",
+    "designer": "VMware, Chris Simpson",
+    "minisite": "",
+    "category": "SANS_SERIF",
+    "license": "OFL",
+    "path": "ofl/claritycity"
+  },
   {
     "name": "Clicker Script",
     "designer": "Astigmatic",
@@ -3188,8 +3236,8 @@
     "designer": "Steve Matteson",
     "minisite": "",
     "category": "MONOSPACE",
-    "license": "APACHE2",
-    "path": "apache/cousine"
+    "license": "OFL",
+    "path": "ofl/cousine"
   },
   {
     "name": "Coustard",
@@ -3991,6 +4039,14 @@
     "license": "OFL",
     "path": "ofl/esteban"
   },
+  {
+    "name": "Estedad",
+    "designer": "Amin Abedi, Fontamin",
+    "minisite": "",
+    "category": "SANS_SERIF",
+    "license": "OFL",
+    "path": "ofl/estedad"
+  },
   {
     "name": "Estonia",
     "designer": "Robert Leuschke",
@@ -4215,6 +4271,22 @@
     "license": "OFL",
     "path": "ofl/finlandica"
   },
+  {
+    "name": "Finlandica Headline",
+    "designer": "Helsinki Type Studio, Niklas Ekholm, Juho Hiilivirta, Jaakko Suomalainen",
+    "minisite": "",
+    "category": "SANS_SERIF",
+    "license": "OFL",
+    "path": "ofl/finlandicaheadline"
+  },
+  {
+    "name": "Finlandica Text",
+    "designer": "Helsinki Type Studio, Niklas Ekholm, Juho Hiilivirta, Jaakko Suomalainen",
+    "minisite": "",
+    "category": "SANS_SERIF",
+    "license": "OFL",
+    "path": "ofl/finlandicatext"
+  },
   {
     "name": "Fira Code",
     "designer": "The Mozilla Foundation, Telefonica S.A., Nikita Prokopov",
@@ -4639,6 +4711,14 @@
     "license": "OFL",
     "path": "ofl/geistmono"
   },
+  {
+    "name": "Geist Pixel",
+    "designer": "Andrés Briganti, Evil Rabbit, Guillermo Rauch",
+    "minisite": "https://vercel.com/font",
+    "category": "DISPLAY",
+    "license": "OFL",
+    "path": "ofl/geistpixel"
+  },
   {
     "name": "Gelasio",
     "designer": "Eben Sorkin",
@@ -4703,6 +4783,14 @@
     "license": "OFL",
     "path": "ofl/geom"
   },
+  {
+    "name": "Geomini",
+    "designer": "FontBob",
+    "minisite": "https://fontbob.com/geomini",
+    "category": "SANS_SERIF",
+    "license": "OFL",
+    "path": "ofl/geomini"
+  },
   {
     "name": "Georama",
     "designer": "Production Type",
@@ -4841,7 +4929,7 @@
   },
   {
     "name": "Gochi Hand",
-    "designer": "Huerta Tipográfica",
+    "designer": "HT Fonts",
     "minisite": "",
     "category": "HANDWRITING",
     "license": "OFL",
@@ -4863,6 +4951,14 @@
     "license": "OFL",
     "path": "ofl/golostext"
   },
+  {
+    "name": "Google Sans",
+    "designer": "Google",
+    "minisite": "",
+    "category": "SANS_SERIF",
+    "license": "OFL",
+    "path": "ofl/googlesans"
+  },
   {
     "name": "Google Sans Code",
     "designer": "Google, Universal Thirst",
@@ -4871,6 +4967,14 @@
     "license": "OFL",
     "path": "ofl/googlesanscode"
   },
+  {
+    "name": "Google Sans Flex",
+    "designer": "Google",
+    "minisite": "",
+    "category": "SANS_SERIF",
+    "license": "OFL",
+    "path": "ofl/googlesansflex"
+  },
   {
     "name": "Gorditas",
     "designer": "Gustavo Dipre",
@@ -5287,6 +5391,14 @@
     "license": "OFL",
     "path": "ofl/himelody"
   },
+  {
+    "name": "Hibur Mono",
+    "designer": "TypeHabesha, Behailu Berento",
+    "minisite": "",
+    "category": "MONOSPACE",
+    "license": "OFL",
+    "path": "ofl/hiburmono"
+  },
   {
     "name": "Hina Mincho",
     "designer": "Satsuyako",
@@ -5823,6 +5935,14 @@
     "license": "OFL",
     "path": "ofl/islandmoments"
   },
+  {
+    "name": "Isometra",
+    "designer": "Ben Dunkle",
+    "minisite": "",
+    "category": "SERIF",
+    "license": "OFL",
+    "path": "ofl/isometra"
+  },
   {
     "name": "Istok Web",
     "designer": "Andrey V. Panov",
@@ -6575,6 +6695,14 @@
     "license": "OFL",
     "path": "ofl/kreon"
   },
+  {
+    "name": "Kripa",
+    "designer": "Kedar Gadge",
+    "minisite": "",
+    "category": "SANS_SERIF",
+    "license": "OFL",
+    "path": "ofl/kripa"
+  },
   {
     "name": "Kristi",
     "designer": "Birgit Pulk",
@@ -6649,7 +6777,7 @@
   },
   {
     "name": "LINE Seed JP",
-    "designer": "LY Corporation, Fontrix, Fontworks",
+    "designer": "LY Corporation, RixFont, Fontworks",
     "minisite": "",
     "category": "SANS_SERIF",
     "license": "OFL",
@@ -7015,6 +7143,14 @@
     "license": "OFL",
     "path": "ofl/librebodoni"
   },
+  {
+    "name": "Libre Caslon Condensed",
+    "designer": "Pablo Impallari, Rodrigo Fuenzalida, Ertekin Erdin",
+    "minisite": "",
+    "category": "SERIF",
+    "license": "OFL",
+    "path": "ofl/librecasloncondensed"
+  },
   {
     "name": "Libre Caslon Display",
     "designer": "Impallari Type",
@@ -7367,6 +7503,14 @@
     "license": "OFL",
     "path": "ofl/mplusrounded1c"
   },
+  {
+    "name": "M PLUS U",
+    "designer": "Coji Morishita",
+    "minisite": "",
+    "category": "SANS_SERIF",
+    "license": "OFL",
+    "path": "ofl/mplusu"
+  },
   {
     "name": "Ma Shan Zheng",
     "designer": "Ma ShanZheng",
@@ -8111,6 +8255,14 @@
     "license": "OFL",
     "path": "ofl/montecarlo"
   },
+  {
+    "name": "Montenegrin Gothic One",
+    "designer": "Žarko Banović",
+    "minisite": "",
+    "category": "SERIF",
+    "license": "OFL",
+    "path": "ofl/montenegringothicone"
+  },
   {
     "name": "Montez",
     "designer": "Astigmatic",
@@ -8479,6 +8631,14 @@
     "license": "OFL",
     "path": "ofl/neuton"
   },
+  {
+    "name": "Nevermind",
+    "designer": "lan",
+    "minisite": "",
+    "category": "SANS_SERIF",
+    "license": "OFL",
+    "path": "ofl/nevermind"
+  },
   {
     "name": "New Amsterdam",
     "designer": "Vladimir Nikolic",
@@ -11113,8 +11273,8 @@
   },
   {
     "name": "Piazzolla",
-    "designer": "Juan Pablo del Peral, Huerta Tipográfica",
-    "minisite": "https://piazzolla.huertatipografica.com/",
+    "designer": "Juan Pablo del Peral, HT Fonts",
+    "minisite": "https://piazzolla.htfonts.com/",
     "category": "SERIF",
     "license": "OFL",
     "path": "ofl/piazzolla"
@@ -12079,6 +12239,14 @@
     "license": "OFL",
     "path": "ofl/playwritezaguides"
   },
+  {
+    "name": "Pliant",
+    "designer": "Non Foundry, Jona Saucedo",
+    "minisite": "",
+    "category": "SANS_SERIF",
+    "license": "OFL",
+    "path": "ofl/pliant"
+  },
   {
     "name": "Plus Jakarta Sans",
     "designer": "Tokotype",
@@ -12860,7 +13028,7 @@
     "designer": "Christian Robertson",
     "minisite": "",
     "category": "MONOSPACE",
-    "license": "APACHE2",
+    "license": "OFL",
     "path": "ofl/robotomono"
   },
   {
@@ -13383,6 +13551,14 @@
     "license": "OFL",
     "path": "ofl/sairasemicondensed"
   },
+  {
+    "name": "Saira Stencil",
+    "designer": "Hector Gatti, Omnibus-Type",
+    "minisite": "",
+    "category": "DISPLAY",
+    "license": "OFL",
+    "path": "ofl/sairastencil"
+  },
   {
     "name": "Saira Stencil One",
     "designer": "Hector Gatti, Omnibus-Type",
@@ -13465,7 +13641,7 @@
   },
   {
     "name": "Sarala",
-    "designer": "Andres Torresi",
+    "designer": "HT Fonts, Andres Torresi",
     "minisite": "",
     "category": "SANS_SERIF",
     "license": "OFL",
@@ -13575,6 +13751,14 @@
     "license": "OFL",
     "path": "ofl/scopeone"
   },
+  {
+    "name": "Scoutie Sans",
+    "designer": "Tyler Finck",
+    "minisite": "",
+    "category": "SANS_SERIF",
+    "license": "OFL",
+    "path": "ofl/scoutiesans"
+  },
   {
     "name": "Seaweed Script",
     "designer": "Neapolitan",
@@ -14439,6 +14623,14 @@
     "license": "OFL",
     "path": "ofl/strait"
   },
+  {
+    "name": "Strichpunkt Sans",
+    "designer": "René Bieder",
+    "minisite": "",
+    "category": "SANS_SERIF",
+    "license": "OFL",
+    "path": "ofl/strichpunktsans"
+  },
   {
     "name": "Strong",
     "designer": "Gaslight",
@@ -14705,7 +14897,7 @@
   },
   {
     "name": "Telex",
-    "designer": "Huerta Tipográfica",
+    "designer": "HT Fonts, Andres Torresi",
     "minisite": "",
     "category": "SANS_SERIF",
     "license": "OFL",
@@ -14836,8 +15028,8 @@
     "designer": "Steve Matteson",
     "minisite": "",
     "category": "SERIF",
-    "license": "APACHE2",
-    "path": "apache/tinos"
+    "license": "OFL",
+    "path": "ofl/tinos"
   },
   {
     "name": "Tiny5",
@@ -14847,6 +15039,14 @@
     "license": "OFL",
     "path": "ofl/tiny5"
   },
+  {
+    "name": "Tiny5 Duo",
+    "designer": "Stefan Schmidt",
+    "minisite": "",
+    "category": "DISPLAY",
+    "license": "OFL",
+    "path": "ofl/tiny5duo"
+  },
   {
     "name": "Tiro Bangla",
     "designer": "Tiro Typeworks, John Hudson, Fiona Ross, Neelakash Kshetrimayum",
@@ -15223,6 +15423,14 @@
     "license": "OFL",
     "path": "ofl/vt323"
   },
+  {
+    "name": "Valley Sans",
+    "designer": "Niklas Ekholm, Lari Mörö",
+    "minisite": "",
+    "category": "SANS_SERIF",
+    "license": "OFL",
+    "path": "ofl/valleysans"
+  },
   {
     "name": "Vampiro One",
     "designer": "Riccardo De Franceschi",
@@ -15575,6 +15783,14 @@
     "license": "OFL",
     "path": "ofl/xanhmono"
   },
+  {
+    "name": "Xmind",
+    "designer": "lan",
+    "minisite": "",
+    "category": "SANS_SERIF",
+    "license": "OFL",
+    "path": "ofl/xmind"
+  },
   {
     "name": "Yaldevi",
     "designer": "Mooniak",
@@ -15791,6 +16007,22 @@
     "license": "OFL",
     "path": "ofl/yuseimagic"
   },
+  {
+    "name": "Yuyu",
+    "designer": "Julia García López",
+    "minisite": "",
+    "category": "HANDWRITING",
+    "license": "OFL",
+    "path": "ofl/yuyu"
+  },
+  {
+    "name": "Yuyu Short",
+    "designer": "Julia García López",
+    "minisite": "",
+    "category": "HANDWRITING",
+    "license": "OFL",
+    "path": "ofl/yuyushort"
+  },
   {
     "name": "ZCOOL KuaiLe",
     "designer": "Liu Bingke, Yang Kang, Wu Shaojie",
diff --git a/pkgs/by-name/go/google-fonts-full/package.nix b/pkgs/by-name/go/google-fonts-full/package.nix
index a0e335f2be81..b0c7b1dd4474 100644
--- a/pkgs/by-name/go/google-fonts-full/package.nix
+++ b/pkgs/by-name/go/google-fonts-full/package.nix
@@ -16,13 +16,13 @@
 }:
 
 let
-  version = "0-unstable-2026-03-13";
+  version = "0-unstable-2026-09-23";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "fonts";
-    rev = "5174b3333331c966c38f4355d50b03ca1c1df2f9";
-    hash = "sha256-XvFlnyXCM69WscpY20EhKAaKYj1fs0eqmODZWx0NIPg=";
+    rev = "b5efa9c32e8f9b63005f5cdb1ad5527a77d2cd04";
+    hash = "sha256-QoP0yp6CxS8ImElzkHAI3R9C6d3+rLPnxCHQTRkrMiY=";
   };
 
   fontsInfo = lib.importJSON ./fonts.json;

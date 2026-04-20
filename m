From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: substitute pname for strings (pkgs/development/)
Date: Mon, 20 Apr 2026 18:45:24 +0000
Message-ID: <511828.patch.5cf5d05d4578@nixpkgs.nixlore.dev>
In-Reply-To: <511828@nixpkgs.nixlore.dev>
References: <511828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511828/commits/5cf5d05d4578fc233d4bf76613d22badf218c24b
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

repeat of #410679 for `pkgs/development/`, part of #346453
---
 pkgs/development/beam-modules/ex_doc/default.nix            | 2 +-
 pkgs/development/ocaml-modules/camlgpc/default.nix          | 2 +-
 pkgs/development/ocaml-modules/genspio/default.nix          | 4 ++--
 pkgs/development/ocaml-modules/httpaf/default.nix           | 2 +-
 .../development/ocaml-modules/integers_stubs_js/default.nix | 2 +-
 pkgs/development/ocaml-modules/lambdasoup/default.nix       | 2 +-
 pkgs/development/ocaml-modules/memprof-limits/default.nix   | 2 +-
 pkgs/development/ocaml-modules/memtrace/default.nix         | 4 ++--
 .../ocaml-modules/multipart-form-data/default.nix           | 2 +-
 pkgs/development/ocaml-modules/ocaml-monadic/default.nix    | 2 +-
 pkgs/development/ocaml-modules/ocaml-r/default.nix          | 2 +-
 pkgs/development/ocaml-modules/ocamline/default.nix         | 2 +-
 pkgs/development/ocaml-modules/ocolor/default.nix           | 2 +-
 pkgs/development/ocaml-modules/ocplib-simplex/default.nix   | 2 +-
 pkgs/development/ocaml-modules/piqi-ocaml/default.nix       | 4 ++--
 pkgs/development/ocaml-modules/piqi/default.nix             | 4 ++--
 pkgs/development/ocaml-modules/pprint/default.nix           | 2 +-
 pkgs/development/ocaml-modules/ppx_bap/default.nix          | 2 +-
 pkgs/development/ocaml-modules/ppx_derivers/default.nix     | 2 +-
 .../ocaml-modules/ppx_deriving_cmdliner/default.nix         | 2 +-
 pkgs/development/ocaml-modules/ppx_monad/default.nix        | 4 ++--
 pkgs/development/ocaml-modules/ppx_show/default.nix         | 4 ++--
 .../ocaml-modules/ppx_tools_versioned/default.nix           | 2 +-
 .../ocaml-modules/ppx_yojson_conv_lib/default.nix           | 2 +-
 pkgs/development/ocaml-modules/printbox/default.nix         | 2 +-
 pkgs/development/ocaml-modules/psmt2-frontend/default.nix   | 2 +-
 pkgs/development/ocaml-modules/pure-splitmix/default.nix    | 2 +-
 pkgs/development/ocaml-modules/qtest/default.nix            | 2 +-
 pkgs/development/ocaml-modules/resource-pooling/default.nix | 2 +-
 pkgs/development/ocaml-modules/tdigest/default.nix          | 4 ++--
 pkgs/development/ocaml-modules/tiny_httpd/default.nix       | 2 +-
 pkgs/development/ocaml-modules/tsdl-image/default.nix       | 2 +-
 pkgs/development/ocaml-modules/tsdl-mixer/default.nix       | 2 +-
 pkgs/development/ocaml-modules/tsdl-ttf/default.nix         | 2 +-
 pkgs/development/ocaml-modules/yuujinchou/default.nix       | 2 +-
 pkgs/development/ocaml-modules/zed/default.nix              | 2 +-
 pkgs/development/octave-modules/octclip/default.nix         | 2 +-
 pkgs/development/tools/ocaml/cppo/default.nix               | 6 +++---
 pkgs/development/tools/ocaml/obelisk/default.nix            | 2 +-
 .../tools/ocaml/ocaml-recovery-parser/default.nix           | 2 +-
 40 files changed, 49 insertions(+), 49 deletions(-)

diff --git a/pkgs/development/beam-modules/ex_doc/default.nix b/pkgs/development/beam-modules/ex_doc/default.nix
index b7dd0afd2da1..c3d56d0ff8e0 100644
--- a/pkgs/development/beam-modules/ex_doc/default.nix
+++ b/pkgs/development/beam-modules/ex_doc/default.nix
@@ -17,7 +17,7 @@ let
   version = "0.40.1";
   src = fetchFromGitHub {
     owner = "elixir-lang";
-    repo = "${pname}";
+    repo = "ex_doc";
     rev = "v${version}";
     hash = "sha256-ZhsN2XI5WVy04ilNR/7NJo+C7F10lijsP+n3BGBNEkQ=";
   };
diff --git a/pkgs/development/ocaml-modules/camlgpc/default.nix b/pkgs/development/ocaml-modules/camlgpc/default.nix
index 4b201aab71c8..149a7b9d80ae 100644
--- a/pkgs/development/ocaml-modules/camlgpc/default.nix
+++ b/pkgs/development/ocaml-modules/camlgpc/default.nix
@@ -13,7 +13,7 @@ buildDunePackage {
   inherit pname version;
   src = fetchFromGitHub {
     owner = "johnwhitington";
-    repo = pname;
+    repo = "camlgpc";
     rev = "v${version}";
     hash = "sha256-+Dx8BuRlxb8xh41jHskrNcKGV/HgedauLt1vo1tADHw=";
   };
diff --git a/pkgs/development/ocaml-modules/genspio/default.nix b/pkgs/development/ocaml-modules/genspio/default.nix
index 22b93c11ed49..ba663d7b7c84 100644
--- a/pkgs/development/ocaml-modules/genspio/default.nix
+++ b/pkgs/development/ocaml-modules/genspio/default.nix
@@ -14,8 +14,8 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "hammerlab";
-    repo = pname;
-    rev = "${pname}.${version}";
+    repo = "genspio";
+    rev = "genspio.${version}";
     sha256 = "sha256:1788cnn10idp5i1hggg4pys7k0w8m3h2p4xa42jipfg4cpj7shaf";
   };
 
diff --git a/pkgs/development/ocaml-modules/httpaf/default.nix b/pkgs/development/ocaml-modules/httpaf/default.nix
index ec39fd662995..f9c4f96794bb 100644
--- a/pkgs/development/ocaml-modules/httpaf/default.nix
+++ b/pkgs/development/ocaml-modules/httpaf/default.nix
@@ -16,7 +16,7 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "inhabitedtype";
-    repo = pname;
+    repo = "httpaf";
     rev = version;
     sha256 = "0zk78af3qyvf6w66mg8sxygr6ndayzqw5s3zfxibvn121xwni26z";
   };
diff --git a/pkgs/development/ocaml-modules/integers_stubs_js/default.nix b/pkgs/development/ocaml-modules/integers_stubs_js/default.nix
index 1ab3dbb25407..21a85bfa8481 100644
--- a/pkgs/development/ocaml-modules/integers_stubs_js/default.nix
+++ b/pkgs/development/ocaml-modules/integers_stubs_js/default.nix
@@ -14,7 +14,7 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "o1-labs";
-    repo = pname;
+    repo = "integers_stubs_js";
     rev = version;
     sha256 = "sha256-lg5cX9/LQlVmR42XcI17b6KaatnFO2L9A9ZXfID8mTY=";
   };
diff --git a/pkgs/development/ocaml-modules/lambdasoup/default.nix b/pkgs/development/ocaml-modules/lambdasoup/default.nix
index ea4b3512c16d..6677b137b847 100644
--- a/pkgs/development/ocaml-modules/lambdasoup/default.nix
+++ b/pkgs/development/ocaml-modules/lambdasoup/default.nix
@@ -16,7 +16,7 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "aantron";
-    repo = pname;
+    repo = "lambdasoup";
     rev = version;
     hash = "sha256-+d1JPU7OyQgt8pDTlwZraqPHH+OBQD1ycsELKpHT95Y=";
   };
diff --git a/pkgs/development/ocaml-modules/memprof-limits/default.nix b/pkgs/development/ocaml-modules/memprof-limits/default.nix
index b250c6be3853..a7b2aacddb0c 100644
--- a/pkgs/development/ocaml-modules/memprof-limits/default.nix
+++ b/pkgs/development/ocaml-modules/memprof-limits/default.nix
@@ -11,7 +11,7 @@ buildDunePackage rec {
 
   src = fetchFromGitLab {
     owner = "gadmm";
-    repo = pname;
+    repo = "memprof-limits";
     rev = "v${version}";
     hash = "sha256-Pmuln5TihPoPZuehZlqPfERif6lf7O+0454kW9y3aKc=";
   };
diff --git a/pkgs/development/ocaml-modules/memtrace/default.nix b/pkgs/development/ocaml-modules/memtrace/default.nix
index 8b50cf0712dd..1c2ac7435ea3 100644
--- a/pkgs/development/ocaml-modules/memtrace/default.nix
+++ b/pkgs/development/ocaml-modules/memtrace/default.nix
@@ -10,7 +10,7 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "janestreet";
-    repo = pname;
+    repo = "memtrace";
     rev = "v${version}";
     hash = "sha256-dWkTrN8ZgNUz7BW7Aut8mfx8o4n8f6UZaDv/7rbbwNs=";
   };
@@ -18,7 +18,7 @@ buildDunePackage rec {
   minimalOCamlVersion = "4.11";
 
   meta = {
-    homepage = "https://github.com/janestreet/${pname}";
+    homepage = "https://github.com/janestreet/memtrace";
     description = "Streaming client for OCaml's Memprof";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ niols ];
diff --git a/pkgs/development/ocaml-modules/multipart-form-data/default.nix b/pkgs/development/ocaml-modules/multipart-form-data/default.nix
index fc5e9a0bbf6d..41f4487c2a64 100644
--- a/pkgs/development/ocaml-modules/multipart-form-data/default.nix
+++ b/pkgs/development/ocaml-modules/multipart-form-data/default.nix
@@ -14,7 +14,7 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "cryptosense";
-    repo = pname;
+    repo = "multipart-form-data";
     rev = version;
     hash = "sha256-3MYJDvVbPIv/JDiB9nKcLRFC5Qa0afyEfz7hk8MWRII=";
   };
diff --git a/pkgs/development/ocaml-modules/ocaml-monadic/default.nix b/pkgs/development/ocaml-modules/ocaml-monadic/default.nix
index fa28353f1082..f6405ac95209 100644
--- a/pkgs/development/ocaml-modules/ocaml-monadic/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-monadic/default.nix
@@ -13,7 +13,7 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "zepalmer";
-    repo = pname;
+    repo = "ocaml-monadic";
     rev = version;
     sha256 = "1ynv3yhdqmkhkgnz6c5kv6ryjcc934sdvw9rhh8rjg2dlzlffgbw";
   };
diff --git a/pkgs/development/ocaml-modules/ocaml-r/default.nix b/pkgs/development/ocaml-modules/ocaml-r/default.nix
index a2e0bca7092f..c64776698f86 100644
--- a/pkgs/development/ocaml-modules/ocaml-r/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-r/default.nix
@@ -20,7 +20,7 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "pveber";
-    repo = pname;
+    repo = "ocaml-r";
     rev = "v${version}";
     sha256 = "sha256-jPyVMxjeh9+xu0dD1gelAxcOhxouKczyvzVoKZ5oSrs=";
   };
diff --git a/pkgs/development/ocaml-modules/ocamline/default.nix b/pkgs/development/ocaml-modules/ocamline/default.nix
index aaec4a22276c..3a0162cc9d73 100644
--- a/pkgs/development/ocaml-modules/ocamline/default.nix
+++ b/pkgs/development/ocaml-modules/ocamline/default.nix
@@ -10,7 +10,7 @@ buildDunePackage rec {
   version = "1.2";
   src = fetchFromGitHub {
     owner = "chrisnevers";
-    repo = pname;
+    repo = "ocamline";
     rev = version;
     sha256 = "Sljm/Bfr2Eo0d75tmJRuWUkkfHUYQ0g27+FzXBePnVg=";
   };
diff --git a/pkgs/development/ocaml-modules/ocolor/default.nix b/pkgs/development/ocaml-modules/ocolor/default.nix
index cd98527fe90e..c23629942190 100644
--- a/pkgs/development/ocaml-modules/ocolor/default.nix
+++ b/pkgs/development/ocaml-modules/ocolor/default.nix
@@ -13,7 +13,7 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "marc-chevalier";
-    repo = pname;
+    repo = "ocolor";
     tag = version;
     sha256 = "osQTZGJp9yDoKNa6WoyhViNbRg1ukcD0Jxiu4VxqeUc=";
   };
diff --git a/pkgs/development/ocaml-modules/ocplib-simplex/default.nix b/pkgs/development/ocaml-modules/ocplib-simplex/default.nix
index cb070c0a34b4..0a99bae0ee59 100644
--- a/pkgs/development/ocaml-modules/ocplib-simplex/default.nix
+++ b/pkgs/development/ocaml-modules/ocplib-simplex/default.nix
@@ -13,7 +13,7 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "OCamlPro";
-    repo = pname;
+    repo = "ocplib-simplex";
     rev = "v${version}";
     hash = "sha256-fLTht+TlyJIsIAsRLmmkFKsnbSeW3BgyAyURFdnGfko=";
   };
diff --git a/pkgs/development/ocaml-modules/piqi-ocaml/default.nix b/pkgs/development/ocaml-modules/piqi-ocaml/default.nix
index cdcde0f4f924..3c19e537a0b9 100644
--- a/pkgs/development/ocaml-modules/piqi-ocaml/default.nix
+++ b/pkgs/development/ocaml-modules/piqi-ocaml/default.nix
@@ -12,11 +12,11 @@
 stdenv.mkDerivation rec {
   version = "0.7.8";
   pname = "piqi-ocaml";
-  name = "ocaml${ocaml.version}-${pname}-${version}";
+  name = "ocaml${ocaml.version}-piqi-ocaml-${version}";
 
   src = fetchFromGitHub {
     owner = "alavrik";
-    repo = pname;
+    repo = "piqi-ocaml";
     rev = "v${version}";
     sha256 = "sha256-6Luq49sbo+AqLSq57mc6fLhrRx0K6G5LCUIzkGPfqYo=";
   };
diff --git a/pkgs/development/ocaml-modules/piqi/default.nix b/pkgs/development/ocaml-modules/piqi/default.nix
index 7456581b8971..f458d657739e 100644
--- a/pkgs/development/ocaml-modules/piqi/default.nix
+++ b/pkgs/development/ocaml-modules/piqi/default.nix
@@ -14,11 +14,11 @@
 stdenv.mkDerivation rec {
   version = "0.6.16";
   pname = "piqi";
-  name = "ocaml${ocaml.version}-${pname}-${version}";
+  name = "ocaml${ocaml.version}-piqi-${version}";
 
   src = fetchFromGitHub {
     owner = "alavrik";
-    repo = pname;
+    repo = "piqi";
     rev = "v${version}";
     sha256 = "sha256-qE+yybTn+kzbY0h8udhZYO+GwQPI/J/6p3LMmF12cFU=";
   };
diff --git a/pkgs/development/ocaml-modules/pprint/default.nix b/pkgs/development/ocaml-modules/pprint/default.nix
index 0284d133d73d..9b5d61011000 100644
--- a/pkgs/development/ocaml-modules/pprint/default.nix
+++ b/pkgs/development/ocaml-modules/pprint/default.nix
@@ -12,7 +12,7 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "fpottier";
-    repo = pname;
+    repo = "pprint";
     rev = version;
     sha256 = "sha256-avf71vAgCL1MU8O7Q3FNN3wEdCDtbNZP0ipETnn8AqA=";
   };
diff --git a/pkgs/development/ocaml-modules/ppx_bap/default.nix b/pkgs/development/ocaml-modules/ppx_bap/default.nix
index 7d2b0af24d19..89b56e255621 100644
--- a/pkgs/development/ocaml-modules/ppx_bap/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_bap/default.nix
@@ -24,7 +24,7 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "BinaryAnalysisPlatform";
-    repo = pname;
+    repo = "ppx_bap";
     rev = "v${version}";
     sha256 = "1c6rcdp8bicdiwqc2mb59cl9l2vxlp3y8hmnr9x924fq7acly248";
   };
diff --git a/pkgs/development/ocaml-modules/ppx_derivers/default.nix b/pkgs/development/ocaml-modules/ppx_derivers/default.nix
index e1208fe330e3..091ed499af40 100644
--- a/pkgs/development/ocaml-modules/ppx_derivers/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_derivers/default.nix
@@ -12,7 +12,7 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "diml";
-    repo = pname;
+    repo = "ppx_derivers";
     rev = version;
     sha256 = "0yqvqw58hbx1a61wcpbnl9j30n495k23qmyy2xwczqs63mn2nkpn";
   };
diff --git a/pkgs/development/ocaml-modules/ppx_deriving_cmdliner/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_cmdliner/default.nix
index 77b9cba4f679..e2df9d9f9073 100644
--- a/pkgs/development/ocaml-modules/ppx_deriving_cmdliner/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_deriving_cmdliner/default.nix
@@ -19,7 +19,7 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "hammerlab";
-    repo = pname;
+    repo = "ppx_deriving_cmdliner";
     rev = "v${version}";
     sha256 = "sha256-/22KLQnxu3e2ZSca6ZLxTJDfv/rsmgCUkJnZC0RwRi8";
   };
diff --git a/pkgs/development/ocaml-modules/ppx_monad/default.nix b/pkgs/development/ocaml-modules/ppx_monad/default.nix
index cb45f5233790..fae3f9bc6057 100644
--- a/pkgs/development/ocaml-modules/ppx_monad/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_monad/default.nix
@@ -13,7 +13,7 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "niols";
-    repo = pname;
+    repo = "ppx_monad";
     rev = "v${version}";
     sha256 = "sha256-cbguAddSlUxBK7pmT7vNmtJW9TrVZZjdSJRMT3lqxOA=";
   };
@@ -30,6 +30,6 @@ buildDunePackage rec {
     description = "OCaml Syntax Extension for all Monadic Syntaxes";
     license = lib.licenses.lgpl3Plus;
     maintainers = [ lib.maintainers.niols ];
-    homepage = "https://github.com/niols/${pname}";
+    homepage = "https://github.com/niols/ppx_monad";
   };
 }
diff --git a/pkgs/development/ocaml-modules/ppx_show/default.nix b/pkgs/development/ocaml-modules/ppx_show/default.nix
index 2df2ef6412b1..dcf973c59a9c 100644
--- a/pkgs/development/ocaml-modules/ppx_show/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_show/default.nix
@@ -12,7 +12,7 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "thierry-martinez";
-    repo = pname;
+    repo = "ppx_show";
     rev = "v${version}";
     sha256 = "sha256-YwWAdOtb0zg2hqNkGRiigz/Pci8Jy/QD+WyUEohEsns=";
   };
@@ -23,7 +23,7 @@ buildDunePackage rec {
   ];
 
   meta = {
-    homepage = "https://github.com/thierry-martinez/${pname}";
+    homepage = "https://github.com/thierry-martinez/ppx_show";
     description = "OCaml PPX deriver for deriving show based on ppxlib";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ niols ];
diff --git a/pkgs/development/ocaml-modules/ppx_tools_versioned/default.nix b/pkgs/development/ocaml-modules/ppx_tools_versioned/default.nix
index 728f95c0e7b6..07a0ab4afe81 100644
--- a/pkgs/development/ocaml-modules/ppx_tools_versioned/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_tools_versioned/default.nix
@@ -13,7 +13,7 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "ocaml-ppx";
-    repo = pname;
+    repo = "ppx_tools_versioned";
     rev = version;
     sha256 = "07lnj4yzwvwyh5fhpp1dxrys4ddih15jhgqjn59pmgxinbnddi66";
   };
diff --git a/pkgs/development/ocaml-modules/ppx_yojson_conv_lib/default.nix b/pkgs/development/ocaml-modules/ppx_yojson_conv_lib/default.nix
index 6ae5cbb1b2b8..b4e4893239fe 100644
--- a/pkgs/development/ocaml-modules/ppx_yojson_conv_lib/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_yojson_conv_lib/default.nix
@@ -13,7 +13,7 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "janestreet";
-    repo = pname;
+    repo = "ppx_yojson_conv_lib";
     rev = "v${version}";
     hash = "sha256-XGgpcAEemBNEagblBjpK+BiL0OUsU2JPqOq+heHbqVk=";
   };
diff --git a/pkgs/development/ocaml-modules/printbox/default.nix b/pkgs/development/ocaml-modules/printbox/default.nix
index d3e7673a5c27..6cd23e675ac6 100644
--- a/pkgs/development/ocaml-modules/printbox/default.nix
+++ b/pkgs/development/ocaml-modules/printbox/default.nix
@@ -15,7 +15,7 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "c-cube";
-    repo = pname;
+    repo = "printbox";
     rev = "v${version}";
     sha256 = "sha256-PQbr2sjASoWz0OHAMV6buAJERpnUJxVpLAigIVnADIc=";
   };
diff --git a/pkgs/development/ocaml-modules/psmt2-frontend/default.nix b/pkgs/development/ocaml-modules/psmt2-frontend/default.nix
index 74798bc3d6fe..4795ecbf0ea7 100644
--- a/pkgs/development/ocaml-modules/psmt2-frontend/default.nix
+++ b/pkgs/development/ocaml-modules/psmt2-frontend/default.nix
@@ -11,7 +11,7 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "ACoquereau";
-    repo = pname;
+    repo = "psmt2-frontend";
     rev = version;
     hash = "sha256-cYY9x7QZjH7pdJyHMqfMXgHZ3/zJLp/6ntY6OSIo6Vs=";
   };
diff --git a/pkgs/development/ocaml-modules/pure-splitmix/default.nix b/pkgs/development/ocaml-modules/pure-splitmix/default.nix
index 99b8206b79c1..e6c58764f68d 100644
--- a/pkgs/development/ocaml-modules/pure-splitmix/default.nix
+++ b/pkgs/development/ocaml-modules/pure-splitmix/default.nix
@@ -10,7 +10,7 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "Lysxia";
-    repo = pname;
+    repo = "pure-splitmix";
     rev = version;
     sha256 = "RUnsAB4hMV87ItCyGhc47bHGY1iOwVv9kco2HxnzqbU=";
   };
diff --git a/pkgs/development/ocaml-modules/qtest/default.nix b/pkgs/development/ocaml-modules/qtest/default.nix
index de1bbca4ef08..b43ad4cb4074 100644
--- a/pkgs/development/ocaml-modules/qtest/default.nix
+++ b/pkgs/development/ocaml-modules/qtest/default.nix
@@ -11,7 +11,7 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "vincent-hugot";
-    repo = pname;
+    repo = "qtest";
     rev = "v${version}";
     sha256 = "sha256-VLY8+Nu6md0szW4RVxTFwlSQ9kyrgUqf7wQEA6GW8BE=";
   };
diff --git a/pkgs/development/ocaml-modules/resource-pooling/default.nix b/pkgs/development/ocaml-modules/resource-pooling/default.nix
index d98e8e8c47e9..e8901a419eb4 100644
--- a/pkgs/development/ocaml-modules/resource-pooling/default.nix
+++ b/pkgs/development/ocaml-modules/resource-pooling/default.nix
@@ -13,7 +13,7 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "ocsigen";
-    repo = pname;
+    repo = "resource-pooling";
     rev = version;
     sha256 = "sha256-GNYPxjMTo7y40y7aQdseuFyeVF/hSCZKXfEaH/WIO9w=";
   };
diff --git a/pkgs/development/ocaml-modules/tdigest/default.nix b/pkgs/development/ocaml-modules/tdigest/default.nix
index 1c52e04892fa..be5278b9c050 100644
--- a/pkgs/development/ocaml-modules/tdigest/default.nix
+++ b/pkgs/development/ocaml-modules/tdigest/default.nix
@@ -13,7 +13,7 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "SGrondin";
-    repo = pname;
+    repo = "tdigest";
     rev = version;
     sha256 = "sha256-faJ8ZQ7AWDHWfyQ2jq6+8TMe4G4NLjqHxYzLzt2LGh4=";
   };
@@ -31,7 +31,7 @@ buildDunePackage rec {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    homepage = "https://github.com/SGrondin/${pname}";
+    homepage = "https://github.com/SGrondin/tdigest";
     description = "OCaml implementation of the T-Digest algorithm";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ niols ];
diff --git a/pkgs/development/ocaml-modules/tiny_httpd/default.nix b/pkgs/development/ocaml-modules/tiny_httpd/default.nix
index 4ea3551aae83..3a3891e4a223 100644
--- a/pkgs/development/ocaml-modules/tiny_httpd/default.nix
+++ b/pkgs/development/ocaml-modules/tiny_httpd/default.nix
@@ -14,7 +14,7 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "c-cube";
-    repo = pname;
+    repo = "tiny_httpd";
     rev = "v${version}";
     sha256 = "sha256-9L4WCduQNj5Jd/u3SozuXiGTkgojwfGIP5KgQmnWgQw=";
   };
diff --git a/pkgs/development/ocaml-modules/tsdl-image/default.nix b/pkgs/development/ocaml-modules/tsdl-image/default.nix
index 2521f4b4dd1e..bf343c31b59a 100644
--- a/pkgs/development/ocaml-modules/tsdl-image/default.nix
+++ b/pkgs/development/ocaml-modules/tsdl-image/default.nix
@@ -16,7 +16,7 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "sanette";
-    repo = pname;
+    repo = "tsdl-image";
     rev = version;
     hash = "sha256-mgTFwkuFJVwJmHrzHSdNh8v4ehZIcWemK+eLqjglw5o=";
   };
diff --git a/pkgs/development/ocaml-modules/tsdl-mixer/default.nix b/pkgs/development/ocaml-modules/tsdl-mixer/default.nix
index 8074383f19b8..7beb90f845ae 100644
--- a/pkgs/development/ocaml-modules/tsdl-mixer/default.nix
+++ b/pkgs/development/ocaml-modules/tsdl-mixer/default.nix
@@ -16,7 +16,7 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "sanette";
-    repo = pname;
+    repo = "tsdl-mixer";
     rev = version;
     hash = "sha256-szuGmLzgGyQExCQwpopVNswtZZdhP29Q1+uNQJZb43Q=";
   };
diff --git a/pkgs/development/ocaml-modules/tsdl-ttf/default.nix b/pkgs/development/ocaml-modules/tsdl-ttf/default.nix
index e885d2ce8566..4aae237840d1 100644
--- a/pkgs/development/ocaml-modules/tsdl-ttf/default.nix
+++ b/pkgs/development/ocaml-modules/tsdl-ttf/default.nix
@@ -16,7 +16,7 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "sanette";
-    repo = pname;
+    repo = "tsdl-ttf";
     rev = version;
     hash = "sha256-1MGbsekaBoCz4vAwg+Dfzsl0xUKgs8dUEr+OpLopnig=";
   };
diff --git a/pkgs/development/ocaml-modules/yuujinchou/default.nix b/pkgs/development/ocaml-modules/yuujinchou/default.nix
index 3a0f6b08ea46..b9b9dc64f0f6 100644
--- a/pkgs/development/ocaml-modules/yuujinchou/default.nix
+++ b/pkgs/development/ocaml-modules/yuujinchou/default.nix
@@ -34,7 +34,7 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "RedPRL";
-    repo = pname;
+    repo = "yuujinchou";
     rev = version;
     inherit (params) hash;
   };
diff --git a/pkgs/development/ocaml-modules/zed/default.nix b/pkgs/development/ocaml-modules/zed/default.nix
index 1e2dea1420b6..4a0420d6ad5b 100644
--- a/pkgs/development/ocaml-modules/zed/default.nix
+++ b/pkgs/development/ocaml-modules/zed/default.nix
@@ -25,7 +25,7 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "ocaml-community";
-    repo = pname;
+    repo = "zed";
     rev = version;
     sha256 = "sha256-lbhqjZxeUqHdd+yahRO+B6L2mc+h+4T2+qKVgWC2HY8=";
   };
diff --git a/pkgs/development/octave-modules/octclip/default.nix b/pkgs/development/octave-modules/octclip/default.nix
index 1b7f2b00e3ac..13ec57548787 100644
--- a/pkgs/development/octave-modules/octclip/default.nix
+++ b/pkgs/development/octave-modules/octclip/default.nix
@@ -10,7 +10,7 @@ buildOctavePackage rec {
 
   src = fetchFromBitbucket {
     owner = "jgpallero";
-    repo = pname;
+    repo = "octclip";
     rev = "OctCLIP-${version}";
     sha256 = "sha256-gG2b8Ix6bzO6O7GRACE81JCVxfXW/+ZdfoniigAEq3g=";
   };
diff --git a/pkgs/development/tools/ocaml/cppo/default.nix b/pkgs/development/tools/ocaml/cppo/default.nix
index b46c1122a4b3..d56554a1872c 100644
--- a/pkgs/development/tools/ocaml/cppo/default.nix
+++ b/pkgs/development/tools/ocaml/cppo/default.nix
@@ -17,7 +17,7 @@ let
     longDescription = ''
       Cppo is an equivalent of the C preprocessor targeted at the OCaml language and its variants.
     '';
-    homepage = "https://github.com/ocaml-community/${pname}";
+    homepage = "https://github.com/ocaml-community/cppo";
     maintainers = [ lib.maintainers.vbgl ];
     license = lib.licenses.bsd3;
   };
@@ -32,7 +32,7 @@ if lib.versionAtLeast ocaml.version "4.02" then
 
     src = fetchFromGitHub {
       owner = "ocaml-community";
-      repo = pname;
+      repo = "cppo";
       rev = "v${version}";
       hash = "sha256-+HnAGM+GddYJK0RCvKrs+baZS+1o8Yq+/cVa3U3nFWg=";
     };
@@ -53,7 +53,7 @@ else
 
     src = fetchFromGitHub {
       owner = "mjambon";
-      repo = pname;
+      repo = "cppo";
       rev = "v${version}";
       sha256 = "1xqldjz9risndnabvadw41fdbi5sa2hl4fnqls7j9xfbby1izbg8";
     };
diff --git a/pkgs/development/tools/ocaml/obelisk/default.nix b/pkgs/development/tools/ocaml/obelisk/default.nix
index 7a24d014a733..19a76d4be885 100644
--- a/pkgs/development/tools/ocaml/obelisk/default.nix
+++ b/pkgs/development/tools/ocaml/obelisk/default.nix
@@ -10,7 +10,7 @@ ocamlPackages.buildDunePackage rec {
   version = "0.8.1";
   src = fetchFromGitHub {
     owner = "Lelio-Brun";
-    repo = pname;
+    repo = "obelisk";
     rev = "v${version}";
     sha256 = "sha256-JJ8k9/6awKZH87T9Ut8x/hlshiUI6sy2fZtY6x2dIIk=";
   };
diff --git a/pkgs/development/tools/ocaml/ocaml-recovery-parser/default.nix b/pkgs/development/tools/ocaml/ocaml-recovery-parser/default.nix
index d4049e0b1bfa..4eb8a0aebc3c 100644
--- a/pkgs/development/tools/ocaml/ocaml-recovery-parser/default.nix
+++ b/pkgs/development/tools/ocaml/ocaml-recovery-parser/default.nix
@@ -18,7 +18,7 @@ buildDunePackage rec {
 
   src = fetchFromGitHub {
     owner = "serokell";
-    repo = pname;
+    repo = "ocaml-recovery-parser";
     rev = version;
     sha256 = "gOKvjmlcHDOgsTllj2sPL/qNtW/rlNlEVIrosahNsAQ=";
   };

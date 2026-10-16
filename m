From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.*: convert all sha256 to hash in all fetchers
Date: Fri, 16 Oct 2026 04:06:40 +0000
Message-ID: <574698.patch.ab5b1d4da3e3@nixpkgs.nixlore.dev>
In-Reply-To: <574698@nixpkgs.nixlore.dev>
References: <574698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574698/commits/ab5b1d4da3e33441dee4beac65475f3f3bc2f2f0
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/afl-persistent/default.nix     | 2 +-
 pkgs/development/ocaml-modules/alsa/default.nix               | 2 +-
 pkgs/development/ocaml-modules/ao/default.nix                 | 2 +-
 pkgs/development/ocaml-modules/asetmap/default.nix            | 2 +-
 pkgs/development/ocaml-modules/augeas/default.nix             | 2 +-
 pkgs/development/ocaml-modules/bap/default.nix                | 2 +-
 pkgs/development/ocaml-modules/bigstring/default.nix          | 2 +-
 pkgs/development/ocaml-modules/bistro/default.nix             | 2 +-
 .../development/ocaml-modules/bls12-381-signature/default.nix | 2 +-
 pkgs/development/ocaml-modules/calendar/default.nix           | 2 +-
 pkgs/development/ocaml-modules/camlp-streams/default.nix      | 2 +-
 pkgs/development/ocaml-modules/camomile/default.nix           | 2 +-
 pkgs/development/ocaml-modules/cil/default.nix                | 2 +-
 pkgs/development/ocaml-modules/config-file/default.nix        | 2 +-
 pkgs/development/ocaml-modules/cryptgps/default.nix           | 2 +-
 pkgs/development/ocaml-modules/csv/default.nix                | 2 +-
 pkgs/development/ocaml-modules/dap/default.nix                | 2 +-
 pkgs/development/ocaml-modules/dates_calc/default.nix         | 2 +-
 pkgs/development/ocaml-modules/diet/default.nix               | 2 +-
 pkgs/development/ocaml-modules/dispatch/default.nix           | 2 +-
 pkgs/development/ocaml-modules/dtools/default.nix             | 2 +-
 pkgs/development/ocaml-modules/duff/default.nix               | 2 +-
 pkgs/development/ocaml-modules/duppy/default.nix              | 2 +-
 pkgs/development/ocaml-modules/dypgen/default.nix             | 2 +-
 pkgs/development/ocaml-modules/elina/default.nix              | 2 +-
 pkgs/development/ocaml-modules/erm_xml/default.nix            | 2 +-
 pkgs/development/ocaml-modules/erm_xmpp/default.nix           | 2 +-
 pkgs/development/ocaml-modules/extlib/1.7.7.nix               | 2 +-
 pkgs/development/ocaml-modules/faad/default.nix               | 2 +-
 pkgs/development/ocaml-modules/facile/default.nix             | 2 +-
 pkgs/development/ocaml-modules/faraday/default.nix            | 2 +-
 pkgs/development/ocaml-modules/farfadet/default.nix           | 2 +-
 pkgs/development/ocaml-modules/flex/default.nix               | 2 +-
 pkgs/development/ocaml-modules/fmt/default.nix                | 2 +-
 pkgs/development/ocaml-modules/fontconfig/default.nix         | 2 +-
 pkgs/development/ocaml-modules/fpath/default.nix              | 2 +-
 pkgs/development/ocaml-modules/frontc/default.nix             | 2 +-
 pkgs/development/ocaml-modules/gd/default.nix                 | 2 +-
 pkgs/development/ocaml-modules/gen_js_api/default.nix         | 2 +-
 pkgs/development/ocaml-modules/genspio/default.nix            | 2 +-
 pkgs/development/ocaml-modules/gg/default.nix                 | 2 +-
 pkgs/development/ocaml-modules/github/default.nix             | 2 +-
 pkgs/development/ocaml-modules/gmap/default.nix               | 2 +-
 pkgs/development/ocaml-modules/graphql/parser.nix             | 2 +-
 pkgs/development/ocaml-modules/gstreamer/default.nix          | 2 +-
 pkgs/development/ocaml-modules/h2/default.nix                 | 2 +-
 pkgs/development/ocaml-modules/hack_parallel/default.nix      | 2 +-
 pkgs/development/ocaml-modules/hmap/default.nix               | 2 +-
 pkgs/development/ocaml-modules/httpaf/default.nix             | 2 +-
 pkgs/development/ocaml-modules/inifiles/default.nix           | 4 ++--
 pkgs/development/ocaml-modules/integers/default.nix           | 2 +-
 pkgs/development/ocaml-modules/integers_stubs_js/default.nix  | 2 +-
 pkgs/development/ocaml-modules/iso8601/default.nix            | 2 +-
 pkgs/development/ocaml-modules/janestreet/0.14.nix            | 2 +-
 pkgs/development/ocaml-modules/janestreet/0.15.nix            | 2 +-
 pkgs/development/ocaml-modules/kafka/default.nix              | 2 +-
 pkgs/development/ocaml-modules/ke/default.nix                 | 2 +-
 pkgs/development/ocaml-modules/kicadsch/default.nix           | 2 +-
 pkgs/development/ocaml-modules/lablgtk/default.nix            | 4 ++--
 pkgs/development/ocaml-modules/lame/default.nix               | 2 +-
 pkgs/development/ocaml-modules/lastfm/default.nix             | 2 +-
 pkgs/development/ocaml-modules/lens/default.nix               | 2 +-
 pkgs/development/ocaml-modules/lilv/default.nix               | 2 +-
 pkgs/development/ocaml-modules/linenoise/default.nix          | 2 +-
 pkgs/development/ocaml-modules/lo/default.nix                 | 2 +-
 pkgs/development/ocaml-modules/mad/default.nix                | 2 +-
 pkgs/development/ocaml-modules/magic/default.nix              | 2 +-
 pkgs/development/ocaml-modules/mec/default.nix                | 2 +-
 pkgs/development/ocaml-modules/metadata/default.nix           | 2 +-
 pkgs/development/ocaml-modules/metrics/default.nix            | 2 +-
 .../ocaml-modules/mirage-block-ramdisk/default.nix            | 2 +-
 pkgs/development/ocaml-modules/mirage-block-unix/default.nix  | 2 +-
 pkgs/development/ocaml-modules/mirage-profile/default.nix     | 2 +-
 pkgs/development/ocaml-modules/mirage-random-test/default.nix | 2 +-
 pkgs/development/ocaml-modules/mirage-random/default.nix      | 2 +-
 pkgs/development/ocaml-modules/mldoc/default.nix              | 2 +-
 pkgs/development/ocaml-modules/mm/default.nix                 | 2 +-
 pkgs/development/ocaml-modules/notty/default.nix              | 2 +-
 pkgs/development/ocaml-modules/ocaml-cairo/default.nix        | 2 +-
 .../ocaml-modules/ocaml-migrate-parsetree/1.8.x.nix           | 2 +-
 .../development/ocaml-modules/ocaml-migrate-parsetree/2.x.nix | 2 +-
 pkgs/development/ocaml-modules/ocaml-monadic/default.nix      | 2 +-
 pkgs/development/ocaml-modules/ocaml-result/default.nix       | 2 +-
 pkgs/development/ocaml-modules/ocamline/default.nix           | 2 +-
 pkgs/development/ocaml-modules/ocamlnet/default.nix           | 2 +-
 pkgs/development/ocaml-modules/ocolor/default.nix             | 2 +-
 pkgs/development/ocaml-modules/ocp-ocamlres/default.nix       | 2 +-
 pkgs/development/ocaml-modules/ocplib-endian/default.nix      | 2 +-
 pkgs/development/ocaml-modules/octavius/default.nix           | 2 +-
 pkgs/development/ocaml-modules/ocurl/default.nix              | 2 +-
 pkgs/development/ocaml-modules/odate/default.nix              | 2 +-
 pkgs/development/ocaml-modules/omd/default.nix                | 2 +-
 pkgs/development/ocaml-modules/optint/default.nix             | 2 +-
 pkgs/development/ocaml-modules/parse-argv/default.nix         | 2 +-
 pkgs/development/ocaml-modules/piqi-ocaml/default.nix         | 2 +-
 pkgs/development/ocaml-modules/piqi/default.nix               | 2 +-
 pkgs/development/ocaml-modules/portaudio/default.nix          | 2 +-
 pkgs/development/ocaml-modules/pprint/default.nix             | 2 +-
 pkgs/development/ocaml-modules/ppx_bap/default.nix            | 2 +-
 pkgs/development/ocaml-modules/ppx_blob/default.nix           | 2 +-
 pkgs/development/ocaml-modules/ppx_derivers/default.nix       | 2 +-
 .../ocaml-modules/ppx_deriving_cmdliner/default.nix           | 4 ++--
 .../ocaml-modules/ppx_deriving_protobuf/default.nix           | 2 +-
 pkgs/development/ocaml-modules/ppx_gen_rec/default.nix        | 2 +-
 pkgs/development/ocaml-modules/ppx_monad/default.nix          | 2 +-
 pkgs/development/ocaml-modules/ppx_show/default.nix           | 2 +-
 .../development/ocaml-modules/ppx_tools_versioned/default.nix | 2 +-
 pkgs/development/ocaml-modules/printbox/default.nix           | 2 +-
 pkgs/development/ocaml-modules/process/default.nix            | 2 +-
 pkgs/development/ocaml-modules/promise_jsoo/default.nix       | 2 +-
 pkgs/development/ocaml-modules/pulseaudio/default.nix         | 2 +-
 pkgs/development/ocaml-modules/pure-splitmix/default.nix      | 2 +-
 pkgs/development/ocaml-modules/qtest/default.nix              | 2 +-
 pkgs/development/ocaml-modules/react/default.nix              | 2 +-
 pkgs/development/ocaml-modules/reactivedata/default.nix       | 2 +-
 pkgs/development/ocaml-modules/rebez/default.nix              | 2 +-
 pkgs/development/ocaml-modules/reperf/default.nix             | 2 +-
 pkgs/development/ocaml-modules/rfc7748/default.nix            | 2 +-
 pkgs/development/ocaml-modules/rresult/default.nix            | 2 +-
 pkgs/development/ocaml-modules/shine/default.nix              | 2 +-
 pkgs/development/ocaml-modules/simple-diff/default.nix        | 2 +-
 pkgs/development/ocaml-modules/slug/default.nix               | 2 +-
 pkgs/development/ocaml-modules/sosa/default.nix               | 2 +-
 pkgs/development/ocaml-modules/soundtouch/default.nix         | 2 +-
 pkgs/development/ocaml-modules/stdcompat/default.nix          | 2 +-
 pkgs/development/ocaml-modules/stdint/default.nix             | 2 +-
 pkgs/development/ocaml-modules/stdlib-shims/default.nix       | 2 +-
 pkgs/development/ocaml-modules/stringext/default.nix          | 2 +-
 pkgs/development/ocaml-modules/taglib/default.nix             | 2 +-
 pkgs/development/ocaml-modules/tdigest/default.nix            | 2 +-
 pkgs/development/ocaml-modules/telegraml/default.nix          | 2 +-
 pkgs/development/ocaml-modules/tezos-base58/default.nix       | 2 +-
 pkgs/development/ocaml-modules/thread-table/default.nix       | 2 +-
 pkgs/development/ocaml-modules/timed/default.nix              | 2 +-
 pkgs/development/ocaml-modules/tiny_httpd/default.nix         | 2 +-
 pkgs/development/ocaml-modules/tsort/default.nix              | 2 +-
 pkgs/development/ocaml-modules/twt/default.nix                | 2 +-
 pkgs/development/ocaml-modules/ubase/default.nix              | 2 +-
 pkgs/development/ocaml-modules/uchar/default.nix              | 2 +-
 pkgs/development/ocaml-modules/unisim_archisec/default.nix    | 2 +-
 pkgs/development/ocaml-modules/unix-errno/default.nix         | 2 +-
 pkgs/development/ocaml-modules/uri/default.nix                | 2 +-
 pkgs/development/ocaml-modules/vlq/default.nix                | 2 +-
 pkgs/development/ocaml-modules/webbrowser/default.nix         | 2 +-
 pkgs/development/ocaml-modules/webmachine/default.nix         | 2 +-
 pkgs/development/ocaml-modules/xenstore_transport/default.nix | 2 +-
 pkgs/development/ocaml-modules/xmlm/default.nix               | 2 +-
 pkgs/development/ocaml-modules/yuscii/default.nix             | 2 +-
 pkgs/development/ocaml-modules/zed/default.nix                | 2 +-
 149 files changed, 152 insertions(+), 152 deletions(-)

diff --git a/pkgs/development/ocaml-modules/afl-persistent/default.nix b/pkgs/development/ocaml-modules/afl-persistent/default.nix
index 06aabcf41445..6d1198bacba7 100644
--- a/pkgs/development/ocaml-modules/afl-persistent/default.nix
+++ b/pkgs/development/ocaml-modules/afl-persistent/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     owner = "stedolan";
     repo = "ocaml-${pname}";
     rev = "v${version}";
-    sha256 = "06yyds2vcwlfr2nd3gvyrazlijjcrd1abnvkfpkaadgwdw3qam1i";
+    hash = "sha256-MVSFB2/8NaXmdXPbpULLTMpIv8p+v9GsyI5ytoVu3hs=";
   };
 
   strictDeps = true;
diff --git a/pkgs/development/ocaml-modules/alsa/default.nix b/pkgs/development/ocaml-modules/alsa/default.nix
index fdf08692138f..fe425b6debec 100644
--- a/pkgs/development/ocaml-modules/alsa/default.nix
+++ b/pkgs/development/ocaml-modules/alsa/default.nix
@@ -16,7 +16,7 @@ buildDunePackage (finalAttrs: {
     owner = "savonet";
     repo = "ocaml-alsa";
     rev = finalAttrs.version;
-    sha256 = "1qy22g73qc311rmv41w005rdlj5mfnn4yj1dx1jhqzr31zixl8hj";
+    hash = "sha256-EiLa4w8jfwxl6C1IT6x1tUjacgGAB7JrDmEwPM4TwuM=";
   };
 
   buildInputs = [ dune-configurator ];
diff --git a/pkgs/development/ocaml-modules/ao/default.nix b/pkgs/development/ocaml-modules/ao/default.nix
index 174fa054490e..8d58ff443b0f 100644
--- a/pkgs/development/ocaml-modules/ao/default.nix
+++ b/pkgs/development/ocaml-modules/ao/default.nix
@@ -14,7 +14,7 @@ buildDunePackage (finalAttrs: {
     owner = "savonet";
     repo = "ocaml-ao";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-HhJdb4i9B4gz3emgDCDT4riQuAsY4uP/47biu7EZ+sk=";
+    hash = "sha256-HhJdb4i9B4gz3emgDCDT4riQuAsY4uP/47biu7EZ+sk=";
   };
 
   buildInputs = [ dune-configurator ];
diff --git a/pkgs/development/ocaml-modules/asetmap/default.nix b/pkgs/development/ocaml-modules/asetmap/default.nix
index 840cf7a5ae3a..3d55ca0f8102 100644
--- a/pkgs/development/ocaml-modules/asetmap/default.nix
+++ b/pkgs/development/ocaml-modules/asetmap/default.nix
@@ -13,7 +13,7 @@ buildDunePackage (finalAttrs: {
   version = "0.8.1";
   src = fetchurl {
     url = "https://github.com/dbuenzli/asetmap/archive/refs/tags/v${finalAttrs.version}.tar.gz";
-    sha256 = "051ky0k62xp4inwi6isif56hx5ggazv4jrl7s5lpvn9cj8329frj";
+    hash = "sha256-MrskBpIs2X1p0YdmSfZX75UOTXFRRxO5jeR2YSbwMxQ=";
   };
 
   strictDeps = true;
diff --git a/pkgs/development/ocaml-modules/augeas/default.nix b/pkgs/development/ocaml-modules/augeas/default.nix
index 0f089655829c..6fa4caa6e1ac 100644
--- a/pkgs/development/ocaml-modules/augeas/default.nix
+++ b/pkgs/development/ocaml-modules/augeas/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://people.redhat.com/~rjones/augeas/files/ocaml-augeas-0.6.tar.gz";
-    sha256 = "04bn62hqdka0658fgz0p0fil2fyic61i78plxvmni1yhmkfrkfla";
+    hash = "sha256-irqZ3azQh2jr7vSiE4Nh0TtBowMX/OdQMUDNhqEwdhE=";
   };
 
   patches = [
diff --git a/pkgs/development/ocaml-modules/bap/default.nix b/pkgs/development/ocaml-modules/bap/default.nix
index e6d88be9cb2b..f8dd3935b12e 100644
--- a/pkgs/development/ocaml-modules/bap/default.nix
+++ b/pkgs/development/ocaml-modules/bap/default.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   sigs = fetchurl {
     url = "https://github.com/BinaryAnalysisPlatform/bap/releases/download/v${finalAttrs.version}/sigs.zip";
-    sha256 = "0d69jd28z4g64mglq94kj5imhmk5f6sgcsh9q2nij3b0arpcliwk";
+    hash = "sha256-k0fKblZgDRmtwAlq9rRxZVZYY5GTJExfJeaRj0STyTQ=";
   };
 
   createFindlibDestdir = true;
diff --git a/pkgs/development/ocaml-modules/bigstring/default.nix b/pkgs/development/ocaml-modules/bigstring/default.nix
index 106e2b2cd8d4..a17a5ea9e626 100644
--- a/pkgs/development/ocaml-modules/bigstring/default.nix
+++ b/pkgs/development/ocaml-modules/bigstring/default.nix
@@ -21,7 +21,7 @@ buildDunePackage (finalAttrs: {
     owner = "c-cube";
     repo = "ocaml-bigstring";
     rev = finalAttrs.version;
-    sha256 = "0bkxwdcswy80f6rmx5wjza92xzq4rdqsb4a9fm8aav8bdqx021n8";
+    hash = "sha256-yAYBOm4LbaVQdUmRpXHLBP8ukvqSl16zcQB5rlnjfS4=";
   };
 
   # Circular dependency with bigstring-unix
diff --git a/pkgs/development/ocaml-modules/bistro/default.nix b/pkgs/development/ocaml-modules/bistro/default.nix
index 62ae1e930232..57ee3acd0493 100644
--- a/pkgs/development/ocaml-modules/bistro/default.nix
+++ b/pkgs/development/ocaml-modules/bistro/default.nix
@@ -24,7 +24,7 @@ buildDunePackage (finalAttrs: {
     owner = "pveber";
     repo = "bistro";
     rev = "d44c44b52148e58ca3842c3efedf3115e376d800";
-    sha256 = "sha256-naoCEVBfydqSeGGbXYBXfg0PP+Fzk05jFoul7XAz/tM=";
+    hash = "sha256-naoCEVBfydqSeGGbXYBXfg0PP+Fzk05jFoul7XAz/tM=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/bls12-381-signature/default.nix b/pkgs/development/ocaml-modules/bls12-381-signature/default.nix
index 1ba61c1c35a5..ec388288eb51 100644
--- a/pkgs/development/ocaml-modules/bls12-381-signature/default.nix
+++ b/pkgs/development/ocaml-modules/bls12-381-signature/default.nix
@@ -13,7 +13,7 @@ buildDunePackage (finalAttrs: {
   version = "1.0.0";
   src = fetchzip {
     url = "https://gitlab.com/nomadic-labs/cryptography/ocaml-bls12-381-signature/-/archive/${finalAttrs.version}/ocaml-bls12-381-signature-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-KaUpAT+BWxmUP5obi4loR9vVUeQmz3p3zG3CBolUuL4=";
+    hash = "sha256-KaUpAT+BWxmUP5obi4loR9vVUeQmz3p3zG3CBolUuL4=";
   };
 
   duneVersion = "3";
diff --git a/pkgs/development/ocaml-modules/calendar/default.nix b/pkgs/development/ocaml-modules/calendar/default.nix
index 6aa25bf47dd2..8dd6856983df 100644
--- a/pkgs/development/ocaml-modules/calendar/default.nix
+++ b/pkgs/development/ocaml-modules/calendar/default.nix
@@ -14,7 +14,7 @@ buildDunePackage (finalAttrs: {
     owner = "ocaml-community";
     repo = "calendar";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-+VQzi6pEMqzV1ZR84Yjdu4jsJEWtx+7bd6PQGX7TiEs=";
+    hash = "sha256-+VQzi6pEMqzV1ZR84Yjdu4jsJEWtx+7bd6PQGX7TiEs=";
   };
 
   propagatedBuildInputs = [ re ];
diff --git a/pkgs/development/ocaml-modules/camlp-streams/default.nix b/pkgs/development/ocaml-modules/camlp-streams/default.nix
index 9095eb0518e2..8f3849cbe73f 100644
--- a/pkgs/development/ocaml-modules/camlp-streams/default.nix
+++ b/pkgs/development/ocaml-modules/camlp-streams/default.nix
@@ -12,7 +12,7 @@ buildDunePackage (finalAttrs: {
     owner = "ocaml";
     repo = "camlp-streams";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-kHuFBqu0mjFv53sOtmFZcX2reo5ToaOpItP7P53bfGQ=";
+    hash = "sha256-kHuFBqu0mjFv53sOtmFZcX2reo5ToaOpItP7P53bfGQ=";
   };
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/camomile/default.nix b/pkgs/development/ocaml-modules/camomile/default.nix
index 3bb9677e7442..b9bbd1448543 100644
--- a/pkgs/development/ocaml-modules/camomile/default.nix
+++ b/pkgs/development/ocaml-modules/camomile/default.nix
@@ -21,7 +21,7 @@ let
             owner = "yoriyuki";
             repo = "camomile";
             rev = version;
-            sha256 = "00i910qjv6bpk0nkafp5fg97isqas0bwjf7m6rz11rsxilpalzad";
+            hash = "sha256-TX2qLo1d5xB+NvU4yRfQCut40nPlOjUtmHeZLTEIKQI=";
           };
 
           nativeBuildInputs = [ cppo ];
diff --git a/pkgs/development/ocaml-modules/cil/default.nix b/pkgs/development/ocaml-modules/cil/default.nix
index 7f45f97e4d0e..ebb5a77e4c46 100644
--- a/pkgs/development/ocaml-modules/cil/default.nix
+++ b/pkgs/development/ocaml-modules/cil/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://sourceforge/cil/cil-${version}.tar.gz";
-    sha256 = "05739da0b0msx6kmdavr3y2bwi92jbh3szc35d7d8pdisa8g5dv9";
+    hash = "sha256-abfykNKxXdROK4N9PeCSIkW+hB95q1an6bqCBVRL4xQ=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/config-file/default.nix b/pkgs/development/ocaml-modules/config-file/default.nix
index 149425301a6d..8626e502a391 100644
--- a/pkgs/development/ocaml-modules/config-file/default.nix
+++ b/pkgs/development/ocaml-modules/config-file/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://forge.ocamlcore.org/frs/download.php/1387/config-file-${version}.tar.gz";
-    sha256 = "1b02yxcnsjhr05ssh2br2ka4hxsjpdw34ldl3nk33wfnkwk7g67q";
+    hash = "sha256-+Jh3Jp/W8TGmHbRRMni7UndI1BR5Cah1ARlKbVn3Aqw=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/cryptgps/default.nix b/pkgs/development/ocaml-modules/cryptgps/default.nix
index fe9bb0242645..1eb5e0c20bc9 100644
--- a/pkgs/development/ocaml-modules/cryptgps/default.nix
+++ b/pkgs/development/ocaml-modules/cryptgps/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "http://download.camlcity.org/download/cryptgps-0.2.1.tar.gz";
-    sha256 = "1mp7i42cm9w9grmcsa69m3h1ycpn6a48p43y4xj8rsc12x9nav3s";
+    hash = "sha256-emxlUxeB6YxkJ36Qi4gy9jIf4KjJKM1qfomnygSJ59Y=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/csv/default.nix b/pkgs/development/ocaml-modules/csv/default.nix
index cc59bdb6b049..c39fa8023527 100644
--- a/pkgs/development/ocaml-modules/csv/default.nix
+++ b/pkgs/development/ocaml-modules/csv/default.nix
@@ -10,7 +10,7 @@ buildDunePackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/Chris00/ocaml-csv/releases/download/${finalAttrs.version}/csv-${finalAttrs.version}.tbz";
-    sha256 = "13m9n8mdss6jfbiw7d5bybxn4n85vmg4zw7dc968qrgjfy0w9zhk";
+    hash = "sha256-E/7EgXfyZYxMYu3wT17dBVli+/KrtMPjctJo3SqyqY4=";
   };
 
   preConfigure = ''
diff --git a/pkgs/development/ocaml-modules/dap/default.nix b/pkgs/development/ocaml-modules/dap/default.nix
index 3d549e5a7a4f..339d52708a1d 100644
--- a/pkgs/development/ocaml-modules/dap/default.nix
+++ b/pkgs/development/ocaml-modules/dap/default.nix
@@ -18,7 +18,7 @@ buildDunePackage (finalAttrs: {
   duneVersion = "3";
   src = fetchurl {
     url = "https://github.com/hackwaly/ocaml-dap/releases/download/${finalAttrs.version}/dap-${finalAttrs.version}.tbz";
-    sha256 = "1zq0f8429m38a4x3h9n3rv7n1vsfjbs72pfi5902a89qwyilkcp0";
+    hash = "sha256-4LJJo+c4ISVAKtFdcfSSTu9gz87DJjg6UWjUJAhyAP8=";
   };
 
   minimalOCamlVersion = "4.08";
diff --git a/pkgs/development/ocaml-modules/dates_calc/default.nix b/pkgs/development/ocaml-modules/dates_calc/default.nix
index d52acc74f63d..073d5cfa5850 100644
--- a/pkgs/development/ocaml-modules/dates_calc/default.nix
+++ b/pkgs/development/ocaml-modules/dates_calc/default.nix
@@ -17,7 +17,7 @@ buildDunePackage (finalAttrs: {
     owner = "catalalang";
     repo = "dates-calc";
     rev = finalAttrs.version;
-    sha256 = "sha256-B4li8vIK6AnPXJ1QSJ8rtr+JOcy4+h5sc1SH97U+Vgw=";
+    hash = "sha256-B4li8vIK6AnPXJ1QSJ8rtr+JOcy4+h5sc1SH97U+Vgw=";
   };
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/diet/default.nix b/pkgs/development/ocaml-modules/diet/default.nix
index f064a83cb471..dba14389643e 100644
--- a/pkgs/development/ocaml-modules/diet/default.nix
+++ b/pkgs/development/ocaml-modules/diet/default.nix
@@ -13,7 +13,7 @@ buildDunePackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/mirage/ocaml-diet/releases/download/v${finalAttrs.version}/diet-v${finalAttrs.version}.tbz";
-    sha256 = "96acac2e4fdedb5f47dd8ad2562e723d85ab59cd1bd85554df21ec907b071741";
+    hash = "sha256-lqysLk/e219H3YrSVi5yPYWrWc0b2FVU3yHskHsHF0E=";
   };
 
   minimalOCamlVersion = "4.03";
diff --git a/pkgs/development/ocaml-modules/dispatch/default.nix b/pkgs/development/ocaml-modules/dispatch/default.nix
index e924f715f0de..b550a836e5a4 100644
--- a/pkgs/development/ocaml-modules/dispatch/default.nix
+++ b/pkgs/development/ocaml-modules/dispatch/default.nix
@@ -17,7 +17,7 @@ buildDunePackage (finalAttrs: {
     owner = "inhabitedtype";
     repo = "ocaml-dispatch";
     rev = finalAttrs.version;
-    sha256 = "12r39ylbxc297cbwjadhd1ghxnwwcdzfjk68r97wim8hcgzxyxv4";
+    hash = "sha256-ZHff/2MQ1chPyshM6X5jnNsOX2iwKckXO0mwvqhPI4s=";
   };
 
   propagatedBuildInputs = [ result ];
diff --git a/pkgs/development/ocaml-modules/dtools/default.nix b/pkgs/development/ocaml-modules/dtools/default.nix
index 3915e3ff08d3..7f651162421a 100644
--- a/pkgs/development/ocaml-modules/dtools/default.nix
+++ b/pkgs/development/ocaml-modules/dtools/default.nix
@@ -14,7 +14,7 @@ buildDunePackage (finalAttrs: {
     owner = "savonet";
     repo = "ocaml-dtools";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-MIZM/IlPWPa/r/f8EXkhU8gZctOZeAIGZgxoGMF2IkE=";
+    hash = "sha256-MIZM/IlPWPa/r/f8EXkhU8gZctOZeAIGZgxoGMF2IkE=";
   };
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/duff/default.nix b/pkgs/development/ocaml-modules/duff/default.nix
index adf4c7f02b3a..353172bea6d4 100644
--- a/pkgs/development/ocaml-modules/duff/default.nix
+++ b/pkgs/development/ocaml-modules/duff/default.nix
@@ -18,7 +18,7 @@ buildDunePackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/mirage/duff/releases/download/v${finalAttrs.version}/duff-${finalAttrs.version}.tbz";
-    sha256 = "sha256-+UU89Ko7aFDv6MxvE/BT6+XyER+vF3zqv7sD5dmtbt4=";
+    hash = "sha256-+UU89Ko7aFDv6MxvE/BT6+XyER+vF3zqv7sD5dmtbt4=";
   };
 
   propagatedBuildInputs = [ fmt ];
diff --git a/pkgs/development/ocaml-modules/duppy/default.nix b/pkgs/development/ocaml-modules/duppy/default.nix
index 172f550008f8..54b5b1c216fc 100644
--- a/pkgs/development/ocaml-modules/duppy/default.nix
+++ b/pkgs/development/ocaml-modules/duppy/default.nix
@@ -15,7 +15,7 @@ buildDunePackage (finalAttrs: {
     owner = "savonet";
     repo = "ocaml-duppy";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-hWR7utYMxMjz8Cw0j6cgoHlUj4Jc7Q4vJHD5kGHN4Rc=";
+    hash = "sha256-hWR7utYMxMjz8Cw0j6cgoHlUj4Jc7Q4vJHD5kGHN4Rc=";
   };
 
   propagatedBuildInputs = [ re ];
diff --git a/pkgs/development/ocaml-modules/dypgen/default.nix b/pkgs/development/ocaml-modules/dypgen/default.nix
index 9437809938c5..63c39e8d21c6 100644
--- a/pkgs/development/ocaml-modules/dypgen/default.nix
+++ b/pkgs/development/ocaml-modules/dypgen/default.nix
@@ -24,7 +24,7 @@ let
         version = "20120619-1";
         src = fetchurl {
           url = "http://dypgen.free.fr/dypgen-20120619-1.tar.bz2";
-          sha256 = "ecb53d6e469e9ec4d57ee6323ff498d45b78883ae13618492488e7c5151fdd97";
+          hash = "sha256-7LU9bkaensTVfuYyP/SY1Ft4iDrhNhhJJIjnxRUf3Zc=";
         };
       }
     else
diff --git a/pkgs/development/ocaml-modules/elina/default.nix b/pkgs/development/ocaml-modules/elina/default.nix
index c194de1debee..da65acf4816e 100644
--- a/pkgs/development/ocaml-modules/elina/default.nix
+++ b/pkgs/development/ocaml-modules/elina/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   pname = "ocaml${ocaml.version}-elina";
   src = fetchurl {
     url = "https://files.sri.inf.ethz.ch/elina-${version}.tar.gz";
-    sha256 = "1nymykskq1yx87y4xl6hl9i4q6kv0qaq25rniqgl1bfn883p1ysc";
+    hash = "sha256-TPtwB0LWrUAfjjYXgRUGexpMYqLQ0E78Qd0HPPX01ds=";
   };
 
   # fails with make 4.4
diff --git a/pkgs/development/ocaml-modules/erm_xml/default.nix b/pkgs/development/ocaml-modules/erm_xml/default.nix
index a68c56a495e2..89600d71ddac 100644
--- a/pkgs/development/ocaml-modules/erm_xml/default.nix
+++ b/pkgs/development/ocaml-modules/erm_xml/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation {
     owner = "hannesm";
     repo = "xml";
     rev = "bbabdade807d8281fc48806da054b70dfe482479";
-    sha256 = "sha256-OQdLTq9tJZc6XlcuPv2gxzYiQAUGd6AiBzfSi169XL0=";
+    hash = "sha256-OQdLTq9tJZc6XlcuPv2gxzYiQAUGd6AiBzfSi169XL0=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/erm_xmpp/default.nix b/pkgs/development/ocaml-modules/erm_xmpp/default.nix
index d98b8fac9036..0aa46f525655 100644
--- a/pkgs/development/ocaml-modules/erm_xmpp/default.nix
+++ b/pkgs/development/ocaml-modules/erm_xmpp/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation {
     owner = "hannesm";
     repo = "xmpp";
     rev = "54418f77abf47b175e9c1b68a4f745a12b640d6a";
-    sha256 = "sha256-AbzZjNkW1VH/FOnzNruvelZeo3IYg/Usr3enQEknTQs=";
+    hash = "sha256-AbzZjNkW1VH/FOnzNruvelZeo3IYg/Usr3enQEknTQs=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/extlib/1.7.7.nix b/pkgs/development/ocaml-modules/extlib/1.7.7.nix
index 643e05972142..e887ed7b66f9 100644
--- a/pkgs/development/ocaml-modules/extlib/1.7.7.nix
+++ b/pkgs/development/ocaml-modules/extlib/1.7.7.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://ygrek.org/p/release/ocaml-extlib/extlib-${version}.tar.gz";
-    sha256 = "1sxmzc1mx3kg62j8kbk0dxkx8mkf1rn70h542cjzrziflznap0s1";
+    hash = "sha256-QYOr7Kcu/vwlE6RAcGwOblbUZ29gromkMG+OXgP7tes=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/faad/default.nix b/pkgs/development/ocaml-modules/faad/default.nix
index 90f76802ed50..87a58104a41d 100644
--- a/pkgs/development/ocaml-modules/faad/default.nix
+++ b/pkgs/development/ocaml-modules/faad/default.nix
@@ -15,7 +15,7 @@ buildDunePackage (finalAttrs: {
     owner = "savonet";
     repo = "ocaml-faad";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-3ayKZhgJAgsoOqn0InSrM5f3TImRHOQMtWETICo4t3o=";
+    hash = "sha256-3ayKZhgJAgsoOqn0InSrM5f3TImRHOQMtWETICo4t3o=";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/development/ocaml-modules/facile/default.nix b/pkgs/development/ocaml-modules/facile/default.nix
index d6c3873f8206..7a1ad2183139 100644
--- a/pkgs/development/ocaml-modules/facile/default.nix
+++ b/pkgs/development/ocaml-modules/facile/default.nix
@@ -13,7 +13,7 @@ buildDunePackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/Emmanuel-PLF/facile/releases/download/${finalAttrs.version}/facile-${finalAttrs.version}.tbz";
-    sha256 = "0jqrwmn6fr2vj2rrbllwxq4cmxykv7zh0y4vnngx29f5084a04jp";
+    hash = "sha256-VxKgCALFJdGftZt4AP/Z0/fKCO6c0pWzkFtkZ2zlGUs=";
   };
 
   patches = fetchpatch {
diff --git a/pkgs/development/ocaml-modules/faraday/default.nix b/pkgs/development/ocaml-modules/faraday/default.nix
index 3b083aaf151c..b0b0a11f5ca0 100644
--- a/pkgs/development/ocaml-modules/faraday/default.nix
+++ b/pkgs/development/ocaml-modules/faraday/default.nix
@@ -17,7 +17,7 @@ buildDunePackage (finalAttrs: {
     owner = "inhabitedtype";
     repo = "faraday";
     rev = finalAttrs.version;
-    sha256 = "sha256-wR4kDocR1t3OLRuudXH8IccYde552O6Gvo5BHNxRbAI=";
+    hash = "sha256-wR4kDocR1t3OLRuudXH8IccYde552O6Gvo5BHNxRbAI=";
   };
 
   checkInputs = [ alcotest ];
diff --git a/pkgs/development/ocaml-modules/farfadet/default.nix b/pkgs/development/ocaml-modules/farfadet/default.nix
index 83395d161a7a..ba824c8976a4 100644
--- a/pkgs/development/ocaml-modules/farfadet/default.nix
+++ b/pkgs/development/ocaml-modules/farfadet/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/oklm-wsh/Farfadet/releases/download/v${version}/farfadet-${version}.tbz";
-    sha256 = "0nlafnp0pwx0n4aszpsk6nvcvqi9im306p4jhx70si7k3xprlr2j";
+    hash = "sha256-UmSabx/zRA1Oh5JcA0aNKeLNtjVT368VsaDzC651ilo=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/flex/default.nix b/pkgs/development/ocaml-modules/flex/default.nix
index 3b992cdbd2dd..8c016df18fee 100644
--- a/pkgs/development/ocaml-modules/flex/default.nix
+++ b/pkgs/development/ocaml-modules/flex/default.nix
@@ -13,7 +13,7 @@ buildDunePackage {
     owner = "jordwalke";
     repo = "flex";
     rev = "6ff12fe4f96749ffd3c0ea3d9962742767937b4a";
-    sha256 = "sha256-GomTOdlU5ZwElKK8CM4DEMr51YDIrFKmTxUCGMLL3c4=";
+    hash = "sha256-GomTOdlU5ZwElKK8CM4DEMr51YDIrFKmTxUCGMLL3c4=";
   };
 
   nativeBuildInputs = [ reason ];
diff --git a/pkgs/development/ocaml-modules/fmt/default.nix b/pkgs/development/ocaml-modules/fmt/default.nix
index 67f67575a569..b2d13cee9846 100644
--- a/pkgs/development/ocaml-modules/fmt/default.nix
+++ b/pkgs/development/ocaml-modules/fmt/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://erratique.ch/software/fmt/releases/fmt-${version}.tbz";
-    sha256 = "sha256-hXz9R6VLUkKc2bPiZl5EFzzRvTtDW+znFy+YStU3ahs=";
+    hash = "sha256-hXz9R6VLUkKc2bPiZl5EFzzRvTtDW+znFy+YStU3ahs=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/fontconfig/default.nix b/pkgs/development/ocaml-modules/fontconfig/default.nix
index 361e80ee4524..12f52dba995d 100644
--- a/pkgs/development/ocaml-modules/fontconfig/default.nix
+++ b/pkgs/development/ocaml-modules/fontconfig/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation {
     owner = "flh";
     repo = "ocaml-fontconfig";
     rev = "42daf1697ffcee9c89ee4be3103b6427f7a7b7e5";
-    sha256 = "1fw6bzydmnyh2g4x35mcbg0hypnxqhynivk4nakcsx7prr8zr3yh";
+    hash = "sha256-0I/8Uc73dM2msmTuaD3E3V4PwVusltHJE9Db2vxfhrs=";
   };
 
   postPatch = lib.optionalString (lib.versionAtLeast ocaml.version "4.03") ''
diff --git a/pkgs/development/ocaml-modules/fpath/default.nix b/pkgs/development/ocaml-modules/fpath/default.nix
index b0bfbe507f6c..9e76ac4d1e76 100644
--- a/pkgs/development/ocaml-modules/fpath/default.nix
+++ b/pkgs/development/ocaml-modules/fpath/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://erratique.ch/software/fpath/releases/fpath-${version}.tbz";
-    sha256 = "03z7mj0sqdz465rc4drj1gr88l9q3nfs374yssvdjdyhjbqqzc0j";
+    hash = "sha256-ErCP8ZLQN9m21p6coZ0dOFGE8gsyN8JyMeQ3rIGs5w8=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/frontc/default.nix b/pkgs/development/ocaml-modules/frontc/default.nix
index 2f6ee7529693..6df28c2c355e 100644
--- a/pkgs/development/ocaml-modules/frontc/default.nix
+++ b/pkgs/development/ocaml-modules/frontc/default.nix
@@ -14,7 +14,7 @@ buildDunePackage (finalAttrs: {
     owner = "BinaryAnalysisPlatform";
     repo = "FrontC";
     rev = "v${finalAttrs.version}";
-    sha256 = "1mi1vh4qgscnb470qwidccaqd068j1bqlz6pf6wddk21paliwnqb";
+    hash = "sha256-C1seqbpBzNa4cdd8ileQyICGFWMtcgwOWZbphwncIdY=";
   };
 
   minimalOCamlVersion = "4.08";
diff --git a/pkgs/development/ocaml-modules/gd/default.nix b/pkgs/development/ocaml-modules/gd/default.nix
index 66671eb2d78f..eff0d778c923 100644
--- a/pkgs/development/ocaml-modules/gd/default.nix
+++ b/pkgs/development/ocaml-modules/gd/default.nix
@@ -14,7 +14,7 @@ buildDunePackage (finalAttrs: {
     owner = "savonet";
     repo = "ocaml-gd";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-78cqxVEappTybRLk7Y6vW1POvZKFIxtGNVcmkKq9GEE=";
+    hash = "sha256-78cqxVEappTybRLk7Y6vW1POvZKFIxtGNVcmkKq9GEE=";
   };
 
   buildInputs = [ dune-configurator ];
diff --git a/pkgs/development/ocaml-modules/gen_js_api/default.nix b/pkgs/development/ocaml-modules/gen_js_api/default.nix
index aafae7b6ff9e..2637a316ac3c 100644
--- a/pkgs/development/ocaml-modules/gen_js_api/default.nix
+++ b/pkgs/development/ocaml-modules/gen_js_api/default.nix
@@ -17,7 +17,7 @@ buildDunePackage (finalAttrs: {
     owner = "LexiFi";
     repo = "gen_js_api";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-baK+/y0s08hHC8/+P7RKOboFnALQpndxBMuhI1WKf2o=";
+    hash = "sha256-baK+/y0s08hHC8/+P7RKOboFnALQpndxBMuhI1WKf2o=";
   };
 
   minimalOCamlVersion = "4.11";
diff --git a/pkgs/development/ocaml-modules/genspio/default.nix b/pkgs/development/ocaml-modules/genspio/default.nix
index 80ceb2e643f0..238d1a3fd7cb 100644
--- a/pkgs/development/ocaml-modules/genspio/default.nix
+++ b/pkgs/development/ocaml-modules/genspio/default.nix
@@ -16,7 +16,7 @@ buildDunePackage (finalAttrs: {
     owner = "hammerlab";
     repo = "genspio";
     rev = "genspio.${finalAttrs.version}";
-    sha256 = "sha256:1788cnn10idp5i1hggg4pys7k0w8m3h2p4xa42jipfg4cpj7shaf";
+    hash = "sha256-TkF95GXkuRulIKqTK+CoiIN5tL/kvQdDLLdFEKxlCJ0=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/gg/default.nix b/pkgs/development/ocaml-modules/gg/default.nix
index 427e1b438212..8edca897ec1f 100644
--- a/pkgs/development/ocaml-modules/gg/default.nix
+++ b/pkgs/development/ocaml-modules/gg/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "${homepage}/releases/gg-${version}.tbz";
-    sha256 = "sha256:0j7bpj8k17csnz6v6frkz9aycywsb7xmznnb31g8rbfk3626f3ci";
+    hash = "sha256-kQ1nhBnTrYxeGMvaX/tZmnvmVfozO7PNt5qdMJG860g=";
   };
 
   strictDeps = true;
diff --git a/pkgs/development/ocaml-modules/github/default.nix b/pkgs/development/ocaml-modules/github/default.nix
index 102ee8fa1e63..e431e60b8f95 100644
--- a/pkgs/development/ocaml-modules/github/default.nix
+++ b/pkgs/development/ocaml-modules/github/default.nix
@@ -19,7 +19,7 @@ buildDunePackage (finalAttrs: {
     owner = "mirage";
     repo = "ocaml-github";
     rev = finalAttrs.version;
-    sha256 = "sha256-nxHXOdZAvFe5/lKNw7tTJmY86xzfdFT+fW+lnKioyPM=";
+    hash = "sha256-nxHXOdZAvFe5/lKNw7tTJmY86xzfdFT+fW+lnKioyPM=";
   };
 
   duneVersion = "3";
diff --git a/pkgs/development/ocaml-modules/gmap/default.nix b/pkgs/development/ocaml-modules/gmap/default.nix
index 23a9294185d5..803fe4cd2fa8 100644
--- a/pkgs/development/ocaml-modules/gmap/default.nix
+++ b/pkgs/development/ocaml-modules/gmap/default.nix
@@ -15,7 +15,7 @@ buildDunePackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/hannesm/gmap/releases/download/${finalAttrs.version}/gmap-${finalAttrs.version}.tbz";
-    sha256 = "073wa0lrb0jj706j87cwzf1a8d1ff14100mnrjs8z3xc4ri9xp84";
+    hash = "sha256-BN2eYiasj4+0zLYCEEhwLjSkgvucHSQNOFKClSlQfBw=";
   };
 
   minimalOCamlVersion = "4.03";
diff --git a/pkgs/development/ocaml-modules/graphql/parser.nix b/pkgs/development/ocaml-modules/graphql/parser.nix
index 477c84004655..e765b6fa4029 100644
--- a/pkgs/development/ocaml-modules/graphql/parser.nix
+++ b/pkgs/development/ocaml-modules/graphql/parser.nix
@@ -17,7 +17,7 @@ buildDunePackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/andreas/ocaml-graphql-server/releases/download/${finalAttrs.version}/graphql-${finalAttrs.version}.tbz";
-    sha256 = "sha256-v4v1ueF+NV7LvYIVinaf4rE450Z1P9OiMAito6/NHAY=";
+    hash = "sha256-v4v1ueF+NV7LvYIVinaf4rE450Z1P9OiMAito6/NHAY=";
   };
 
   nativeBuildInputs = [ menhir ];
diff --git a/pkgs/development/ocaml-modules/gstreamer/default.nix b/pkgs/development/ocaml-modules/gstreamer/default.nix
index 7f732905b60f..068cede8c78d 100644
--- a/pkgs/development/ocaml-modules/gstreamer/default.nix
+++ b/pkgs/development/ocaml-modules/gstreamer/default.nix
@@ -16,7 +16,7 @@ buildDunePackage (finalAttrs: {
     owner = "savonet";
     repo = "ocaml-gstreamer";
     rev = "v${finalAttrs.version}";
-    sha256 = "0y8xi1q0ld4hrk96bn6jfh9slyjrxmnlhm662ynacp3yzalp8jji";
+    hash = "sha256-UUp0qfp+XKasF8ZUSG3tWXqqE3TS2GXSzJA0CnCIHXk=";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/development/ocaml-modules/h2/default.nix b/pkgs/development/ocaml-modules/h2/default.nix
index 927ca5b6c18d..42f224448ed6 100644
--- a/pkgs/development/ocaml-modules/h2/default.nix
+++ b/pkgs/development/ocaml-modules/h2/default.nix
@@ -17,7 +17,7 @@ let
     owner = "http2jp";
     repo = "http2-frame-test-case";
     rev = "5c67db0d4d68e1fb7d3a241d6e01fc04d981f465";
-    sha256 = "16yyb37f8mk9saw7ndjs5is67yq7qa6b6y7k0c75ibxi4n9aw1r3";
+    hash = "sha256-IweukiWxr1gOA/N4s4zCB/tjdCxaNnu40mlW5M5Y3ps=";
   };
 in
 
diff --git a/pkgs/development/ocaml-modules/hack_parallel/default.nix b/pkgs/development/ocaml-modules/hack_parallel/default.nix
index 34ca7bff9d31..a95db52092b9 100644
--- a/pkgs/development/ocaml-modules/hack_parallel/default.nix
+++ b/pkgs/development/ocaml-modules/hack_parallel/default.nix
@@ -16,7 +16,7 @@ buildDunePackage (finalAttrs: {
     owner = "rvantonder";
     repo = "hack_parallel";
     rev = finalAttrs.version;
-    sha256 = "0qjlkw35r4q2cm0n2x0i73zvx1xgrp6axaia2nm8zxpm49mid629";
+    hash = "sha256-SZgWayL19o+qFSqqrszNr4e+/zgRdGFBZQKTXAafVGI=";
   };
 
   patches = [ ./hack_parallel.patch ];
diff --git a/pkgs/development/ocaml-modules/hmap/default.nix b/pkgs/development/ocaml-modules/hmap/default.nix
index 31b5b8d180c8..68d2d522caa8 100644
--- a/pkgs/development/ocaml-modules/hmap/default.nix
+++ b/pkgs/development/ocaml-modules/hmap/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://erratique.ch/software/hmap/releases/${pname}-${version}.tbz";
-    sha256 = "10xyjy4ab87z7jnghy0wnla9wrmazgyhdwhr4hdmxxdn28dxn03a";
+    hash = "sha256-agDbGxK29V4bJBnyBv37qmaeFLUcePisPP+gpYiXvoM=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/httpaf/default.nix b/pkgs/development/ocaml-modules/httpaf/default.nix
index c42cc1c36178..ca51b38faf7b 100644
--- a/pkgs/development/ocaml-modules/httpaf/default.nix
+++ b/pkgs/development/ocaml-modules/httpaf/default.nix
@@ -18,7 +18,7 @@ buildDunePackage (finalAttrs: {
     owner = "inhabitedtype";
     repo = "httpaf";
     rev = finalAttrs.version;
-    sha256 = "0zk78af3qyvf6w66mg8sxygr6ndayzqw5s3zfxibvn121xwni26z";
+    hash = "sha256-34hoeQ8i2L1id3/owvH3qlmTn+8avWoMN257PJxCZ34=";
   };
 
   checkInputs = [ alcotest ];
diff --git a/pkgs/development/ocaml-modules/inifiles/default.nix b/pkgs/development/ocaml-modules/inifiles/default.nix
index e4ac784b42b0..f7a906cde029 100644
--- a/pkgs/development/ocaml-modules/inifiles/default.nix
+++ b/pkgs/development/ocaml-modules/inifiles/default.nix
@@ -14,13 +14,13 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://ubuntu/pool/universe/o/ocaml-inifiles/ocaml-inifiles_${version}.orig.tar.gz";
-    sha256 = "0jhzgiypmh6hwsv1zpiq77fi0cvcmwbiy5x0yg7mz6p3dh1dmkns";
+    hash = "sha256-2s7aAmzjml/P86AXHxevbDMQ3Tk43h+25tDAen18H0o=";
   };
 
   patches = [
     (fetchpatch {
       url = "https://raw.githubusercontent.com/ocaml/opam-repository/master/packages/ocaml-inifiles/ocaml-inifiles.1.2/files/ocaml-inifiles.diff";
-      sha256 = "037kk3172s187w8vwsykdxlpklxzc7m7np57sapk499d8adzdgwn";
+      hash = "sha256-lr/2m0ItJTKv0qdce+phv9N5aW/Ta74RPyhoccKY8ww=";
     })
   ];
 
diff --git a/pkgs/development/ocaml-modules/integers/default.nix b/pkgs/development/ocaml-modules/integers/default.nix
index 04e66f06e21d..c9117e52e69a 100644
--- a/pkgs/development/ocaml-modules/integers/default.nix
+++ b/pkgs/development/ocaml-modules/integers/default.nix
@@ -13,7 +13,7 @@ buildDunePackage (finalAttrs: {
     owner = "ocamllabs";
     repo = "ocaml-integers";
     rev = finalAttrs.version;
-    sha256 = "sha256-pHbCXVE5J7rNbFIddqlWk7k5gagY87cgD/DQTM9ENw0=";
+    hash = "sha256-pHbCXVE5J7rNbFIddqlWk7k5gagY87cgD/DQTM9ENw0=";
   };
 
   propagatedBuildInputs = [ stdlib-shims ];
diff --git a/pkgs/development/ocaml-modules/integers_stubs_js/default.nix b/pkgs/development/ocaml-modules/integers_stubs_js/default.nix
index 6456e37ec3b7..4b9a5f1f2a31 100644
--- a/pkgs/development/ocaml-modules/integers_stubs_js/default.nix
+++ b/pkgs/development/ocaml-modules/integers_stubs_js/default.nix
@@ -16,7 +16,7 @@ buildDunePackage (finalAttrs: {
     owner = "o1-labs";
     repo = "integers_stubs_js";
     rev = finalAttrs.version;
-    sha256 = "sha256-lg5cX9/LQlVmR42XcI17b6KaatnFO2L9A9ZXfID8mTY=";
+    hash = "sha256-lg5cX9/LQlVmR42XcI17b6KaatnFO2L9A9ZXfID8mTY=";
   };
 
   propagatedBuildInputs = [ zarith_stubs_js ];
diff --git a/pkgs/development/ocaml-modules/iso8601/default.nix b/pkgs/development/ocaml-modules/iso8601/default.nix
index 39dbd8e07fd6..2bca0a8f07c6 100644
--- a/pkgs/development/ocaml-modules/iso8601/default.nix
+++ b/pkgs/development/ocaml-modules/iso8601/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
     owner = "sagotch";
     repo = "ISO8601.ml";
     rev = version;
-    sha256 = "sha256-QWjZ+2AjvXnnRVenbyCG/hSjfW53bHiftQUtWpK/7I8=";
+    hash = "sha256-QWjZ+2AjvXnnRVenbyCG/hSjfW53bHiftQUtWpK/7I8=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/janestreet/0.14.nix b/pkgs/development/ocaml-modules/janestreet/0.14.nix
index d1cb388cd920..0358c9ab40d4 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.14.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.14.nix
@@ -755,7 +755,7 @@ with self;
     # Compatibility with ppxlib 0.23
     patches = fetchpatch {
       url = "https://github.com/janestreet/ppx_python/commit/b2fe0040cc39fa6164de868f8a20edb38d81170e.patch";
-      sha256 = "sha256:1mrdwp0zw3dqavzx3ffrmzq5cdlninyf67ksavfzxb8gb16w6zpz";
+      hash = "sha256-/37DTVgPrf7dVnoe47yNljZW8K/ZudH/VrgN/sHlLdc=";
     };
     propagatedBuildInputs = [
       ppx_base
diff --git a/pkgs/development/ocaml-modules/janestreet/0.15.nix b/pkgs/development/ocaml-modules/janestreet/0.15.nix
index 25dde1a437b3..7aea7d7a269b 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.15.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.15.nix
@@ -620,7 +620,7 @@ with self;
       # remove on next release
       (fetchpatch {
         url = "https://github.com/janestreet/jst-config/commit/e5fdac6e5df9ba93e014a4d2db841fdbf209446f.patch";
-        sha256 = "sha256-8hVC76z5ilYD/++xRHVswy/l+zzDt63jH4hfSJ/rPaA=";
+        hash = "sha256-8hVC76z5ilYD/++xRHVswy/l+zzDt63jH4hfSJ/rPaA=";
       })
     ];
   };
diff --git a/pkgs/development/ocaml-modules/kafka/default.nix b/pkgs/development/ocaml-modules/kafka/default.nix
index d855161cd59e..badcbe2b8639 100644
--- a/pkgs/development/ocaml-modules/kafka/default.nix
+++ b/pkgs/development/ocaml-modules/kafka/default.nix
@@ -13,7 +13,7 @@ buildDunePackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/didier-wenzek/ocaml-kafka/releases/download/${finalAttrs.version}/kafka-${finalAttrs.version}.tbz";
-    sha256 = "0m9212yap0a00hd0f61i4y4fna3141p77qj3mm7jl1h4q60jdhvy";
+    hash = "sha256-fsMmgcEEBipPrUPic24gYSjriCcxGAcaBECBq7wIIlU=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/ke/default.nix b/pkgs/development/ocaml-modules/ke/default.nix
index 21a8536afd51..cb53a54cf26c 100644
--- a/pkgs/development/ocaml-modules/ke/default.nix
+++ b/pkgs/development/ocaml-modules/ke/default.nix
@@ -13,7 +13,7 @@ buildDunePackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/mirage/ke/releases/download/v${finalAttrs.version}/ke-${finalAttrs.version}.tbz";
-    sha256 = "sha256-YSFyB+IgCwSxd1lzZhD/kggmmmR/hUy1rnLNrA1nIwU=";
+    hash = "sha256-YSFyB+IgCwSxd1lzZhD/kggmmmR/hUy1rnLNrA1nIwU=";
   };
 
   propagatedBuildInputs = [ fmt ];
diff --git a/pkgs/development/ocaml-modules/kicadsch/default.nix b/pkgs/development/ocaml-modules/kicadsch/default.nix
index 79c6cefa5c57..68b4a326fbf0 100644
--- a/pkgs/development/ocaml-modules/kicadsch/default.nix
+++ b/pkgs/development/ocaml-modules/kicadsch/default.nix
@@ -12,7 +12,7 @@ buildDunePackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/jnavila/plotkicadsch/releases/download/v${finalAttrs.version}/plotkicadsch-${finalAttrs.version}.tbz";
-    sha256 = "sha256-B+vnEPyd3SUzviTdNoyvYk0p7Hrg/XTJm8KxsY8A4jQ=";
+    hash = "sha256-B+vnEPyd3SUzviTdNoyvYk0p7Hrg/XTJm8KxsY8A4jQ=";
   };
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/lablgtk/default.nix b/pkgs/development/ocaml-modules/lablgtk/default.nix
index 104aa7d98e53..a0e2c3c3d11b 100644
--- a/pkgs/development/ocaml-modules/lablgtk/default.nix
+++ b/pkgs/development/ocaml-modules/lablgtk/default.nix
@@ -23,7 +23,7 @@ let
           owner = "garrigue";
           repo = "lablgtk";
           rev = version;
-          sha256 = "sha256-69Svno0qLaUifMscnVuPUJlCo9d8Lee+1qiYx34G3Po=";
+          hash = "sha256-69Svno0qLaUifMscnVuPUJlCo9d8Lee+1qiYx34G3Po=";
         };
         env = { };
         buildInputs = [ camlp-streams ];
@@ -33,7 +33,7 @@ let
         version = "2.18.5";
         src = fetchurl {
           url = "https://forge.ocamlcore.org/frs/download.php/1627/lablgtk-2.18.5.tar.gz";
-          sha256 = "0cyj6sfdvzx8hw7553lhgwc0krlgvlza0ph3dk9gsxy047dm3wib";
+          hash = "sha256-K/JR2yHAd/3SbANeoD7dj+YJGH+QjlIOh6j/3Zw20jM=";
         };
         # Workaround build failure on -fno-common toolchains like upstream
         # gcc-10. Otherwise build fails as:
diff --git a/pkgs/development/ocaml-modules/lame/default.nix b/pkgs/development/ocaml-modules/lame/default.nix
index 0e1c15c227f1..542e97de7417 100644
--- a/pkgs/development/ocaml-modules/lame/default.nix
+++ b/pkgs/development/ocaml-modules/lame/default.nix
@@ -17,7 +17,7 @@ buildDunePackage (finalAttrs: {
     owner = "savonet";
     repo = "ocaml-lame";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-/ZzoGFQQrBf17TaBPSFDQ1yHaQnva56YLmscOacrKBI=";
+    hash = "sha256-/ZzoGFQQrBf17TaBPSFDQ1yHaQnva56YLmscOacrKBI=";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/development/ocaml-modules/lastfm/default.nix b/pkgs/development/ocaml-modules/lastfm/default.nix
index 85d077a31758..c27a3634d3e7 100644
--- a/pkgs/development/ocaml-modules/lastfm/default.nix
+++ b/pkgs/development/ocaml-modules/lastfm/default.nix
@@ -16,7 +16,7 @@ buildDunePackage (finalAttrs: {
     owner = "savonet";
     repo = "ocaml-lastfm";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-1te9B2+sUmkT/i2K5ueswWAWpvJf9rXob0zR4CMOJlg=";
+    hash = "sha256-1te9B2+sUmkT/i2K5ueswWAWpvJf9rXob0zR4CMOJlg=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/lens/default.nix b/pkgs/development/ocaml-modules/lens/default.nix
index a45e1c3074f4..e3e35d40a8aa 100644
--- a/pkgs/development/ocaml-modules/lens/default.nix
+++ b/pkgs/development/ocaml-modules/lens/default.nix
@@ -17,7 +17,7 @@ buildDunePackage (finalAttrs: {
     owner = "pdonadeo";
     repo = "ocaml-lens";
     rev = "v${finalAttrs.version}";
-    sha256 = "1k23n7pa945fk6nbaq6nlkag5kg97wsw045ghz4gqp8b9i2im3vn";
+    hash = "sha256-do8aRUwLXfzIh68QwDU/6c3y1KTWYLWsma6QpO6xQ8w=";
   };
 
   minimalOCamlVersion = "4.10";
diff --git a/pkgs/development/ocaml-modules/lilv/default.nix b/pkgs/development/ocaml-modules/lilv/default.nix
index 8d17d5230bf0..fb27f944252f 100644
--- a/pkgs/development/ocaml-modules/lilv/default.nix
+++ b/pkgs/development/ocaml-modules/lilv/default.nix
@@ -16,7 +16,7 @@ buildDunePackage (finalAttrs: {
     owner = "savonet";
     repo = "ocaml-lilv";
     rev = "v${finalAttrs.version}";
-    sha256 = "080ja8c4sxprk5qnldpfzxriag57m9603vny3b4bnwh5xm1id08c";
+    hash = "sha256-DIEWQ+0FcrvIGt7uAUyqpzwVc//uNmpxmfl2TRhSEiA=";
   };
 
   minimalOCamlVersion = "4.03.0";
diff --git a/pkgs/development/ocaml-modules/linenoise/default.nix b/pkgs/development/ocaml-modules/linenoise/default.nix
index 2ee7401e59af..184baa1a7549 100644
--- a/pkgs/development/ocaml-modules/linenoise/default.nix
+++ b/pkgs/development/ocaml-modules/linenoise/default.nix
@@ -15,7 +15,7 @@ buildDunePackage (finalAttrs: {
     owner = "fxfactorial";
     repo = "ocaml-linenoise";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-yWBWMbk1anXaF4hIakTOcRZFCYmxI0xG3bHFFOAyEDA=";
+    hash = "sha256-yWBWMbk1anXaF4hIakTOcRZFCYmxI0xG3bHFFOAyEDA=";
   };
 
   propagatedBuildInputs = [ result ];
diff --git a/pkgs/development/ocaml-modules/lo/default.nix b/pkgs/development/ocaml-modules/lo/default.nix
index 3c5f33194cf8..40e305b25675 100644
--- a/pkgs/development/ocaml-modules/lo/default.nix
+++ b/pkgs/development/ocaml-modules/lo/default.nix
@@ -17,7 +17,7 @@ buildDunePackage (finalAttrs: {
     owner = "savonet";
     repo = "ocaml-lo";
     rev = "v${finalAttrs.version}";
-    sha256 = "0mi8h6f6syxjkxz493l5c3l270pvxx33pz0k3v5465wqjsnppar2";
+    hash = "sha256-Iqt7rZaYF0PKHhP8O0bv+4Ij6GCFjkR+n7J7bZyBKFY=";
   };
 
   patches = [
diff --git a/pkgs/development/ocaml-modules/mad/default.nix b/pkgs/development/ocaml-modules/mad/default.nix
index a619c84fb9ca..12dc1c02fd8c 100644
--- a/pkgs/development/ocaml-modules/mad/default.nix
+++ b/pkgs/development/ocaml-modules/mad/default.nix
@@ -16,7 +16,7 @@ buildDunePackage (finalAttrs: {
     owner = "savonet";
     repo = "ocaml-mad";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-rSFzWyUYTrGL7GvVsY5qKdCXqY/XJQkuBerexG838jc=";
+    hash = "sha256-rSFzWyUYTrGL7GvVsY5qKdCXqY/XJQkuBerexG838jc=";
   };
 
   buildInputs = [ dune-configurator ];
diff --git a/pkgs/development/ocaml-modules/magic/default.nix b/pkgs/development/ocaml-modules/magic/default.nix
index 5410575661dc..bcaf9c846ee0 100644
--- a/pkgs/development/ocaml-modules/magic/default.nix
+++ b/pkgs/development/ocaml-modules/magic/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     owner = "Chris00";
     repo = "ocaml-magic";
     tag = "v${version}";
-    sha256 = "sha256-rsBMx68UDqmVVsyeZCxIS97A/0JCBM/JOgh60ly1uSs=";
+    hash = "sha256-rsBMx68UDqmVVsyeZCxIS97A/0JCBM/JOgh60ly1uSs=";
   };
 
   createFindlibDestdir = true;
diff --git a/pkgs/development/ocaml-modules/mec/default.nix b/pkgs/development/ocaml-modules/mec/default.nix
index 5e5f5dab15a9..8347790bdcf4 100644
--- a/pkgs/development/ocaml-modules/mec/default.nix
+++ b/pkgs/development/ocaml-modules/mec/default.nix
@@ -17,7 +17,7 @@ buildDunePackage (finalAttrs: {
   version = "0.1.0";
   src = fetchzip {
     url = "https://gitlab.com/nomadic-labs/cryptography/ocaml-ec/-/archive/${finalAttrs.version}/ocaml-ec-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-uIcGj/exSfuuzsv6C/bnJXpYRu3OY3dcKMW/7+qwi2U=";
+    hash = "sha256-uIcGj/exSfuuzsv6C/bnJXpYRu3OY3dcKMW/7+qwi2U=";
   };
 
   duneVersion = "3";
diff --git a/pkgs/development/ocaml-modules/metadata/default.nix b/pkgs/development/ocaml-modules/metadata/default.nix
index 12f3d4d52584..eadb978f3644 100644
--- a/pkgs/development/ocaml-modules/metadata/default.nix
+++ b/pkgs/development/ocaml-modules/metadata/default.nix
@@ -12,7 +12,7 @@ buildDunePackage (finalAttrs: {
     owner = "savonet";
     repo = "ocaml-metadata";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-g76R1ziRv3VDl0IEJOm626m/ywDz+qgHtQg0uPb0MCU=";
+    hash = "sha256-g76R1ziRv3VDl0IEJOm626m/ywDz+qgHtQg0uPb0MCU=";
   };
 
   minimalOCamlVersion = "4.14";
diff --git a/pkgs/development/ocaml-modules/metrics/default.nix b/pkgs/development/ocaml-modules/metrics/default.nix
index 4b9fa941dbea..3ed146496d13 100644
--- a/pkgs/development/ocaml-modules/metrics/default.nix
+++ b/pkgs/development/ocaml-modules/metrics/default.nix
@@ -14,7 +14,7 @@ buildDunePackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/mirage/metrics/releases/download/v${finalAttrs.version}/metrics-${finalAttrs.version}.tbz";
-    sha256 = "sha256-3zVjgJCdBkYbzQl+9gY8qfPFE2X0dqeXwDZktTwFcV0=";
+    hash = "sha256-3zVjgJCdBkYbzQl+9gY8qfPFE2X0dqeXwDZktTwFcV0=";
   };
 
   propagatedBuildInputs = [ fmt ];
diff --git a/pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix b/pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix
index fd592010a88a..a2b190369227 100644
--- a/pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix
@@ -12,7 +12,7 @@ buildDunePackage rec {
 
   src = fetchurl {
     url = "https://github.com/mirage/mirage-block-ramdisk/releases/download/${version}/mirage-block-ramdisk-${version}.tbz";
-    sha256 = "cc0e814fd54efe7a5b7a8c5eb1c04e2dece751b7d8dee2d95908a0768896e8af";
+    hash = "sha256-zA6BT9VO/npbeoxescBOLeznUbfY3uLZWQigdoiW6K8=";
   };
 
   # Make compatible with cstruct 6.1.0
diff --git a/pkgs/development/ocaml-modules/mirage-block-unix/default.nix b/pkgs/development/ocaml-modules/mirage-block-unix/default.nix
index fec68d39cf89..d27e245cca93 100644
--- a/pkgs/development/ocaml-modules/mirage-block-unix/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-block-unix/default.nix
@@ -17,7 +17,7 @@ buildDunePackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/mirage/mirage-block-unix/releases/download/v${finalAttrs.version}/mirage-block-unix-${finalAttrs.version}.tbz";
-    sha256 = "sha256-6ReAzd+pCd5ccmXOh6GlSxHo4GuEgptxLha62n+dBsE=";
+    hash = "sha256-6ReAzd+pCd5ccmXOh6GlSxHo4GuEgptxLha62n+dBsE=";
   };
 
   minimalOCamlVersion = "4.08";
diff --git a/pkgs/development/ocaml-modules/mirage-profile/default.nix b/pkgs/development/ocaml-modules/mirage-profile/default.nix
index e42c5448cc7c..ce517993bdf2 100644
--- a/pkgs/development/ocaml-modules/mirage-profile/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-profile/default.nix
@@ -16,7 +16,7 @@ buildDunePackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/mirage/mirage-profile/releases/download/v${finalAttrs.version}/mirage-profile-v${finalAttrs.version}.tbz";
-    sha256 = "0lh3591ad4v7nxpd410b75idmgdq668mqdilvkg4avrwqw1wzdib";
+    hash = "sha256-K7bPA8c8b0Xe3DQ2XJExuL3aYjkLBNJut2eTpkIqA1I=";
   };
 
   buildInputs = [ ppx_cstruct ];
diff --git a/pkgs/development/ocaml-modules/mirage-random-test/default.nix b/pkgs/development/ocaml-modules/mirage-random-test/default.nix
index ecfa1ac78653..a626762c9cef 100644
--- a/pkgs/development/ocaml-modules/mirage-random-test/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-random-test/default.nix
@@ -16,7 +16,7 @@ buildDunePackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/mirage/mirage-random-test/releases/download/v${finalAttrs.version}/mirage-random-test-v${finalAttrs.version}.tbz";
-    sha256 = "1jmjyb9a4v7l0xxgdwpr9zshzr8xk3hybra6y2dp51anbwk8kv46";
+    hash = "sha256-huyJJl9WhXKb8Ebl5eGYHeUP9U/58vZ6B/RsotLysso=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/mirage-random/default.nix b/pkgs/development/ocaml-modules/mirage-random/default.nix
index 87d0f45930b3..b187eaa00dfc 100644
--- a/pkgs/development/ocaml-modules/mirage-random/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-random/default.nix
@@ -13,7 +13,7 @@ buildDunePackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/mirage/mirage-random/releases/download/v${finalAttrs.version}/mirage-random-v${finalAttrs.version}.tbz";
-    sha256 = "sha256-Sf4/KB1kMMwXI+yr5H/JuOmynYPNXwlk9dAA+gFAZs8=";
+    hash = "sha256-Sf4/KB1kMMwXI+yr5H/JuOmynYPNXwlk9dAA+gFAZs8=";
   };
 
   propagatedBuildInputs = [ cstruct ];
diff --git a/pkgs/development/ocaml-modules/mldoc/default.nix b/pkgs/development/ocaml-modules/mldoc/default.nix
index d3739062aeac..b1bf37754a0d 100644
--- a/pkgs/development/ocaml-modules/mldoc/default.nix
+++ b/pkgs/development/ocaml-modules/mldoc/default.nix
@@ -22,7 +22,7 @@ let
       # mldoc requires Angstrom to expose `unsafe_lookahead`
       (fetchpatch {
         url = "https://github.com/logseq/angstrom/commit/bbe36c99c13678937d4c983a427e02a733d6cc24.patch";
-        sha256 = "sha256-RapY1QJ8U0HOqJ9TFDnCYB4tFLFuThESzdBZqjYuDUA=";
+        hash = "sha256-RapY1QJ8U0HOqJ9TFDnCYB4tFLFuThESzdBZqjYuDUA=";
       })
     ];
   });
diff --git a/pkgs/development/ocaml-modules/mm/default.nix b/pkgs/development/ocaml-modules/mm/default.nix
index 4d5f4e8ae706..75963929f6cf 100644
--- a/pkgs/development/ocaml-modules/mm/default.nix
+++ b/pkgs/development/ocaml-modules/mm/default.nix
@@ -22,7 +22,7 @@ buildDunePackage (finalAttrs: {
     owner = "savonet";
     repo = "ocaml-mm";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-ME6Naza7OvZ/63zEjrPeKq5JwMoMfV2fpkCuZdtCZ/c=";
+    hash = "sha256-ME6Naza7OvZ/63zEjrPeKq5JwMoMfV2fpkCuZdtCZ/c=";
   };
 
   buildInputs = [ dune-configurator ];
diff --git a/pkgs/development/ocaml-modules/notty/default.nix b/pkgs/development/ocaml-modules/notty/default.nix
index fd75593f41b8..003a94193e15 100644
--- a/pkgs/development/ocaml-modules/notty/default.nix
+++ b/pkgs/development/ocaml-modules/notty/default.nix
@@ -16,7 +16,7 @@ buildDunePackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/pqwy/notty/releases/download/v${finalAttrs.version}/notty-${finalAttrs.version}.tbz";
-    sha256 = "sha256-dGWfsUBz20Q4mJiRqyTyS++Bqkl9rBbZpn+aHJwgCCQ=";
+    hash = "sha256-dGWfsUBz20Q4mJiRqyTyS++Bqkl9rBbZpn+aHJwgCCQ=";
   };
 
   # Compatibility with OCaml 5.4
diff --git a/pkgs/development/ocaml-modules/ocaml-cairo/default.nix b/pkgs/development/ocaml-modules/ocaml-cairo/default.nix
index beaea2284c37..82f3b50752be 100644
--- a/pkgs/development/ocaml-modules/ocaml-cairo/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-cairo/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "http://cgit.freedesktop.org/cairo-ocaml/snapshot/cairo-ocaml-${finalAttrs.version}.zip";
-    sha256 = "0l4p9bp6kclr570mxma8wafibr1g5fsjj8h10yr4b507g0hmlh0l";
+    hash = "sha256-FEBaIXgHlEWyBwEiKbUrL+QVneJI1V7BKZmyae5Kl1A=";
   };
 
   patches = [ ./META.patch ];
diff --git a/pkgs/development/ocaml-modules/ocaml-migrate-parsetree/1.8.x.nix b/pkgs/development/ocaml-modules/ocaml-migrate-parsetree/1.8.x.nix
index 8781250c7bdb..e514d243c66e 100644
--- a/pkgs/development/ocaml-modules/ocaml-migrate-parsetree/1.8.x.nix
+++ b/pkgs/development/ocaml-modules/ocaml-migrate-parsetree/1.8.x.nix
@@ -15,7 +15,7 @@ buildDunePackage (finalAttrs: {
     owner = "ocaml-ppx";
     repo = "ocaml-migrate-parsetree";
     rev = "v${finalAttrs.version}";
-    sha256 = "16x8sxc4ygxrr1868qpzfqyrvjf3hfxvjzmxmf6ibgglq7ixa2nq";
+    hash = "sha256-2ArV48H0vRWNq71+ubuDw8mdPXb/YmRQyLk/T1jXqJs=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/ocaml-migrate-parsetree/2.x.nix b/pkgs/development/ocaml-modules/ocaml-migrate-parsetree/2.x.nix
index 53c5ade0eca1..97e6590d0dd6 100644
--- a/pkgs/development/ocaml-modules/ocaml-migrate-parsetree/2.x.nix
+++ b/pkgs/development/ocaml-modules/ocaml-migrate-parsetree/2.x.nix
@@ -13,7 +13,7 @@ buildDunePackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/ocaml-ppx/ocaml-migrate-parsetree/releases/download/${finalAttrs.version}/ocaml-migrate-parsetree-${finalAttrs.version}.tbz";
-    sha256 = "sha256-7EnEUtwzemIFVqtoK/AZi/UBglULUC2PsjClkSYKpqQ=";
+    hash = "sha256-7EnEUtwzemIFVqtoK/AZi/UBglULUC2PsjClkSYKpqQ=";
   };
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/ocaml-monadic/default.nix b/pkgs/development/ocaml-modules/ocaml-monadic/default.nix
index 0a9cbb464e38..7b4919f46cfd 100644
--- a/pkgs/development/ocaml-modules/ocaml-monadic/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-monadic/default.nix
@@ -15,7 +15,7 @@ buildDunePackage (finalAttrs: {
     owner = "zepalmer";
     repo = "ocaml-monadic";
     rev = finalAttrs.version;
-    sha256 = "1ynv3yhdqmkhkgnz6c5kv6ryjcc934sdvw9rhh8rjg2dlzlffgbw";
+    hash = "sha256-fD3n6KdNPJkRhDnx3TQZiTHps9mzMPPtm3BW3KAf2/o=";
   };
 
   buildInputs = [ ppxlib ];
diff --git a/pkgs/development/ocaml-modules/ocaml-result/default.nix b/pkgs/development/ocaml-modules/ocaml-result/default.nix
index a59f1b0e3b8e..700dd33a209d 100644
--- a/pkgs/development/ocaml-modules/ocaml-result/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-result/default.nix
@@ -10,7 +10,7 @@ buildDunePackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/janestreet/result/releases/download/${finalAttrs.version}/result-${finalAttrs.version}.tbz";
-    sha256 = "0cpfp35fdwnv3p30a06wd0py3805qxmq3jmcynjc3x2qhlimwfkw";
+    hash = "sha256-fDpeI4VY9MGk9azKgWvHBaDhL2jcAAXGHdvy5sq47jI=";
   };
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/ocamline/default.nix b/pkgs/development/ocaml-modules/ocamline/default.nix
index 7f5e1dd9197c..109adeb7443f 100644
--- a/pkgs/development/ocaml-modules/ocamline/default.nix
+++ b/pkgs/development/ocaml-modules/ocamline/default.nix
@@ -12,7 +12,7 @@ buildDunePackage (finalAttrs: {
     owner = "chrisnevers";
     repo = "ocamline";
     rev = finalAttrs.version;
-    sha256 = "Sljm/Bfr2Eo0d75tmJRuWUkkfHUYQ0g27+FzXBePnVg=";
+    hash = "sha256-Sljm/Bfr2Eo0d75tmJRuWUkkfHUYQ0g27+FzXBePnVg=";
   };
 
   propagatedBuildInputs = [ linenoise ];
diff --git a/pkgs/development/ocaml-modules/ocamlnet/default.nix b/pkgs/development/ocaml-modules/ocamlnet/default.nix
index 1591aeea6494..e8df6749ac90 100644
--- a/pkgs/development/ocaml-modules/ocamlnet/default.nix
+++ b/pkgs/development/ocaml-modules/ocamlnet/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "http://download.camlcity.org/download/ocamlnet-${version}.tar.gz";
-    sha256 = "1vlwxjxr946gdl61a1d7yk859cijq45f60dhn54ik3w4g6cx33pr";
+    hash = "sha256-+Y7RmXmEjxlJsbAB4wrBMrJU0PSnBRUMbc+QlLvsnO4=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/ocolor/default.nix b/pkgs/development/ocaml-modules/ocolor/default.nix
index ccf320053051..4bccc4dda44e 100644
--- a/pkgs/development/ocaml-modules/ocolor/default.nix
+++ b/pkgs/development/ocaml-modules/ocolor/default.nix
@@ -15,7 +15,7 @@ buildDunePackage (finalAttrs: {
     owner = "marc-chevalier";
     repo = "ocolor";
     tag = finalAttrs.version;
-    sha256 = "osQTZGJp9yDoKNa6WoyhViNbRg1ukcD0Jxiu4VxqeUc=";
+    hash = "sha256-osQTZGJp9yDoKNa6WoyhViNbRg1ukcD0Jxiu4VxqeUc=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/ocp-ocamlres/default.nix b/pkgs/development/ocaml-modules/ocp-ocamlres/default.nix
index 766758489fcc..48166cabd126 100644
--- a/pkgs/development/ocaml-modules/ocp-ocamlres/default.nix
+++ b/pkgs/development/ocaml-modules/ocp-ocamlres/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
     owner = "OCamlPro";
     repo = "ocp-ocamlres";
     rev = "v${version}";
-    sha256 = "0smfwrj8qhzknhzawygxi0vgl2af4vyi652fkma59rzjpvscqrnn";
+    hash = "sha256-1mbM9L7y51RUnU4UE/0mTgn6Noj9ea4+tPNDjGTmrmo=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/ocplib-endian/default.nix b/pkgs/development/ocaml-modules/ocplib-endian/default.nix
index 4af7e8474b3e..f4c8c7588bd4 100644
--- a/pkgs/development/ocaml-modules/ocplib-endian/default.nix
+++ b/pkgs/development/ocaml-modules/ocplib-endian/default.nix
@@ -14,7 +14,7 @@ buildDunePackage (finalAttrs: {
     owner = "OCamlPro";
     repo = "ocplib-endian";
     rev = finalAttrs.version;
-    sha256 = "sha256-THTlhOfXAPaqTt1qBkht+D67bw6M175QLvXoUMgjks4=";
+    hash = "sha256-THTlhOfXAPaqTt1qBkht+D67bw6M175QLvXoUMgjks4=";
   };
 
   postPatch = lib.optionalString (lib.versionAtLeast ocaml.version "5.0") ''
diff --git a/pkgs/development/ocaml-modules/octavius/default.nix b/pkgs/development/ocaml-modules/octavius/default.nix
index 5d962a143887..63ff6fa99283 100644
--- a/pkgs/development/ocaml-modules/octavius/default.nix
+++ b/pkgs/development/ocaml-modules/octavius/default.nix
@@ -12,7 +12,7 @@ buildDunePackage (finalAttrs: {
     owner = "ocaml-doc";
     repo = "octavius";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-/S6WpIo1c5J9uM3xgtAM/elhnsl0XimnIFsKy3ootbA=";
+    hash = "sha256-/S6WpIo1c5J9uM3xgtAM/elhnsl0XimnIFsKy3ootbA=";
   };
 
   minimalOCamlVersion = "4.03";
diff --git a/pkgs/development/ocaml-modules/ocurl/default.nix b/pkgs/development/ocaml-modules/ocurl/default.nix
index 6b760091428d..7647ea47eca9 100644
--- a/pkgs/development/ocaml-modules/ocurl/default.nix
+++ b/pkgs/development/ocaml-modules/ocurl/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/ygrek/ocurl/releases/download/${version}/ocurl-${version}.tar.gz";
-    sha256 = "sha256-4DWXGMh02s1VwLWW5d7h0jtMOUubWmBPGm1hghfWd2M=";
+    hash = "sha256-4DWXGMh02s1VwLWW5d7h0jtMOUubWmBPGm1hghfWd2M=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/odate/default.nix b/pkgs/development/ocaml-modules/odate/default.nix
index b8739e5fd346..8a95269fb646 100644
--- a/pkgs/development/ocaml-modules/odate/default.nix
+++ b/pkgs/development/ocaml-modules/odate/default.nix
@@ -15,7 +15,7 @@ buildDunePackage (finalAttrs: {
     owner = "hhugo";
     repo = "odate";
     rev = finalAttrs.version;
-    sha256 = "sha256-C11HpftrYOCVyWT31wrqo8FVZuP7mRUkRv5IDeAZ+To=";
+    hash = "sha256-C11HpftrYOCVyWT31wrqo8FVZuP7mRUkRv5IDeAZ+To=";
   };
 
   nativeBuildInputs = [ menhir ];
diff --git a/pkgs/development/ocaml-modules/omd/default.nix b/pkgs/development/ocaml-modules/omd/default.nix
index b4526e077c97..1a6e5de2a1f8 100644
--- a/pkgs/development/ocaml-modules/omd/default.nix
+++ b/pkgs/development/ocaml-modules/omd/default.nix
@@ -12,7 +12,7 @@ buildDunePackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/ocaml/omd/releases/download/${finalAttrs.version}/omd-${finalAttrs.version}.tbz";
-    sha256 = "sha256-YCPhZCYx8I9njrVyWCCHnte7Wj/+53fN7evCjB+F+ts=";
+    hash = "sha256-YCPhZCYx8I9njrVyWCCHnte7Wj/+53fN7evCjB+F+ts=";
   };
 
   preBuild = ''
diff --git a/pkgs/development/ocaml-modules/optint/default.nix b/pkgs/development/ocaml-modules/optint/default.nix
index aa87256c746f..732b2817a6da 100644
--- a/pkgs/development/ocaml-modules/optint/default.nix
+++ b/pkgs/development/ocaml-modules/optint/default.nix
@@ -10,7 +10,7 @@ buildDunePackage (finalAttrs: {
   pname = "optint";
   src = fetchurl {
     url = "https://github.com/mirage/optint/releases/download/v${finalAttrs.version}/optint-${finalAttrs.version}.tbz";
-    sha256 = "sha256-KVz/LBNLA4WxO6gdUAXZ+EG6QNSlAq7RDJl/I57xFHs=";
+    hash = "sha256-KVz/LBNLA4WxO6gdUAXZ+EG6QNSlAq7RDJl/I57xFHs=";
   };
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/parse-argv/default.nix b/pkgs/development/ocaml-modules/parse-argv/default.nix
index 2af0427210a4..1a870482d5fc 100644
--- a/pkgs/development/ocaml-modules/parse-argv/default.nix
+++ b/pkgs/development/ocaml-modules/parse-argv/default.nix
@@ -15,7 +15,7 @@ buildDunePackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/mirage/parse-argv/releases/download/v${finalAttrs.version}/parse-argv-v${finalAttrs.version}.tbz";
-    sha256 = "06dl04fcmwpkydzni2fzwrhk0bqypd55mgxfax9v82x65xrgj5gw";
+    hash = "sha256-/BX5ci+mC7RTV66/Wkq7Hi8wYebfiWh/8/PyyhwBtBk=";
   };
 
   propagatedBuildInputs = [ astring ];
diff --git a/pkgs/development/ocaml-modules/piqi-ocaml/default.nix b/pkgs/development/ocaml-modules/piqi-ocaml/default.nix
index c67cdaf47d47..02a138a58f48 100644
--- a/pkgs/development/ocaml-modules/piqi-ocaml/default.nix
+++ b/pkgs/development/ocaml-modules/piqi-ocaml/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     owner = "alavrik";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-6Luq49sbo+AqLSq57mc6fLhrRx0K6G5LCUIzkGPfqYo=";
+    hash = "sha256-6Luq49sbo+AqLSq57mc6fLhrRx0K6G5LCUIzkGPfqYo=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/piqi/default.nix b/pkgs/development/ocaml-modules/piqi/default.nix
index 520e07e5dc37..67e9660f0e62 100644
--- a/pkgs/development/ocaml-modules/piqi/default.nix
+++ b/pkgs/development/ocaml-modules/piqi/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     owner = "alavrik";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-qE+yybTn+kzbY0h8udhZYO+GwQPI/J/6p3LMmF12cFU=";
+    hash = "sha256-qE+yybTn+kzbY0h8udhZYO+GwQPI/J/6p3LMmF12cFU=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/portaudio/default.nix b/pkgs/development/ocaml-modules/portaudio/default.nix
index 01ecee3d399e..ef132bfc5835 100644
--- a/pkgs/development/ocaml-modules/portaudio/default.nix
+++ b/pkgs/development/ocaml-modules/portaudio/default.nix
@@ -14,7 +14,7 @@ buildDunePackage (finalAttrs: {
     owner = "savonet";
     repo = "ocaml-portaudio";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-rMSE+ta7ughjjCnz4oho1D3VGaAsUlLtxizvxZT0/cQ=";
+    hash = "sha256-rMSE+ta7ughjjCnz4oho1D3VGaAsUlLtxizvxZT0/cQ=";
   };
 
   buildInputs = [ dune-configurator ];
diff --git a/pkgs/development/ocaml-modules/pprint/default.nix b/pkgs/development/ocaml-modules/pprint/default.nix
index 369f075f8893..bc3e38f3a085 100644
--- a/pkgs/development/ocaml-modules/pprint/default.nix
+++ b/pkgs/development/ocaml-modules/pprint/default.nix
@@ -14,7 +14,7 @@ buildDunePackage (finalAttrs: {
     owner = "fpottier";
     repo = "pprint";
     rev = finalAttrs.version;
-    sha256 = "sha256-avf71vAgCL1MU8O7Q3FNN3wEdCDtbNZP0ipETnn8AqA=";
+    hash = "sha256-avf71vAgCL1MU8O7Q3FNN3wEdCDtbNZP0ipETnn8AqA=";
   };
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/ppx_bap/default.nix b/pkgs/development/ocaml-modules/ppx_bap/default.nix
index e8d4f8159e85..b240671e1535 100644
--- a/pkgs/development/ocaml-modules/ppx_bap/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_bap/default.nix
@@ -26,7 +26,7 @@ buildDunePackage (finalAttrs: {
     owner = "BinaryAnalysisPlatform";
     repo = "ppx_bap";
     rev = "v${finalAttrs.version}";
-    sha256 = "1c6rcdp8bicdiwqc2mb59cl9l2vxlp3y8hmnr9x924fq7acly248";
+    hash = "sha256-iAhPmTrYEZF6yrZC5MelfQuaKEtlVcEwj43FhW5j2bA=";
   };
 
   # Support ppx_expect
diff --git a/pkgs/development/ocaml-modules/ppx_blob/default.nix b/pkgs/development/ocaml-modules/ppx_blob/default.nix
index 1406eab9ba7b..146dc24868bd 100644
--- a/pkgs/development/ocaml-modules/ppx_blob/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_blob/default.nix
@@ -15,7 +15,7 @@ buildDunePackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/johnwhitington/ppx_blob/releases/download/${finalAttrs.version}/ppx_blob-${finalAttrs.version}.tbz";
-    sha256 = "sha256-8RXpCl8Qdc7cnZMKuRJx+GcOzk3uENwRR6s5uK+1cOQ=";
+    hash = "sha256-8RXpCl8Qdc7cnZMKuRJx+GcOzk3uENwRR6s5uK+1cOQ=";
   };
 
   checkInputs = [ alcotest ];
diff --git a/pkgs/development/ocaml-modules/ppx_derivers/default.nix b/pkgs/development/ocaml-modules/ppx_derivers/default.nix
index a66875c4096a..280bb14a4886 100644
--- a/pkgs/development/ocaml-modules/ppx_derivers/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_derivers/default.nix
@@ -14,7 +14,7 @@ buildDunePackage (finalAttrs: {
     owner = "diml";
     repo = "ppx_derivers";
     rev = finalAttrs.version;
-    sha256 = "0yqvqw58hbx1a61wcpbnl9j30n495k23qmyy2xwczqs63mn2nkpn";
+    hash = "sha256-9k4rbB1G4894F95XPMQsiVgwZKJ2XcaDUaEviArHG3s=";
   };
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/ppx_deriving_cmdliner/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_cmdliner/default.nix
index 46d0e729a6bd..6d662571db64 100644
--- a/pkgs/development/ocaml-modules/ppx_deriving_cmdliner/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_deriving_cmdliner/default.nix
@@ -21,7 +21,7 @@ buildDunePackage (finalAttrs: {
     owner = "hammerlab";
     repo = "ppx_deriving_cmdliner";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-/22KLQnxu3e2ZSca6ZLxTJDfv/rsmgCUkJnZC0RwRi8";
+    hash = "sha256-/22KLQnxu3e2ZSca6ZLxTJDfv/rsmgCUkJnZC0RwRi8";
   };
 
   patches = [
@@ -29,7 +29,7 @@ buildDunePackage (finalAttrs: {
     # remove when a new version is released
     (fetchpatch {
       url = "https://patch-diff.githubusercontent.com/raw/hammerlab/ppx_deriving_cmdliner/pull/50.patch";
-      sha256 = "sha256-FfUfEAsyobwZ99+s5sFAaCE6Xgx7jLr/q79OxDbGcvQ=";
+      hash = "sha256-FfUfEAsyobwZ99+s5sFAaCE6Xgx7jLr/q79OxDbGcvQ=";
     })
   ];
 
diff --git a/pkgs/development/ocaml-modules/ppx_deriving_protobuf/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_protobuf/default.nix
index 06b733c6b958..0d03a5b85505 100644
--- a/pkgs/development/ocaml-modules/ppx_deriving_protobuf/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_deriving_protobuf/default.nix
@@ -16,7 +16,7 @@ buildDunePackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/ocaml-ppx/ppx_deriving_protobuf/releases/download/v${finalAttrs.version}/ppx_deriving_protobuf-v${finalAttrs.version}.tbz";
-    sha256 = "1dc1vxnkd0cnrgac5v3zbaj2lq1d2w8118mp1cmsdxylp06yz1sj";
+    hash = "sha256-UofvDbjU96YrC7eiEBAXLWAqpFp/7MLUy5aBNm3fgbU=";
   };
 
   nativeBuildInputs = [ cppo ];
diff --git a/pkgs/development/ocaml-modules/ppx_gen_rec/default.nix b/pkgs/development/ocaml-modules/ppx_gen_rec/default.nix
index f74ffe3fd795..065af7a46d3b 100644
--- a/pkgs/development/ocaml-modules/ppx_gen_rec/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_gen_rec/default.nix
@@ -11,7 +11,7 @@ buildDunePackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/flowtype/ocaml-ppx_gen_rec/releases/download/v${finalAttrs.version}/ppx_gen_rec-v${finalAttrs.version}.tbz";
-    sha256 = "sha256-/mMj5UT22KQGVy1sjgEoOgPzyCYyeDPtWJYNDvQ9nlk=";
+    hash = "sha256-/mMj5UT22KQGVy1sjgEoOgPzyCYyeDPtWJYNDvQ9nlk=";
   };
 
   minimalOCamlVersion = "4.07";
diff --git a/pkgs/development/ocaml-modules/ppx_monad/default.nix b/pkgs/development/ocaml-modules/ppx_monad/default.nix
index d68fb092328f..d07c53324a3f 100644
--- a/pkgs/development/ocaml-modules/ppx_monad/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_monad/default.nix
@@ -15,7 +15,7 @@ buildDunePackage (finalAttrs: {
     owner = "niols";
     repo = "ppx_monad";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-cbguAddSlUxBK7pmT7vNmtJW9TrVZZjdSJRMT3lqxOA=";
+    hash = "sha256-cbguAddSlUxBK7pmT7vNmtJW9TrVZZjdSJRMT3lqxOA=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/ppx_show/default.nix b/pkgs/development/ocaml-modules/ppx_show/default.nix
index 02a8b4baa3cb..a0b99ac68b82 100644
--- a/pkgs/development/ocaml-modules/ppx_show/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_show/default.nix
@@ -14,7 +14,7 @@ buildDunePackage (finalAttrs: {
     owner = "thierry-martinez";
     repo = "ppx_show";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-YwWAdOtb0zg2hqNkGRiigz/Pci8Jy/QD+WyUEohEsns=";
+    hash = "sha256-YwWAdOtb0zg2hqNkGRiigz/Pci8Jy/QD+WyUEohEsns=";
   };
 
   buildInputs = [
diff --git a/pkgs/development/ocaml-modules/ppx_tools_versioned/default.nix b/pkgs/development/ocaml-modules/ppx_tools_versioned/default.nix
index 0fa33aeb92b7..32ec26896f75 100644
--- a/pkgs/development/ocaml-modules/ppx_tools_versioned/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_tools_versioned/default.nix
@@ -15,7 +15,7 @@ buildDunePackage (finalAttrs: {
     owner = "ocaml-ppx";
     repo = "ppx_tools_versioned";
     rev = finalAttrs.version;
-    sha256 = "07lnj4yzwvwyh5fhpp1dxrys4ddih15jhgqjn59pmgxinbnddi66";
+    hash = "sha256-xsTW7LKxv3pTsRI/KEuAsTWife4t3AtdgZ5v/j2Rlh4=";
   };
 
   propagatedBuildInputs = [ ocaml-migrate-parsetree ];
diff --git a/pkgs/development/ocaml-modules/printbox/default.nix b/pkgs/development/ocaml-modules/printbox/default.nix
index 3440313bcb1a..18cfe4abd3a1 100644
--- a/pkgs/development/ocaml-modules/printbox/default.nix
+++ b/pkgs/development/ocaml-modules/printbox/default.nix
@@ -17,7 +17,7 @@ buildDunePackage (finalAttrs: {
     owner = "c-cube";
     repo = "printbox";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-PQbr2sjASoWz0OHAMV6buAJERpnUJxVpLAigIVnADIc=";
+    hash = "sha256-PQbr2sjASoWz0OHAMV6buAJERpnUJxVpLAigIVnADIc=";
   };
 
   nativeCheckInputs = [ mdx.bin ];
diff --git a/pkgs/development/ocaml-modules/process/default.nix b/pkgs/development/ocaml-modules/process/default.nix
index ad1c2d96b6c0..68a1eaf5777c 100644
--- a/pkgs/development/ocaml-modules/process/default.nix
+++ b/pkgs/development/ocaml-modules/process/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
     owner = "dsheets";
     repo = "ocaml-process";
     rev = version;
-    sha256 = "0m1ldah5r9gcq09d9jh8lhvr77910dygx5m309k1jm60ah9mdcab";
+    hash = "sha256-S7FWE1TAVBlmAqOW/nwDIZ2TN6QIytQSwOylXKBqNFQ=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/promise_jsoo/default.nix b/pkgs/development/ocaml-modules/promise_jsoo/default.nix
index 91b88031a86b..2dfbf23b348d 100644
--- a/pkgs/development/ocaml-modules/promise_jsoo/default.nix
+++ b/pkgs/development/ocaml-modules/promise_jsoo/default.nix
@@ -17,7 +17,7 @@ buildDunePackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/mnxn/promise_jsoo/releases/download/v${finalAttrs.version}/promise_jsoo-v${finalAttrs.version}.tbz";
-    sha256 = "00pjnsbv0yv3hhxbbl8dsljgr95kjgi9w8j1x46gjyxg9zayrxzl";
+    hash = "sha256-9Pfs1U+ve/kM6UEinuKTs6T8JNUN0bU6hGN7sJe28gI=";
   };
 
   buildInputs = [
diff --git a/pkgs/development/ocaml-modules/pulseaudio/default.nix b/pkgs/development/ocaml-modules/pulseaudio/default.nix
index e59705a095a0..3474f475e7aa 100644
--- a/pkgs/development/ocaml-modules/pulseaudio/default.nix
+++ b/pkgs/development/ocaml-modules/pulseaudio/default.nix
@@ -15,7 +15,7 @@ buildDunePackage (finalAttrs: {
     owner = "savonet";
     repo = "ocaml-pulseaudio";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-eG2HS5g3ycDftRDyXGBwPJE7VRnLXNUgcEgNfVm//ds=";
+    hash = "sha256-eG2HS5g3ycDftRDyXGBwPJE7VRnLXNUgcEgNfVm//ds=";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/development/ocaml-modules/pure-splitmix/default.nix b/pkgs/development/ocaml-modules/pure-splitmix/default.nix
index aa58f0dc6f43..952971dd8e65 100644
--- a/pkgs/development/ocaml-modules/pure-splitmix/default.nix
+++ b/pkgs/development/ocaml-modules/pure-splitmix/default.nix
@@ -12,7 +12,7 @@ buildDunePackage (finalAttrs: {
     owner = "Lysxia";
     repo = "pure-splitmix";
     rev = finalAttrs.version;
-    sha256 = "RUnsAB4hMV87ItCyGhc47bHGY1iOwVv9kco2HxnzqbU=";
+    hash = "sha256-RUnsAB4hMV87ItCyGhc47bHGY1iOwVv9kco2HxnzqbU=";
   };
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/qtest/default.nix b/pkgs/development/ocaml-modules/qtest/default.nix
index a9d71597d44a..e95f2a8120bb 100644
--- a/pkgs/development/ocaml-modules/qtest/default.nix
+++ b/pkgs/development/ocaml-modules/qtest/default.nix
@@ -13,7 +13,7 @@ buildDunePackage (finalAttrs: {
     owner = "vincent-hugot";
     repo = "qtest";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-VLY8+Nu6md0szW4RVxTFwlSQ9kyrgUqf7wQEA6GW8BE=";
+    hash = "sha256-VLY8+Nu6md0szW4RVxTFwlSQ9kyrgUqf7wQEA6GW8BE=";
   };
 
   preBuild = ''
diff --git a/pkgs/development/ocaml-modules/react/default.nix b/pkgs/development/ocaml-modules/react/default.nix
index 4cd701032331..34591bfc0d28 100644
--- a/pkgs/development/ocaml-modules/react/default.nix
+++ b/pkgs/development/ocaml-modules/react/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://erratique.ch/software/react/releases/react-${version}.tbz";
-    sha256 = "sha256-xK3TFdbx8VPRFe58qN1gwSZf9NQIwmYSX8tRJP0ij5k=";
+    hash = "sha256-xK3TFdbx8VPRFe58qN1gwSZf9NQIwmYSX8tRJP0ij5k=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/reactivedata/default.nix b/pkgs/development/ocaml-modules/reactivedata/default.nix
index 2c9b1ac42c7a..f6aac549b3dd 100644
--- a/pkgs/development/ocaml-modules/reactivedata/default.nix
+++ b/pkgs/development/ocaml-modules/reactivedata/default.nix
@@ -15,7 +15,7 @@ buildDunePackage (finalAttrs: {
     owner = "ocsigen";
     repo = "reactiveData";
     rev = finalAttrs.version;
-    sha256 = "sha256-MO9WMe1k2QcC5RynE6uZHohmu3QlpTHvAkvQNgu3P90=";
+    hash = "sha256-MO9WMe1k2QcC5RynE6uZHohmu3QlpTHvAkvQNgu3P90=";
   };
 
   propagatedBuildInputs = [ react ];
diff --git a/pkgs/development/ocaml-modules/rebez/default.nix b/pkgs/development/ocaml-modules/rebez/default.nix
index b3602e7a1b0b..33f0d3a2c350 100644
--- a/pkgs/development/ocaml-modules/rebez/default.nix
+++ b/pkgs/development/ocaml-modules/rebez/default.nix
@@ -13,7 +13,7 @@ buildDunePackage {
     owner = "jchavarri";
     repo = "rebez";
     rev = "03fa3b707abb28fdd710eb9e57ba40d9cd6ae163";
-    sha256 = "sha256-khZSwtwW+mP/EvAvIZMQyOb6FgNR+gmzpBZoD9ZPkpY=";
+    hash = "sha256-khZSwtwW+mP/EvAvIZMQyOb6FgNR+gmzpBZoD9ZPkpY=";
   };
 
   nativeBuildInputs = [ reason ];
diff --git a/pkgs/development/ocaml-modules/reperf/default.nix b/pkgs/development/ocaml-modules/reperf/default.nix
index 20ad0486d57c..51f4a44c7138 100644
--- a/pkgs/development/ocaml-modules/reperf/default.nix
+++ b/pkgs/development/ocaml-modules/reperf/default.nix
@@ -14,7 +14,7 @@ buildDunePackage {
     owner = "bryphe";
     repo = "reperf";
     rev = "68ef2f96899c09e6ac7d929b0375f7a806aee067";
-    sha256 = "sha256-ASujTsH4eDAYLNalB9Xt1p3C8x+FI0kMldZBYaXMCWc=";
+    hash = "sha256-ASujTsH4eDAYLNalB9Xt1p3C8x+FI0kMldZBYaXMCWc=";
   };
 
   postPatch = ''
diff --git a/pkgs/development/ocaml-modules/rfc7748/default.nix b/pkgs/development/ocaml-modules/rfc7748/default.nix
index 392cf13e0e2c..803e40d7b2fe 100644
--- a/pkgs/development/ocaml-modules/rfc7748/default.nix
+++ b/pkgs/development/ocaml-modules/rfc7748/default.nix
@@ -17,7 +17,7 @@ buildDunePackage (finalAttrs: {
     owner = "burgerdev";
     repo = "ocaml-rfc7748";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-mgZooyfxrKBVQFn01B8PULmFUW9Zq5HJfgHCSJSkJo4=";
+    hash = "sha256-mgZooyfxrKBVQFn01B8PULmFUW9Zq5HJfgHCSJSkJo4=";
   };
 
   # Compatibility with OCaml 5.0
diff --git a/pkgs/development/ocaml-modules/rresult/default.nix b/pkgs/development/ocaml-modules/rresult/default.nix
index 43a860367b58..a2fc0a2270a6 100644
--- a/pkgs/development/ocaml-modules/rresult/default.nix
+++ b/pkgs/development/ocaml-modules/rresult/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   version = "0.7.0";
   src = fetchurl {
     url = "https://erratique.ch/software/rresult/releases/rresult-${version}.tbz";
-    sha256 = "sha256-Eap/W4NGDmBDHjFU4+MsBx1G4VHqV2DPJDd4Bb+XVUA=";
+    hash = "sha256-Eap/W4NGDmBDHjFU4+MsBx1G4VHqV2DPJDd4Bb+XVUA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/shine/default.nix b/pkgs/development/ocaml-modules/shine/default.nix
index c21bfed34012..d9e98efb8a6a 100644
--- a/pkgs/development/ocaml-modules/shine/default.nix
+++ b/pkgs/development/ocaml-modules/shine/default.nix
@@ -14,7 +14,7 @@ buildDunePackage rec {
     owner = "savonet";
     repo = "ocaml-shine";
     tag = "v${version}";
-    sha256 = "sha256-x/ubqPXT89GWYV9KIyzny0rJDB3TBurLX71i0DlvHLU=";
+    hash = "sha256-x/ubqPXT89GWYV9KIyzny0rJDB3TBurLX71i0DlvHLU=";
   };
 
   buildInputs = [ dune-configurator ];
diff --git a/pkgs/development/ocaml-modules/simple-diff/default.nix b/pkgs/development/ocaml-modules/simple-diff/default.nix
index 6f0da0d593a6..d013a0726ebe 100644
--- a/pkgs/development/ocaml-modules/simple-diff/default.nix
+++ b/pkgs/development/ocaml-modules/simple-diff/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
     owner = "gjaldon";
     repo = "simple_diff";
     rev = "v${version}";
-    sha256 = "sha256-OaKECUBCCt9KfdRJf3HcXTUJVxKKdYtnzOHpMPOllrk=";
+    hash = "sha256-OaKECUBCCt9KfdRJf3HcXTUJVxKKdYtnzOHpMPOllrk=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/slug/default.nix b/pkgs/development/ocaml-modules/slug/default.nix
index 55657d32c454..81beaa50bb58 100644
--- a/pkgs/development/ocaml-modules/slug/default.nix
+++ b/pkgs/development/ocaml-modules/slug/default.nix
@@ -18,7 +18,7 @@ buildDunePackage rec {
     owner = "thangngoc89";
     repo = "ocaml-slug";
     rev = version;
-    sha256 = "sha256-pIk/0asSyibXbwmBSBuLwl2SS9aw6dNDDvwO+1VJGf8=";
+    hash = "sha256-pIk/0asSyibXbwmBSBuLwl2SS9aw6dNDDvwO+1VJGf8=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/sosa/default.nix b/pkgs/development/ocaml-modules/sosa/default.nix
index 2182e1ba4ce6..93dd25d3ef75 100644
--- a/pkgs/development/ocaml-modules/sosa/default.nix
+++ b/pkgs/development/ocaml-modules/sosa/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
     owner = "hammerlab";
     repo = "sosa";
     rev = "sosa.${version}";
-    sha256 = "053hdv6ww0q4mivajj4iyp7krfvgq8zajq9d8x4mia4lid7j0dyk";
+    hash = "sha256-0zcgT4uUqFhJRy1hqT7Cb7s8z/WRSKl2rAQDzs1ucBQ=";
   };
 
   postPatch = lib.optionalString (lib.versionAtLeast ocaml.version "4.07") ''
diff --git a/pkgs/development/ocaml-modules/soundtouch/default.nix b/pkgs/development/ocaml-modules/soundtouch/default.nix
index 692e843660d4..5116fe290d99 100644
--- a/pkgs/development/ocaml-modules/soundtouch/default.nix
+++ b/pkgs/development/ocaml-modules/soundtouch/default.nix
@@ -14,7 +14,7 @@ buildDunePackage rec {
     owner = "savonet";
     repo = "ocaml-soundtouch";
     rev = "v${version}";
-    sha256 = "sha256-81Mhk4PZx4jGrVIevzMslvVbKzipzDzHWnbtOjeZCI8=";
+    hash = "sha256-81Mhk4PZx4jGrVIevzMslvVbKzipzDzHWnbtOjeZCI8=";
   };
 
   buildInputs = [ dune-configurator ];
diff --git a/pkgs/development/ocaml-modules/stdcompat/default.nix b/pkgs/development/ocaml-modules/stdcompat/default.nix
index 6409fb8fc2e5..6c9530106047 100644
--- a/pkgs/development/ocaml-modules/stdcompat/default.nix
+++ b/pkgs/development/ocaml-modules/stdcompat/default.nix
@@ -13,7 +13,7 @@ buildDunePackage rec {
 
   src = fetchurl {
     url = "https://github.com/ocamllibs/stdcompat/archive/refs/tags/${version}.tar.gz";
-    sha256 = "sha256-RSJ9AgUEmt23QZCk60ETIXmkJhG7knQe+s8wNxxIHm4=";
+    hash = "sha256-RSJ9AgUEmt23QZCk60ETIXmkJhG7knQe+s8wNxxIHm4=";
   };
 
   patches = [ ./ocaml-4_14_3.patch ];
diff --git a/pkgs/development/ocaml-modules/stdint/default.nix b/pkgs/development/ocaml-modules/stdint/default.nix
index 550523b369e2..4b124ef55b15 100644
--- a/pkgs/development/ocaml-modules/stdint/default.nix
+++ b/pkgs/development/ocaml-modules/stdint/default.nix
@@ -16,7 +16,7 @@ buildDunePackage rec {
 
   src = fetchurl {
     url = "https://github.com/andrenth/ocaml-stdint/releases/download/${version}/stdint-${version}.tbz";
-    sha256 = "sha256-FWAZjYvJx68+qVLEDavoJmZpQhDsw/35u/60MhHpd+Y=";
+    hash = "sha256-FWAZjYvJx68+qVLEDavoJmZpQhDsw/35u/60MhHpd+Y=";
   };
 
   # 1. disable remaining broken tests, see
diff --git a/pkgs/development/ocaml-modules/stdlib-shims/default.nix b/pkgs/development/ocaml-modules/stdlib-shims/default.nix
index 3c3625c8c351..d980b63f8e7d 100644
--- a/pkgs/development/ocaml-modules/stdlib-shims/default.nix
+++ b/pkgs/development/ocaml-modules/stdlib-shims/default.nix
@@ -10,7 +10,7 @@ buildDunePackage rec {
   version = "0.3.0";
   src = fetchurl {
     url = "https://github.com/ocaml/${pname}/releases/download/${version}/${pname}-${version}.tbz";
-    sha256 = "0jnqsv6pqp5b5g7lcjwgd75zqqvcwcl5a32zi03zg1kvj79p5gxs";
+    hash = "sha256-ur9y05F7hvcHiF8MVSjjbGP8y2mPS0bPK6tcfM3W2Eo=";
   };
   doCheck = true;
   meta = {
diff --git a/pkgs/development/ocaml-modules/stringext/default.nix b/pkgs/development/ocaml-modules/stringext/default.nix
index 830185e89054..e67d654ac03e 100644
--- a/pkgs/development/ocaml-modules/stringext/default.nix
+++ b/pkgs/development/ocaml-modules/stringext/default.nix
@@ -19,7 +19,7 @@ buildDunePackage {
   duneVersion = "3";
   src = fetchurl {
     url = "https://github.com/rgrinberg/stringext/releases/download/${version}/stringext-${version}.tbz";
-    sha256 = "1sh6nafi3i9773j5mlwwz3kxfzdjzsfqj2qibxhigawy5vazahfv";
+    hash = "sha256-20H11S6eqxdhXxELiZ3+sn3X5/ic01rkOCfFEZ2yBuo=";
   };
 
   checkInputs = [
diff --git a/pkgs/development/ocaml-modules/taglib/default.nix b/pkgs/development/ocaml-modules/taglib/default.nix
index 87375a77bff5..769a04caa236 100644
--- a/pkgs/development/ocaml-modules/taglib/default.nix
+++ b/pkgs/development/ocaml-modules/taglib/default.nix
@@ -16,7 +16,7 @@ buildDunePackage rec {
     owner = "savonet";
     repo = "ocaml-taglib";
     rev = "v${version}";
-    sha256 = "sha256-tAvzVr0PW1o0kKFxdi/ks4obqnyBm8YfiiFupXZkUho=";
+    hash = "sha256-tAvzVr0PW1o0kKFxdi/ks4obqnyBm8YfiiFupXZkUho=";
   };
 
   minimalOCamlVersion = "4.05.0"; # Documented version 4.02.0. 4.05.0 actually required.
diff --git a/pkgs/development/ocaml-modules/tdigest/default.nix b/pkgs/development/ocaml-modules/tdigest/default.nix
index 1c52e04892fa..49df766e4ce6 100644
--- a/pkgs/development/ocaml-modules/tdigest/default.nix
+++ b/pkgs/development/ocaml-modules/tdigest/default.nix
@@ -15,7 +15,7 @@ buildDunePackage rec {
     owner = "SGrondin";
     repo = pname;
     rev = version;
-    sha256 = "sha256-faJ8ZQ7AWDHWfyQ2jq6+8TMe4G4NLjqHxYzLzt2LGh4=";
+    hash = "sha256-faJ8ZQ7AWDHWfyQ2jq6+8TMe4G4NLjqHxYzLzt2LGh4=";
   };
 
   minimalOCamlVersion = "5.1";
diff --git a/pkgs/development/ocaml-modules/telegraml/default.nix b/pkgs/development/ocaml-modules/telegraml/default.nix
index 5fbbf1d3d25c..f8a08cfab249 100644
--- a/pkgs/development/ocaml-modules/telegraml/default.nix
+++ b/pkgs/development/ocaml-modules/telegraml/default.nix
@@ -16,7 +16,7 @@ buildDunePackage {
     owner = "nv-vn";
     repo = "TelegraML";
     rev = "3e28933a287e5eacd34c46b434c487f155397abc";
-    sha256 = "sha256-2bMHARatwl8Zl/fWppvwbH6Ut+igJVKzwyQb8Q4gem4=";
+    hash = "sha256-2bMHARatwl8Zl/fWppvwbH6Ut+igJVKzwyQb8Q4gem4=";
   };
 
   postPatch = ''
diff --git a/pkgs/development/ocaml-modules/tezos-base58/default.nix b/pkgs/development/ocaml-modules/tezos-base58/default.nix
index 92c46f1db920..d9410c03f3ad 100644
--- a/pkgs/development/ocaml-modules/tezos-base58/default.nix
+++ b/pkgs/development/ocaml-modules/tezos-base58/default.nix
@@ -13,7 +13,7 @@ buildDunePackage rec {
 
   src = fetchurl {
     url = "https://github.com/tarides/tezos-base58/releases/download/${version}/${pname}-${version}.tbz";
-    sha256 = "14w2pff5dy6mxnz588pxaf2k8xpkd51sbsys065wr51kbv1f36da";
+    hash = "sha256-qpnhwl4zlMyLAdrrpUNp83Y0hVP9IlS+7dX4Vpy7gpM=";
   };
 
   minimalOCamlVersion = "4.08";
diff --git a/pkgs/development/ocaml-modules/thread-table/default.nix b/pkgs/development/ocaml-modules/thread-table/default.nix
index 313fad83569a..78e894b71cff 100644
--- a/pkgs/development/ocaml-modules/thread-table/default.nix
+++ b/pkgs/development/ocaml-modules/thread-table/default.nix
@@ -14,7 +14,7 @@ buildDunePackage rec {
 
   src = fetchurl {
     url = "https://github.com/ocaml-multicore/${pname}/releases/download/${version}/${pname}-${version}.tbz";
-    sha256 = "pIzYhGNZfflELEuqaczAYJHKd7px5DjTYJ+64PO4Hd0=";
+    hash = "sha256-pIzYhGNZfflELEuqaczAYJHKd7px5DjTYJ+64PO4Hd0=";
   };
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/timed/default.nix b/pkgs/development/ocaml-modules/timed/default.nix
index 67648a7b5c74..03cf6604ebbc 100644
--- a/pkgs/development/ocaml-modules/timed/default.nix
+++ b/pkgs/development/ocaml-modules/timed/default.nix
@@ -14,7 +14,7 @@ buildDunePackage rec {
     owner = "rlepigre";
     repo = "ocaml-${pname}";
     rev = version;
-    sha256 = "sha256-wUoI9j/j0IGYW2NfJHmyR2XEYfYejyoYLWnKsuWdFas=";
+    hash = "sha256-wUoI9j/j0IGYW2NfJHmyR2XEYfYejyoYLWnKsuWdFas=";
   };
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/tiny_httpd/default.nix b/pkgs/development/ocaml-modules/tiny_httpd/default.nix
index 4ea3551aae83..ec7964d953f5 100644
--- a/pkgs/development/ocaml-modules/tiny_httpd/default.nix
+++ b/pkgs/development/ocaml-modules/tiny_httpd/default.nix
@@ -16,7 +16,7 @@ buildDunePackage rec {
     owner = "c-cube";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-9L4WCduQNj5Jd/u3SozuXiGTkgojwfGIP5KgQmnWgQw=";
+    hash = "sha256-9L4WCduQNj5Jd/u3SozuXiGTkgojwfGIP5KgQmnWgQw=";
   };
 
   buildInputs = [ result ];
diff --git a/pkgs/development/ocaml-modules/tsort/default.nix b/pkgs/development/ocaml-modules/tsort/default.nix
index d23c4473e480..7cb9d7b0bb90 100644
--- a/pkgs/development/ocaml-modules/tsort/default.nix
+++ b/pkgs/development/ocaml-modules/tsort/default.nix
@@ -12,7 +12,7 @@ buildDunePackage rec {
     owner = "dmbaturin";
     repo = "ocaml-tsort";
     rev = version;
-    sha256 = "sha256-/gxjXDRhQdbt0ZBdCNk/j1oWhAbm2UOfye2D9QvPr3o=";
+    hash = "sha256-/gxjXDRhQdbt0ZBdCNk/j1oWhAbm2UOfye2D9QvPr3o=";
   };
 
   propagatedBuildInputs = [ containers ];
diff --git a/pkgs/development/ocaml-modules/twt/default.nix b/pkgs/development/ocaml-modules/twt/default.nix
index 3965d87e2834..666e797c6324 100644
--- a/pkgs/development/ocaml-modules/twt/default.nix
+++ b/pkgs/development/ocaml-modules/twt/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     owner = "mlin";
     repo = "twt";
     rev = "v${version}";
-    sha256 = "sha256-xbjLPd7P1KyuC3i6WHLBcdLwd14atcBsd5ER+l97KAk=";
+    hash = "sha256-xbjLPd7P1KyuC3i6WHLBcdLwd14atcBsd5ER+l97KAk=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/ubase/default.nix b/pkgs/development/ocaml-modules/ubase/default.nix
index 41c2ef5d6fd0..c05b15ca8326 100644
--- a/pkgs/development/ocaml-modules/ubase/default.nix
+++ b/pkgs/development/ocaml-modules/ubase/default.nix
@@ -14,7 +14,7 @@ buildDunePackage rec {
     owner = "sanette";
     repo = "ubase";
     tag = version;
-    sha256 = "sha256-zmYjWEk0r1h87RczCJu2tYlS79F/pAiBt16BplPmA7c=";
+    hash = "sha256-zmYjWEk0r1h87RczCJu2tYlS79F/pAiBt16BplPmA7c=";
   };
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/uchar/default.nix b/pkgs/development/ocaml-modules/uchar/default.nix
index 20162813c3cc..a482a7e0a75f 100644
--- a/pkgs/development/ocaml-modules/uchar/default.nix
+++ b/pkgs/development/ocaml-modules/uchar/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/ocaml/uchar/releases/download/v${version}/uchar-${version}.tbz";
-    sha256 = "1w2saw7zanf9m9ffvz2lvcxvlm118pws2x1wym526xmydhqpyfa7";
+    hash = "sha256-Rzl/MWy+diNK9Tx0oflFIVS6O9tU/O1cqslZ9Q9XWvA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/unisim_archisec/default.nix b/pkgs/development/ocaml-modules/unisim_archisec/default.nix
index e214002f1273..4fdd77ce472e 100644
--- a/pkgs/development/ocaml-modules/unisim_archisec/default.nix
+++ b/pkgs/development/ocaml-modules/unisim_archisec/default.nix
@@ -10,7 +10,7 @@ buildDunePackage {
 
   src = fetchurl {
     url = "https://github.com/binsec/unisim_archisec/releases/download/0.0.13/unisim_archisec-0.0.13.tbz";
-    sha256 = "sha256-pDLbsF6n4HSGQyWWEb7/RWK+nCWfS+p6Dy/G5jlnlk0=";
+    hash = "sha256-pDLbsF6n4HSGQyWWEb7/RWK+nCWfS+p6Dy/G5jlnlk0=";
   };
 
   duneVersion = "3";
diff --git a/pkgs/development/ocaml-modules/unix-errno/default.nix b/pkgs/development/ocaml-modules/unix-errno/default.nix
index acec4585877b..c08fe16ce2cf 100644
--- a/pkgs/development/ocaml-modules/unix-errno/default.nix
+++ b/pkgs/development/ocaml-modules/unix-errno/default.nix
@@ -15,7 +15,7 @@ buildDunePackage rec {
 
   src = fetchurl {
     url = "https://github.com/xapi-project/ocaml-unix-errno/releases/download/${version}/unix-errno-${version}.tbz";
-    sha256 = "sha256-LWqbyGcxs6f/FcOPo3JYR3U+AL0JHeWCiGjuYhxxrWU=";
+    hash = "sha256-LWqbyGcxs6f/FcOPo3JYR3U+AL0JHeWCiGjuYhxxrWU=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/uri/default.nix b/pkgs/development/ocaml-modules/uri/default.nix
index 86185efcab6a..1ef346d16ae1 100644
--- a/pkgs/development/ocaml-modules/uri/default.nix
+++ b/pkgs/development/ocaml-modules/uri/default.nix
@@ -16,7 +16,7 @@ buildDunePackage rec {
 
   src = fetchurl {
     url = "https://github.com/mirage/ocaml-${pname}/releases/download/v${version}/${pname}-${version}.tbz";
-    sha256 = "cdabaf6ef5cd2161e59cc7b74c6e4a68ecb80a9f4e96002e338e1b6bf17adec4";
+    hash = "sha256-zauvbvXNIWHlnMe3TG5KaOy4Cp9OlgAuM44ba/F63sQ=";
   };
 
   checkInputs = [ ounit ];
diff --git a/pkgs/development/ocaml-modules/vlq/default.nix b/pkgs/development/ocaml-modules/vlq/default.nix
index 984c20586737..483d179a4b08 100644
--- a/pkgs/development/ocaml-modules/vlq/default.nix
+++ b/pkgs/development/ocaml-modules/vlq/default.nix
@@ -12,7 +12,7 @@ buildDunePackage rec {
 
   src = fetchurl {
     url = "https://github.com/flowtype/ocaml-vlq/releases/download/v${version}/vlq-v${version}.tbz";
-    sha256 = "02wr9ph4q0nxmqgbc67ydf165hmrdv9b655krm2glc3ahb6larxi";
+    hash = "sha256-sWdFzYJqMPpEzbMUs9JuucJigmv+GLYert0CTOBNmQs=";
   };
 
   buildInputs = [ dune-configurator ];
diff --git a/pkgs/development/ocaml-modules/webbrowser/default.nix b/pkgs/development/ocaml-modules/webbrowser/default.nix
index 348991dca958..d72d7b8e5281 100644
--- a/pkgs/development/ocaml-modules/webbrowser/default.nix
+++ b/pkgs/development/ocaml-modules/webbrowser/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   version = "0.6.2";
   src = fetchurl {
     url = "https://erratique.ch/software/webbrowser/releases/webbrowser-${version}.tbz";
-    sha256 = "sha256-4SYAf1Qo7aUiCp5587wO1VvjcQHP3NBXeFfAaHE/s+A=";
+    hash = "sha256-4SYAf1Qo7aUiCp5587wO1VvjcQHP3NBXeFfAaHE/s+A=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/webmachine/default.nix b/pkgs/development/ocaml-modules/webmachine/default.nix
index 3cd3fb98e481..93fdcc4b18cd 100644
--- a/pkgs/development/ocaml-modules/webmachine/default.nix
+++ b/pkgs/development/ocaml-modules/webmachine/default.nix
@@ -19,7 +19,7 @@ buildDunePackage rec {
     owner = "inhabitedtype";
     repo = "ocaml-webmachine";
     rev = version;
-    sha256 = "03ynb1l2jjqba88m9r8m5hwlm8izpfp617r4vcab5kmdim1l2ffx";
+    hash = "sha256-3TlBQ42tzrIU2ySfYK67P6JKOSwV5VQRUgtLKWhY1g8=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/xenstore_transport/default.nix b/pkgs/development/ocaml-modules/xenstore_transport/default.nix
index 1289e6f69b27..ba373143576e 100644
--- a/pkgs/development/ocaml-modules/xenstore_transport/default.nix
+++ b/pkgs/development/ocaml-modules/xenstore_transport/default.nix
@@ -17,7 +17,7 @@ buildDunePackage rec {
     owner = "xapi-project";
     repo = "ocaml-xenstore-clients";
     rev = "v${version}";
-    sha256 = "sha256-tnz+dZ3EdzDVTGAe4y7OveXuVEUSh1aJxJabHM4zHTI=";
+    hash = "sha256-tnz+dZ3EdzDVTGAe4y7OveXuVEUSh1aJxJabHM4zHTI=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/xmlm/default.nix b/pkgs/development/ocaml-modules/xmlm/default.nix
index ed8634e7ff58..728796b0b90d 100644
--- a/pkgs/development/ocaml-modules/xmlm/default.nix
+++ b/pkgs/development/ocaml-modules/xmlm/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://erratique.ch/software/xmlm/releases/xmlm-${finalAttrs.version}.tbz";
-    sha256 = "sha256-CRJSJY490WMgw85N2yG81X79nIwuv7eZ7mpUPtSS2fo=";
+    hash = "sha256-CRJSJY490WMgw85N2yG81X79nIwuv7eZ7mpUPtSS2fo=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/yuscii/default.nix b/pkgs/development/ocaml-modules/yuscii/default.nix
index 9995dbce4aa8..c40d50709b84 100644
--- a/pkgs/development/ocaml-modules/yuscii/default.nix
+++ b/pkgs/development/ocaml-modules/yuscii/default.nix
@@ -18,7 +18,7 @@ buildDunePackage rec {
 
   src = fetchzip {
     url = "https://github.com/mirage/yuscii/releases/download/v${version}/yuscii-v${version}.tbz";
-    sha256 = "0idywlkw0fbakrxv65swnr5bj7f2vns9kpay7q03gzlv82p670hy";
+    hash = "sha256-HoJjrkCb/jcAPl7dmbTdwh25SrZcF7N7nmo5wCflvkU=";
   };
 
   nativeCheckInputs = [
diff --git a/pkgs/development/ocaml-modules/zed/default.nix b/pkgs/development/ocaml-modules/zed/default.nix
index 1e2dea1420b6..002ec876a91a 100644
--- a/pkgs/development/ocaml-modules/zed/default.nix
+++ b/pkgs/development/ocaml-modules/zed/default.nix
@@ -27,7 +27,7 @@ buildDunePackage rec {
     owner = "ocaml-community";
     repo = pname;
     rev = version;
-    sha256 = "sha256-lbhqjZxeUqHdd+yahRO+B6L2mc+h+4T2+qKVgWC2HY8=";
+    hash = "sha256-lbhqjZxeUqHdd+yahRO+B6L2mc+h+4T2+qKVgWC2HY8=";
   };
 
   meta = {

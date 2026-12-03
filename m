From: "lunar-seal" <lunar-seal@ff15.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chuckya: 0-unstable-2026-11-19 -> 0-unstable-2026-12-07
Date: Thu, 03 Dec 2026 12:40:18 +0000
Message-ID: <597046.patch.b9b0a5c6977b@nixpkgs.nixlore.dev>
In-Reply-To: <597046@nixpkgs.nixlore.dev>
References: <597046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597046/commits/b9b0a5c6977b380508c5ff3020838a7a10be73ee
X-GitHub-Login: lunar-seal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TheEssem/mastodon/compare/0f64da10b804791bf31774201def12f684803040...61828a5da22bddfeaab0f70612544323946a9c56
---
 pkgs/by-name/ch/chuckya/gemset.nix          | 462 ++++++++++----------
 pkgs/by-name/ch/chuckya/missing-hashes.json | 115 ++---
 pkgs/by-name/ch/chuckya/package.nix         |   8 +-
 3 files changed, 301 insertions(+), 284 deletions(-)

diff --git a/pkgs/by-name/ch/chuckya/gemset.nix b/pkgs/by-name/ch/chuckya/gemset.nix
index d8b8d9ba2aae..96e265765cb6 100644
--- a/pkgs/by-name/ch/chuckya/gemset.nix
+++ b/pkgs/by-name/ch/chuckya/gemset.nix
@@ -259,10 +259,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0456x4wxahdscbld1z2lqr6kamdf06agnhfffl7261zfsvkwf5wi";
+      sha256 = "0qnyv445xndwiks86azzq22pih1b3nlx5q6nbbb1vw5d070bj4sy";
       type = "gem";
     };
-    version = "2.9.2";
+    version = "2.10.0";
   };
   aes_key_wrap = {
     groups = [ "default" ];
@@ -293,10 +293,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "12gdshfrqx0wbrxqjmrgrrjdis9ir2l9wa1i0x3fpqxgsr1lqyhw";
+      sha256 = "05lm7jik8nkzxqvm0afldrk6nzjrmmf51hggp6w98y1gm76a317q";
       type = "gem";
     };
-    version = "4.25.0";
+    version = "4.26.0";
   };
   ast = {
     groups = [
@@ -326,20 +326,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0fqqdqg15rgwgz3mn4pj91agd20csk9gbrhi103d20328dfghsqi";
+      sha256 = "15nf544xhbhxgm4d38479yifqjspa41ysjp58h1v0jyzc6fakdnf";
       type = "gem";
     };
-    version = "1.4.0";
+    version = "1.4.1";
   };
   aws-partitions = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1f64r0isilrlz0hjssj12b8ls7s0616d2pwp9ki143v4g2wfiyy7";
+      sha256 = "1yn1xmsy0gci5cymp9ia7i7sh2gw2hx9msfv0s7pmqv3a3xzsiq8";
       type = "gem";
     };
-    version = "1.1292.0";
+    version = "1.1312.0";
   };
   aws-sdk-core = {
     dependencies = [
@@ -356,10 +356,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1iljck5b1s02vagyvgivg9j81nk2wl721qwfd33cws7ngyfd2am9";
+      sha256 = "03arjw4za7fpixsdcxibxkc2hipggip95mdkddss0pl6hmiipk6y";
       type = "gem";
     };
-    version = "3.257.0";
+    version = "3.272.0";
   };
   aws-sdk-kms = {
     dependencies = [
@@ -370,10 +370,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1756vjcbz034aw7mzyqxh13bgsssgz573sc7mk0xbs9vpfbh0jq9";
+      sha256 = "0lw8ypfa5jh0pdqb6hgxnraybfp81ky6h2s8s25s5y9llky8dgnx";
       type = "gem";
     };
-    version = "1.132.0";
+    version = "1.145.0";
   };
   aws-sdk-s3 = {
     dependencies = [
@@ -385,10 +385,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1s8r5738wic5h77r1a413m9wmklchzikli51jdzawm334r8m1yyd";
+      sha256 = "0ymd9wa19ss5x8n29id6vhar50vacj1yfj1vdy68qwk9v6jxj0nz";
       type = "gem";
     };
-    version = "1.233.1";
+    version = "1.245.2";
   };
   aws-sigv4 = {
     dependencies = [ "aws-eventstream" ];
@@ -554,10 +554,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "06xz31vjlw3drpl27csk8q9ymi8ay0f85mb356h79kg62mq275na";
+      sha256 = "1drb6a74qfzdilyjfx6vhcmps4mj15h14zmw4k9y7xbbvbf4kmzh";
       type = "gem";
     };
-    version = "1.26.0";
+    version = "1.26.2";
   };
   brakeman = {
     dependencies = [ "racc" ];
@@ -565,10 +565,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "01vyq7yn1g5psz4fm67y4l25sv3yi97scjf89cpq89a99qhybafg";
+      sha256 = "12j19z6yq4acga7g1qn4ih2bbx8zw5aj6b92f40r3ghiz5gd4f50";
       type = "gem";
     };
-    version = "8.1.0";
+    version = "8.1.1";
   };
   browser = {
     groups = [ "default" ];
@@ -637,10 +637,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1p2n155v0725dhb89hnayk22mxmxhs0qwwcxmx1i81z06qgw8dhn";
+      sha256 = "0d6vx1z33i1il3csi86jpbgmgdcm5la7p2ghkgjx2qq7nq5y6knj";
       type = "gem";
     };
-    version = "0.5.12";
+    version = "0.5.15";
   };
   case_transform = {
     dependencies = [ "activesupport" ];
@@ -658,10 +658,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "12nj07lblrdvzbbjvzkg4xi6r4npi3sm9mdywj6zxgwvgq61van3";
+      sha256 = "1kcqbgxqyb9bidf8ygfcw0f75knqli9sm4f9mavmcfcqis6rvc78";
       type = "gem";
     };
-    version = "0.5.10.3";
+    version = "0.6.2.2";
   };
   cgi = {
     groups = [ "default" ];
@@ -779,10 +779,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "02ifws3c4x7b54fv17sm4cca18d2pfw1saxpdji2lbd1f6xgbzrk";
+      sha256 = "0pnbi727fxfsaxzyjafzyx08w0pgw3fs5s067rsrd4q3w0zfxy70";
       type = "gem";
     };
-    version = "3.0.2";
+    version = "3.0.3";
   };
   cose = {
     dependencies = [
@@ -793,10 +793,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1rbdzl9n8ppyp38y75hw06s17kp922ybj6jfvhz52p83dg6xpm6m";
+      sha256 = "0higp0ncrbjskq5qbxq1wnidc6i8ifrr3nsfn2ad38mm3b1nd39c";
       type = "gem";
     };
-    version = "1.3.1";
+    version = "1.4.0";
   };
   crack = {
     dependencies = [
@@ -841,20 +841,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1jnphcdbr6j104kvxybx1b1symzrjc0k2vybbc42m3di5327zfkr";
+      sha256 = "05bx73hdg72qnvg3iyn01c0jlwn8d44v2inbshnqgysk9rf3bwqd";
       type = "gem";
     };
-    version = "3.3.0";
+    version = "3.4.0";
   };
   csv = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0mj4kq4wwpc7c8ll52q30hsir1jrcd5kq7yb8lyz0rksa1z1x9mb";
+      sha256 = "1y5rf6g10xb9yp526j84ag7in0r2gx767ssmsij8dni8crpz38qm";
       type = "gem";
     };
-    version = "3.3.6";
+    version = "3.3.7";
   };
   database_cleaner-active_record = {
     dependencies = [
@@ -887,17 +887,14 @@
     groups = [
       "default"
       "development"
-      "pam_authentication"
-      "production"
-      "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1h0db8r2v5llxdbzkzyllkfniqw9gm092qn7cbaib73v9lw0c3bm";
+      sha256 = "105m4y6iwannk0vmn43px6rh8mlczp1bispq6hsxksr49rf99b0q";
       type = "gem";
     };
-    version = "3.5.1";
+    version = "3.6.0";
   };
   debug = {
     dependencies = [
@@ -1009,10 +1006,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0vgfimffni6yryk76k7grvixisaikbhc925fs3z07rpsd6gr8ddk";
+      sha256 = "17i6g4fv30vvspyrj44whsyyqn5kpy86sq0v0isjm2chc76adxhk";
       type = "gem";
     };
-    version = "0.6.20260921";
+    version = "0.7.20261117";
   };
   doorkeeper = {
     dependencies = [ "railties" ];
@@ -1020,10 +1017,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "11pchqkzd0jp5alh0554yqybnhr3bj2jdghqal3prsn22mwch7v9";
+      sha256 = "0x8k7zm8xfahg33v4nlljq5y85ak2qqxq28ndlcxngi230s44ib3";
       type = "gem";
     };
-    version = "5.9.9";
+    version = "5.9.10";
   };
   dotenv = {
     groups = [ "default" ];
@@ -1060,10 +1057,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1i2qzvf40hvp1s0m44kvpzi9zsinsy7w8fsrj62saa07n6pkdw1v";
+      sha256 = "0557k3r5hhmg67mvn1rm1jh5clhmqj8cj4ax20v6aan5wzx5fw2k";
       type = "gem";
     };
-    version = "8.5.3";
+    version = "8.6.0";
   };
   elasticsearch = {
     dependencies = [
@@ -1145,15 +1142,14 @@
     version = "1.4.2";
   };
   excon = {
-    dependencies = [ "logger" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "14qwz5qsrnzcf1xkc05gkjjbih1g19lx82l0vnavya7zkd8i9m2n";
+      sha256 = "17jpbj0ard190pl7qiha4f1hdjs29radp51a2fflfy22lh94ybyf";
       type = "gem";
     };
-    version = "1.8.0";
+    version = "1.12.0";
   };
   fabrication = {
     groups = [
@@ -1192,10 +1188,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0vmb5wpiz7mf2r6vjvhvfp38rrfvqjzmv7m3max0s6v28j641d4v";
+      sha256 = "13r8mjqk8slscc8rxfhfrqglks131sb78ay4dklcafd7xm6ia247";
       type = "gem";
     };
-    version = "2.14.4";
+    version = "2.15.1";
   };
   faraday-follow_redirects = {
     dependencies = [ "faraday" ];
@@ -1225,10 +1221,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "125m3qri52vwh5v9dhq0dkqxf8629cxrf99yyc01pva72wasyy0f";
+      sha256 = "0difl8kbbhz1pirq8prpv42p0rgqfrrz8gfc93h4wx9q9v1r8w1f";
       type = "gem";
     };
-    version = "3.4.4";
+    version = "3.5.0";
   };
   fast_blank = {
     groups = [ "default" ];
@@ -1245,10 +1241,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "085d82jw6swv4k6jxya85q7rg3vjzy2nw7hcnwx99n3gdgafnjy6";
+      sha256 = "0ff5gv6c2j27nnv7fsffp0qb55ia4arcmnpilgysxzavqgimfi1h";
       type = "gem";
     };
-    version = "2.4.1";
+    version = "2.4.3";
   };
   ffi = {
     groups = [ "default" ];
@@ -1269,10 +1265,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0vhjv98f9rjdzdxfsyyk19sfb45dcxc57ynsdmvn8vzdkifrvmm9";
+      sha256 = "0hzkg1j4ijs66b9rvbl6z5y5s345wsaydkfdzb356xyqakdldp2i";
       type = "gem";
     };
-    version = "1.4.2";
+    version = "1.4.3";
   };
   flatware = {
     dependencies = [
@@ -1318,10 +1314,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1rjv4iqr64arxv07bh84zzbr1y081h21592b5zjdrk937al8mq1z";
+      sha256 = "1nszlav8jd4lgmcqnmig0q10ignzz283ixi8qf4dpmi34lpgzz62";
       type = "gem";
     };
-    version = "2.6.0";
+    version = "2.7.0";
   };
   fog-json = {
     dependencies = [
@@ -1332,10 +1328,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0rq8y9whbp169ncsl45awiaxy86mkrsa2khffvjcp11np004b5zx";
+      sha256 = "0p5piv69633qxzxl1zjgnvv3ppfpd7rmydha65m93iz6a6am5arw";
       type = "gem";
     };
-    version = "1.4.0";
+    version = "1.5.0";
   };
   fog-openstack = {
     dependencies = [
@@ -1426,10 +1422,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "02mg1y34ccwf4bkhz4vcl6m3giwgbm309999bzydk51pa8578blr";
+      sha256 = "05cx0251jsfjrnh95as4sxjnsbwd9cl49nb8b9nm0bz5x6c7kb1y";
       type = "gem";
     };
-    version = "1.23.0";
+    version = "1.25.0";
   };
   haml = {
     dependencies = [
@@ -1445,10 +1441,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "11y2mlwa5zaqm8yab2lmb4s410hjr3w2v391qqn08cjxv0yq9ici";
+      sha256 = "0hhd6xpwgjj7y00vj6a934vxxcb5gvg1m2rk71dky5sz7i64kvzw";
       type = "gem";
     };
-    version = "7.5.1";
+    version = "7.5.2";
   };
   haml-rails = {
     dependencies = [
@@ -1491,10 +1487,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1lbw8lqzjv17vnwb9vy5ki4jiyihybcc5h2rmcrqiz1xa6y9s1ww";
+      sha256 = "0jannv30qa4xanmcb71cs9zhpklqaqbrnj09rhd9dwzyyfw28rqb";
       type = "gem";
     };
-    version = "1.2.1";
+    version = "1.3.0";
   };
   hashie = {
     dependencies = [ "logger" ];
@@ -1538,10 +1534,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1r3c9cr9w5a0rf1w7c64kfz3jkn91i7k31cddqbch24j3wm171xq";
+      sha256 = "0ma3l0lvjxl76diia5s7ma2jdmbj3y2220a4v77idal72rvf88jd";
       type = "gem";
     };
-    version = "0.30.1";
+    version = "0.31.0";
   };
   hkdf = {
     groups = [ "default" ];
@@ -1616,10 +1612,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1j4qwj1nv66v3n9s4xqf64x2galvjm630bwa5xngicllwic5jr2b";
+      sha256 = "12gaajypppvd98nfnkgh5a88agn0kns6sm1jd68z2598za9xpfly";
       type = "gem";
     };
-    version = "2.9.0";
+    version = "2.11.0";
   };
   httplog = {
     dependencies = [
@@ -1671,10 +1667,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0yk3lgzmym02bvpqhvccrfjvnkyqh35idcqwcqq3yqiawm4vmksd";
+      sha256 = "01vawb9lymaxq0mps22y5yc77wyamq7rq7cdlb0dpvnfxihh16sh";
       type = "gem";
     };
-    version = "1.1.2";
+    version = "1.2.1";
   };
   idn-ruby = {
     groups = [ "default" ];
@@ -1711,20 +1707,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1cgvhm0d4awr8j42b8v1nl1jfgx45ihv8mylargfi3lj697k00x4";
+      sha256 = "1m8lcj26n7qchw21iaafk96mzsqj8b6kjnr455k430269jzrppc3";
       type = "gem";
     };
-    version = "0.9.4";
+    version = "0.9.5";
   };
   ipaddr = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1dyy0g6cycszq2xsrcx3kxq3fa3zyxx9kxxcs8dgipj55rxqm18g";
+      sha256 = "0cryhxm6297bgczlzsgpr3h9ag9966w7nqq1hk8i9k7knw8r4vkv";
       type = "gem";
     };
-    version = "1.2.9";
+    version = "1.3.1";
   };
   irb = {
     dependencies = [
@@ -1743,10 +1739,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1qs8a9vprg7s8krgq4s0pygr91hclqqyz98ik15p0m1sf2h5956y";
+      sha256 = "09qxdzs9q1780jmnp40nbzs42p2fl939z476l83gxjfnpnn5dvjm";
       type = "gem";
     };
-    version = "1.18.0";
+    version = "1.19.0";
   };
   jd-paperclip-azure = {
     dependencies = [
@@ -1896,10 +1892,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0gia8irryvfhcr6bsr64kpisbgdbqjsqfgrk12a11incmpwny1y4";
+      sha256 = "1pnhvy94f3f05g2pyrqw7cc4k10876rmnhriwqv52rfsnkmrxrcj";
       type = "gem";
     };
-    version = "1.2.2";
+    version = "1.3.3";
   };
   kaminari-actionview = {
     dependencies = [
@@ -1910,10 +1906,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "02f9ghl3a9b5q7l079d3yzmqjwkr4jigi7sldbps992rigygcc0k";
+      sha256 = "0q09a24gvi3pn05whhgl1clgamj2qs04a162ksc4jw8dja6r78y4";
       type = "gem";
     };
-    version = "1.2.2";
+    version = "1.3.3";
   };
   kaminari-activerecord = {
     dependencies = [
@@ -1924,20 +1920,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0c148z97s1cqivzbwrak149z7kl1rdmj7dxk6rpkasimmdxsdlqd";
+      sha256 = "0hrh2vrara8k2dbda3b0vwh66hv2xy3c7yjs3n09rx0l016ip1sd";
       type = "gem";
     };
-    version = "1.2.2";
+    version = "1.3.3";
   };
   kaminari-core = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1zw3pg6kj39y7jxakbx7if59pl28lhk98fx71ks5lr3hfgn6zliv";
+      sha256 = "1x4mdk1k02sn3rngv3lkjza4dhspv6j5d5q1m5h2m1s17zhwn81i";
       type = "gem";
     };
-    version = "1.2.2";
+    version = "1.3.3";
   };
   kt-paperclip = {
     dependencies = [
@@ -1951,10 +1947,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "100mnj1ba04r6237ys2yaa5q944kf5h2fr3syrg74pq19x2rcgjy";
+      sha256 = "1vnammvg7i42az2zhqhvixhrhhda2yalb8pb01dwz9znax9kl1l3";
       type = "gem";
     };
-    version = "8.0.0";
+    version = "8.0.1";
   };
   language_server-protocol = {
     groups = [
@@ -2097,10 +2093,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0qf7qlw18xcch4hfnx7pvnlkyy3y64ci1q4c0cxmz18mbzab79mq";
+      sha256 = "14bas220zv5913lf8ginnv2z897rl8jp3wrw4ijsfmm3a8iyvm9j";
       type = "gem";
     };
-    version = "0.15.1";
+    version = "0.16.0";
   };
   loofah = {
     dependencies = [
@@ -2201,10 +2197,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0mjyxl7c0xzyqdqa8r45hqg7jcw2prp3hkp39mdf223g4hfgdsyw";
+      sha256 = "0r00b6c129g73885ri9kzxsppsjfiwdad75dqvr3z7y0gnc5m64v";
       type = "gem";
     };
-    version = "3.7.0";
+    version = "3.7.1";
   };
   mime-types-data = {
     groups = [
@@ -2214,10 +2210,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1p5fjpbdcqz3b9nzfzy4jwmbhrg3rwj5ndl127pk5y3giyhdccin";
+      sha256 = "1jnghvdrmvbpz6zlr3x0vfrzm3h8xzgpm2416s1c9h978lw8j14a";
       type = "gem";
     };
-    version = "3.2026.0929";
+    version = "3.2026.1129";
   };
   mini_mime = {
     groups = [
@@ -2264,10 +2260,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1wfnqyfayx9n9j7x871v2ars4hjhfisi1dl24fa64ylq3mns6ghm";
+      sha256 = "0vh733a365lw2dpa8zvdmr35715kfrm9hqsli8g67248maakadzz";
       type = "gem";
     };
-    version = "6.0.6";
+    version = "6.1.0";
   };
   msgpack = {
     groups = [ "default" ];
@@ -2322,10 +2318,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0q1nq8mx22v9sn1296s45nm6dni42y3m3s1f4pg5dn3mx4xmgjdm";
+      sha256 = "1ngnmjc7vc4k06dyapgid2gxc4si6yr092sidfps6r3v49ibnc7b";
       type = "gem";
     };
-    version = "0.6.7";
+    version = "0.6.8";
   };
   net-ldap = {
     dependencies = [
@@ -2336,10 +2332,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0wjkrvcwnxa6ggq0nfz004f1blm1c67fv7c6614sraak0wshn25j";
+      sha256 = "0ximwa5p19s0v9n96b9aclp18k07hwnmv9bdnzfav0g1f4r9xcyb";
       type = "gem";
     };
-    version = "0.20.0";
+    version = "0.21.0";
   };
   net-pop = {
     dependencies = [ "net-protocol" ];
@@ -2424,10 +2420,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0bidpj8g2zxm3fpxpdgy7la0jg8jhw35pd74kpc0rc0lav6vyixv";
+      sha256 = "0r9ai368s111g4fgvm37w2vcw5n3h36rc30mj3ms86fyg2jlzjf2";
       type = "gem";
     };
-    version = "2.3.1";
+    version = "2.4.2";
   };
   omniauth-cas = {
     dependencies = [
@@ -2476,15 +2472,16 @@
     dependencies = [
       "omniauth"
       "openid_connect"
+      "ostruct"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "099xg7s6450wlfzs77mbdx78g3dp0glx5q6f44i78akf7283hbqz";
+      sha256 = "1jw8xmzwb078xzviyjhd520hhdgdhgjg8f4cnq90pdrm351axx98";
       type = "gem";
     };
-    version = "0.8.0";
+    version = "0.8.2";
   };
   openid_connect = {
     dependencies = [
@@ -2591,10 +2588,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0wb1mz9w1lngi95fz1chyazan6bna0ls5vqlbgz2s9x7i3bi0pc5";
+      sha256 = "1n2wch7wm0vrm0r17s89iq7nvmnnrmsxinq7n5hbjrw2n4sywbm5";
       type = "gem";
     };
-    version = "0.3.0";
+    version = "0.4.0";
   };
   opentelemetry-helpers-sql = {
     dependencies = [ "opentelemetry-api" ];
@@ -2622,10 +2619,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1wg0s0ydbc69g6irw8f24z5d86dg6144abqby3cwn7s5r4dj96di";
+      sha256 = "09gqdkxl2hpfrchf2zr6y4rwrclxvg8rmbxp6fplkd99ck2m9860";
       type = "gem";
     };
-    version = "0.5.0";
+    version = "0.5.1";
   };
   opentelemetry-instrumentation-action_mailer = {
     dependencies = [ "opentelemetry-instrumentation-active_support" ];
@@ -2737,6 +2734,8 @@
     dependencies = [
       "opentelemetry-api"
       "opentelemetry-common"
+      "opentelemetry-logs-api"
+      "opentelemetry-metrics-api"
       "opentelemetry-registry"
     ];
     groups = [
@@ -2746,10 +2745,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0x9pcz49iga988jabg9kkc6mk37dlk6a955plss166jyarfx7s29";
+      sha256 = "0dbp7nnj7fcn9877z8rgifvbf1fb6vx63gj6wy18w08brn1dnpp5";
       type = "gem";
     };
-    version = "0.26.1";
+    version = "0.27.0";
   };
   opentelemetry-instrumentation-concurrent_ruby = {
     dependencies = [ "opentelemetry-instrumentation-base" ];
@@ -2812,10 +2811,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0bpava096q56c4c2kghd273pkvv29z04ybmvng8a613b7vl208fl";
+      sha256 = "1gm06czad43sysmlk4pk15x4dqqk27xz4f7164qa06zaz2gbwbml";
       type = "gem";
     };
-    version = "0.29.1";
+    version = "0.30.0";
   };
   opentelemetry-instrumentation-pg = {
     dependencies = [
@@ -2827,10 +2826,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1h6vqfzlrgxyjqw8a8smk8f01apz863jn7zkpbv1jbnd5dvrmclh";
+      sha256 = "0fl0d7lrgpf1whzrb4sq2k689dhdqks18ri19l7agkxy5klrydr0";
       type = "gem";
     };
-    version = "0.37.0";
+    version = "0.37.1";
   };
   opentelemetry-instrumentation-rack = {
     dependencies = [ "opentelemetry-instrumentation-base" ];
@@ -2838,10 +2837,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "02c3gys5bla8iab4sw6p45i68bv58qzlwxbp1hd72m8425k3062a";
+      sha256 = "1lik2fv4b1cgg2ysag45fbdgfyslmwaa1b2bhca6gh11iz39mgw3";
       type = "gem";
     };
-    version = "0.31.2";
+    version = "0.32.0";
   };
   opentelemetry-instrumentation-rails = {
     dependencies = [
@@ -2885,6 +2884,34 @@
     };
     version = "0.29.0";
   };
+  opentelemetry-logs-api = {
+    dependencies = [ "opentelemetry-api" ];
+    groups = [
+      "default"
+      "opentelemetry"
+    ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0pdyzscij8nc8icml7fc5kv45gx7dmvw6kp4srlg02w3dgiq1sjk";
+      type = "gem";
+    };
+    version = "0.7.0";
+  };
+  opentelemetry-metrics-api = {
+    dependencies = [ "opentelemetry-api" ];
+    groups = [
+      "default"
+      "opentelemetry"
+    ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0mf76qwfaaz1xq8dcc46639vh7n5dawxwkiyif8plvc80rvbmvmv";
+      type = "gem";
+    };
+    version = "0.10.0";
+  };
   opentelemetry-registry = {
     dependencies = [ "opentelemetry-api" ];
     groups = [
@@ -2963,10 +2990,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1hidw64fs9l4j59kifnaxsinrbapq4mh4wng2359vpnsm3akcrr0";
+      sha256 = "1ia5qzm1nbzcpdsgm2wxg3a0in9676mw5j1r8jl12891sp723xn6";
       type = "gem";
     };
-    version = "2.14.29";
+    version = "2.14.30";
   };
   parallel = {
     groups = [
@@ -2976,10 +3003,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1n0w07z55hsrb803sl20vcmr8hkay1lsff7c1a55ajdnsxgrq1g1";
+      sha256 = "0vvs2sar7wnw70j1jc1kv1k23m5grc0ci3bbrcf6mkh18683wnpp";
       type = "gem";
     };
-    version = "2.2.0";
+    version = "2.3.0";
   };
   parser = {
     dependencies = [
@@ -2993,10 +3020,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0a4q5h2hcihk79dbr20scgkm56l79qp7fsvfvkxlv8nmapvxg9i1";
+      sha256 = "13z5jwb190xmvxq9kmdz82mi306bkl78h4fqw9g446dryxmggy32";
       type = "gem";
     };
-    version = "3.3.12.0";
+    version = "3.3.14.0";
   };
   parslet = {
     groups = [ "default" ];
@@ -3024,10 +3051,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "16caca7lcz5pwl82snarqrayjj9j7abmxqw92267blhk7rbd120k";
+      sha256 = "1yval9rdbc0p01dmf8zwm953w1hk0ggdp1pgr7a87s442983ddgp";
       type = "gem";
     };
-    version = "1.6.3";
+    version = "1.7.0";
   };
   pghero = {
     dependencies = [ "activerecord" ];
@@ -3050,10 +3077,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "05jac49k486p7nq9xbkmprn7lircyk9ax98yym29p870h5d8rgc3";
+      sha256 = "0cv8r3pmmm6ph2ga2qavk7zmr4yzihj2mzls9zgk0qw1jw3zkzyr";
       type = "gem";
     };
-    version = "1.63.0";
+    version = "1.65.1";
   };
   pp = {
     dependencies = [ "prettyprint" ];
@@ -3076,16 +3103,15 @@
     dependencies = [
       "addressable"
       "css_parser"
-      "htmlentities"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0wz2zs47va2h5cz69vmdblw5m3z870lbh9azwpcab080javkyrbr";
+      sha256 = "1ahda46gszk3wywlv9hfa9kcf7bfv4jhypz03kyrfbj8zhh6630s";
       type = "gem";
     };
-    version = "1.31.0";
+    version = "1.33.0";
   };
   premailer-rails = {
     dependencies = [
@@ -3113,10 +3139,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "14zicq3plqi217w6xahv7b8f7aj5kpxv1j1w98344ix9h5ay3j9b";
+      sha256 = "1m5pqkp8rdk0bkxxz3bp3vn8pn3bd9a97dkl8wfh1kyplrzdamfm";
       type = "gem";
     };
-    version = "0.2.0";
+    version = "0.2.1";
   };
   prism = {
     groups = [
@@ -3129,10 +3155,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "11ggfikcs1lv17nhmhqyyp6z8nq5pkfcj6a904047hljkxm0qlvv";
+      sha256 = "1wq1fqa52h90hynqcbwf35iydnv4fl03y4pvj0rii4qfx9npq2hw";
       type = "gem";
     };
-    version = "1.9.0";
+    version = "2.1.0";
   };
   prometheus_exporter = {
     dependencies = [ "webrick" ];
@@ -3169,10 +3195,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "08znfv30pxmdkjyihvbjqbvv874dj3nybmmyscl958dy3f7v12qs";
+      sha256 = "1fcxszrshl6qw1jgdfk0yf5yrg34ri8gjacznz9ixrshqqbyjp06";
       type = "gem";
     };
-    version = "7.0.5";
+    version = "7.1.0";
   };
   puma = {
     dependencies = [ "nio4r" ];
@@ -3180,10 +3206,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1wx52ksxj7zk2d82lc2ahmz7z0gsrrh3xnakwjr9b51xph5sd0v3";
+      sha256 = "04mrqi38hvxangxydwlanccd6n4vcbmhidh70g8mq18f7zprv1bi";
       type = "gem";
     };
-    version = "8.0.3";
+    version = "8.1.4";
   };
   pundit = {
     dependencies = [ "activesupport" ];
@@ -3233,10 +3259,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1isfvhl6r55ddxwq8qsmn6zbljfmzjgq5zszjhm7mg1y8rgciv0z";
+      sha256 = "1k0d8vpg160wjnp344wyn3jp70c8paz3nhglrzninihciz8c2dc2";
       type = "gem";
     };
-    version = "3.2.8";
+    version = "3.2.9";
   };
   rack-attack = {
     dependencies = [ "rack" ];
@@ -3291,10 +3317,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1b4bamcbpk29i7jvly3i7ayfj69yc1g03gm4s7jgamccvx12hvng";
+      sha256 = "16as0s0hg7a7mhrcv4dpavawxwdiidbcwlj4ai0l0b26mr6pcx8f";
       type = "gem";
     };
-    version = "4.2.1";
+    version = "4.2.2";
   };
   rack-proxy = {
     dependencies = [ "rack" ];
@@ -3302,10 +3328,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1biqhfhcan9mv06312r27ibw9r25530a7if7aa70wmalfbkq4r0k";
+      sha256 = "0i1cph3n7nr6wlkj63l38xdm1hxk9wlcnxwjjf7klif2q174dxw7";
       type = "gem";
     };
-    version = "1.0.3";
+    version = "2.0.2";
   };
   rack-session = {
     dependencies = [
@@ -3339,10 +3365,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0qy4ylhcfdn65a5mz2hly7g9vl0g13p5a0rmm6sc0sih5ilkcnh0";
+      sha256 = "1s212a39z3v1ksgnhvwddsiq2n7dr4cqvzdnq4pmfb00rivx265i";
       type = "gem";
     };
-    version = "2.2.0";
+    version = "2.3.0";
   };
   rackup = {
     dependencies = [ "rack" ];
@@ -3598,10 +3624,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1bpsh5dbvybsa8qnv4dg11a6f2zn4sndarf7pk4iaayjgaspbrmm";
+      sha256 = "0wz5xg8aphjfch52h4996m5dq9cd0v3ms9wdm91bl8cca4d5k76x";
       type = "gem";
     };
-    version = "5.4.1";
+    version = "6.1.1";
   };
   redis-client = {
     dependencies = [ "connection_pool" ];
@@ -3612,10 +3638,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0baj2r8wa6imzfndyz6cj732v8nq02wy7nicfciqdr5zgdfbqlai";
+      sha256 = "0xgxcc17p8h96ns37y4gvjwf4pb5bv90zxa16615lyg644mcn838";
       type = "gem";
     };
-    version = "0.30.1";
+    version = "0.31.0";
   };
   regexp_parser = {
     groups = [
@@ -3626,10 +3652,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0jxl6c5cagjz5i5n9jplhdy2izad6wapmwgfhqggb22nqfvvdvas";
+      sha256 = "0fwarpnqm6b0vy4yx3mhrx12zi0v435d0ywm8q4z1rjp9y0lf18x";
       type = "gem";
     };
-    version = "2.13.1";
+    version = "2.13.4";
   };
   reline = {
     dependencies = [ "io-console" ];
@@ -3698,10 +3724,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0m48hv6wpmmm6cjr6q92q78h1i610riml19k5h1dil2yws3h1m3m";
+      sha256 = "1wj9xm15l6ycl07jgjjp9wn41w1b8crn4kiq1x1rnwm5zl6qxpp2";
       type = "gem";
     };
-    version = "6.3.0";
+    version = "6.4.0";
   };
   rouge = {
     dependencies = [ "strscan" ];
@@ -3782,10 +3808,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0bcbh9yv6cs6pv299zs4bvalr8yxa51kcdd1pjl60yv625j3r0m8";
+      sha256 = "0saldf4kdq8d6fipcnfjq8bj9hkwv2vg98y6rc2rh4c8jxnz2ky6";
       type = "gem";
     };
-    version = "3.13.6";
+    version = "3.13.7";
   };
   rspec-expectations = {
     dependencies = [
@@ -3800,10 +3826,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0dl8npj0jfpy31bxi6syc7jymyd861q277sfr6jawq2hv6hx791k";
+      sha256 = "0d9gs81alv270yxfx8082g6z4f301ifdnzx8hl6mpzv7sfk8qlxz";
       type = "gem";
     };
-    version = "3.13.5";
+    version = "3.13.6";
   };
   rspec-github = {
     dependencies = [ "rspec-core" ];
@@ -3829,10 +3855,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0iqxmw0knjiz5nf6pgr8ihs6cjzh89f0ppj3fqiz8cvms79x6sh8";
+      sha256 = "0c1acydkadw3r27vx07glfldasgc1bwcxairc359hq2a0prpyp7a";
       type = "gem";
     };
-    version = "3.13.8";
+    version = "3.13.9";
   };
   rspec-rails = {
     dependencies = [
@@ -3851,10 +3877,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1pr29snnnlgkqv80vbi4795l6rxq3l47x5rl7lyni4h8zj95c8q6";
+      sha256 = "1gpkvfjb8dl2k54886y6m7jw30349y111m0jwib4nr3xgx76lv2y";
       type = "gem";
     };
-    version = "8.0.4";
+    version = "8.1.0";
   };
   rspec-sidekiq = {
     dependencies = [
@@ -3881,10 +3907,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0z64h5rznm2zv21vjdjshz4v0h7bxvg02yc6g7yzxakj11byah06";
+      sha256 = "1mpzl1c5537wd36h4m1g2rvwbz2xlchfgpv3k2fkwzlv60q005p4";
       type = "gem";
     };
-    version = "3.13.7";
+    version = "3.13.8";
   };
   rubocop = {
     dependencies = [
@@ -3903,15 +3929,17 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1l4nh82hq54nxgyisdcf8vbkpzm149p9kff5k0vpwp8w76zvg0lw";
+      sha256 = "1126wzrh9i5zi3443pz45v18a9ya8208911gnkx1vqkzs4l5cryb";
       type = "gem";
     };
-    version = "1.91.0";
+    version = "1.93.0";
   };
   rubocop-ast = {
     dependencies = [
+      "ast"
       "parser"
       "prism"
+      "racc"
     ];
     groups = [
       "default"
@@ -3920,10 +3948,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1nw84xk6vc2ls8sxqvyhxs2agh4l0jrws85d4bi3x0501lq8ijmr";
+      sha256 = "1h88a3fy6xn897z85jrl7ghvim5x50mqzdqvbf83wnafqpgcmxqi";
       type = "gem";
     };
-    version = "1.50.0";
+    version = "1.54.0";
   };
   rubocop-capybara = {
     dependencies = [
@@ -3934,10 +3962,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0jwcfv1hs9r838zjaz61g5d62k564p47mqw77j7pznmc7196ar3s";
+      sha256 = "15jhizhr01p1598av8439xy1a7bvbwwgmgzp8fv750hp0h5r04hp";
       type = "gem";
     };
-    version = "3.0.0";
+    version = "3.1.0";
   };
   rubocop-i18n = {
     dependencies = [
@@ -3988,17 +4016,16 @@
   rubocop-rspec = {
     dependencies = [
       "lint_roller"
-      "regexp_parser"
       "rubocop"
     ];
     groups = [ "development" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1qk5bx4vg7n17i9475h6dqkhay9m3s6vanq9y35hxl9cb762wghb";
+      sha256 = "14f0cxrdc5syginbn81iwc2g1ni42kbiwjg0ad74yqrh0g7pxqrv";
       type = "gem";
     };
-    version = "3.10.2";
+    version = "3.11.0";
   };
   rubocop-rspec_rails = {
     dependencies = [
@@ -4010,10 +4037,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "004i5a4iww7l3vpaxl70ijypmi321afrslsgadbvksznf8f683aa";
+      sha256 = "12anaszqq9y5y8b4cq4za7izvgdqnmjsqlzqr9n6vjjzk9x0m7k6";
       type = "gem";
     };
-    version = "2.32.0";
+    version = "2.33.0";
   };
   ruby-prof = {
     dependencies = [
@@ -4078,10 +4105,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "08g1sfv1s8vs9yaz27vjpmgihcycx9nm3wq6j29plabmvaa95hb5";
+      sha256 = "17jyr03d0j1vy15dfp6bg048g05w85pywanz1q62jal2k3va0fj8";
       type = "gem";
     };
-    version = "3.7.0";
+    version = "3.7.1";
   };
   rufus-scheduler = {
     dependencies = [ "fugit" ];
@@ -4285,6 +4312,16 @@
     };
     version = "0.9.0";
   };
+  simpleidn = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "00sdym5q3d9zg7lv47mjamzv67z1lfyd3gz9256v0g9gxl5p7jhj";
+      type = "gem";
+    };
+    version = "0.3.0";
+  };
   ssrf_filter = {
     groups = [ "default" ];
     platforms = [ ];
@@ -4328,10 +4365,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "16xb95zgbwcviigwpsgaj1i92fmnwbvf5p4p1z2dhpmsbknm04i7";
+      sha256 = "01dmdksjn8qainn193786i69q6z2pl0hdxx4hsxks411s9jggw1h";
       type = "gem";
     };
-    version = "5.8.3";
+    version = "6.0.1";
   };
   strong_migrations = {
     dependencies = [ "activerecord" ];
@@ -4433,10 +4470,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "188p735jnx0bxm53ysfwsrxcwvj4dfgj1r10k037c9rbc4bylyh2";
+      sha256 = "07gv4p6czd3n4nmjy9aqdyyl3vqdba98nxs13kk0rqgxcamhrpcm";
       type = "gem";
     };
-    version = "1.6.3";
+    version = "1.6.4";
   };
   thor = {
     groups = [
@@ -4571,20 +4608,6 @@
     };
     version = "0.8.2";
   };
-  twitter-text = {
-    dependencies = [
-      "idn-ruby"
-      "unf"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1dnmp0bj3l01nbb52zby2c7hrazcdwfg846knkrjdfl0yfmv793z";
-      type = "gem";
-    };
-    version = "3.1.0";
-  };
   tzinfo = {
     dependencies = [ "concurrent-ruby" ];
     groups = [
@@ -4608,31 +4631,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0i8nm0ipv5w5g258x7lfdj3abl0br7jrnp3v7bvh85qbaid3rp0b";
-      type = "gem";
-    };
-    version = "1.2026.5";
-  };
-  unf = {
-    dependencies = [ "unf_ext" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0bh2cf73i2ffh4fcpdn9ir4mhq8zi50ik0zqa1braahzadx536a9";
-      type = "gem";
-    };
-    version = "0.1.4";
-  };
-  unf_ext = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1sf6bxvf6x8gihv6j63iakixmdddgls58cpxpg32chckb2l18qcj";
+      sha256 = "0w4n63aya77a10hxl17my6qjxjr1n3756a2g8vbk0rzjl3as7zgy";
       type = "gem";
     };
-    version = "0.0.9.1";
+    version = "1.2026.6";
   };
   unicode-display_width = {
     dependencies = [ "unicode-emoji" ];
@@ -4672,10 +4674,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ijpbj7mdrq7rhpq2kb51yykhrs2s54wfs6sm9z3icgz4y6sb7rp";
+      sha256 = "1yv9n69g99wldlx04q3my61jy5cf75z5xvd0n1465vxvxac2wac9";
       type = "gem";
     };
-    version = "1.1.1";
+    version = "1.1.2";
   };
   useragent = {
     groups = [
@@ -4693,6 +4695,20 @@
     };
     version = "0.16.11";
   };
+  uts58 = {
+    dependencies = [
+      "public_suffix"
+      "simpleidn"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1m3q9p2fdndrldvhhnaps5hspq1732gi15d2jskw4xvrig6fcil5";
+      type = "gem";
+    };
+    version = "0.2.6";
+  };
   validate_url = {
     dependencies = [
       "activemodel"
@@ -4735,10 +4751,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1z710ndfr9yajywhji8mr5gc3j3wnr0alq754q15nh7k73wgbrlv";
+      sha256 = "06yj2xch6sfmjh9389kfw819x0pam81237rf9gj8rw7krmbxqj98";
       type = "gem";
     };
-    version = "3.4.3";
+    version = "3.5.2";
   };
   webfinger = {
     dependencies = [
@@ -4765,10 +4781,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03fmmb5ym51rby3asas3w5s31hik8mzwf2gvijbfdsqps83a53cd";
+      sha256 = "1qkp918ifs95yzjxf12fm9ffi7dhj3af8d8bgdv2fiqq7dhz8yal";
       type = "gem";
     };
-    version = "3.26.4";
+    version = "3.42.0";
   };
   webpush = {
     dependencies = [
@@ -4805,10 +4821,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ij19k6034x0c4hw0ywa7wnk5s912r8aq0hhjss10d5z36q5dicp";
+      sha256 = "07mvc2k0vjiglmz2cr42ga0dyq4xr5hwfv28dnw56zzp6h45qv4b";
       type = "gem";
     };
-    version = "0.8.2";
+    version = "0.9.1";
   };
   websocket-extensions = {
     groups = [
@@ -4818,10 +4834,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0hc2g9qps8lmhibl5baa91b4qx8wqw872rgwagml78ydj8qacsqw";
+      sha256 = "0lh79xskkg4bhi4mmlw154darg8am7k9wzp6cjsr90i1g6ysm4hl";
       type = "gem";
     };
-    version = "0.1.5";
+    version = "0.3.0";
   };
   wisper = {
     groups = [ "default" ];
diff --git a/pkgs/by-name/ch/chuckya/missing-hashes.json b/pkgs/by-name/ch/chuckya/missing-hashes.json
index e12d21fd745c..1d7c682b51f8 100644
--- a/pkgs/by-name/ch/chuckya/missing-hashes.json
+++ b/pkgs/by-name/ch/chuckya/missing-hashes.json
@@ -26,44 +26,44 @@
   "@esbuild/win32-ia32@npm:0.28.2": "51d216d2a9cdc1ae2407ac88c4ea02be5b5cc9c618cfd846946b5691f9513de762e6a718222c3de02b14426b4939e040c98de7d424994837bed6ecbb1347b9ff",
   "@esbuild/win32-x64@npm:0.28.2": "b109c1080e6ff5fcd9da0c61a6915d296837702234609b737284c01c38cc3a245caa351702da27114ae9cd17c4a577a5674375c4138269f63a578e46f6686066",
   "@oxc-parser/binding-android-arm-eabi@npm:0.127.0": "945e01f64f415992639081a3dc19aa5919f45e69c38298e20cda23c1e8bba26f79bad55e6dd6190a43866f363dd275970b71843ecf8a51a360cc8768f5900da0",
-  "@oxc-parser/binding-android-arm-eabi@npm:0.152.0": "e5eb46f35e6c0a51e51a42291416bfeac1c9d97038c17b0499e946dfbe99fe29a8a1a89da911c938349ca86f5eeb822f49a68dee03c5441de8a5ecf0bac2c72e",
+  "@oxc-parser/binding-android-arm-eabi@npm:0.159.0": "1a9acd587875af692b6ec49f807e595488df93ace385a9caa07139d8e00e2a5dbbf4c051ebbd0ef059c1862d28cba240b48c25e250188c69beb9d2794c944b6f",
   "@oxc-parser/binding-android-arm64@npm:0.127.0": "f28a90adca64bdabb7e5991941ace223559acaf5ec134fc6fd4f983979a660eafe97b1b03139c6608640e3b37d5a0225684fb49efc38b97486acaac2ebf9f3ef",
-  "@oxc-parser/binding-android-arm64@npm:0.152.0": "77f293e36aa0302a96ad1636242988fd208505a5c61ba367e8aa8d5ea3e131af0fa465cb3b14475c6c4382ec858b019fcefaa7ecaa34c22500fc2ae5021f2a00",
+  "@oxc-parser/binding-android-arm64@npm:0.159.0": "25470becb08925683dcfd75b0fccf1c786340016037c711fb3be97e0ebb72e7c4b904b4c116e004cd36361e0eae511e795f52add55831e172778a0770546e253",
   "@oxc-parser/binding-darwin-arm64@npm:0.127.0": "490d39689bb179a1f21b6e2230fe877fe6d62520e84d5a673f4d7c704c9a95bf63826bce15208ebacba172bdef0d5fd189b87eb5556de1b9fbf12944be183c8a",
-  "@oxc-parser/binding-darwin-arm64@npm:0.152.0": "64b26bf45de7c52aa8efb5efeaaa6cbd60be26205de880b77750a306e5a92ebf9831737f4a280bd8dd50bfc5f62dd2497e3579a9e5dcd446ecc2b919ac0b960c",
+  "@oxc-parser/binding-darwin-arm64@npm:0.159.0": "6ead13af5103ae873fee6fca3fb8d015746c58edf5a0eb7e4fd15adccf7a897352ff54e22082c4f84985c317492298fef4783f222cf060531423e8437b4276f3",
   "@oxc-parser/binding-darwin-x64@npm:0.127.0": "8e1ad7af46356aca1d43627e94c9a72d35328a5f66dc184a33bc3e28a086f4ad2b70bd44f097eff6a6b52ab94bafe0e15de396f6eed01d0beee7bd1a45e98541",
-  "@oxc-parser/binding-darwin-x64@npm:0.152.0": "4a5aafe308635606f824e6f47b3f6a534f8491900fcc2c9239ce9594b5f1bdb51c2458116d38d7433b136013f9b1230c54761a137041b4097b7c5f1e36511077",
+  "@oxc-parser/binding-darwin-x64@npm:0.159.0": "cc0ace3e729e88336f5acef796b48bc6c61cb357393ccf5c7335317c1fb1edfba30a02a3823bac948b5598cb03ee36d4cb6d0f3bac6211c0a3ab4e95739efc4b",
   "@oxc-parser/binding-freebsd-x64@npm:0.127.0": "7eabf352fd03452bb8f853c7d92581705ddc207a31797b2649f364715b5818d3fb86512bca5a1dd6b3092f0690303f92c240d6ca1738b7a5e27992c08f648cfb",
-  "@oxc-parser/binding-freebsd-x64@npm:0.152.0": "e048d06ad603e7da128f44172c61b5ab38011e91761b355fe9ba3820c71a29509f47d84373a81bc7896d08d46c601c153a579309c53a3c35f16fc84fc4b8d5d1",
+  "@oxc-parser/binding-freebsd-x64@npm:0.159.0": "9fc07602536afcb37d3f12a9e4b9dc27e758a4edc11c1b620e2c40da22e48e08072332cc27206a2ad8fda5ab8527bc9f1eedd1ed6ebb8bf2198d28dc6d56324e",
   "@oxc-parser/binding-linux-arm-gnueabihf@npm:0.127.0": "98edb854fd3c30e489237fec6cda7c1e46f0961d1b738369fec357b694989d95ff5ca20b576c835b7af7084ff703888751c877d46862e5745ccaf9e6ac226a0d",
-  "@oxc-parser/binding-linux-arm-gnueabihf@npm:0.152.0": "d456a5a8d645d7f4875ae1e5f5db9517f5e29df3f55f7a29aab90e4d18b85ace6f0eb2bd027e257daf14ec6d37a305b7ec48ae2f8f25823bc2f07cc3d1d7f6a1",
+  "@oxc-parser/binding-linux-arm-gnueabihf@npm:0.159.0": "a578eaaa54c19ccd492e29a17fc1a777df226a6dadffe17ed2ebdcc0fd0ccb21710939c1d0ccda89013a627c98e7694360978e593f296512a99e7260c2980591",
   "@oxc-parser/binding-linux-arm-musleabihf@npm:0.127.0": "d4a19c2d8f943c341e452e7ba8adf844998f87ed4ab501b473a05719fca52282bd133973f26e07fee28812963d39cd199702faf424a42300d4e317149079e84d",
-  "@oxc-parser/binding-linux-arm-musleabihf@npm:0.152.0": "85dde753cf8aa14b8ac3dcaa38dcb8e9dc9d933019afe045429e03ba7009bb2c8aa04b69c6a9791dd8ea364de1dff8d9050d6b5d9ab4f7aa6cf80376ef6887bc",
+  "@oxc-parser/binding-linux-arm-musleabihf@npm:0.159.0": "be7b858e1df82687d5de07e40f54b479c59fd606d4821f6b9925f4c916974481ce0889a9f071cc55e37f356594688b092a076d9c29448ed1b13fcfb18dbe35bd",
   "@oxc-parser/binding-linux-arm64-gnu@npm:0.127.0": "d818144ea9a661d54474001e750a501cb5e12460e22d4fb3f1c46506282ee9689a682761e07f4b925d2349fcee2734fa50b6655ca7f519c4ad9a055b0c4dac89",
-  "@oxc-parser/binding-linux-arm64-gnu@npm:0.152.0": "c86389fb12e8d9f59cb05631e6e27c695083c188f43e3f37e3fdd991b27aa73754a09e00758ee0ac308b8e433a24ca39b013ccf954174718dcf88e64be4fc269",
+  "@oxc-parser/binding-linux-arm64-gnu@npm:0.159.0": "e1e5af83ec30ea5b37abaf60bf7cda5bbf28ba90f27cbf5dd94604693665f8836daa2d623ed64dcad266a05c332d737dad5cffea27e9fb6fd02ca2644271450d",
   "@oxc-parser/binding-linux-arm64-musl@npm:0.127.0": "f62825639af42d6be5e4c7a16576f1e23f4386b7db222dec59e320c0c2ccfdcb6efe45903a2969024f14c15f173b174d969473af9a0773cf25c07fdd3bfa4e31",
-  "@oxc-parser/binding-linux-arm64-musl@npm:0.152.0": "06808697564e9889c902bacf9a208210fd47a029d1794e234ae7dd39d5ddf8b3704aa808c1163f257937aaa95ac131b98e0494ac33dd9aa37c8e71bd30808121",
+  "@oxc-parser/binding-linux-arm64-musl@npm:0.159.0": "709a8391e8eab6e5658f83aa9972e482b9f7295a8db36d9de9589154f0e6166ec1f287923c2153d779f1ba16597b117e92b1fefbbab4695a34ced8217b08f138",
   "@oxc-parser/binding-linux-ppc64-gnu@npm:0.127.0": "e635b0adb9e26bfce5209a87f2b55137ccb1e0d95208e1fd36bc1f0735fc3df95f8a99e11ad9d9ae621031ce21dffe583aa01c40080a9f57b466945306878e83",
-  "@oxc-parser/binding-linux-ppc64-gnu@npm:0.152.0": "924e4f60b4b65eb2774a0a564465358f7257ce0f4a5f10378bdfc46fa874a3c4c21331f124130ce168dc42d503879f588e8286734e1c907d3ba0e550d4258823",
+  "@oxc-parser/binding-linux-ppc64-gnu@npm:0.159.0": "c0cf40ac4b19c22d68ee2cbd6c808d2fafd668600770f8d9442824a9282439ee363d03fd212611a3527267d4781c5a5a358dfa4df275f6215106f37bf08bdb9a",
   "@oxc-parser/binding-linux-riscv64-gnu@npm:0.127.0": "bd16bb323eaf46ed519a583dba0a4b1a5984f65ba19d3773133476a7bec6985e6490efffcfd4d5f711c5acb7e201ffc5898b56ad7fa619cf884990514264bede",
-  "@oxc-parser/binding-linux-riscv64-gnu@npm:0.152.0": "dcbe7364095e9f8bdb3ad8dc2cad2db0fb51680ae4c289d49391b79e14ab461c8f4741cffb99a8a6f77179a180f37e9abb0b17ae3cc206af3ea56e265a79a52d",
+  "@oxc-parser/binding-linux-riscv64-gnu@npm:0.159.0": "774bdb7608c824f0d96ebe951a2c5607aab54f8e697a0baac2bf73896715e90f8bbc0169575c7537fc9114d8dd98d1a6c441fd817d450398c298368846b542d8",
   "@oxc-parser/binding-linux-riscv64-musl@npm:0.127.0": "dc38d5b6c6ebe40c2f45ba59c1fa175f9bf148c274c41b0fea39311756e7390fbc25ad1f2399bbb9a2a12f1c2a8d4e284055a12042b6ec90b08d79e579afad33",
-  "@oxc-parser/binding-linux-riscv64-musl@npm:0.152.0": "edfc5c12f2907de8b25e2e55e0a522e9216e510f3adde5b942e3775e05503798e97c0fa36457a377df6f2aee35b40dc7f37575f82eb987605d4f62434838ee14",
+  "@oxc-parser/binding-linux-riscv64-musl@npm:0.159.0": "af1b14548041458af2ee3f6031424e116dbfb810e6b40581840f23365f0d8ac3ce1e422431399609268dcc8608ae8459dc8e266294a4b57dd3436668fc62202c",
   "@oxc-parser/binding-linux-s390x-gnu@npm:0.127.0": "a6e6f9c0de7b62087e3950a16b8c6f74b0995e0599a74eff0044b770dc1509e7f390c837f58ef349812036c2cec145cff5ff29800707123813688cbb632b3565",
-  "@oxc-parser/binding-linux-s390x-gnu@npm:0.152.0": "f147cddd64916d485986c64d39e7c6ed2b0007b7aba32245f3c052440b1e4129968757aec541681682ae0c1b6df7c95fc5273f50109200252e173a66aa23e038",
+  "@oxc-parser/binding-linux-s390x-gnu@npm:0.159.0": "639102f785a59f89233b4bb791c4ac26d411bf8585fc5da22d06b9d7274031b72638000717f1b47d3d63449916d718638920a735018ec0ae3cfc9a22e171dd98",
   "@oxc-parser/binding-linux-x64-gnu@npm:0.127.0": "2eea74fcd38d5c2cfdece401e9e8d2099f660266a2efd01603f85abd464aed1f28f77af8951655b2173bde8446da99a0657e7f531af93c941d6e2c851cef093f",
-  "@oxc-parser/binding-linux-x64-gnu@npm:0.152.0": "aa603da58b9a082902ea14c8cd9bc6bc1086700c66f1a59c389cc7ee0f37f477c63e2f07e61680a6e312fd36ac94323f6db7110fa8a394fb0c8e162c43c4ad45",
+  "@oxc-parser/binding-linux-x64-gnu@npm:0.159.0": "9262fe5aae9a39c58941734564ff3828383845f45806203f3a55e556065248c51475df60a1f5642048af9bce3b00e07e3a0bd5b0a0b9187c1a8103f25513b1b1",
   "@oxc-parser/binding-linux-x64-musl@npm:0.127.0": "e746466aaa1f7826130337d83e6b976736d780c59c12c43b5ca4710ad6a24439341e9d5aa58d705d6f6e0618296daf7f422f24e260b3e5c52f7cd0d916bd7ddb",
-  "@oxc-parser/binding-linux-x64-musl@npm:0.152.0": "e1fb2b2c74dedac484a2237223a163001a3c4df50a36af690a21a93e124a239e7d69ca84bc6653b4bedaac78c8fa24cfb302ef7fe19a0e2e6c731c81a72b4f98",
+  "@oxc-parser/binding-linux-x64-musl@npm:0.159.0": "449e5548367abefa988bda16784ca532017daf201d87d93a7bc165fa93d431c41081f5b979c10e93c05466c7e6267f94c610c2327d55e2ccd66ebedf6aa94fda",
   "@oxc-parser/binding-openharmony-arm64@npm:0.127.0": "5a00e6fcea62d4cfa3993e8d1f4a7f1bc2d70a80f8ac5bcff204eaf820124529194517e94937a3a6d0c28844cf713e7629c0a57cdddd87e0670c786c1890aa74",
-  "@oxc-parser/binding-openharmony-arm64@npm:0.152.0": "dfae59830aac29e2b93d8f5344ea91988c566f5b0044a435c2d6c99a8bc98a71b6c6902897606cc4c6dc7de54cf12b42ebc4d2465f2224cee788865c5da9ab22",
+  "@oxc-parser/binding-openharmony-arm64@npm:0.159.0": "8605b3e30e3ba75fb5c961fc8c3402117ae1b7264a9d7163f9e042d842929b100a096508a6550071e7973bc8e56b896e617a24732489ae3be049a4e03d32935a",
   "@oxc-parser/binding-wasm32-wasi@npm:0.127.0": "0679729f6bb75538acfda31258110ba0c7c60b195ebf8f0461c1f412fe8cf8a423c35eb107f184e67f3160c44efa32c705581a4014be050feac652a814eb9376",
   "@oxc-parser/binding-win32-arm64-msvc@npm:0.127.0": "410ccb3fedde21efef8713198be39e7ba6526509d1328801b52c76e911af3412d1f214aea3609aa828bf30ec8a05e811c82e383da8e6cc3d670415cf17497db8",
-  "@oxc-parser/binding-win32-arm64-msvc@npm:0.152.0": "f33b2a91e2df2eb6baea0d3e39c3a0fd8cc47f9d0169d75e83756742553e1fb3a2ce2b913a59983079285df6b9df2f0d3a0c11ac69d612cdbbf7b905600e3902",
+  "@oxc-parser/binding-win32-arm64-msvc@npm:0.159.0": "85c665567b0ac8737d249f394b3c9a18c4fbf8e649e31ad3175862c27de857f6fd6c75ac667ec34215ca9740301caf92d4f19a4cf3f5b83b0a43c79c3e8821bc",
   "@oxc-parser/binding-win32-ia32-msvc@npm:0.127.0": "86b35f2feea4b23654bafe27b9bbe77194d4923f73f4254f813bcf14de5f12a09ce67e7fdb93b73944c9b859a0433128f3df2ef3fbc56f4c486e99d393508f0b",
-  "@oxc-parser/binding-win32-ia32-msvc@npm:0.152.0": "439cddb8b7c0b3e8bfc2f0360bd760be20e92998a9412a0001ab2cdb55aad4e273f989cd5ddef5e1bd8cfb48da68ab8b24663032e00a95c2bda5f8a85d588c7d",
+  "@oxc-parser/binding-win32-ia32-msvc@npm:0.159.0": "4b153819bdb9f98b41eb8a39342c64e14ad233705697553c3b032439800bb41da7bcd04515220465cf8063cacdfcf0ac3d1c78c765e9b2b5dba37ad3681f7ec0",
   "@oxc-parser/binding-win32-x64-msvc@npm:0.127.0": "6993c90d54ecfca7b5fd5a2a6f07909d53ce553b14e55dda739550e8dbc1a593c49f23792063cce95bf286bcae4f67624d0d9f014e28eaa700a31da185f2127b",
-  "@oxc-parser/binding-win32-x64-msvc@npm:0.152.0": "34ddf999438af2d21853819e26d404e3a1333c82ada11e952024355ad2924f8027b9a5369974db7165e0c1101f054b9e35e295d945b8385c28b73593e4f28c52",
+  "@oxc-parser/binding-win32-x64-msvc@npm:0.159.0": "a730861ea3c5a123edbe0f415dc9d48090ad1bf481b6cc257b786b85085d731d17327220009e437ed12e5900d0101393043c20806e6ae276b148bb8bf9dfed1f",
   "@oxc-resolver/binding-android-arm-eabi@npm:11.21.2": "911bb962e081cde609e140d9794bdc45e748b288993c348ec34b8c69d3051ae9be5b15d537b87e4079026210546c9c31e5c3b611232edd6cc42153453f55c107",
   "@oxc-resolver/binding-android-arm64@npm:11.21.2": "c381d950c850823791e7f783fc8495078c0ce995fc71d39eddf326251bb8fb842293b38b6f85ef3feabe1d538d4accf762edb4811cf7c87b8073bb23541c9630",
   "@oxc-resolver/binding-darwin-arm64@npm:11.21.2": "c102137f6d8bd2f41532c605478033d47ec9c6dcdb749d94308c11aa712f8282813355a96c277cf765de0b3356e15580b387a905bd593667c4077b17e5c1e14b",
@@ -114,21 +114,22 @@
   "@parcel/watcher-linux-x64-musl@npm:2.6.0": "9aa3a06af35f81d02936b8d5ed58aa82512e2d9e1883cf45af9948dabc004cc36be8041af6948b6956dff7dded2f82459a18c7ff12e02cbc55ef63df92c96785",
   "@parcel/watcher-win32-arm64@npm:2.6.0": "36deb76930e491a58781a74ea5e2286926161cceb7087504a9d117488ca0616e70c3061d690d18a7d0b597e8c2f3714063921c1bc4b59678d8b27742e4d51c1f",
   "@parcel/watcher-win32-x64@npm:2.6.0": "6e6646f910898d13792a02e81beed0e2f09125a4ed3e6545521e9475fd672a163f020d61af4a6d3c936acf773fadeba7d3edc3fd0e75ecd47527cf0c14bc77c1",
-  "@rolldown/binding-android-arm-eabi@npm:1.2.12": "b1391173332a7847efe3fdc556f242b9ee7a627b47c0f03953a6a79a137cfe1cb94ec11dfdc3d366151768bc2d9eb4ff1c9db3b328112c94499b5764bc949527",
-  "@rolldown/binding-android-arm64@npm:1.2.12": "30b6b5898aaeebf8a81feeb56dad515bebe23be6a3e1ffe563480bd10982c1ccef84ab39d4535bc1c16554000e172ba75be5e6cf7a66f6d6d91bbc1598735a26",
-  "@rolldown/binding-darwin-arm64@npm:1.2.12": "cd8b268a0fc369ae588034f2d7572bbbe7a9c1ac155e3129110333f225b19818cd5561f0ba33c3b0dfe93ef0bd7cf71bea612b4074d39532d30de73f9e3492f4",
-  "@rolldown/binding-darwin-x64@npm:1.2.12": "ecc7584b9da0010cb130e10222ea739eec1b25eb6ab0ea90c900a7a84c96af9ae2828273546bd15bd30c753db17b5aad6f9be57be532975af5a2ce3a736be5dd",
-  "@rolldown/binding-freebsd-x64@npm:1.2.12": "a82a8e176e91feee76d06d15a86b9faf35b7ad783fe1127ec24df4a82d4ad18685c466c2829c64b4ae901cf173cab0670d3d76e37e8abbd4eb3b2a3dee78f612",
-  "@rolldown/binding-linux-arm-gnueabihf@npm:1.2.12": "5ff02a5a404a7e5d14eee7e7647f899fc4b98f7d8a865fc60d4df9045d0dabe0e87dcb9a9e4ecf042651fa711c164e6b001138b5eeafee05b715915a7132cfa9",
-  "@rolldown/binding-linux-arm64-gnu@npm:1.2.12": "9bbd29f121852f19a57c3722c18941114dc4a8828dc7fa6be5e2acfed21e0d4f6fba8107ef40e9a71cbdba486c5c05dd918da690fb12dbc2bfa1b02685179369",
-  "@rolldown/binding-linux-arm64-musl@npm:1.2.12": "458dd37f0990d5bfcdb2cd2e0bb246543e04396c5b1354229e293c4376cd93c6f707588c58f818d9d7e7908146c9557cb0c1a3eeb9d60bf18b11789ec383929e",
-  "@rolldown/binding-linux-ppc64-gnu@npm:1.2.12": "2a5093d6cb691147d66f9f184113f32407f2829e946b3023f26a3957581346317677d21d5ae00a6b265891100cfbe8f0cbc9af7ef56d451de265a5fe8d3a5c1f",
-  "@rolldown/binding-linux-s390x-gnu@npm:1.2.12": "e0383702a9dff18cd1d40953182f59459849d230287a9b21ea34afc51f32f83e5b7539ca7b84b69c996ee5fa04a9fa111a77f3eaace48337713cffec1d71adf8",
-  "@rolldown/binding-linux-x64-gnu@npm:1.2.12": "0232638ad9a170e2fbbfdb4663714028fd4fde7b124a2d0e70afddcea14636e0126d88e001001dc1a244c369b2f5b1e3b41447b364070d9cff786cac9dd3b35a",
-  "@rolldown/binding-linux-x64-musl@npm:1.2.12": "81450d6a6675f21dbc2ffab22c25648d0fb69258d5868b42243f96b5ebb90dc6a554aa51bc1616adf286d80ec45d727e959511a8297a5ef5f989036fb10de599",
-  "@rolldown/binding-openharmony-arm64@npm:1.2.12": "01052b1f60eab80a390f5498b24220f4734bfba01a663c8812410f66e360530911dcea1060c424d3fd67350ddd4d783ade5711598d519c91393a354344d79cd9",
-  "@rolldown/binding-win32-arm64-msvc@npm:1.2.12": "7f9c2c8a534927ee6c4fa1004980f436c8d99a21206bf17e9e9da1a7b3411b4a0dc15ac1c4c180ac32d59bb897858be443f94d0d18cd3e6f5cf87b3981caab52",
-  "@rolldown/binding-win32-x64-msvc@npm:1.2.12": "fe721630c83e5ad5ad4edeef2b72abb0752bcf8f25c1f86ce16721061bfcc2ff863cfde293af8942edc5caff0d5d268198ca05dd372b863674136c6291734b6b",
+  "@rolldown/binding-android-arm-eabi@npm:1.3.4": "abea3c5563d2a21c8b503a69eb10c3b36406ad409b39041def31a60b6e62cf7bb21a048102e57166b677c832c49c8086c4faa6a57dbb947b379e94c6ff93fbfe",
+  "@rolldown/binding-android-arm64@npm:1.3.4": "35bd62382b363a351a0616d5d7fbd30e1d2e8e9f7d9f8d73870a99487f1b2151f723930723c1ddbf9aba1553584d1bcaa974b06f4c9947cc9c92bf2432ab06b4",
+  "@rolldown/binding-darwin-arm64@npm:1.3.4": "0dc51c879b8f272b6bab090e5f8e56cf2d096c92d90363763e63bf7860134ae7ed767a78d4d7a27bc58c7aed9fe8779aeb0f17f7d79d68a5bbf782acc996b38b",
+  "@rolldown/binding-darwin-x64@npm:1.3.4": "500bf880a7f5e533c5a59f14b9d2dcd2a6d359abca91f18555bdeb968bccbc83c0faa7c1ff880f93d6efbe321ee85ce0eb2b0ed62087c47368191dc2cdf8f291",
+  "@rolldown/binding-freebsd-x64@npm:1.3.4": "5a8fd2caba0f439f5d9801bb902cf9dbda96fb0ac324047388f9b197c7db9ca98c281ef16b98969782000dd980f413748bee3e2fea65f85d389beba9474880d5",
+  "@rolldown/binding-linux-arm-gnueabihf@npm:1.3.4": "febfe84cd95b78a67325427093a57cfc871b35924fd5e980fad9e2110a6dd137bab6fdecd1efbb76eef21ffe90f641b2837eecc23088911da2b143d1e252d17e",
+  "@rolldown/binding-linux-arm64-gnu@npm:1.3.4": "aa4bd083cd941f868df46d4914c4b98839779c382e2a703e6646e9f1252d0ff7b95dd48d74d30598a6256bb1bb0564780889407a6c817bdbd6f5084593c0d8f0",
+  "@rolldown/binding-linux-arm64-musl@npm:1.3.4": "668ca33a2bb6a7fb60fc1f3f56146e394b44c1a1ad8b8cb351abb1e88283a46a722f42d9134e114978070e3112b3b44bc824b2ab77c4a25dce1ee2f18ea28037",
+  "@rolldown/binding-linux-ppc64-gnu@npm:1.3.4": "2440ce63057deae4bb24a39d2f3c2c9d7ed91531157155a52d3c1f4cf5473f484449cf722e9c228353746f0d9e234831b134f12d3c25703aa7d6c9ebf74819b4",
+  "@rolldown/binding-linux-s390x-gnu@npm:1.3.4": "27a429ec75b186417440c4cb0204ee8224a78fc455e4216b66b85864caa34c1d46c8b3edb26ecd7b9c4a849c6322a5e2993ffc5dc7e71d5237b724d17b7919fc",
+  "@rolldown/binding-linux-x64-gnu@npm:1.3.4": "ea25e50a29ae0b63ccf44c78ac88fa075bcd215ca75ea860b698aa854f434929b5b1200b87fad86905455ce69b030a027f9751af35ee842d32804b948a73da65",
+  "@rolldown/binding-linux-x64-musl@npm:1.3.4": "140630fa7daa5298ee29f36c20c265c6e97abfb9b89b08c8744ddc650aab0d44695e91d47fece1ec026a2d84e5c6dbf455fc25278f66b6ed14a9a7e16afc6058",
+  "@rolldown/binding-openharmony-arm64@npm:1.3.4": "05e4334aac843637d76d15a15b6bb98b543295fa4eb7b58893f6d7eb5565a452fb6d5d2c3b73632124d4d01c08990017acb3d5254f80e19e5e480d302112004a",
+  "@rolldown/binding-wasm32-wasi@npm:1.3.4": "4b2dadb3fa2808d68c1c49c1d686b418724b59843d35acc40a7f42f84912bc98e9e257d14d3cec63f37347d426322ab99b627a774ebd7a087d4e0f99c04fd56c",
+  "@rolldown/binding-win32-arm64-msvc@npm:1.3.4": "cf7bfa4c10c53f53777185123f197b3123ad3344db28922d2f7e0aaf77d79b2dc8717433549a4ab1e18cd1027957f95c60e6178d2132dd949eae66caaafc5985",
+  "@rolldown/binding-win32-x64-msvc@npm:1.3.4": "f4c80d7941d96ab570ccd36a2aa9dd5e4200d68f8cbe2b1f75d7f9e762d15ded5922bf160c07e74a578282fd7d8f1a65943880ba7a62eafd71aa22a610570585",
   "@typescript/typescript-aix-ppc64@npm:7.0.2": "6135266f6e9c5928a8efd220b2ec972ecd6fa8c771dea432d2b8ffcec606aedd57b949db98ccb2a216e3fb87d4c6d42fd449258e0ee4cbda3d5994c69c5e84d2",
   "@typescript/typescript-darwin-arm64@npm:7.0.2": "c859259821baf9d7a8c1811bc1d0c0cb67b0d7fa9f99f1a3b50aa0e656a2df35c6142f77a9d2b1cd200874fd33bc3bf7ffb5cb5491d57be8e0522319ee3453f8",
   "@typescript/typescript-darwin-x64@npm:7.0.2": "4c689effd4a83b881b993903901f58d13aded3c61b2a9b6a0f8f591eeab595dbfab82930b1b2af3b1595829ead0e86c9278ea7b7f8fad47c8c76dd6b0e7fec4c",
@@ -149,28 +150,27 @@
   "@typescript/typescript-sunos-x64@npm:7.0.2": "1647e487c452504c646c01e9e4a504e41c180bc09c9af7ccd2a6db23b6fedad436861de2681674793baccbbfc8970dccc85fce59a4da3d802dd67966774fc188",
   "@typescript/typescript-win32-arm64@npm:7.0.2": "26cf8934a58378a2e8467914407f2d06028ca0e211bd68403994f9b27353439d8b0935ebeb7b9a03d8768a64e444285f87756a77ce72211efeecf5239af52bc5",
   "@typescript/typescript-win32-x64@npm:7.0.2": "7f8408c4b3a58a2ef8851103c0575b97654e34c5aa0658e32be5584030f395f8a8e8a7fa87eb3afe2c794a01a0eb2e77db743c6025af57ed2915605b8e0a7c82",
-  "@unrs/resolver-binding-android-arm-eabi@npm:1.12.2": "78d31e85fbbb97d43947e0dab41409de1345d1f9eb5a40b3a291ec05c50de1414a0022ec91c9934330d196f9338106bc49ca837715e9eae8c229dc30c2421984",
-  "@unrs/resolver-binding-android-arm64@npm:1.12.2": "f8ef84285392f922833e60ae781fce0e0d606ddb7d9f7b673b1046ae7e341dd1f5cda5baa7e0ed41ebaa7d1125f46a52058a942e66a936609363627fb6ba1d06",
-  "@unrs/resolver-binding-darwin-arm64@npm:1.12.2": "608dbb1a2a3ea564d50e12634c77cd2fa245790f3ab0682dd55cefd9458bab6297bc5afe6528028e2072381e07f4b65a6ede6466c9dbf70aecd9d8d03bf0ce58",
-  "@unrs/resolver-binding-darwin-x64@npm:1.12.2": "eca4288f053800dd40036ff23f2cc138e4e48058f72893e7a41af2a37927ae4a497476afda16c32d82e88979b643f68da4bda7d4e17cd53faf56de0d28ccf032",
-  "@unrs/resolver-binding-freebsd-x64@npm:1.12.2": "1b6a38ef89c642f85c86d6fdbc93074562b4db8f486ba3f623ef3e108949f7ee62b5e237054560e71acbe1d661915747c74824f0d79eecc3f08526bdd103efc5",
-  "@unrs/resolver-binding-linux-arm-gnueabihf@npm:1.12.2": "94e87415c3e335595ee9f73ed7fb7ba03878e84515f656a72d039806a23801749406172e886bce06d6ad2af4fa49aa328f96608b5bf1fa345a96f5b4b6b0c63d",
-  "@unrs/resolver-binding-linux-arm-musleabihf@npm:1.12.2": "3270d2c551fb3364db42a1ea1d215c226923904957ea793a4e10f8fae7609446581714e1c624ffe22d59af8309d0ebe50fc5b3c2388c502215e354dd7a50bc86",
-  "@unrs/resolver-binding-linux-arm64-gnu@npm:1.12.2": "28008225537106ba502ff38eaf140edd1eb96f6a5c580cb608f66f13454c588511686118894d507aa4f8311d35a68f44e0e28a31be51d5ace82cd899a5023f7f",
-  "@unrs/resolver-binding-linux-arm64-musl@npm:1.12.2": "f904329e483fd29a69f9ce45b240b39cb9dcb0eed85ca730ea47b029ffe0f45d366a69f0ede28a9fa310e9c8ebd714f90e0de041a685801727a85ae73c0e2977",
-  "@unrs/resolver-binding-linux-loong64-gnu@npm:1.12.2": "a70e01e9a1661b379710e12cb7a1bf66e47b0bacfeb28ec98d41446e3e622a22d7bafcc7a79bcfdba232d02ef4fa6d6d70023782fc0429b8e69d5fb2a45b851e",
-  "@unrs/resolver-binding-linux-loong64-musl@npm:1.12.2": "7d479e515449b9ee3e315ed752f742f43d73308ab173e625fdca46b5c5f74db4c934fda1d71471b1160ac6899c095ca9e9b77934755130900bc49288c7b094c6",
-  "@unrs/resolver-binding-linux-ppc64-gnu@npm:1.12.2": "27fca56c2ba1c3e83186a5e5fb25294acfec8236ec87ebe92ca558047483d0c54760cf8571e0680081abfa395e8fcde177bd40eb1c86ec71cce08e6cf339f801",
-  "@unrs/resolver-binding-linux-riscv64-gnu@npm:1.12.2": "b72c979acfedfb9f3dfe4127754d8e385a4358eb1277372b253be82e30b14723e6b0125cca298027c2a5cadda79a58259c7ba99466e2a85ae2b44537549f0b29",
-  "@unrs/resolver-binding-linux-riscv64-musl@npm:1.12.2": "ebd42e17022db356ed79aa9ef654b4943704abb7493d341c20f97aad14ac95d0dc754dcfa7d44309a41215963178aa5e7ab3853c4873847d02cdc931e392dc0d",
-  "@unrs/resolver-binding-linux-s390x-gnu@npm:1.12.2": "4d3b19693df4864087791b815cfee10bbfe81078744fd9f69c07b2420053828264b541ac66c4d5665be866dfda9f365d6fe65664c77208e79467cee3624ed6ab",
-  "@unrs/resolver-binding-linux-x64-gnu@npm:1.12.2": "290e0c59a96cc7e940fd203828027953c6bf5f946bc2961526fae68a839d41595bf0232d31271d54cb2c2427f2eefa12dbbe06d5fc294f289d471b8ee481fd99",
-  "@unrs/resolver-binding-linux-x64-musl@npm:1.12.2": "c466cc2f1687acc8aebf6e34b83bb32c18d0a3c15321724c1547f9543ba4ad89282c2fdb44afe878ff4061e5321dbd760ba0161b06a17cead498209a8e7cbbd1",
-  "@unrs/resolver-binding-openharmony-arm64@npm:1.12.2": "87aaeb0aa1a62cc4dc1cbe5f1cf05902870eda80bb10f0dae65dd341dbad782dd5fb79430cc4a5140e4d0b4ced6828310bc97a28527fa89243f736c7685b3b38",
-  "@unrs/resolver-binding-wasm32-wasi@npm:1.12.2": "b9ecd9336f631c1664589e0a354e71b3747ec4d7efba1382967e10cc56750aeac8a12db133d3992286de9fbbd1c26df581651a52c4e597f33b21b3eb2fcc634a",
-  "@unrs/resolver-binding-win32-arm64-msvc@npm:1.12.2": "ba009d8326e6712b539fb7357eb5fbdbfff55d100c06f65c0af5880f3928a1707f3cf7ac8d55eb75adb5ae6811de77eff7cd50c8f8b59bd48766b1137fadc33e",
-  "@unrs/resolver-binding-win32-ia32-msvc@npm:1.12.2": "467322fec2622b9b89ccd744bc66cab7931e15d44b933f972238b034d4f3cf1b4aa7584a74f865bfd2a87201ce401fadbcd0ecf0670e76ca5f14feb148db3475",
-  "@unrs/resolver-binding-win32-x64-msvc@npm:1.12.2": "4fb01c3d900099b0a4a8367c4d6084b7ac493746682a6284c713d188eee628c7fba856e46a893f50c012b5c7ad6bcc7d49dc3c97fb7ae14dc49bfbaa0ccbdf35",
+  "@unrs/resolver-binding-android-arm-eabi@npm:1.13.0": "d32793802787ad17bb9d3d8c2fd10c3e44cf14f066b47757e0c27f109e785545f2fa497cd951fb36b3984bfc4b0ba0da130cb38fa1350442b2470e60afff1c6e",
+  "@unrs/resolver-binding-android-arm64@npm:1.13.0": "952a7c0da48c1f934481fb467142591c1b7248afd1eb748827d29dd5a72ef3e25fc30d0c8cc52445754c6f9bce8390b5cc602726fbddb1aad0c46d27b2c687f8",
+  "@unrs/resolver-binding-darwin-arm64@npm:1.13.0": "27bf511b3790f007605c0586a0f31fe2b6bd1a8e3110994259996622fcedbd37dc90b696bda0693f40e30a15f686a551d467da307cc0de0c58a49e0a6c336cb4",
+  "@unrs/resolver-binding-darwin-x64@npm:1.13.0": "70747d317246dc5b56ba4d964b64266eb65f27228fdf06dfbfc8b2c304bd4c52f5970ee4c8eba0482e4fe051cbc246b03ce704d29a6aaa95a59c4d3d9356fd1f",
+  "@unrs/resolver-binding-freebsd-x64@npm:1.13.0": "cd50189041d6fbf5a4095c0cb9960593df0188f0b70b10184ae09e98a876782c7d2c8f02998b9ad3c57f6df446e4568cc85ea8e71a34c087c24c10a9b6104c68",
+  "@unrs/resolver-binding-linux-arm-gnueabihf@npm:1.13.0": "134211bd96e062d2c2f8e795a4757f04c12cdc63df947db86aca2e3453c817004ced45fc86270909f8ea3207c6a518a33cdd38399cbda3377b672b758b4f0f06",
+  "@unrs/resolver-binding-linux-arm-musleabihf@npm:1.13.0": "fced473860955dc6e17f8f34197743e7e28b1285f5f2806846e7ac2b069bca12a548756dd53f38e54aa2aeb8635b870efa5da4c1eb76f2e4f085e579c21119cb",
+  "@unrs/resolver-binding-linux-arm64-gnu@npm:1.13.0": "656b637edccca712e5be2a9725b0af37a56500d3fac392aa781994d283f465d98eecdce9797fba77beebebac64b3cf3c7cd054b20d9f7134ac39f89697137338",
+  "@unrs/resolver-binding-linux-arm64-musl@npm:1.13.0": "e4dcf54b754c89709f9a0dcfcd70384a267c115f315d2d0181b0950bd81012c427ad553d0416488aee34cc94aa6e99f70c734129b481f6d32586364c69deea4d",
+  "@unrs/resolver-binding-linux-loong64-gnu@npm:1.13.0": "7a6d3b1949def3d80a2ca3480179a7fa921a82011417c4058e0e9532eaf29efdb58b22b411e3da184aded32fe27742a36e01f5a835d29a039e55939b1ada08a0",
+  "@unrs/resolver-binding-linux-loong64-musl@npm:1.13.0": "f40f8d10fc94efd4dcc73c219a0e2ca8f16cf7569e4d2dada4f564baefb2d4d5b3f6aa435c61cdc1de583ff6c8d10e831ce664944bfa1331986050e737761f9b",
+  "@unrs/resolver-binding-linux-ppc64-gnu@npm:1.13.0": "2d99907cfefcf8a3f20836f17c97d065c8b81593140b711f72533c9214414855b5c9b20e336038113fbe304cf8120c6c927d2979a33942fb2a632b1a35c09cd0",
+  "@unrs/resolver-binding-linux-riscv64-gnu@npm:1.13.0": "d4013f9107c4b5426216e8c898f0d1fcd6e5eb507e50b90e246dac4527be8eb04d08a6d2574790b81f92171289a2694c19719e7a4ffa8e69372dbf53f05ab091",
+  "@unrs/resolver-binding-linux-riscv64-musl@npm:1.13.0": "a648c7ae19ef5959b5a61fd7d23d7e88a115c0e21bc15a90c1b1f98bf401d668c0116b24b200495a71c8da9d33bb039c3f4f881219412919e8d3c3d0cb9e392e",
+  "@unrs/resolver-binding-linux-s390x-gnu@npm:1.13.0": "7b84067c4d4c2371ca6b9220e27ccbf08d1cf7278cb503f72a0ac50bce40bfdf89e98ae823b565a0e211f9ff26ba4b6fdf24d1a39d82a1e60f502e2a674bffe8",
+  "@unrs/resolver-binding-linux-x64-gnu@npm:1.13.0": "d1efa68bccbeae7c15ab2ccd4adeac242ff713be51666b72d337cd70a97058c2ff74246d1bbd11aa21389a6e0d388be2cc298a9efe158e8dfd04bd6ea367fae9",
+  "@unrs/resolver-binding-linux-x64-musl@npm:1.13.0": "d9f05cb2c751317e313ef6fb540a66c4334a798b48ee2e3bb41b90a89bc5180c9bb001b035234a6ee677f0ed098cec0f176860ab3cab9b572e6952dbd7477c6c",
+  "@unrs/resolver-binding-openharmony-arm64@npm:1.13.0": "7a86e166d7dea63fbbb4045edb325e7eafeb79116d543f5c2347bd07419f36d29aebd775975b71c4fdac5d4ad392bcfca53a56c75e5160fc2459674c91ff8a6a",
+  "@unrs/resolver-binding-win32-arm64-msvc@npm:1.13.0": "a0fff762e5d1a163cf68214a0e0a69eb343c11320f1a59b8055b47e3c78e31feaeb7428fe8fce0217a8edcf1677e25a4ea9e82c89aeb12847a7c5b900d84fe75",
+  "@unrs/resolver-binding-win32-ia32-msvc@npm:1.13.0": "d5f33551ef01b07361b388445b1b1729cffe9c29c5e750fac4dbd96e57e8d4a07f7a5580ea0a56cd7f17d8f957e62902bf44b4e92b7788e2f639aee99837c392",
+  "@unrs/resolver-binding-win32-x64-msvc@npm:1.13.0": "43f275c891f9f97a803e0cbdea651c431c3c2b9cb3dd52378ad26d0d85bd63404862ed1548c29c092d82c971f824f04afec907922c4208b3fb2c9f64556daa98",
   "lightningcss-android-arm64@npm:1.33.0": "46c40a0474a7a9ddcdc33e0ea634912894a9360b6ba6f2bc42f1a817d16992784d2fe6f421d293a90ea94fb481503e27fdc54f0540de0b41d7028fe9e9c9e56a",
   "lightningcss-darwin-arm64@npm:1.33.0": "398b770e33f66db9e4c14e4a45d0e93fa59644bd29ce5082de79ee9560a5946321ac55e896aa7fb3f177d218bef3f2dca530e209a857f0f066bf3296f5dc0742",
   "lightningcss-darwin-x64@npm:1.33.0": "132bdab8f7b66dc99730f1ccfcb882880e411420e3f9ca764c348c686112d75962d5d7e928f3bbce7088c1be168d00ea8d722fd909033b807eef191b5a2832c0",
@@ -181,5 +181,6 @@
   "lightningcss-linux-x64-gnu@npm:1.33.0": "fa57a09af3340dc5f11fdbff820fbb7b08e306e69350a500b523c88f54c1e3a40b3785fed6043d69e2e18bacd4b72410518c9b817ee987c704a80851d9201e45",
   "lightningcss-linux-x64-musl@npm:1.33.0": "4b0cad846f8fbe4ec321a45ef9c0d02cf4277980ac34dcfc7b422b34381e7cb11512819401b01bf029d10aa0fb8a35906ce850ba38d9f43605917ccc9b0b5d4a",
   "lightningcss-win32-arm64-msvc@npm:1.33.0": "5e4b58d7a41fe3c37ce2af7b1a95c3722a6064a84fb6286ba2cf1106651223403b5a5863ecd3eb8fb9732480e612e30d786b859329391b0197dffc88ca18c953",
-  "lightningcss-win32-x64-msvc@npm:1.33.0": "7beb4c8580f9ea45fea6d92a8de42f706c4935b2ca68f4f5163a2bd9f6ed1574f7e53686e4927883078b07a4063a9fffdc4b41968568354259066c7a70c156a4"
+  "lightningcss-win32-x64-msvc@npm:1.33.0": "7beb4c8580f9ea45fea6d92a8de42f706c4935b2ca68f4f5163a2bd9f6ed1574f7e53686e4927883078b07a4063a9fffdc4b41968568354259066c7a70c156a4",
+  "napi-windows-process-start-time@npm:0.1.0": "08a3d3afa8afcdd84898951c9f83bb03d23127746c2d1300a9236852ae846c183304976498201848c4017bab89f5dc8dcae11342cefa452fd0ee5be4b9c0d0e1"
 }
diff --git a/pkgs/by-name/ch/chuckya/package.nix b/pkgs/by-name/ch/chuckya/package.nix
index d86dabbc1835..7553fbe0bcff 100644
--- a/pkgs/by-name/ch/chuckya/package.nix
+++ b/pkgs/by-name/ch/chuckya/package.nix
@@ -7,21 +7,21 @@
   patches ? [ ],
   gemset ? ./gemset.nix,
   yarnMissingHashes ? ./missing-hashes.json,
-  yarnHash ? "sha256-9gHfbjasIpXiOr7lbRV7Na7cu2mDXUXvkV6rTljTAvM=",
+  yarnHash ? "sha256-8VDd2oqDdC2ElOHbUKvIyBgMtR2CtvEhhbAy5oioEi4=",
 }:
 
 let
   src = fetchFromGitHub {
     owner = "TheEssem";
     repo = "mastodon";
-    rev = "0f64da10b804791bf31774201def12f684803040";
-    hash = "sha256-NeoBINP7LjPICutrg+BkV8/bfotwJKP2OjYENNzE8NU=";
+    rev = "61828a5da22bddfeaab0f70612544323946a9c56";
+    hash = "sha256-MjXD1DheYgeneh/XHCVlQ9ea0wjhe3+I/zvLePN4C3k=";
   };
 in
 
 (mastodon.override {
   pname = "chuckya";
-  version = "0-unstable-2026-11-19";
+  version = "0-unstable-2026-12-07";
 
   srcOverride = applyPatches { inherit src patches; };
 

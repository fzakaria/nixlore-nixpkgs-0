From: "Samuel Meenzen" <samuel@meenzen.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zammad: 7.2.3 -> 7.3.1
Date: Mon, 07 Dec 2026 21:10:03 +0000
Message-ID: <598932.patch.e1aba5eaa6e9@nixpkgs.nixlore.dev>
In-Reply-To: <598932@nixpkgs.nixlore.dev>
References: <598932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598932/commits/e1aba5eaa6e9492e605116bc7484842ee74d1fac
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5b8bcb6709b651aee4fb5e0f831d3c619ca4ddba)
---
 pkgs/by-name/za/zammad/gemset.nix  | 502 ++++++++++++++---------------
 pkgs/by-name/za/zammad/package.nix |  10 +-
 pkgs/by-name/za/zammad/source.json |   4 +-
 3 files changed, 252 insertions(+), 264 deletions(-)

diff --git a/pkgs/by-name/za/zammad/gemset.nix b/pkgs/by-name/za/zammad/gemset.nix
index 56cf820a6304..f43a5e98acc3 100644
--- a/pkgs/by-name/za/zammad/gemset.nix
+++ b/pkgs/by-name/za/zammad/gemset.nix
@@ -187,10 +187,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0x7kw56bp6infn8a2ia0rxzqdbsi6xvjsdzqiqgd4lwh05xyimz2";
+      sha256 = "175c9p2qp4368sid88zy42w913wm08s0vy5ahyyd50yb1jmwdkbk";
       type = "gem";
     };
-    version = "2.3.0";
+    version = "3.0.1";
   };
   activerecord-session_store = {
     dependencies = [
@@ -310,10 +310,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0mfb8kf2a4qmam6jvlrsb38zqh9gk3y1vhbx8iaxji4i8gi1hjh8";
+      sha256 = "1jr78bg0lnpp4ipyxw74hqv85cqmmhqyjqxfgw1j1ws9bwdllsn9";
       type = "gem";
     };
-    version = "0.1.3";
+    version = "0.1.5";
   };
   argon2 = {
     dependencies = [
@@ -359,10 +359,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0g1yjdchydvk44v4303rjhb5sfb73nzbrvipnr5cdr7v5k4sl46v";
+      sha256 = "0xz1pr4qw976rck5f65264bxn0wdqddh5xz63d1s2ca96ppgbh7f";
       type = "gem";
     };
-    version = "0.2.3";
+    version = "0.2.5";
   };
   autodiscover = {
     dependencies = [
@@ -388,30 +388,30 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0d82qylmvc5cbh431kcrkcf2xj2ivlghnvyrmdsm5hhghnpqrd3i";
+      sha256 = "0vr1lxds560d68j9rasm3y08z65lwkrcrh3ppyjly7c3j3i7s445";
       type = "gem";
     };
-    version = "10.4.21.0";
+    version = "10.6.1.0";
   };
   aws-eventstream = {
     groups = [ "default" ];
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
-      sha256 = "064c62mck0rsrlmix74mrpp0vv4gjnrznns4av5d932g5snw9iyn";
+      sha256 = "0929cs11gfnwc4h2bwr749imk6pzjvk5z7vbdqrdfxg8zyj8gk73";
       type = "gem";
     };
-    version = "1.1282.0";
+    version = "1.1300.0";
   };
   aws-sdk-core = {
     dependencies = [
@@ -422,15 +422,16 @@
       "bigdecimal"
       "jmespath"
       "logger"
+      "rexml"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "16yjk5b6vw9c1pwgbjz4x52nlm36p5zx0qzcsj64ghrl47iqk02i";
+      sha256 = "0bc9r01v8whydy1vpqakad40qnw7l6zvs3v4n0cvmrdkv1p3jvcv";
       type = "gem";
     };
-    version = "3.254.1";
+    version = "3.263.0";
   };
   aws-sdk-kms = {
     dependencies = [
@@ -441,10 +442,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0jfpgjyhq3f7w67p3361f1racrc1m502zan934m7mdrir9i3ds52";
+      sha256 = "0zdkx25kzpspjrihvvijkdb73bfq0kmz4wk07lrs3yk2p58dmd5k";
       type = "gem";
     };
-    version = "1.130.0";
+    version = "1.138.0";
   };
   aws-sdk-s3 = {
     dependencies = [
@@ -456,10 +457,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15pma52a4n5rzgkr8kixvfxc3dmals1s78605rfm1cvm308imlbx";
+      sha256 = "148iw6l23nc0b5nmnwj637d57pynl40bv5zkhmpxc90i86jrd2hy";
       type = "gem";
     };
-    version = "1.229.0";
+    version = "1.237.0";
   };
   aws-sigv4 = {
     dependencies = [ "aws-eventstream" ];
@@ -571,10 +572,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1kzzpigr9nh7qcj6b3c03ffzq4xrcighjpa66cx05d4w1xyrw1a1";
+      sha256 = "1qk4l833mslv3bnazhj8mi1yf9gawbxnzmf14y337shkiw7xjnsv";
       type = "gem";
     };
-    version = "1.25.0";
+    version = "1.26.1";
   };
   brakeman = {
     dependencies = [ "racc" ];
@@ -585,10 +586,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "11p3zrk1rqwl1a5ar19m1rabvfd0963gvdj7rlnnqphi869wd73m";
+      sha256 = "01vyq7yn1g5psz4fm67y4l25sv3yi97scjf89cpq89a99qhybafg";
       type = "gem";
     };
-    version = "8.0.6";
+    version = "8.1.0";
   };
   browser = {
     groups = [ "default" ];
@@ -615,6 +616,20 @@
     };
     version = "3.3.0";
   };
+  bundler-audit = {
+    dependencies = [ "thor" ];
+    groups = [
+      "development"
+      "test"
+    ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1sdlr4rj7x5nbrl8zkd3dqdg4fc50bnpx37rl0l0szg4f5n7dj41";
+      type = "gem";
+    };
+    version = "0.9.3";
+  };
   byk = {
     groups = [ "default" ];
     platforms = [ ];
@@ -630,10 +645,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0jyfz769dqpipy0wi72la16c8brh5793akvaixj64pj42rwk73ls";
+      sha256 = "1mfkm8hyli6w0fvfvwqs0gh6rpcry581ch4ns0rr8q1jac1s6j71";
       type = "gem";
     };
-    version = "1.1.1";
+    version = "2.0.0";
   };
   capybara = {
     dependencies = [
@@ -671,10 +686,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1hx2ha4q90am6ncc4zcisvbpa7haps2lkd7s8k34645wf8nmg3p4";
+      sha256 = "0jbirdk999pf7cimy5d2572szhh96nl60nva7v461z57igkgpg4h";
       type = "gem";
     };
-    version = "0.5.10";
+    version = "0.5.14";
   };
   cbor = {
     groups = [ "default" ];
@@ -750,10 +765,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1afzavyzb7rw15s75vzfg6lj8nw2fglr2266970gmscvz1d8flr3";
+      sha256 = "1sr9i3wci5z8jml1hyh6b765mzvyjv6ir1wgyhvpwbncngl9g9lg";
       type = "gem";
     };
-    version = "1.1.0";
+    version = "1.2.0";
   };
   clearbit = {
     dependencies = [ "nestful" ];
@@ -868,10 +883,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1mzgyg46jxdyijmg6dkxjv3yqmaixr7mk66094w0cnjrqa3b54w0";
+      sha256 = "1pnm9bs24jdbhsd8wjif37y8hfcbki9rwbc3dfzfk58f2dcjzf1m";
       type = "gem";
     };
-    version = "1.37.0";
+    version = "1.38.0";
   };
   cose = {
     dependencies = [
@@ -921,18 +936,14 @@
     version = "1.0.8";
   };
   csv = {
-    groups = [
-      "default"
-      "development"
-      "test"
-    ];
+    groups = [ "default" ];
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
   daemons = {
     groups = [ "default" ];
@@ -950,10 +961,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0bargn6hgxhyfgs2n92jhasyhksdfvqcy5drfkhx7anzbvma8p99";
+      sha256 = "1l2k1bnzmwn0hdl25lv4j36y15ngqqzai7bda598jx5kkms40shw";
       type = "gem";
     };
-    version = "5.1.7";
+    version = "5.2.10";
   };
   dartsass-rails = {
     dependencies = [
@@ -1086,10 +1097,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "158dy953r9r2s6zppnc3yn02r3g3g56yzxyvilnpcl4p170x5c0r";
+      sha256 = "11pchqkzd0jp5alh0554yqybnhr3bj2jdghqal3prsn22mwch7v9";
       type = "gem";
     };
-    version = "5.9.6";
+    version = "5.9.9";
   };
   drb = {
     groups = [
@@ -1404,10 +1415,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0y7j6yzv07zggic6g0p2v1ivnvkzsbqjnfdl4215qqb6cxz290hq";
+      sha256 = "13r8mjqk8slscc8rxfhfrqglks131sb78ay4dklcafd7xm6ia247";
       type = "gem";
     };
-    version = "2.14.3";
+    version = "2.15.1";
   };
   faraday-follow_redirects = {
     dependencies = [ "faraday" ];
@@ -1463,10 +1474,10 @@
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
   ffi = {
     groups = [ "default" ];
@@ -1535,21 +1546,6 @@
     };
     version = "1.0.1";
   };
-  gli = {
-    dependencies = [ "ostruct" ];
-    groups = [
-      "default"
-      "development"
-      "test"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1c2x5wh3d3mz8vg5bs7c5is0zvc56j6a2b4biv5z1w5hi1n8s3jq";
-      type = "gem";
-    };
-    version = "2.22.2";
-  };
   globalid = {
     dependencies = [ "activesupport" ];
     groups = [ "default" ];
@@ -1573,10 +1569,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1dcpsczvl2cp2hrazy85dq96kydi5hz375mpzdbmmf364c0gnci1";
+      sha256 = "1514wvzq5nz62khyyi644vbp3yk580lczk8cmcvasjp11bssz39g";
       type = "gem";
     };
-    version = "4.36.0";
+    version = "4.36.2";
   };
   graphql = {
     dependencies = [
@@ -1588,10 +1584,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0a62bm826nsddsi37583knsn7c8n7d2if3z18zvsxnlc90y0a81v";
+      sha256 = "0in24bkiwn1kzbxx6adcai4qr97ffzi6sj1d47daaiirgf9q2paq";
       type = "gem";
     };
-    version = "2.6.14";
+    version = "2.6.16";
   };
   graphql-batch = {
     dependencies = [
@@ -1618,6 +1614,16 @@
     };
     version = "1.22.2";
   };
+  hana = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "03cvrv2wl25j9n4n509hjvqnmwa60k92j741b64a1zjisr1dn9al";
+      type = "gem";
+    };
+    version = "1.3.7";
+  };
   hashdiff = {
     groups = [
       "default"
@@ -1642,10 +1648,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0w1qrab701d3a63aj2qavwc2fpcqmkzzh1w2x93c88zkjqc4frn2";
+      sha256 = "0wid6cb8y13i47hamc1ayk8l722jgnddxhxv3y8y7hlma5ij4yim";
       type = "gem";
     };
-    version = "5.1.0";
+    version = "5.2.0";
   };
   hiredis-client = {
     dependencies = [ "redis-client" ];
@@ -1653,10 +1659,10 @@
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
   htmlentities = {
     groups = [ "default" ];
@@ -1678,25 +1684,6 @@
     };
     version = "0.8.1";
   };
-  httparty = {
-    dependencies = [
-      "csv"
-      "mini_mime"
-      "multi_xml"
-    ];
-    groups = [
-      "default"
-      "development"
-      "test"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0f4wv9zvv2j57ck19xrladm5s5sn45g3xlqg78qa8jhcm9a6mjlg";
-      type = "gem";
-    };
-    version = "0.24.2";
-  };
   httpclient = {
     dependencies = [ "mutex_m" ];
     groups = [ "default" ];
@@ -1729,16 +1716,15 @@
       "base64"
       "ice_cube"
       "logger"
-      "ostruct"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "18p36afpxjb0qx4gf0kkmfcw35h84q135k72ifdngm6scsqviydc";
+      sha256 = "1npi7ki5k5iqwn2gpwr0bf8sir80nnv1y9v6z8h5zs5k3mnd1ynv";
       type = "gem";
     };
-    version = "2.12.4";
+    version = "2.13.0";
   };
   icalendar-recurrence = {
     dependencies = [
@@ -1879,10 +1865,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0shwgjqbj856mb6m9kgkpy08nhym2gdvc2yaprlimfmky9y3n78z";
+      sha256 = "1n1v9rhb19cnf1a89s6yvvhw394jy8qnqx9sg8bn12g5zpwcrrrw";
       type = "gem";
     };
-    version = "2.21.2";
+    version = "3.1.0";
   };
   json-jwt = {
     dependencies = [
@@ -1902,16 +1888,32 @@
     };
     version = "1.17.2";
   };
+  json_schemer = {
+    dependencies = [
+      "bigdecimal"
+      "hana"
+      "regexp_parser"
+      "simpleidn"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "15p31bq932bfpsi1wgrkgwm71l7z1h1w53q6vl44w6kjrr6gn09g";
+      type = "gem";
+    };
+    version = "2.5.0";
+  };
   jwt = {
     dependencies = [ "base64" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1mqps8z4ly74hpksfajcfamqk1wb79biy187pn10knmi6zzb26al";
+      sha256 = "0ip59r7z8mjwy1rq0pp53kxhvkjb5d942rpn7hiliha1qgxk9k24";
       type = "gem";
     };
-    version = "3.2.0";
+    version = "3.3.0";
   };
   koala = {
     dependencies = [
@@ -1928,10 +1930,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0myh3q9caiyr5cmfah91ajqxs5rql1k0ilhc7lw99mj88j0rpk0k";
+      sha256 = "1aadd40raxs7rn43ykl760rf0ypwqf0zdc11zpdk2y6n7vpx8kwb";
       type = "gem";
     };
-    version = "3.7.0";
+    version = "3.8.0";
   };
   language_server-protocol = {
     groups = [
@@ -1971,10 +1973,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ln9c0vx165hkfbn2817qw4m6i77xcxh6q0r5v6fqfhlcbdq5qf6";
+      sha256 = "0g3q0hnxnskhlchlyghxdc5dk41pzxr27pd4gms4iwspas2k4gsc";
       type = "gem";
     };
-    version = "3.10.0";
+    version = "3.10.1";
   };
   little-plugger = {
     groups = [ "default" ];
@@ -2107,6 +2109,17 @@
     };
     version = "0.4.3";
   };
+  mcp = {
+    dependencies = [ "json_schemer" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "00v5nvkwlj2lrv8ynpys03zmliz4pdslqlp092k39m7llcnrk13k";
+      type = "gem";
+    };
+    version = "1.11.0";
+  };
   messagebird-rest = {
     dependencies = [ "jwt" ];
     groups = [ "default" ];
@@ -2159,10 +2172,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03vkd9g09jnxsp8mdacvjbplrrqfl5l26n50kd4kdn49zghi326d";
+      sha256 = "0gyqylh01h5kidl5am1kafaqqkhnzjjzfxpbij51qk4p8jg74s25";
       type = "gem";
     };
-    version = "3.2026.0701";
+    version = "3.2026.1027";
   };
   mini_mime = {
     groups = [
@@ -2217,28 +2230,24 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0yry1bcnbl0c5xwg173n5y647596r8ydmsppa01c5l8d6lnw44a4";
+      sha256 = "0cyzl8cshfjkvhm980aak1fp5czli9zjqpfrx3k4g42z3dvfrvyz";
       type = "gem";
     };
-    version = "1.8.4";
+    version = "1.8.7";
   };
   multi_json = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1040lr5y2phn7avdyam6zw6ikprlmk77biw3yhclsfwfh0qnl4p6";
+      sha256 = "13pabgwf4qd5qn4sl7ci15g5ql038n5z0psip9xabnsbypm32m94";
       type = "gem";
     };
-    version = "1.21.1";
+    version = "1.21.2";
   };
   multi_xml = {
     dependencies = [ "bigdecimal" ];
-    groups = [
-      "default"
-      "development"
-      "test"
-    ];
+    groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
@@ -2282,7 +2291,10 @@
     version = "1.1.4";
   };
   net-http = {
-    dependencies = [ "uri" ];
+    dependencies = [
+      "net-protocol"
+      "uri"
+    ];
     groups = [
       "default"
       "development"
@@ -2291,10 +2303,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15k96fj6qwbaiv6g52l538ass95ds1qwgynqdridz29yqrkhpfi5";
+      sha256 = "09vwk1kab811q2qyk9yh9imc6naz22zzfarzqirljwh5gbizcbqs";
       type = "gem";
     };
-    version = "0.9.1";
+    version = "0.10.0";
   };
   net-imap = {
     dependencies = [
@@ -2319,10 +2331,10 @@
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
@@ -2337,7 +2349,11 @@
   };
   net-protocol = {
     dependencies = [ "timeout" ];
-    groups = [ "default" ];
+    groups = [
+      "default"
+      "development"
+      "test"
+    ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
@@ -2462,10 +2478,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1b42dax3qwm1zbz86c9zcii7v45vi6c3rp083dyadjn2jcpnlwrg";
+      sha256 = "0dg8xysbxpv5a3xbpzf32agk3ra8x2l58jpglgf1q8qc0d2mm4k9";
       type = "gem";
     };
-    version = "2.0.25";
+    version = "2.1.0";
   };
   omniauth = {
     dependencies = [
@@ -2478,10 +2494,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0g3n12k5npmmgai2cs3snimy6r7h0bvalhjxv0fjxlphjq25p822";
+      sha256 = "0bidpj8g2zxm3fpxpdgy7la0jg8jhw35pd74kpc0rc0lav6vyixv";
       type = "gem";
     };
-    version = "2.1.4";
+    version = "2.3.1";
   };
   omniauth-facebook = {
     dependencies = [
@@ -2536,10 +2552,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "04dyy57rlgvrv69pq2pm4rsj658zbaqjy2a6i29qy10w4b8g7hvl";
+      sha256 = "1a8xgjc4g29cx6va72db2nxfyp2p4ligrp72xq17j2z5cizbdfmx";
       type = "gem";
     };
-    version = "1.2.2";
+    version = "1.2.3";
   };
   omniauth-linkedin-oauth2 = {
     dependencies = [ "omniauth-oauth2" ];
@@ -2568,6 +2584,7 @@
   };
   omniauth-oauth = {
     dependencies = [
+      "cgi"
       "oauth"
       "omniauth"
       "rack"
@@ -2576,10 +2593,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1a4dqmlv3if6hb4ddyx4y5v7vkpi7zq901104nl0ya1l0b4j5gr5";
+      sha256 = "0q0zlqwj4h6nf32x1gizmiqrk83sfak4kbdh2ayr158h7asrc19n";
       type = "gem";
     };
-    version = "1.2.1";
+    version = "1.3.0";
   };
   omniauth-oauth2 = {
     dependencies = [
@@ -2711,11 +2728,7 @@
     version = "1.3.0";
   };
   ostruct = {
-    groups = [
-      "default"
-      "development"
-      "test"
-    ];
+    groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
@@ -2737,10 +2750,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0gislqvgjm7r0hrgllmd9s14kki43snc40x3sp707wp276bf7f0w";
+      sha256 = "12fjpzrknsmcbk03kvppl6n0m8qzzx69jlxpbncgxfplr4dky7pk";
       type = "gem";
     };
-    version = "0.72.0";
+    version = "0.74.0";
   };
   parallel = {
     groups = [
@@ -2751,10 +2764,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0mlkn1vhh9lr7vljibpgspwsswk7mzm8nw6bbr616c9fbj35hlmk";
+      sha256 = "0vvs2sar7wnw70j1jc1kv1k23m5grc0ci3bbrcf6mkh18683wnpp";
       type = "gem";
     };
-    version = "2.1.0";
+    version = "2.3.0";
   };
   parser = {
     dependencies = [
@@ -2769,20 +2782,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0a4q5h2hcihk79dbr20scgkm56l79qp7fsvfvkxlv8nmapvxg9i1";
+      sha256 = "1jnyqgbbzglgk1fzfr1rcqxi3jxki7gs8av9iz3b01gyq9irnbz0";
       type = "gem";
     };
-    version = "3.3.12.0";
+    version = "3.3.13.0";
   };
   pg = {
     groups = [ "postgres" ];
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
   playwright-ruby-client = {
     dependencies = [
@@ -2791,17 +2804,16 @@
       "mime-types"
     ];
     groups = [
-      "default"
       "development"
       "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "05apnpyyqpwwfa3rjwqn05l5jgj0j9wdp9w82a5gd1vrmd8n1ss4";
+      sha256 = "1iyqfkl0z0w0ggdygh2zzn6nxjsrgsrwcyvpdd5asknf0mldsnw9";
       type = "gem";
     };
-    version = "1.62.0";
+    version = "1.65.0";
   };
   PoParser = {
     dependencies = [ "simple_po_parser" ];
@@ -2905,10 +2917,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0kh5nv8v74k1ccy6gc7nd04aaf1cjkbk7g8pwy2izvcqaq36jv6p";
+      sha256 = "1k5ck0mfd3mkmg7d7vi2x9z53spmbhnqkln6xr5w6bbzdv484bfr";
       type = "gem";
     };
-    version = "0.16.0";
+    version = "0.16.1";
   };
   pry-doc = {
     dependencies = [
@@ -3011,10 +3023,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1yw6nvkvddriacmva8hm0za0961d6j96dm7zm6748rmyzcfqgvf8";
+      sha256 = "0l0mjvivpckfd1cb9j6lzc72i2z89mn343821z86gcyry8yy252p";
       type = "gem";
     };
-    version = "8.0.2";
+    version = "8.0.4";
   };
   pundit = {
     dependencies = [ "activesupport" ];
@@ -3115,10 +3127,10 @@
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
@@ -3126,10 +3138,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1biqhfhcan9mv06312r27ibw9r25530a7if7aa70wmalfbkq4r0k";
+      sha256 = "0x723aalhz38zpwsh766vdxv1mqq14hkbi5ps7g2533j91mabbz7";
       type = "gem";
     };
-    version = "1.0.3";
+    version = "2.0.1";
   };
   rack-session = {
     dependencies = [
@@ -3402,10 +3414,10 @@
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
@@ -3416,10 +3428,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1fwfw26a32rps78920nn29shqg2zmqv72i89j1fap41isshida9m";
+      sha256 = "0jxl6c5cagjz5i5n9jplhdy2izad6wapmwgfhqggb22nqfvvdvas";
       type = "gem";
     };
-    version = "2.12.0";
+    version = "2.13.1";
   };
   reline = {
     dependencies = [ "io-console" ];
@@ -3463,10 +3475,10 @@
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
   rspec-core = {
     dependencies = [ "rspec-support" ];
@@ -3569,15 +3581,29 @@
     };
     version = "3.13.7";
   };
+  rspec_junit_formatter = {
+    dependencies = [ "rspec-core" ];
+    groups = [
+      "development"
+      "test"
+    ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "084s4zy2zdzfxv7giqzzg697shmk7v63459nr25jjgbig555sl1c";
+      type = "gem";
+    };
+    version = "0.8.0";
+  };
   rszr = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1642s4w153pbfk98h9hv94wdylgp8nv6my3as75wvfpd7yl2ykjh";
+      sha256 = "1rmzjaj4cld493ksisag67lqplaf78zc5f8lpj4qw48x7w721q81";
       type = "gem";
     };
-    version = "1.5.0";
+    version = "1.5.1";
   };
   rubocop = {
     dependencies = [
@@ -3599,10 +3625,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0hl2pxa6nydnh3jmgrjkdgmsj19r5yblgialym74w5f5nmjw1d4y";
+      sha256 = "10jk3xf483h5cl8mvl2riz9irs0m2w65av0qg1pxr823s7p33yql";
       type = "gem";
     };
-    version = "1.90.0";
+    version = "1.92.2";
   };
   rubocop-ast = {
     dependencies = [
@@ -3634,10 +3660,10 @@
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
   rubocop-factory_bot = {
     dependencies = [
@@ -3742,10 +3768,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0zjby5icpp5r9gqqnfcl2dcpqsam1y10vnnxz0l063h6snnla5kf";
+      sha256 = "01igzbkf7w1ixrqbrn7amii5c0jviw5w5gki0c2y75gs5r9pqavf";
       type = "gem";
     };
-    version = "2.37.0";
+    version = "2.38.0";
   };
   rubocop-rake = {
     dependencies = [
@@ -3795,27 +3821,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "004i5a4iww7l3vpaxl70ijypmi321afrslsgadbvksznf8f683aa";
-      type = "gem";
-    };
-    version = "2.32.0";
-  };
-  ruby-keycloak-admin = {
-    dependencies = [
-      "hashie"
-      "httparty"
-    ];
-    groups = [
-      "development"
-      "test"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1y9kbpl9mnwsnyjhrabhiyjm8l7aa30z0n96rdi8xdbnm3avbmsv";
+      sha256 = "12anaszqq9y5y8b4cq4za7izvgdqnmjsqlzqr9n6vjjzk9x0m7k6";
       type = "gem";
     };
-    version = "26.5.2";
+    version = "2.33.0";
   };
   ruby-lsp = {
     dependencies = [
@@ -3903,18 +3912,14 @@
     version = "0.6.8";
   };
   rubyzip = {
-    groups = [
-      "default"
-      "development"
-      "test"
-    ];
+    groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0z4d1wgn8868ll0zkjgii21cskhvydry8kfayribcjd86zbljz7p";
+      sha256 = "08g1sfv1s8vs9yaz27vjpmgihcycx9nm3wq6j29plabmvaa95hb5";
       type = "gem";
     };
-    version = "3.5.0";
+    version = "3.7.0";
   };
   safety_net_attestation = {
     dependencies = [ "jwt" ];
@@ -3954,10 +3959,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1w2wiz1wq388ma6z07g7vmv8gss8cwws33cgqs0q2anyqcfxqyx4";
+      sha256 = "0c5cxb94kpa6acjpzap3pnl58m3wyfgmb1msd8wz7iczlcnz6kvw";
       type = "gem";
     };
-    version = "1.103.1";
+    version = "1.107.1";
   };
   securerandom = {
     groups = [
@@ -3974,26 +3979,6 @@
     };
     version = "0.4.1";
   };
-  selenium-webdriver = {
-    dependencies = [
-      "base64"
-      "logger"
-      "rexml"
-      "rubyzip"
-      "websocket"
-    ];
-    groups = [
-      "development"
-      "test"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "153s0z9dwgmkf3imvlhwc546g9yfrpnfcvzy8f9qg950r3mpd0qc";
-      type = "gem";
-    };
-    version = "4.48.0";
-  };
   shoulda-matchers = {
     dependencies = [ "activesupport" ];
     groups = [
@@ -4023,17 +4008,16 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0a9c1mdy12y81ck7mcn9f9i2s2wwzjh1nr92ps354q517zq9dkh8";
+      sha256 = "00sdym5q3d9zg7lv47mjamzv67z1lfyd3gz9256v0g9gxl5p7jhj";
       type = "gem";
     };
-    version = "0.2.3";
+    version = "0.3.0";
   };
   slack-ruby-client = {
     dependencies = [
       "faraday"
       "faraday-mashify"
       "faraday-multipart"
-      "gli"
       "hashie"
       "logger"
     ];
@@ -4044,10 +4028,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0q9waz611fxc4ga9yp5g4aajip0x9jr1s03sfrfzyjqqgr10m0s0";
+      sha256 = "0dnxq983kan7sc68zggrmf5x7p5limzj2s4l5gnnc4vrzg8iyb37";
       type = "gem";
     };
-    version = "3.2.0";
+    version = "3.3.0";
   };
   slop = {
     groups = [ "default" ];
@@ -4068,10 +4052,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0kfbrd4sgajhnjwhqpk1mb4h10whfx2h5kb0i3j35yd3280cf0kx";
+      sha256 = "0a1ixc7k4w431w7i1iwdwph57wmf3vajavpylg2ciy1j0v46wgp9";
       type = "gem";
     };
-    version = "2.0.7";
+    version = "2.0.9";
   };
   sprockets = {
     dependencies = [
@@ -4216,7 +4200,11 @@
     version = "1.5.0";
   };
   timeout = {
-    groups = [ "default" ];
+    groups = [
+      "default"
+      "development"
+      "test"
+    ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
@@ -4272,10 +4260,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "132pmncr8hh3j39s3ss5yzgab3r6wa219hhsvrpll9hd10c15pvw";
+      sha256 = "1w45lr8ykbfqcwy5pnczk87hghf9xmrjmc1q0qcwlpggnnndmp0d";
       type = "gem";
     };
-    version = "7.11.1";
+    version = "7.12.0";
   };
   twitter_cldr = {
     dependencies = [
@@ -4315,10 +4303,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ygpikd3hdqsi16gqh33r5al1b9xdwrv2wl3rw210g7iar9vr3s7";
+      sha256 = "0w4n63aya77a10hxl17my6qjxjr1n3756a2g8vbk0rzjl3as7zgy";
       type = "gem";
     };
-    version = "1.2026.3";
+    version = "1.2026.6";
   };
   unicode-display_width = {
     dependencies = [ "unicode-emoji" ];
@@ -4330,10 +4318,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0hiwhnqpq271xqari6mg996fgjps42sffm9cpk6ljn8sd2srdp8c";
+      sha256 = "04xnl0zwpjjvxipd6rdnxkm11pfhbhhi3179yzv51nqi9dmacyjb";
       type = "gem";
     };
-    version = "3.2.0";
+    version = "3.3.0";
   };
   unicode-emoji = {
     groups = [
@@ -4344,10 +4332,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03zqn207zypycbz5m9mn7ym763wgpk7hcqbkpx02wrbm1wank7ji";
+      sha256 = "1kp89lja8ii7l6f0bq5vdxq1p3kxr3a2qmmhdc38qdwh6akjzh0i";
       type = "gem";
     };
-    version = "4.2.0";
+    version = "4.3.0";
   };
   uri = {
     groups = [
@@ -4401,20 +4389,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1rjalag6mjd796idhil076jnqpiv2lc2ljchxc25kz3fq4ncjyh7";
+      sha256 = "1ah6y34jvj67f88nzxc1wv6maplsmivpkxa7x0j1zpqvgp40z1vl";
       type = "gem";
     };
-    version = "6.4.0";
+    version = "6.4.1";
   };
   version_gem = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1l17paljrcjdrvv0ida39msync07v3g1ij70cwsjw999gdc42cm7";
+      sha256 = "1zcdb8y8zhcwlz0m851vwmdx4kfxh1jyvf3ygrz7mdzvfnb0nhkh";
       type = "gem";
     };
-    version = "1.1.15";
+    version = "1.1.17";
   };
   viewpoint = {
     dependencies = [
@@ -4460,10 +4448,24 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "17p4vmjawciz1s3vg397zjvw4flxw37q48dhc1ihn75k3jz95vp9";
+      sha256 = "1k8df709ajljxx9avmv81rlsq6hrbcfi8pkmas9n7qbar1qnaa2i";
       type = "gem";
     };
-    version = "3.10.5";
+    version = "3.11.1";
+  };
+  web-push = {
+    dependencies = [
+      "jwt"
+      "openssl"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0z8qwx6v59dj443z7wf6604wpk5khs5g4nfsmc6vg3y5801v06jh";
+      type = "gem";
+    };
+    version = "3.1.0";
   };
   webauthn = {
     dependencies = [
@@ -4479,10 +4481,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1z710ndfr9yajywhji8mr5gc3j3wnr0alq754q15nh7k73wgbrlv";
+      sha256 = "0di84b16skz89zqfn2x1axr6mliizayv62amfkqmhx2gm05gmi6s";
       type = "gem";
     };
-    version = "3.4.3";
+    version = "3.5.0";
   };
   webfinger = {
     dependencies = [
@@ -4512,24 +4514,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03fmmb5ym51rby3asas3w5s31hik8mzwf2gvijbfdsqps83a53cd";
-      type = "gem";
-    };
-    version = "3.26.4";
-  };
-  websocket = {
-    groups = [
-      "default"
-      "development"
-      "test"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0dr78vh3ag0d1q5gfd8960g1ca9g6arjd2w54mffid8h4i7agrxp";
+      sha256 = "0cvbyhsahjmq0a3gqzg5glwjx7l6dfmdmbmcjbalh0f0r2fx5vkj";
       type = "gem";
     };
-    version = "1.2.11";
+    version = "3.34.0";
   };
   websocket-driver = {
     dependencies = [
@@ -4540,20 +4528,20 @@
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
     groups = [ "default" ];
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
   whatsapp_sdk = {
     dependencies = [
@@ -4565,10 +4553,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0sq9kj9w828yaqfik5gygbzpnph4mkp32ym1jhh2r3b9kv0kg286";
+      sha256 = "07g15lalvjghdq3cvdqfh4p76jmacm5fsjyxg2dj642ij7rxfm60";
       type = "gem";
     };
-    version = "1.1.0";
+    version = "1.2.0";
   };
   write_xlsx = {
     dependencies = [
@@ -4579,10 +4567,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "16j37cvk4w2zaha9kdsfi9w8rp5d0bn5rvydi1h2x031fg6c3kv7";
+      sha256 = "18nkask890sgl2v2cs69hxl3p4yhrv6n3apli8j2zzgjkbmab5va";
       type = "gem";
     };
-    version = "1.15.0";
+    version = "1.15.1";
   };
   xpath = {
     dependencies = [ "nokogiri" ];
diff --git a/pkgs/by-name/za/zammad/package.nix b/pkgs/by-name/za/zammad/package.nix
index 296e37c501e3..4787e2ffd916 100644
--- a/pkgs/by-name/za/zammad/package.nix
+++ b/pkgs/by-name/za/zammad/package.nix
@@ -13,7 +13,7 @@
   jq,
   moreutils,
   nodejs,
-  pnpm_11,
+  pnpm_12,
   fetchPnpmDeps,
   pnpmConfigHook,
   cacert,
@@ -24,7 +24,7 @@
 
 let
   pname = "zammad";
-  version = "7.2.3";
+  version = "7.3.1";
 
   src = applyPatches {
     src = fetchFromGitHub (lib.importJSON ./source.json);
@@ -75,7 +75,7 @@ stdenvNoCC.mkDerivation {
     valkey
     postgresql
     pnpmConfigHook
-    pnpm_11
+    pnpm_12
     nodejs
     procps
     cacert
@@ -86,10 +86,10 @@ stdenvNoCC.mkDerivation {
 
   pnpmDeps = fetchPnpmDeps {
     inherit pname src;
-    pnpm = pnpm_11;
+    pnpm = pnpm_12;
 
     fetcherVersion = 4;
-    hash = "sha256-ZIDcpzfVpb6rh2DVNamk2OEt/bpRQa3FPK5I+mWQ/Js=";
+    hash = "sha256-1sNzFzmpAL99KvWsmgncYz0qFWdzCuLZB7I3QHtil9E=";
   };
 
   buildPhase = ''
diff --git a/pkgs/by-name/za/zammad/source.json b/pkgs/by-name/za/zammad/source.json
index 56cc80f72031..81ca8d439643 100644
--- a/pkgs/by-name/za/zammad/source.json
+++ b/pkgs/by-name/za/zammad/source.json
@@ -1,8 +1,8 @@
 {
   "owner": "zammad",
   "repo": "zammad",
-  "rev": "d3f316a4002e123dfb0a7b71712d23434c073178",
-  "hash": "sha256-v/n54ulf21ZntadRiuslPdBjoaLemPLN+zctbBy2vYA=",
+  "rev": "4da8472dda2ec0fc509b9be51b7c2981b09c3e9b",
+  "hash": "sha256-1ZZp5LGTHXftJEF+p6VgIw7EkGbrVJ8d/tOe+blAS8k=",
   "fetchSubmodules": true
 }
 

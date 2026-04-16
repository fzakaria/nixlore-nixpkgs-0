From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] wordpressPackages: update
Date: Thu, 16 Apr 2026 06:24:24 +0000
Message-ID: <510492.patch.4eb1cc23e0fd@nixpkgs.nixlore.dev>
In-Reply-To: <510492@nixpkgs.nixlore.dev>
References: <510492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510492/commits/4eb1cc23e0fdbf9e593b3e6c9034e9d351bfe485
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wordpress/packages/languages.json         |  24 +--
 .../web-apps/wordpress/packages/plugins.json  | 154 ++++++++++--------
 2 files changed, 95 insertions(+), 83 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/packages/languages.json b/pkgs/servers/web-apps/wordpress/packages/languages.json
index 720ed5504bfb..df03fa45792a 100644
--- a/pkgs/servers/web-apps/wordpress/packages/languages.json
+++ b/pkgs/servers/web-apps/wordpress/packages/languages.json
@@ -1,26 +1,26 @@
 {
   "de_DE": {
     "path": "de_DE",
-    "rev": "1551261",
-    "sha256": "0d4kxfzvpyp9p4kl7mfhvm2pilh27rbvsd3hv3p0y8hl33r96avb",
-    "version": "6.6"
+    "rev": "2159414",
+    "sha256": "warning: unknown setting 'eval-cores'\nwarning: unknown setting 'lazy-trees'\n1rhapgbag84c38qs5hkng1950p462glq15zwm4isgzx429ayd8si",
+    "version": "6.9"
   },
   "fr_FR": {
     "path": "fr_FR",
-    "rev": "1566738",
-    "sha256": "1x4sxs40fal6qlbj9x8f0wwbji20729l25axcxx62rd98y47llg5",
-    "version": "6.6"
+    "rev": "2133279",
+    "sha256": "warning: unknown setting 'eval-cores'\nwarning: unknown setting 'lazy-trees'\n0d6k2bj0pb0yznrrb1zl9dr55rri8avmg6n6iv43rsz96209kr4p",
+    "version": "6.9"
   },
   "ro_RO": {
     "path": "ro_RO",
-    "rev": "1551215",
-    "sha256": "00i2grjcr7n2bqknff39ar7maz7gk7d17dqrl2p9smlhkj6m1bbp",
-    "version": "6.6"
+    "rev": "2133213",
+    "sha256": "warning: unknown setting 'eval-cores'\nwarning: unknown setting 'lazy-trees'\n14779gjilyq1hinxsqb8v58cj71j1s5v38jsh8nfm4hz53ppy424",
+    "version": "6.9"
   },
   "ru_RU": {
     "path": "ru_RU",
-    "rev": "1551262",
-    "sha256": "0d5bdq99h9g6pcs3fw7czb4w4p60cjiizxqlbzan4p1g9056mmbl",
-    "version": "6.6"
+    "rev": "2133194",
+    "sha256": "warning: unknown setting 'eval-cores'\nwarning: unknown setting 'lazy-trees'\n0hr6dik0gkb2325jwvgpy8d8bkva9m1xis7vzzh8a3lxir5kb7kf",
+    "version": "6.9"
   }
 }
diff --git a/pkgs/servers/web-apps/wordpress/packages/plugins.json b/pkgs/servers/web-apps/wordpress/packages/plugins.json
index f171a22d9f97..c56efb22df0f 100644
--- a/pkgs/servers/web-apps/wordpress/packages/plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/plugins.json
@@ -1,4 +1,10 @@
 {
+  "activitypub": {
+    "path": "activitypub/tags/8.0.2",
+    "rev": "3484712",
+    "sha256": "warning: unknown setting 'eval-cores'\nwarning: unknown setting 'lazy-trees'\n1iqzhn3ngjn3y7qb1y473p2n8ns806fanbph4gckgcc09fjsm554",
+    "version": "8.0.2"
+  },
   "add-widget-after-content": {
     "path": "add-widget-after-content/tags/2.5.3",
     "rev": "3405529",
@@ -12,10 +18,10 @@
     "version": "5.6"
   },
   "antispam-bee": {
-    "path": "antispam-bee/tags/2.11.8",
-    "rev": "3332199",
-    "sha256": "1hr9wd79v917xl1gg21pd7a10xhvckbzvcpl0hg5c1av157vdcac",
-    "version": "2.11.8"
+    "path": "antispam-bee/tags/2.11.10",
+    "rev": "3494836",
+    "sha256": "warning: unknown setting 'eval-cores'\nwarning: unknown setting 'lazy-trees'\n06c5p5n5f4mqmrssfzi4layxvf6gqhb0l397yi61msnn9nw0mw8l",
+    "version": "2.11.10"
   },
   "async-javascript": {
     "path": "async-javascript/tags/2.21.08.31",
@@ -24,10 +30,10 @@
     "version": "2.21.08.31"
   },
   "breeze": {
-    "path": "breeze/tags/2.2.24",
-    "rev": "3446924",
-    "sha256": "19zypbqjwsbabdwq31rlirfvqsqb33kx24h0y7jwz95j2q45rba6",
-    "version": "2.2.24"
+    "path": "breeze/tags/2.4.4",
+    "rev": "3501482",
+    "sha256": "warning: unknown setting 'eval-cores'\nwarning: unknown setting 'lazy-trees'\n12h7n244jjx3k4qnqval534jxhlhyaxihf4qq4la7m1f69kcd09n",
+    "version": "2.4.4"
   },
   "co-authors-plus": {
     "path": "co-authors-plus/tags/3.7.0",
@@ -42,10 +48,10 @@
     "version": "3.2.1"
   },
   "cookie-notice": {
-    "path": "cookie-notice/tags/2.5.11",
-    "rev": "3416491",
-    "sha256": "0g9xy3dgywnqv2v0wd34rixdqavkrp8zkv6bm8h6kh5q77n168a5",
-    "version": "2.5.11"
+    "path": "cookie-notice/tags/2.5.16",
+    "rev": "3493792",
+    "sha256": "warning: unknown setting 'eval-cores'\nwarning: unknown setting 'lazy-trees'\n0f333l545767p8hjn5jw00fd02vrb7c99a9pdihclzzybg734qad",
+    "version": "2.5.16"
   },
   "disable-xml-rpc": {
     "path": "disable-xml-rpc/tags/1.0.1",
@@ -59,17 +65,23 @@
     "sha256": "1qfxy9rp6ipp6r6m70vr30clbm2akssra4jbk8fss3qiz85rmfxa",
     "version": "1.4.0"
   },
+  "friends": {
+    "path": "friends/tags/4.0.5",
+    "rev": "3503195",
+    "sha256": "warning: unknown setting 'eval-cores'\nwarning: unknown setting 'lazy-trees'\n0686n8nmmj7vg66bmpi8im6xxnpvmhhrfd33rv42cmw85cxb6v4k",
+    "version": "4.0.5"
+  },
   "gutenberg": {
-    "path": "gutenberg/tags/22.5.0",
-    "rev": "3453880",
-    "sha256": "164mxbn55kq4cfl0maj63y5slv7rq1krzd4b3schz94bd5zqf10s",
-    "version": "22.5.0"
+    "path": "gutenberg/tags/22.9.0",
+    "rev": "3501838",
+    "sha256": "warning: unknown setting 'eval-cores'\nwarning: unknown setting 'lazy-trees'\n08s52dc88y7729bxhd4bq367macx83hnxv6ax2l7s0lnnffbf81g",
+    "version": "22.9.0"
   },
   "hcaptcha-for-forms-and-more": {
-    "path": "hcaptcha-for-forms-and-more/tags/4.23.0",
-    "rev": "3456290",
-    "sha256": "222ae768d76ba2e447185619357e5adc0282f14451534b11dcd6a2358f0d212e",
-    "version": "4.23.0"
+    "path": "hcaptcha-for-forms-and-more/tags/4.25.0",
+    "rev": "3496517",
+    "sha256": "warning: unknown setting 'eval-cores'\nwarning: unknown setting 'lazy-trees'\n1y084j38d5dcnqimsjc03nm5wgxwdxmh4ga617ynwnp0qr5gq8m3",
+    "version": "4.25.0"
   },
   "hello-dolly": {
     "path": "hello-dolly/tags/1.7.2",
@@ -84,10 +96,10 @@
     "version": "3.1.3"
   },
   "jetpack": {
-    "path": "jetpack/tags/15.5",
-    "rev": "3453646",
-    "sha256": "0z0zlpfba4jd42q6kxc964y6xg8jqy84j655143kl80zjq7jwdq3",
-    "version": "15.5"
+    "path": "jetpack/tags/15.7",
+    "rev": "3501861",
+    "sha256": "warning: unknown setting 'eval-cores'\nwarning: unknown setting 'lazy-trees'\n1lil8mpk55m9f872fp80wsbyk210475agrv90lhfvb809g4q15l7",
+    "version": "15.7"
   },
   "jetpack-lite": {
     "path": "jetpack-lite/tags/3.0.3",
@@ -96,22 +108,22 @@
     "version": "3.0.3"
   },
   "lightbox-photoswipe": {
-    "path": "lightbox-photoswipe/tags/5.8.2",
-    "rev": "3427659",
-    "sha256": "04cm39mdpx304qsf9l672b90qxv20mk1qsyxya53fvh8fbw6dlan",
-    "version": "5.8.2"
+    "path": "lightbox-photoswipe/tags/5.8.3",
+    "rev": "3470492",
+    "sha256": "warning: unknown setting 'eval-cores'\nwarning: unknown setting 'lazy-trees'\n003lbsx2jssvw7pbka96amfwqa3ir46jf40yly4h65xs2l588r58",
+    "version": "5.8.3"
   },
   "login-lockdown": {
-    "path": "login-lockdown/tags/2.15",
-    "rev": "3410032",
-    "sha256": "0v2qncagf67g5srjkcbnjq9d3j6vdvf7hnkihc39a6m7pbkcbb2n",
-    "version": "2.15"
+    "path": "login-lockdown/tags/2.16",
+    "rev": "3506152",
+    "sha256": "warning: unknown setting 'eval-cores'\nwarning: unknown setting 'lazy-trees'\n16xflxfsajkw8fvfllvnmnirks3x0i8dsr4k5p46swm810rjwm4y",
+    "version": "2.16"
   },
   "mailpoet": {
-    "path": "mailpoet/tags/5.20.0",
-    "rev": "3452849",
-    "sha256": "169a54lfmc2bkwvk757qc618ir87ld1nkpaqhiq4cc9sjf5vydhh",
-    "version": "5.20.0"
+    "path": "mailpoet/tags/5.23.2",
+    "rev": "3506855",
+    "sha256": "warning: unknown setting 'eval-cores'\nwarning: unknown setting 'lazy-trees'\n0ya2z4xnzcl9b5smv82265lmmarh1v24dwmaf4qhlyl3swx7c5yh",
+    "version": "5.23.2"
   },
   "merge-minify-refresh": {
     "path": "merge-minify-refresh/tags/2.15",
@@ -144,10 +156,10 @@
     "version": "4.0.2"
   },
   "sqlite-database-integration": {
-    "path": "sqlite-database-integration/tags/2.2.17",
-    "rev": "3451878",
-    "sha256": "0glgkscnyxgm6f7k2760wnaz9j5y0hrkgwwkwcbx26qlzlpgsb9r",
-    "version": "2.2.17"
+    "path": "sqlite-database-integration/tags/2.2.23",
+    "rev": "3503394",
+    "sha256": "warning: unknown setting 'eval-cores'\nwarning: unknown setting 'lazy-trees'\n1glrya18mpfbj3yjx4rlwcxz8zls1fcdlw9lfh27p6wmhc40qgx3",
+    "version": "2.2.23"
   },
   "static-mail-sender-configurator": {
     "path": "static-mail-sender-configurator/tags/0.10.0",
@@ -156,10 +168,10 @@
     "version": "0.10.0"
   },
   "surge": {
-    "path": "surge/tags/1.1.0",
-    "rev": "3370320",
-    "sha256": "1j7yc512317ljl50qls6pbhmcvwqlxbq6p2k8xaxnvzmxkb3358x",
-    "version": "1.1.0"
+    "path": "surge/tags/1.2.0",
+    "rev": "3498912",
+    "sha256": "warning: unknown setting 'eval-cores'\nwarning: unknown setting 'lazy-trees'\n0ykzkcp8dh11wplb1m3id0kpl2wx89lf41iknv1z664dqfqba4yc",
+    "version": "1.2.0"
   },
   "tc-custom-javascript": {
     "path": "tc-custom-javascript/tags/1.2.3",
@@ -168,10 +180,10 @@
     "version": "1.2.3"
   },
   "webp-converter-for-media": {
-    "path": "webp-converter-for-media/tags/6.5.3",
-    "rev": "3445921",
-    "sha256": "1pni7cw8fa20zlv173618qj4whg2k7mpsn077kd47c8505flckyi",
-    "version": "6.5.3"
+    "path": "webp-converter-for-media/tags/6.5.5",
+    "rev": "3497849",
+    "sha256": "warning: unknown setting 'eval-cores'\nwarning: unknown setting 'lazy-trees'\n11akg0r79qlmshjvd17lis8d3b44knn5frhzbsn7fjm29b91vr3q",
+    "version": "6.5.5"
   },
   "webp-express": {
     "path": "webp-express/tags/0.25.14",
@@ -180,16 +192,16 @@
     "version": "0.25.14"
   },
   "wordpress-seo": {
-    "path": "wordpress-seo/tags/26.9",
-    "rev": "3452706",
-    "sha256": "1inirysnpj4mrzk4k5h2wascmfzawk69i9z6mlwvzx4xg0as0asl",
-    "version": "26.9"
+    "path": "wordpress-seo/tags/27.4",
+    "rev": "3505839",
+    "sha256": "warning: unknown setting 'eval-cores'\nwarning: unknown setting 'lazy-trees'\n1j1074av15klia05d94b6plaws9xdhcxb201jn931s8hf5cjmpg0",
+    "version": "27.4"
   },
   "worker": {
-    "path": "worker/tags/4.9.30",
-    "rev": "3453142",
-    "sha256": "12fb7p9aba1692gys5bx23x16s46n65vyn47lifagqyrmkq4k4g9",
-    "version": "4.9.30"
+    "path": "worker/tags/4.9.33",
+    "rev": "3504909",
+    "sha256": "warning: unknown setting 'eval-cores'\nwarning: unknown setting 'lazy-trees'\n1krzx9y8bd4hqkg9l9dn1pm126g1rdr4hn4z05fbi2lg9q7f04cs",
+    "version": "4.9.33"
   },
   "wp-change-email-sender": {
     "path": "wp-change-email-sender/tags/3.2",
@@ -210,10 +222,10 @@
     "version": "2.0.0"
   },
   "wp-fastest-cache": {
-    "path": "wp-fastest-cache/tags/1.4.6",
-    "rev": "3453207",
-    "sha256": "1gjf5r89j4zs5ddsf3z8f68y73kznmnl5hisa1pqhwdk5sjkiayc",
-    "version": "1.4.6"
+    "path": "wp-fastest-cache/tags/1.4.7",
+    "rev": "3501010",
+    "sha256": "warning: unknown setting 'eval-cores'\nwarning: unknown setting 'lazy-trees'\n13zwprvjm5049g1s5ppr4w4yxcc3ch55fn18k34mij37pm3jad3c",
+    "version": "1.4.7"
   },
   "wp-gdpr-compliance": {
     "path": "wp-gdpr-compliance/tags/2.0.22",
@@ -234,10 +246,10 @@
     "version": "4.7.1"
   },
   "wp-statistics": {
-    "path": "wp-statistics/tags/14.16",
-    "rev": "3406504",
-    "sha256": "1cncnmvq9y4jzbl2rlzpncn12q6cfpwrsbgb68q5ynx64sjfkhrh",
-    "version": "14.16"
+    "path": "wp-statistics/tags/14.16.5",
+    "rev": "3503795",
+    "sha256": "warning: unknown setting 'eval-cores'\nwarning: unknown setting 'lazy-trees'\n1rp2v5k65r9kdzmmkiw84mfjh176djibklshfhyfilmijmlp0zpf",
+    "version": "14.16.5"
   },
   "wp-swiper": {
     "path": "wp-swiper/trunk",
@@ -246,15 +258,15 @@
     "version": "1.4.3"
   },
   "wp-user-avatars": {
-    "path": "wp-user-avatars/trunk",
-    "rev": "2540784",
-    "sha256": "1g21nl6xs9zyq0ainjwa06wl90975l8f9rj0fa20zkmw17w2mdgl",
+    "path": "wp-user-avatars/tags/1.4.1",
+    "rev": "3493554",
+    "sha256": "warning: unknown setting 'eval-cores'\nwarning: unknown setting 'lazy-trees'\n1g21nl6xs9zyq0ainjwa06wl90975l8f9rj0fa20zkmw17w2mdgl",
     "version": "1.4.1"
   },
   "wpforms-lite": {
-    "path": "wpforms-lite/tags/1.9.9.2",
-    "rev": "3449730",
-    "sha256": "00xbq2ndxg82slxl7lc0nwxfp22v3zvamq8pcz3wif89n82nl49d",
-    "version": "1.9.9.2"
+    "path": "wpforms-lite/tags/1.10.0.4",
+    "rev": "3503351",
+    "sha256": "warning: unknown setting 'eval-cores'\nwarning: unknown setting 'lazy-trees'\n0dgidc9283d0bspz8ippii37dsdfijn5xczbzylvd37s77iph3bz",
+    "version": "1.10.0.4"
   }
 }

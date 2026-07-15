From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] wordpressPackages: update plugins and themes
Date: Wed, 15 Jul 2026 20:53:55 +0000
Message-ID: <542360.patch.978d5adc583f@nixpkgs.nixlore.dev>
In-Reply-To: <542360@nixpkgs.nixlore.dev>
References: <542360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542360/commits/978d5adc583fcd7ea4717e2ee8d0bbdb8a2308cf
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dff867e30062a1c27c4e6a52e6aae0ad168781a9)
---
 .../wordpress/packages/languages.json         |  24 +--
 .../web-apps/wordpress/packages/plugins.json  | 172 +++++++++---------
 .../web-apps/wordpress/packages/themes.json   |  40 ++--
 3 files changed, 118 insertions(+), 118 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/packages/languages.json b/pkgs/servers/web-apps/wordpress/packages/languages.json
index 720ed5504bfb..1cbf609e26b8 100644
--- a/pkgs/servers/web-apps/wordpress/packages/languages.json
+++ b/pkgs/servers/web-apps/wordpress/packages/languages.json
@@ -1,26 +1,26 @@
 {
   "de_DE": {
     "path": "de_DE",
-    "rev": "1551261",
-    "sha256": "0d4kxfzvpyp9p4kl7mfhvm2pilh27rbvsd3hv3p0y8hl33r96avb",
-    "version": "6.6"
+    "rev": "2214206",
+    "sha256": "03yrqgk0r6lin1hlq6lib4g5h358ckxf9g7rp0h3sfj6yb9l9b88",
+    "version": "7.0"
   },
   "fr_FR": {
     "path": "fr_FR",
-    "rev": "1566738",
-    "sha256": "1x4sxs40fal6qlbj9x8f0wwbji20729l25axcxx62rd98y47llg5",
-    "version": "6.6"
+    "rev": "2212303",
+    "sha256": "0ac31iy80qd3bd42k8454zmgsvl93sqvrb391y8l3bzk6k5h692r",
+    "version": "7.0"
   },
   "ro_RO": {
     "path": "ro_RO",
-    "rev": "1551215",
-    "sha256": "00i2grjcr7n2bqknff39ar7maz7gk7d17dqrl2p9smlhkj6m1bbp",
-    "version": "6.6"
+    "rev": "2213066",
+    "sha256": "033dnjrjwnssl8a8izx5v94sdpfgyhx90pb5lfm340a6fgqk9j21",
+    "version": "7.0"
   },
   "ru_RU": {
     "path": "ru_RU",
-    "rev": "1551262",
-    "sha256": "0d5bdq99h9g6pcs3fw7czb4w4p60cjiizxqlbzan4p1g9056mmbl",
-    "version": "6.6"
+    "rev": "2210454",
+    "sha256": "0zm2b2n4i1rm7cf8n44q71nhizb9mxpwsy90zc6dy3yim3vl0gy4",
+    "version": "7.0"
   }
 }
diff --git a/pkgs/servers/web-apps/wordpress/packages/plugins.json b/pkgs/servers/web-apps/wordpress/packages/plugins.json
index 56939d40e2a8..4660b8dc9199 100644
--- a/pkgs/servers/web-apps/wordpress/packages/plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/plugins.json
@@ -6,16 +6,16 @@
     "version": "2.5.3"
   },
   "akismet": {
-    "path": "akismet/tags/5.6",
-    "rev": "3394510",
-    "sha256": "15cmbbimwr1d3x7cadrzvish2m4js8hyyi9jd3ms2xffmhpxnm79",
-    "version": "5.6"
+    "path": "akismet/tags/5.7",
+    "rev": "3514187",
+    "sha256": "0b68w62wy0v7qi9q0hfyxhmqilznagq43f21r3ym53ga4nm5vp5i",
+    "version": "5.7"
   },
   "antispam-bee": {
-    "path": "antispam-bee/tags/2.11.8",
-    "rev": "3332199",
-    "sha256": "1hr9wd79v917xl1gg21pd7a10xhvckbzvcpl0hg5c1av157vdcac",
-    "version": "2.11.8"
+    "path": "antispam-bee/tags/2.11.11",
+    "rev": "3515277",
+    "sha256": "1hp7jhrhvrdqrdabkbd15b5paaycxqqqxjvzi23lcss9fcxh2rh4",
+    "version": "2.11.11"
   },
   "async-javascript": {
     "path": "async-javascript/tags/2.21.08.31",
@@ -24,16 +24,16 @@
     "version": "2.21.08.31"
   },
   "breeze": {
-    "path": "breeze/tags/2.2.24",
-    "rev": "3446924",
-    "sha256": "19zypbqjwsbabdwq31rlirfvqsqb33kx24h0y7jwz95j2q45rba6",
-    "version": "2.2.24"
+    "path": "breeze/tags/2.5.3",
+    "rev": "3541694",
+    "sha256": "1fbfypv8gajpk2rkds8g8ama1235m3vx5na42wyjlkbkag0mcdm4",
+    "version": "2.5.3"
   },
   "co-authors-plus": {
-    "path": "co-authors-plus/tags/3.7.0",
-    "rev": "3381038",
-    "sha256": "04p6adhv60ngn42vpxcncanwpridwkxpw91ipxgibvaaj2p72v01",
-    "version": "3.7.0"
+    "path": "co-authors-plus/tags/4.0.2",
+    "rev": "3518612",
+    "sha256": "0bmxpkwdm84zsy29wvzdki4ss06bgpviwgjn44fzmlbjnr09ffjm",
+    "version": "4.0.2"
   },
   "code-syntax-block": {
     "path": "code-syntax-block/tags/3.2.1",
@@ -42,10 +42,10 @@
     "version": "3.2.1"
   },
   "cookie-notice": {
-    "path": "cookie-notice/tags/2.5.11",
-    "rev": "3416491",
-    "sha256": "0g9xy3dgywnqv2v0wd34rixdqavkrp8zkv6bm8h6kh5q77n168a5",
-    "version": "2.5.11"
+    "path": "cookie-notice/tags/3.0.6",
+    "rev": "3539409",
+    "sha256": "0c5r0zi45nb62yb82ywd0532m41jgj2k218v8gbj285lmx9imly6",
+    "version": "3.0.6"
   },
   "disable-xml-rpc": {
     "path": "disable-xml-rpc/tags/1.0.1",
@@ -60,16 +60,16 @@
     "version": "1.4.0"
   },
   "gutenberg": {
-    "path": "gutenberg/tags/22.5.0",
-    "rev": "3453880",
-    "sha256": "164mxbn55kq4cfl0maj63y5slv7rq1krzd4b3schz94bd5zqf10s",
-    "version": "22.5.0"
+    "path": "gutenberg/tags/23.2.2",
+    "rev": "3542978",
+    "sha256": "0w71p6yng9k7lkg5lfys087xr9fkca96gyabh3c2mh5i1c5qa6wf",
+    "version": "23.2.2"
   },
   "hcaptcha-for-forms-and-more": {
-    "path": "hcaptcha-for-forms-and-more/tags/4.23.0",
-    "rev": "3456290",
-    "sha256": "222ae768d76ba2e447185619357e5adc0282f14451534b11dcd6a2358f0d212e",
-    "version": "4.23.0"
+    "path": "hcaptcha-for-forms-and-more/tags/4.26.0",
+    "rev": "3524788",
+    "sha256": "0l2942in25dpgpr7n57l9x99kbhlxlz1qfcg2j1lgp8fvjlv9xb8",
+    "version": "4.26.0"
   },
   "hello-dolly": {
     "path": "hello-dolly/tags/1.7.2",
@@ -84,10 +84,10 @@
     "version": "3.1.3"
   },
   "jetpack": {
-    "path": "jetpack/tags/15.5",
-    "rev": "3453646",
-    "sha256": "0z0zlpfba4jd42q6kxc964y6xg8jqy84j655143kl80zjq7jwdq3",
-    "version": "15.5"
+    "path": "jetpack/tags/15.8",
+    "rev": "3523625",
+    "sha256": "0cf9iqwcwh86vbqsh8863p6ph8bzf7n9a6vcqg73hzhkkzmpiv9j",
+    "version": "15.8"
   },
   "jetpack-lite": {
     "path": "jetpack-lite/tags/3.0.3",
@@ -96,22 +96,22 @@
     "version": "3.0.3"
   },
   "lightbox-photoswipe": {
-    "path": "lightbox-photoswipe/tags/5.8.2",
-    "rev": "3427659",
-    "sha256": "04cm39mdpx304qsf9l672b90qxv20mk1qsyxya53fvh8fbw6dlan",
-    "version": "5.8.2"
+    "path": "lightbox-photoswipe/tags/5.8.3",
+    "rev": "3470492",
+    "sha256": "003lbsx2jssvw7pbka96amfwqa3ir46jf40yly4h65xs2l588r58",
+    "version": "5.8.3"
   },
   "login-lockdown": {
-    "path": "login-lockdown/tags/2.15",
-    "rev": "3410032",
-    "sha256": "0v2qncagf67g5srjkcbnjq9d3j6vdvf7hnkihc39a6m7pbkcbb2n",
-    "version": "2.15"
+    "path": "login-lockdown/tags/2.16",
+    "rev": "3506152",
+    "sha256": "16xflxfsajkw8fvfllvnmnirks3x0i8dsr4k5p46swm810rjwm4y",
+    "version": "2.16"
   },
   "mailpoet": {
-    "path": "mailpoet/tags/5.20.0",
-    "rev": "3452849",
-    "sha256": "169a54lfmc2bkwvk757qc618ir87ld1nkpaqhiq4cc9sjf5vydhh",
-    "version": "5.20.0"
+    "path": "mailpoet/tags/5.27.0",
+    "rev": "3537320",
+    "sha256": "0x9kwi6ynk22pw2m5gh0229ff0r4k0n3k02dh3ii664l2y9hy35q",
+    "version": "5.27.0"
   },
   "merge-minify-refresh": {
     "path": "merge-minify-refresh/tags/2.15",
@@ -138,10 +138,10 @@
     "version": "2.0.3"
   },
   "sqlite-database-integration": {
-    "path": "sqlite-database-integration/tags/2.2.17",
-    "rev": "3451878",
-    "sha256": "0glgkscnyxgm6f7k2760wnaz9j5y0hrkgwwkwcbx26qlzlpgsb9r",
-    "version": "2.2.17"
+    "path": "sqlite-database-integration/tags/2.2.23",
+    "rev": "3503394",
+    "sha256": "1glrya18mpfbj3yjx4rlwcxz8zls1fcdlw9lfh27p6wmhc40qgx3",
+    "version": "2.2.23"
   },
   "static-mail-sender-configurator": {
     "path": "static-mail-sender-configurator/tags/0.10.0",
@@ -150,10 +150,10 @@
     "version": "0.10.0"
   },
   "surge": {
-    "path": "surge/tags/1.1.0",
-    "rev": "3370320",
-    "sha256": "1j7yc512317ljl50qls6pbhmcvwqlxbq6p2k8xaxnvzmxkb3358x",
-    "version": "1.1.0"
+    "path": "surge/tags/1.2.1",
+    "rev": "3524687",
+    "sha256": "0rrjvafyv5ljfc883x1h5z4vazfca7cf0vnizrxwwr95qai5rjjd",
+    "version": "1.2.1"
   },
   "tc-custom-javascript": {
     "path": "tc-custom-javascript/tags/1.2.3",
@@ -162,10 +162,10 @@
     "version": "1.2.3"
   },
   "webp-converter-for-media": {
-    "path": "webp-converter-for-media/tags/6.5.3",
-    "rev": "3445921",
-    "sha256": "1pni7cw8fa20zlv173618qj4whg2k7mpsn077kd47c8505flckyi",
-    "version": "6.5.3"
+    "path": "webp-converter-for-media/tags/6.6.0",
+    "rev": "3538008",
+    "sha256": "004x7xyzbmbqh9lwnb6bz2s8a1599kjqpg4prbccjmapz80l4jvk",
+    "version": "6.6.0"
   },
   "webp-express": {
     "path": "webp-express/tags/0.25.14",
@@ -174,22 +174,22 @@
     "version": "0.25.14"
   },
   "wordpress-seo": {
-    "path": "wordpress-seo/tags/26.9",
-    "rev": "3452706",
-    "sha256": "1inirysnpj4mrzk4k5h2wascmfzawk69i9z6mlwvzx4xg0as0asl",
-    "version": "26.9"
+    "path": "wordpress-seo/tags/27.6",
+    "rev": "3529588",
+    "sha256": "1cnvmzrrnf5f0z6c0drjv935yn43pnbmxmbj27sd0ffmmdv9c9r6",
+    "version": "27.6"
   },
   "worker": {
-    "path": "worker/tags/4.9.30",
-    "rev": "3453142",
-    "sha256": "12fb7p9aba1692gys5bx23x16s46n65vyn47lifagqyrmkq4k4g9",
-    "version": "4.9.30"
+    "path": "worker/tags/4.9.34",
+    "rev": "3528692",
+    "sha256": "1836v703qyk49r74ym1xc9wbwj1d0sdd7z4s5w4vv9zgng5jg0s5",
+    "version": "4.9.34"
   },
   "wp-change-email-sender": {
-    "path": "wp-change-email-sender/tags/3.2",
-    "rev": "3426289",
-    "sha256": "1bczsf95b6r8mb3rzfplsvjzlbwzahs421xzz7fcjz1jpxw1praw",
-    "version": "3.2"
+    "path": "wp-change-email-sender/tags/3.3.1",
+    "rev": "3532899",
+    "sha256": "031g6jp3irpm69hav8hsbmfr43g31rc2dzrryf7mixh728h5vbqg",
+    "version": "3.3.1"
   },
   "wp-fail2ban": {
     "path": "wp-fail2ban/tags/5.4.1",
@@ -204,10 +204,10 @@
     "version": "2.0.0"
   },
   "wp-fastest-cache": {
-    "path": "wp-fastest-cache/tags/1.4.6",
-    "rev": "3453207",
-    "sha256": "1gjf5r89j4zs5ddsf3z8f68y73kznmnl5hisa1pqhwdk5sjkiayc",
-    "version": "1.4.6"
+    "path": "wp-fastest-cache/tags/1.4.9",
+    "rev": "3540132",
+    "sha256": "1jd2sma8y3lzsqw36zzhal8xf3ksn9v7c6bzdpdimaz4ddhcwqsq",
+    "version": "1.4.9"
   },
   "wp-gdpr-compliance": {
     "path": "wp-gdpr-compliance/tags/2.0.22",
@@ -222,16 +222,16 @@
     "version": "3.9.30"
   },
   "wp-mail-smtp": {
-    "path": "wp-mail-smtp/tags/4.7.1",
-    "rev": "3403481",
-    "sha256": "1701c6ii4rvxi32fwlvdwmkw52x4k7x10hals5q32nml9i227jdn",
-    "version": "4.7.1"
+    "path": "wp-mail-smtp/tags/4.8.0",
+    "rev": "3508233",
+    "sha256": "1wm4vv303rapbw61hlb12h8y1vxs1sh7ak7xajq1vzlwyfkab3h8",
+    "version": "4.8.0"
   },
   "wp-statistics": {
-    "path": "wp-statistics/tags/14.16",
-    "rev": "3406504",
-    "sha256": "1cncnmvq9y4jzbl2rlzpncn12q6cfpwrsbgb68q5ynx64sjfkhrh",
-    "version": "14.16"
+    "path": "wp-statistics/tags/14.16.8",
+    "rev": "3537179",
+    "sha256": "19sv54i8r5v5lvq7mxfm2gqvy68pw95jx2zv3izls15zl868qcal",
+    "version": "14.16.8"
   },
   "wp-swiper": {
     "path": "wp-swiper/trunk",
@@ -240,15 +240,15 @@
     "version": "1.4.3"
   },
   "wp-user-avatars": {
-    "path": "wp-user-avatars/trunk",
-    "rev": "2540784",
+    "path": "wp-user-avatars/tags/1.4.1",
+    "rev": "3493554",
     "sha256": "1g21nl6xs9zyq0ainjwa06wl90975l8f9rj0fa20zkmw17w2mdgl",
     "version": "1.4.1"
   },
   "wpforms-lite": {
-    "path": "wpforms-lite/tags/1.9.9.2",
-    "rev": "3449730",
-    "sha256": "00xbq2ndxg82slxl7lc0nwxfp22v3zvamq8pcz3wif89n82nl49d",
-    "version": "1.9.9.2"
+    "path": "wpforms-lite/tags/1.10.0.5",
+    "rev": "3532389",
+    "sha256": "1gcglajl782mx8rr5196mlp42avlcqnw4riy4fnj0dcfvbi8jlmv",
+    "version": "1.10.0.5"
   }
 }
diff --git a/pkgs/servers/web-apps/wordpress/packages/themes.json b/pkgs/servers/web-apps/wordpress/packages/themes.json
index 4a40c74f8432..37a67c0620a7 100644
--- a/pkgs/servers/web-apps/wordpress/packages/themes.json
+++ b/pkgs/servers/web-apps/wordpress/packages/themes.json
@@ -1,33 +1,33 @@
 {
   "twentynineteen": {
-    "path": "twentynineteen/3.2",
-    "rev": "301643",
-    "sha256": "1xvyvkfzf0lzq55g24j5rx40jdv84jsbcf4bhc9y358cwcy4cvh4",
-    "version": "3.2"
+    "path": "twentynineteen/3.3",
+    "rev": "329585",
+    "sha256": "1h7a0w716spxhqf0pm21056s8z3pjxljhmx9by8lfxkhzsdpb5js",
+    "version": "3.3"
   },
   "twentytwenty": {
-    "path": "twentytwenty/3.0",
-    "rev": "301649",
-    "sha256": "02wqwxl6zdbs64j6zapmrxdfhai29mk6fq5sbdrmjy9yc26vyn3s",
-    "version": "3.0"
+    "path": "twentytwenty/3.1",
+    "rev": "329586",
+    "sha256": "1gibv7zhjn7jmdx3cpxg47kf6j93xdckgh3n3brq6gi6n2746ln4",
+    "version": "3.1"
   },
   "twentytwentyfive": {
-    "path": "twentytwentyfive/1.4",
-    "rev": "301650",
-    "sha256": "1knpjhql8ccczjclg2wcacjp5adhxafh4bnw5mrgf34wghna0j6w",
-    "version": "1.4"
+    "path": "twentytwentyfive/1.5",
+    "rev": "329589",
+    "sha256": "0vi6ing7d47qsdxgxvynwvq38dn8c7p0i8gd85hcik7bq82gjdzx",
+    "version": "1.5"
   },
   "twentytwentyfour": {
-    "path": "twentytwentyfour/1.4",
-    "rev": "301651",
-    "sha256": "1agfpdazn91win42k75gj8aznf4d86cmqk8kvv6md9z4zcxw5nzn",
-    "version": "1.4"
+    "path": "twentytwentyfour/1.5",
+    "rev": "329588",
+    "sha256": "0v91qmk5spn2zchyczpw8np1xam02wp3kg0q0h3p9rxn24hnbnlw",
+    "version": "1.5"
   },
   "twentytwentyone": {
-    "path": "twentytwentyone/2.7",
-    "rev": "301652",
-    "sha256": "14n3lsm698phfyp3mjkdz82s574zpnr8nijxfsbbxim136x4fmn8",
-    "version": "2.7"
+    "path": "twentytwentyone/2.8",
+    "rev": "329587",
+    "sha256": "1mi5gzjxkivjff4r21qikkmc7l2brlhjmdm2aada3g9ybplwjx6a",
+    "version": "2.8"
   },
   "twentytwentythree": {
     "path": "twentytwentythree/1.6",

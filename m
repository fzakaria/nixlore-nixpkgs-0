From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wordpressPackages: update plugins and themes
Date: Fri, 05 Dec 2025 15:38:49 +0000
Message-ID: <468150.patch.afd2dc4ec4fe@nixpkgs.nixlore.dev>
In-Reply-To: <468150@nixpkgs.nixlore.dev>
References: <468150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468150/commits/afd2dc4ec4fea58a5137d9118e9b81d993b2e4fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web-apps/wordpress/packages/plugins.json  | 218 +++++++++---------
 .../web-apps/wordpress/packages/themes.json   |  48 ++--
 2 files changed, 133 insertions(+), 133 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/packages/plugins.json b/pkgs/servers/web-apps/wordpress/packages/plugins.json
index a28e1d4d8561..d1773bb03958 100644
--- a/pkgs/servers/web-apps/wordpress/packages/plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/plugins.json
@@ -1,21 +1,21 @@
 {
   "add-widget-after-content": {
-    "path": "add-widget-after-content/tags/2.5.2",
-    "rev": "3172493",
-    "sha256": "0mw51q59wlr0y43la9fchimsp41gzgcapn7f9fdzvr42d3kwm3la",
-    "version": "2.5.2"
+    "path": "add-widget-after-content/tags/2.5.3",
+    "rev": "3405529",
+    "sha256": "13aa8zw553cf855j33mf8ldhakhhnngqgfj7f0b21xaaysw973pb",
+    "version": "2.5.3"
   },
   "akismet": {
-    "path": "akismet/tags/5.3.7",
-    "rev": "3272824",
-    "sha256": "0vpvzp0hf9b5ga4snlbh3k6z4vqwzxgzhgz61n62g0qgxkgk0qv1",
-    "version": "5.3.7"
+    "path": "akismet/tags/5.6",
+    "rev": "3394510",
+    "sha256": "15cmbbimwr1d3x7cadrzvish2m4js8hyyi9jd3ms2xffmhpxnm79",
+    "version": "5.6"
   },
   "antispam-bee": {
-    "path": "antispam-bee/tags/2.11.7",
-    "rev": "3186018",
-    "sha256": "1scq6mqbalqvjb82cl55w9i8mzqr60rw4r7yfrln9plxi9bpmzgb",
-    "version": "2.11.7"
+    "path": "antispam-bee/tags/2.11.8",
+    "rev": "3332199",
+    "sha256": "1hr9wd79v917xl1gg21pd7a10xhvckbzvcpl0hg5c1av157vdcac",
+    "version": "2.11.8"
   },
   "async-javascript": {
     "path": "async-javascript/tags/2.21.08.31",
@@ -24,16 +24,16 @@
     "version": "2.21.08.31"
   },
   "breeze": {
-    "path": "breeze/tags/2.2.9",
-    "rev": "3270307",
-    "sha256": "19n5zrdswj4mi23355a13k4j194119nw70g95c0irxy78lv74zhm",
-    "version": "2.2.9"
+    "path": "breeze/tags/2.2.24",
+    "rev": "3446924",
+    "sha256": "19zypbqjwsbabdwq31rlirfvqsqb33kx24h0y7jwz95j2q45rba6",
+    "version": "2.2.24"
   },
   "co-authors-plus": {
-    "path": "co-authors-plus/tags/3.6.5",
-    "rev": "3273514",
-    "sha256": "1jmcimc58psxlkk3pl57l5270f7w26vsx23j3mdlxh455vj5iavf",
-    "version": "3.6.5"
+    "path": "co-authors-plus/tags/3.7.0",
+    "rev": "3381038",
+    "sha256": "04p6adhv60ngn42vpxcncanwpridwkxpw91ipxgibvaaj2p72v01",
+    "version": "3.7.0"
   },
   "code-syntax-block": {
     "path": "code-syntax-block/tags/3.2.1",
@@ -49,8 +49,8 @@
   },
   "disable-xml-rpc": {
     "path": "disable-xml-rpc/tags/1.0.1",
-    "rev": "2954460",
-    "sha256": "03vay6j7ac44pg55hlm02lglm3ggmjxdq95dhh0cmavbiafimhqq",
+    "rev": "3408666",
+    "sha256": "10yx47s82wfczy4nlhv5ck9wprxvawj320k55rpn5kx8zmrbakwv",
     "version": "1.0.1"
   },
   "embed-extended": {
@@ -60,21 +60,21 @@
     "version": "1.4.0"
   },
   "gutenberg": {
-    "path": "gutenberg/tags/20.6.0",
-    "rev": "3266305",
-    "sha256": "09sjm22lg5n07pi53xbaf47719zlp1nb7cmhkxd6pwdz3sik7xcx",
-    "version": "20.6.0"
+    "path": "gutenberg/tags/22.5.0",
+    "rev": "3453880",
+    "sha256": "164mxbn55kq4cfl0maj63y5slv7rq1krzd4b3schz94bd5zqf10s",
+    "version": "22.5.0"
   },
   "hcaptcha-for-forms-and-more": {
-    "path": "hcaptcha-for-forms-and-more/tags/4.12.0",
-    "rev": "3265103",
-    "sha256": "0b8blf03g8vaw1i22rl3swknyqwq28bv8fmk2fd6a64phrsbdpvj",
-    "version": "4.12.0"
+    "path": "hcaptcha-for-forms-and-more/tags/4.22.0",
+    "rev": "3441969",
+    "sha256": "1rargx812pi98mf0qynr5lcxs4y1fg7jpgxd96r72i97q8ck20l3",
+    "version": "4.22.0"
   },
   "hello-dolly": {
     "path": "hello-dolly/tags/1.7.2",
-    "rev": "2807593",
-    "sha256": "0zzbzdkzpgc65djn3694li82zc2q25q3zzv0kqjr7zwqmnrli0jp",
+    "rev": "3383710",
+    "sha256": "1sm0r0n3wv05mfmzfg5jn4v7hm3xaj5jvjd33q0fszzbykpk5zp8",
     "version": "1.7.2"
   },
   "hkdev-maintenance-mode": {
@@ -84,10 +84,10 @@
     "version": "3.1.3"
   },
   "jetpack": {
-    "path": "jetpack/tags/14.5",
-    "rev": "3265712",
-    "sha256": "0bibdqlv88hhk6xdlaq62264slqf0nild9mqzkbglzl2zybpfyjx",
-    "version": "14.5"
+    "path": "jetpack/tags/15.5",
+    "rev": "3453646",
+    "sha256": "0z0zlpfba4jd42q6kxc964y6xg8jqy84j655143kl80zjq7jwdq3",
+    "version": "15.5"
   },
   "jetpack-lite": {
     "path": "jetpack-lite/tags/3.0.3",
@@ -96,39 +96,39 @@
     "version": "3.0.3"
   },
   "lightbox-photoswipe": {
-    "path": "lightbox-photoswipe/tags/5.6.1",
-    "rev": "3213779",
-    "sha256": "1p6w9bcb8irq38zsr2m14lnaq4hdjqvrcw7dr0603p00wnr9hc3k",
-    "version": "5.6.1"
+    "path": "lightbox-photoswipe/tags/5.8.2",
+    "rev": "3427659",
+    "sha256": "04cm39mdpx304qsf9l672b90qxv20mk1qsyxya53fvh8fbw6dlan",
+    "version": "5.8.2"
   },
   "login-lockdown": {
-    "path": "login-lockdown/tags/2.11",
-    "rev": "3274659",
-    "sha256": "0hs8mv7w0fxad05fj5v5867azy4zd5x05918jq362f6qj18ci8xm",
-    "version": "2.11"
+    "path": "login-lockdown/tags/2.15",
+    "rev": "3410032",
+    "sha256": "0v2qncagf67g5srjkcbnjq9d3j6vdvf7hnkihc39a6m7pbkcbb2n",
+    "version": "2.15"
   },
   "mailpoet": {
-    "path": "mailpoet/tags/5.10.1",
-    "rev": "3273602",
-    "sha256": "0kzvc7841v5zl10vvsqmywm1i4smic4vvb3kl03a905j2flsjwm3",
-    "version": "5.10.1"
+    "path": "mailpoet/tags/5.20.0",
+    "rev": "3452849",
+    "sha256": "169a54lfmc2bkwvk757qc618ir87ld1nkpaqhiq4cc9sjf5vydhh",
+    "version": "5.20.0"
   },
   "merge-minify-refresh": {
-    "path": "merge-minify-refresh/trunk",
-    "rev": "3126978",
-    "sha256": "1xrr7ddriagd8hh6f0n9bkfqsc32rvzb9prbrh1r1k6qr84z0pi6",
-    "version": "2.12"
+    "path": "merge-minify-refresh/tags/2.15",
+    "rev": "3432380",
+    "sha256": "13p324apg3rpb3ssr8d1kmbm51i2bmpn4z6xzardsl10nw79yy1f",
+    "version": "2.15"
   },
   "opengraph": {
     "path": "opengraph/tags/2.0.2",
-    "rev": "3246616",
-    "sha256": "1jphg0w6mm021kxypgz7hh04hyw7v7g95gdm35mq34z39h29hkbp",
+    "rev": "3413644",
+    "sha256": "0v95kc0iavdr44dkx6ykyhcqgbhz7klvwdgg8b9a6gx8qna5wbyi",
     "version": "2.0.2"
   },
   "simple-login-captcha": {
     "path": "simple-login-captcha/tags/1.3.6",
-    "rev": "3272733",
-    "sha256": "1p0lhhqn9bca900bdbp5lnzq8mj16s3bic039ndrqzhj1wd87fy1",
+    "rev": "3411124",
+    "sha256": "1nnyfqbf8clclnvam8z13kdbkr3kzwv97gyqca9rqk28pwvciapi",
     "version": "1.3.6"
   },
   "simple-mastodon-verification": {
@@ -144,10 +144,10 @@
     "version": "4.0.2"
   },
   "sqlite-database-integration": {
-    "path": "sqlite-database-integration/tags/2.2.3",
-    "rev": "3322285",
-    "sha256": "1fggp3qpcdjk6a92wlv41kqmvnhs7dg1pb1ahan9n9wyja48acn8",
-    "version": "2.2.3"
+    "path": "sqlite-database-integration/tags/2.2.17",
+    "rev": "3451878",
+    "sha256": "0glgkscnyxgm6f7k2760wnaz9j5y0hrkgwwkwcbx26qlzlpgsb9r",
+    "version": "2.2.17"
   },
   "static-mail-sender-configurator": {
     "path": "static-mail-sender-configurator/tags/0.10.0",
@@ -157,8 +157,8 @@
   },
   "surge": {
     "path": "surge/tags/1.1.0",
-    "rev": "3146952",
-    "sha256": "16p75r1qcr4m1gajgw3bmpk3pvkpmrz3sh6pvi775hgs594f4vhc",
+    "rev": "3370320",
+    "sha256": "1j7yc512317ljl50qls6pbhmcvwqlxbq6p2k8xaxnvzmxkb3358x",
     "version": "1.1.0"
   },
   "tc-custom-javascript": {
@@ -168,40 +168,40 @@
     "version": "1.2.3"
   },
   "webp-converter-for-media": {
-    "path": "webp-converter-for-media/tags/6.2.1",
-    "rev": "3265172",
-    "sha256": "13affcpq23s3gjsd7mja86j3a7vgv4kyaca77gxjsp1nbiba9nk5",
-    "version": "6.2.1"
+    "path": "webp-converter-for-media/tags/6.5.3",
+    "rev": "3445921",
+    "sha256": "1pni7cw8fa20zlv173618qj4whg2k7mpsn077kd47c8505flckyi",
+    "version": "6.5.3"
   },
   "webp-express": {
-    "path": "webp-express/tags/0.25.9",
-    "rev": "3066149",
-    "sha256": "1rcd6qxpq569w8hk01h2k807n9qwvz2qv4g33n7spzsxpgqiicgh",
-    "version": "0.25.9"
+    "path": "webp-express/tags/0.25.14",
+    "rev": "3439201",
+    "sha256": "0w3nx6piablib95cjn6lvfzxlhfgc2vnjxrx97d6hg33137kpj3m",
+    "version": "0.25.14"
   },
   "wordpress-seo": {
-    "path": "wordpress-seo/tags/24.9",
-    "rev": "3273107",
-    "sha256": "04b541yryi1xjkrj9ydr2yy7dasc1557f32asq6mppbyn2ia54xq",
-    "version": "24.9"
+    "path": "wordpress-seo/tags/26.9",
+    "rev": "3452706",
+    "sha256": "1inirysnpj4mrzk4k5h2wascmfzawk69i9z6mlwvzx4xg0as0asl",
+    "version": "26.9"
   },
   "worker": {
-    "path": "worker/tags/4.9.20",
-    "rev": "3087053",
-    "sha256": "0krm85iyk25s2fy7z16z0k9cjvhw31y5w6wfjbsl7cfz0q3ld6j5",
-    "version": "4.9.20"
+    "path": "worker/tags/4.9.30",
+    "rev": "3453142",
+    "sha256": "12fb7p9aba1692gys5bx23x16s46n65vyn47lifagqyrmkq4k4g9",
+    "version": "4.9.30"
   },
   "wp-change-email-sender": {
-    "path": "wp-change-email-sender/tags/3.0",
-    "rev": "3163024",
-    "sha256": "12r17xxwrnci5v18x71y44289z5dvvrj8xr3sfl1ipvlrvzggbfh",
-    "version": "3.0"
+    "path": "wp-change-email-sender/tags/3.2",
+    "rev": "3426289",
+    "sha256": "1bczsf95b6r8mb3rzfplsvjzlbwzahs421xzz7fcjz1jpxw1praw",
+    "version": "3.2"
   },
   "wp-fail2ban": {
-    "path": "wp-fail2ban/tags/5.4.0.1",
-    "rev": "3230788",
-    "sha256": "1lzm42lx810h1fpn9qfi9az4ssmxsysx6lpcpfs6y815a4ik0dc4",
-    "version": "5.4.0.1"
+    "path": "wp-fail2ban/tags/5.4.1",
+    "rev": "3284213",
+    "sha256": "063mdw8yh2jqal11w3s4y8kglak60bjy8gpnsw8jzwlj31nzb008",
+    "version": "5.4.1"
   },
   "wp-fail2ban-addon-contact-form-7": {
     "path": "wp-fail2ban-addon-contact-form-7/tags/2.0.0",
@@ -210,10 +210,10 @@
     "version": "2.0.0"
   },
   "wp-fastest-cache": {
-    "path": "wp-fastest-cache/tags/1.3.6",
-    "rev": "3271461",
-    "sha256": "1m06zrpq8iya8pkra99ajkv74lqqfgwdv74ywjnf23h57cli609a",
-    "version": "1.3.6"
+    "path": "wp-fastest-cache/tags/1.4.6",
+    "rev": "3453207",
+    "sha256": "1gjf5r89j4zs5ddsf3z8f68y73kznmnl5hisa1pqhwdk5sjkiayc",
+    "version": "1.4.6"
   },
   "wp-gdpr-compliance": {
     "path": "wp-gdpr-compliance/tags/2.0.22",
@@ -222,28 +222,28 @@
     "version": "2.0.22"
   },
   "wp-import-export-lite": {
-    "path": "wp-import-export-lite/trunk",
-    "rev": "3274100",
-    "sha256": "1s7hqsh5xvwd84349a2rkxv3bqi7y86m5q6x0y7qgm889m3d2hli",
-    "version": "3.9.28"
+    "path": "wp-import-export-lite/tags/3.9.30",
+    "rev": "3338702",
+    "sha256": "10caiankigsyghw59xvd3mf3ys0xra7ch5qyzvl3g05va7qki0km",
+    "version": "3.9.30"
   },
   "wp-mail-smtp": {
-    "path": "wp-mail-smtp/tags/4.4.0",
-    "rev": "3251178",
-    "sha256": "0rg9rdd675zrc9x1vxb552v10gk0jk2lq6pkbd4kbcmh851r55zb",
-    "version": "4.4.0"
+    "path": "wp-mail-smtp/tags/4.7.1",
+    "rev": "3403481",
+    "sha256": "1701c6ii4rvxi32fwlvdwmkw52x4k7x10hals5q32nml9i227jdn",
+    "version": "4.7.1"
   },
   "wp-statistics": {
-    "path": "wp-statistics/tags/14.13.1",
-    "rev": "3268590",
-    "sha256": "0xr04pa8f24lril2svd0g7hd4hgw6nvcv3ys5wvn32byjd8pxx2c",
-    "version": "14.13.1"
+    "path": "wp-statistics/tags/14.16",
+    "rev": "3406504",
+    "sha256": "1cncnmvq9y4jzbl2rlzpncn12q6cfpwrsbgb68q5ynx64sjfkhrh",
+    "version": "14.16"
   },
   "wp-swiper": {
     "path": "wp-swiper/trunk",
-    "rev": "3220490",
-    "sha256": "091rl79z5y9qvvdlcfx9czfrrji0ifipkg7l02n91331fi02ij07",
-    "version": "1.2.17"
+    "rev": "3448359",
+    "sha256": "1gllxbz3k49nklfrh4ldkn17fgmscv1dd9r58jfx90p4pqgabd44",
+    "version": "1.4.3"
   },
   "wp-user-avatars": {
     "path": "wp-user-avatars/trunk",
@@ -252,9 +252,9 @@
     "version": "1.4.1"
   },
   "wpforms-lite": {
-    "path": "wpforms-lite/tags/1.9.4.2",
-    "rev": "3254748",
-    "sha256": "087iw17maiv84cmyv0lmpr8fafijr3m7xw36jdwbd3kfi57rwmsz",
-    "version": "1.9.4.2"
+    "path": "wpforms-lite/tags/1.9.9.2",
+    "rev": "3449730",
+    "sha256": "00xbq2ndxg82slxl7lc0nwxfp22v3zvamq8pcz3wif89n82nl49d",
+    "version": "1.9.9.2"
   }
 }
diff --git a/pkgs/servers/web-apps/wordpress/packages/themes.json b/pkgs/servers/web-apps/wordpress/packages/themes.json
index 1073697d2e40..4a40c74f8432 100644
--- a/pkgs/servers/web-apps/wordpress/packages/themes.json
+++ b/pkgs/servers/web-apps/wordpress/packages/themes.json
@@ -1,33 +1,33 @@
 {
   "twentynineteen": {
-    "path": "twentynineteen/3.1",
-    "rev": "267655",
-    "sha256": "0w6vq93s54j8c02613h9hmjjzs15aasazbi96c6k0ns8395dzl2i",
-    "version": "3.1"
+    "path": "twentynineteen/3.2",
+    "rev": "301643",
+    "sha256": "1xvyvkfzf0lzq55g24j5rx40jdv84jsbcf4bhc9y358cwcy4cvh4",
+    "version": "3.2"
   },
   "twentytwenty": {
-    "path": "twentytwenty/2.9",
-    "rev": "267656",
-    "sha256": "1hkbsy5w5qzbvlsaj16zwnmq0hzhnlqb6ikjyg0fliyddlxnjyi0",
-    "version": "2.9"
+    "path": "twentytwenty/3.0",
+    "rev": "301649",
+    "sha256": "02wqwxl6zdbs64j6zapmrxdfhai29mk6fq5sbdrmjy9yc26vyn3s",
+    "version": "3.0"
   },
   "twentytwentyfive": {
-    "path": "twentytwentyfive/1.2",
-    "rev": "267661",
-    "sha256": "1sm5ifdgnxgmg0pkaik98hnqmcfmjk552994a0gd4mpp137d3f1n",
-    "version": "1.2"
+    "path": "twentytwentyfive/1.4",
+    "rev": "301650",
+    "sha256": "1knpjhql8ccczjclg2wcacjp5adhxafh4bnw5mrgf34wghna0j6w",
+    "version": "1.4"
   },
   "twentytwentyfour": {
-    "path": "twentytwentyfour/1.3",
-    "rev": "248600",
-    "sha256": "12zfb83s1zgbs3r8an17hdwzn7s01hfwhxd5ak5x6106cy61nshq",
-    "version": "1.3"
+    "path": "twentytwentyfour/1.4",
+    "rev": "301651",
+    "sha256": "1agfpdazn91win42k75gj8aznf4d86cmqk8kvv6md9z4zcxw5nzn",
+    "version": "1.4"
   },
   "twentytwentyone": {
-    "path": "twentytwentyone/2.5",
-    "rev": "267659",
-    "sha256": "06jb3wx0mwfkv0yb1vi2prx9i13xw2lr3xb7qkv5vlc7dc08rb5r",
-    "version": "2.5"
+    "path": "twentytwentyone/2.7",
+    "rev": "301652",
+    "sha256": "14n3lsm698phfyp3mjkdz82s574zpnr8nijxfsbbxim136x4fmn8",
+    "version": "2.7"
   },
   "twentytwentythree": {
     "path": "twentytwentythree/1.6",
@@ -36,9 +36,9 @@
     "version": "1.6"
   },
   "twentytwentytwo": {
-    "path": "twentytwentytwo/2.0",
-    "rev": "267660",
-    "sha256": "0b34rz0jpxzc0bc9plml0n4c54rlgzq9r7f9wx092yf0jiz9fr12",
-    "version": "2.0"
+    "path": "twentytwentytwo/2.1",
+    "rev": "301653",
+    "sha256": "03y10sdh670lxmshrby0a5g4i2sk8pcrl8lc6rg9hs282iddzi79",
+    "version": "2.1"
   }
 }

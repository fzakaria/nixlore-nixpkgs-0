From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] wordpressPackages: update plugins and themes
Date: Wed, 09 Dec 2026 14:05:04 +0000
Message-ID: <599846.patch.15814b93b2ee@nixpkgs.nixlore.dev>
In-Reply-To: <599846@nixpkgs.nixlore.dev>
References: <599846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599846/commits/15814b93b2eec58c1672911a69151661257e6bfc
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wordpress/packages/languages.json         |  24 +-
 .../web-apps/wordpress/packages/plugins.json  | 228 +++++++++---------
 .../web-apps/wordpress/packages/themes.json   |   8 +-
 3 files changed, 130 insertions(+), 130 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/packages/languages.json b/pkgs/servers/web-apps/wordpress/packages/languages.json
index 0ba4a31f86dd..62547fbf6bde 100644
--- a/pkgs/servers/web-apps/wordpress/packages/languages.json
+++ b/pkgs/servers/web-apps/wordpress/packages/languages.json
@@ -1,26 +1,26 @@
 {
   "de_DE": {
     "path": "de_DE",
-    "rev": "2368902",
-    "sha256": "0l7yhylwhz64qsj21ks8g1yjxnw8havb1g814a2xhr2kyyzlhip7",
-    "version": "7.1"
+    "rev": "2615552",
+    "sha256": "0qv3hnhc285rpl3g53m4ad3kblmp9ggsidr72l0ci4rrrwjp8yd0",
+    "version": "7.2"
   },
   "fr_FR": {
     "path": "fr_FR",
-    "rev": "2247121",
-    "sha256": "02gn5cjpfwhcbfxwx4dkg6b5ngzk40hylaw8rzqqa80w7pd4lcr2",
-    "version": "7.0"
+    "rev": "2617039",
+    "sha256": "0ydg4dgwsxjqvbl87iq4jhlqgpw4yi4qfiglmjv8lg2s1qf8lvia",
+    "version": "7.2"
   },
   "ro_RO": {
     "path": "ro_RO",
-    "rev": "2259356",
-    "sha256": "18rr9fymf0859nkrgpb406jzk51n63wg0gfs0wva5yrxq6pa5hiz",
-    "version": "7.0"
+    "rev": "2611846",
+    "sha256": "092j52xx6ph82jh1an5mk4jwr2fh9fy4pm5sngg20vwyw2aj223l",
+    "version": "7.2"
   },
   "ru_RU": {
     "path": "ru_RU",
-    "rev": "2210454",
-    "sha256": "0zm2b2n4i1rm7cf8n44q71nhizb9mxpwsy90zc6dy3yim3vl0gy4",
-    "version": "7.0"
+    "rev": "2612949",
+    "sha256": "1lljkxxla1fkl9gp9badq9s6sv7jvng37bhi27lhqqx2dwxixssm",
+    "version": "7.2"
   }
 }
diff --git a/pkgs/servers/web-apps/wordpress/packages/plugins.json b/pkgs/servers/web-apps/wordpress/packages/plugins.json
index f19885cdfa34..0ba518e2517d 100644
--- a/pkgs/servers/web-apps/wordpress/packages/plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/plugins.json
@@ -1,9 +1,9 @@
 {
   "activitypub": {
-    "path": "activitypub/tags/9.2.2",
-    "rev": "3642412",
-    "sha256": "1cq02p9fmz8mb0r7vrd7aak1xc4pxmnnmja1dw9471nbv9k68y51",
-    "version": "9.2.2"
+    "path": "activitypub/tags/9.5.0",
+    "rev": "3836098",
+    "sha256": "1y82mx7skwl1zhpjq1vmvd35dc4r3nkr03zljrx9a4ys2s7sz2rh",
+    "version": "9.5.0"
   },
   "add-widget-after-content": {
     "path": "add-widget-after-content/tags/2.5.4",
@@ -13,8 +13,8 @@
   },
   "akismet": {
     "path": "akismet/tags/5.7.2",
-    "rev": "3653646",
-    "sha256": "0bxj39dx9dr1sdp2q3fndmgp0rsrn24p3bfj6swzh709svvwv0y3",
+    "rev": "3851863",
+    "sha256": "0rhfpch0ni14x9m8c4lvwc6rq5bp3hpy8sxpyyja8mxmwfcndxx0",
     "version": "5.7.2"
   },
   "antispam-bee": {
@@ -30,16 +30,16 @@
     "version": "2.21.08.31"
   },
   "breeze": {
-    "path": "breeze/tags/2.5.14",
-    "rev": "3679452",
-    "sha256": "1iafq4ibygm574l5si422f65c8748fz5g7jhkx95n3n13fgz7xjj",
-    "version": "2.5.14"
+    "path": "breeze/tags/2.6.7",
+    "rev": "3855539",
+    "sha256": "0chjyzyp1v5b6n9l3ig8blwpgwyq39agfy38i5y8l95qq2isfjrb",
+    "version": "2.6.7"
   },
   "co-authors-plus": {
-    "path": "co-authors-plus/tags/4.1.1",
-    "rev": "3587259",
-    "sha256": "0akrpclq5fqab21859x1ydny99mjkihbbsvd5jifd7vbb0jjl4vn",
-    "version": "4.1.1"
+    "path": "co-authors-plus/tags/4.2.2",
+    "rev": "3789901",
+    "sha256": "142x91xc3c0lsx8l3r487p5i0i8pbn02zimf08fg1rdc89m4m5vq",
+    "version": "4.2.2"
   },
   "code-syntax-block": {
     "path": "code-syntax-block/tags/3.2.1",
@@ -48,10 +48,10 @@
     "version": "3.2.1"
   },
   "cookie-notice": {
-    "path": "cookie-notice/tags/3.1.9",
-    "rev": "3667082",
-    "sha256": "03bzs0sknlbh3llyjbvy469880lpyn8nn76k0l4wfchw1qm1yahx",
-    "version": "3.1.9"
+    "path": "cookie-notice/tags/3.1.23",
+    "rev": "3852453",
+    "sha256": "0lrcc6xa7ia6f440apkmfdic44kn6qpwj8r01prlzsxz6dkqpkcq",
+    "version": "3.1.23"
   },
   "disable-xml-rpc": {
     "path": "disable-xml-rpc/tags/1.0.1",
@@ -66,16 +66,16 @@
     "version": "1.4.0"
   },
   "gutenberg": {
-    "path": "gutenberg/tags/23.9.0",
-    "rev": "3678189",
-    "sha256": "1ca0vk1dmgh23jlixf8a91nv1061xjh453pdl2md4x36d5v5n6a8",
-    "version": "23.9.0"
+    "path": "gutenberg/tags/24.5.0",
+    "rev": "3823703",
+    "sha256": "0xqp2w34cmdfz5hvysnvbnqcha5p72saqi702vd8nn6y5ndi5zar",
+    "version": "24.5.0"
   },
   "hcaptcha-for-forms-and-more": {
-    "path": "hcaptcha-for-forms-and-more/tags/5.2.0",
-    "rev": "3636642",
-    "sha256": "1r96j4ygacifcjpx07fqx8h5drxl8djcvhddgznn8r64v00fl92f",
-    "version": "5.2.0"
+    "path": "hcaptcha-for-forms-and-more/tags/5.5.0",
+    "rev": "3775455",
+    "sha256": "0c930nf6gh5fqibip7702250cs8xckkw6s7c559jbdb1y3vnqh8n",
+    "version": "5.5.0"
   },
   "hello-dolly": {
     "path": "hello-dolly/tags/1.7.2",
@@ -90,10 +90,10 @@
     "version": "3.2.1"
   },
   "jetpack": {
-    "path": "jetpack/tags/16.1.3",
-    "rev": "3676229",
-    "sha256": "12w99b5skm1xnd512bxasb95whrl186wm43l3nr5z57jraw6i5j7",
-    "version": "16.1.3"
+    "path": "jetpack/tags/16.4",
+    "rev": "3782368",
+    "sha256": "10dmzpy872khw1680nkhi227drj81jgq5h31pci38y9z22fypy8p",
+    "version": "16.4"
   },
   "jetpack-lite": {
     "path": "jetpack-lite/tags/3.0.3",
@@ -102,40 +102,40 @@
     "version": "3.0.3"
   },
   "lightbox-photoswipe": {
-    "path": "lightbox-photoswipe/tags/5.13.0",
-    "rev": "3672407",
-    "sha256": "1290xrccbmklic3asa01q7dgwa3xgnabrsi6jqx7q2aj7dllnkmb",
-    "version": "5.13.0"
+    "path": "lightbox-photoswipe/tags/5.25.1",
+    "rev": "3828350",
+    "sha256": "0y3si2f7vhg3xrn21h90vpjcz7hc7x9v4vsdhb91rjj42x5l0x96",
+    "version": "5.25.1"
   },
   "login-lockdown": {
-    "path": "login-lockdown/tags/2.17",
-    "rev": "3649766",
-    "sha256": "0w4164v28h9iirmy0q4c1m4m36w9f1xqhn6n6hfpsyyymphla931",
-    "version": "2.17"
+    "path": "login-lockdown/tags/2.21",
+    "rev": "3842827",
+    "sha256": "04z9qahpp83r7r1cwzlckln648c9v8b9cii1q2m1223aam4hp2pl",
+    "version": "2.21"
   },
   "mailpoet": {
-    "path": "mailpoet/tags/5.37.0",
-    "rev": "3676440",
-    "sha256": "0z7q5gmf1vmxb3m9f43bnrwr2cnhmg41j91dsih4bh2clccmb6dk",
-    "version": "5.37.0"
+    "path": "mailpoet/tags/5.48.0",
+    "rev": "3855465",
+    "sha256": "0lig1z9c10mh7vwanwppwmhdn3qn451hzi6ll96i842w84xwwn7y",
+    "version": "5.48.0"
   },
   "merge-minify-refresh": {
-    "path": "merge-minify-refresh/tags/2.16",
-    "rev": "3623221",
-    "sha256": "0vi72hpsk6idhkd2jx9l5pgwk7knh6vj2vl6s89rbmgrcv6ipdny",
-    "version": "2.16"
+    "path": "merge-minify-refresh/tags/2.19",
+    "rev": "3810515",
+    "sha256": "1j5nzm1xcyvjhraxyh4bhyx8bm298bjy67pmkkdpc7p3nqzz3s0a",
+    "version": "2.19"
   },
   "opengraph": {
-    "path": "opengraph/tags/2.0.2",
-    "rev": "3659181",
-    "sha256": "1rv7ziddhdxq4a2m26knv2x0c0bzbp3y68mi3blpjf66b3dynbgl",
-    "version": "2.0.2"
+    "path": "opengraph/tags/3.1.0",
+    "rev": "3832003",
+    "sha256": "1lvqy2nva4sjsh549bg11b5gqaxpny9nw03br0j21idy2knaq1ra",
+    "version": "3.1.0"
   },
   "polls-for-activitypub": {
-    "path": "polls-for-activitypub/tags/1.0.11",
-    "rev": "3631874",
-    "sha256": "0s45a8zj94jrgvingw6k4sdmsdkqqq9xvl2x1hcbhi4qik5syfjw",
-    "version": "1.0.11"
+    "path": "polls-for-activitypub/tags/1.1.0",
+    "rev": "3775751",
+    "sha256": "0l4vnl76ysn8nsknzgx1dl8ikkssy2xfzjv9nfrn5cw1pnvlmqyw",
+    "version": "1.1.0"
   },
   "simple-login-captcha": {
     "path": "simple-login-captcha/tags/1.3.6",
@@ -150,22 +150,22 @@
     "version": "2.0.3"
   },
   "sqlite-database-integration": {
-    "path": "sqlite-database-integration/tags/3.0.1",
-    "rev": "3665294",
-    "sha256": "014l3yr42m5w2minh91jmai0qrgjg2p62ffh07xjq1q3kcmpm5vb",
-    "version": "3.0.1"
+    "path": "sqlite-database-integration/tags/3.2.0",
+    "rev": "3849786",
+    "sha256": "04ga132yzmf568lb0ldmcgwkz5irn1ci1zi61v6bp3djp4nph9ir",
+    "version": "3.2.0"
   },
   "static-mail-sender-configurator": {
-    "path": "static-mail-sender-configurator/tags/0.10.0",
-    "rev": "2941521",
-    "sha256": "1mrwgqp1ril54xqr8k2gwgjcsbf4xv3671v15xawapwz730h2c4r",
-    "version": "0.10.0"
+    "path": "static-mail-sender-configurator/tags/0.10.1",
+    "rev": "3781994",
+    "sha256": "1gxbakvpn0a5zraymwm4r0ci425hgwh8sbzqczknsvris37b6lg6",
+    "version": "0.10.1"
   },
   "surge": {
-    "path": "surge/tags/1.2.1",
-    "rev": "3524687",
-    "sha256": "0rrjvafyv5ljfc883x1h5z4vazfca7cf0vnizrxwwr95qai5rjjd",
-    "version": "1.2.1"
+    "path": "surge/tags/1.2.2",
+    "rev": "3850216",
+    "sha256": "14ikmy3pa2sc9j7r6gzd84grizsxwnzsqr13bgcgg4lq87nvxp4c",
+    "version": "1.2.2"
   },
   "tc-custom-javascript": {
     "path": "tc-custom-javascript/tags/1.2.3",
@@ -174,28 +174,28 @@
     "version": "1.2.3"
   },
   "webp-converter-for-media": {
-    "path": "webp-converter-for-media/tags/6.6.5",
-    "rev": "3653600",
-    "sha256": "0g9vsvar291j8nc6fwjj0a5lxd276awq6zv1k1ydxfzw27z1ryxc",
-    "version": "6.6.5"
+    "path": "webp-converter-for-media/tags/6.7.5",
+    "rev": "3850739",
+    "sha256": "1wwvlmpb0rlfhlf6glfaf88s226xbfbjw84pg0swlwzgf32givxh",
+    "version": "6.7.5"
   },
   "webp-express": {
-    "path": "webp-express/tags/0.25.15",
-    "rev": "3578701",
-    "sha256": "08izk3dw4y3mnwzfxmg9h69gk6y3xm5yss03s0igdgj9d8j7a1yw",
-    "version": "0.25.15"
+    "path": "webp-express/tags/0.25.17",
+    "rev": "3844141",
+    "sha256": "1q535yc81a7vaf3mnyskmj4l20jllz02js1r611nfs6xxqc6mckf",
+    "version": "0.25.17"
   },
   "wordpress-seo": {
-    "path": "wordpress-seo/tags/28.4",
-    "rev": "3675374",
-    "sha256": "151dk8pq1lbk20i12j6givjl635vp50mdqp5x2pa6f5z3c87bbxw",
-    "version": "28.4"
+    "path": "wordpress-seo/tags/29.0",
+    "rev": "3839117",
+    "sha256": "0hcpw4i8ppr7yzk7gm9pl8w73l6m3hw816084gz8ng7zglxnz2aw",
+    "version": "29.0"
   },
   "worker": {
-    "path": "worker/tags/4.9.38",
-    "rev": "3658265",
-    "sha256": "1i7va8p3jml2gf272rbnlzminn5aywlljb42nnn3ms6g0m74s47z",
-    "version": "4.9.38"
+    "path": "worker/tags/4.9.39",
+    "rev": "3779664",
+    "sha256": "03s756qwy8r8f2av7gjn9rjysd4ml8na53sd4slcckq5fkyr3mi6",
+    "version": "4.9.39"
   },
   "wp-change-email-sender": {
     "path": "wp-change-email-sender/tags/3.3.1",
@@ -204,22 +204,22 @@
     "version": "3.3.1"
   },
   "wp-fail2ban": {
-    "path": "wp-fail2ban/tags/5.4.1",
-    "rev": "3284213",
-    "sha256": "063mdw8yh2jqal11w3s4y8kglak60bjy8gpnsw8jzwlj31nzb008",
-    "version": "5.4.1"
+    "path": "wp-fail2ban/tags/5.5.1",
+    "rev": "3798522",
+    "sha256": "1cwx546gjxb8w109hscr9bc3lrza9qpgpfbwy01282b2nbz01hcn",
+    "version": "5.5.1"
   },
   "wp-fail2ban-addon-contact-form-7": {
-    "path": "wp-fail2ban-addon-contact-form-7/tags/2.0.0",
-    "rev": "3150733",
-    "sha256": "0xixgpkibyp9diwnfdr5pyyf3z1ll9wkps5cdhpqcikaapdpj45f",
-    "version": "2.0.0"
+    "path": "wp-fail2ban-addon-contact-form-7/tags/3.0.0",
+    "rev": "3841232",
+    "sha256": "1jcr3194549nmz0910ndvaxl14y8rcgl3pj3y8p7mir9sp19dz5h",
+    "version": "3.0.0"
   },
   "wp-fastest-cache": {
-    "path": "wp-fastest-cache/tags/1.5.1",
-    "rev": "3654115",
-    "sha256": "0fxqvyfmbzhfgmvl03c8igbc6da4ky94pzifrzqdp5imkld9q8rs",
-    "version": "1.5.1"
+    "path": "wp-fastest-cache/tags/1.5.6",
+    "rev": "3855389",
+    "sha256": "13xzk3wmlp179yrczdw8846wq0slcrvdhypmn4ww0fldqsp0p40l",
+    "version": "1.5.6"
   },
   "wp-gdpr-compliance": {
     "path": "wp-gdpr-compliance/tags/2.0.22",
@@ -228,22 +228,22 @@
     "version": "2.0.22"
   },
   "wp-import-export-lite": {
-    "path": "wp-import-export-lite/tags/3.9.32",
-    "rev": "3587815",
-    "sha256": "0f36kmfsafrfdszj442ihg7yzks3f07y7fga1j2r0mmgr4l12nrd",
-    "version": "3.9.32"
+    "path": "wp-import-export-lite/tags/3.9.35",
+    "rev": "3692595",
+    "sha256": "0ywrqry8mpw8ndrcyj1aw76ipl9b0rcpaj2b9r38v1rxvl2rmwfg",
+    "version": "3.9.35"
   },
   "wp-mail-smtp": {
-    "path": "wp-mail-smtp/tags/4.9.0",
-    "rev": "3585907",
-    "sha256": "0nd8cdhl0cmmh7kz9hbf3fb8w9fms8df71996665yxppds8pi6gs",
-    "version": "4.9.0"
+    "path": "wp-mail-smtp/tags/4.10.5",
+    "rev": "3820844",
+    "sha256": "1l66mdq8h3ps1lif0ilmi5mh0m80p7lx6h6x3ypyk22nlk8w2fkd",
+    "version": "4.10.5"
   },
   "wp-statistics": {
-    "path": "wp-statistics/tags/14.16.13",
-    "rev": "3682059",
-    "sha256": "1rr5jfxa68fqm38rsmipmv8zn9a7cdppj495yadhaa7ahi7qkrfv",
-    "version": "14.16.13"
+    "path": "wp-statistics/tags/14.17.2",
+    "rev": "3837206",
+    "sha256": "19nfylq5a4nj6d6g756wiqws374yhkh5c125lddxx9g2ywlcbd2f",
+    "version": "14.17.2"
   },
   "wp-swiper": {
     "path": "wp-swiper/tags/1.5.0",
@@ -252,15 +252,15 @@
     "version": "1.5.0"
   },
   "wp-user-avatars": {
-    "path": "wp-user-avatars/tags/1.4.1",
-    "rev": "3493554",
-    "sha256": "1g21nl6xs9zyq0ainjwa06wl90975l8f9rj0fa20zkmw17w2mdgl",
-    "version": "1.4.1"
+    "path": "wp-user-avatars/tags/2.2.1",
+    "rev": "3844541",
+    "sha256": "12lm96nm41ji6acgjhm9qc8b4xp5jrb55pf5l3sqbvlcyxbzmjh2",
+    "version": "2.2.1"
   },
   "wpforms-lite": {
-    "path": "wpforms-lite/tags/2.0.1.1",
-    "rev": "3680909",
-    "sha256": "1g8dbfwa449bzcfmsr1nzw65dfmhwkr1pqvp727vsvl99zxbc0p0",
-    "version": "2.0.1.1"
+    "path": "wpforms-lite/tags/2.0.5.3",
+    "rev": "3842358",
+    "sha256": "0h86z2pgp14z323d91jbwpgfkgga6azg4w2nib06v7q51r0w424p",
+    "version": "2.0.5.3"
   }
 }
diff --git a/pkgs/servers/web-apps/wordpress/packages/themes.json b/pkgs/servers/web-apps/wordpress/packages/themes.json
index bb7a18d80a00..04d079517f71 100644
--- a/pkgs/servers/web-apps/wordpress/packages/themes.json
+++ b/pkgs/servers/web-apps/wordpress/packages/themes.json
@@ -6,10 +6,10 @@
     "version": "3.4"
   },
   "twentytwenty": {
-    "path": "twentytwenty/3.2",
-    "rev": "344810",
-    "sha256": "11mwx0mwba4n4wbzmcjc3x4nbb55z0x9fhbndmw04s0vpcdf2fpp",
-    "version": "3.2"
+    "path": "twentytwenty/3.3",
+    "rev": "356041",
+    "sha256": "1jdh272bllv843n9lg5y5il6wz28hnq4x938y67kwsr7lxilch6l",
+    "version": "3.3"
   },
   "twentytwentyfive": {
     "path": "twentytwentyfive/1.5",

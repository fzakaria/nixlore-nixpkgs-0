From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] elpaDevelPackages: update on 2026-10-25 (from emacs-overlay)
Date: Sun, 25 Oct 2026 08:19:56 +0000
Message-ID: <578661.patch.1a353958305f@nixpkgs.nixlore.dev>
In-Reply-To: <578661@nixpkgs.nixlore.dev>
References: <578661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578661/commits/1a353958305f7ed9957a7f36903a422d5447283e
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

emacs-overlay commit: 74043dca0d642ab46f01881ee53c7a905eff5ee2
---
 .../elisp-packages/elpa-devel-generated.nix   | 597 ++++++++++--------
 1 file changed, 341 insertions(+), 256 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-generated.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-generated.nix
index ea55ccd6cf9a..3f3fb3932f8b 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-generated.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-generated.nix
@@ -9,10 +9,10 @@
     elpaBuild {
       pname = "a68-mode";
       ename = "a68-mode";
-      version = "1.3.0.20260710.2";
+      version = "1.3.0.20261005.3";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/a68-mode-1.3.0.20260710.2.tar";
-        sha256 = "10qxsr316kv8317zfjwixj7pmsrqykycwf6pmw0wiv8w0vq0v9jr";
+        url = "https://elpa.gnu.org/devel/a68-mode-1.3.0.20261005.3.tar";
+        sha256 = "0s9nqhxcq50wgxsdd38qmhqxszcl99n5rnavfchhxnf811353as7";
       };
       packageRequires = [ ];
       meta = {
@@ -77,7 +77,7 @@
       version = "0.8pre0.20251118.85";
       src = fetchurl {
         url = "https://elpa.gnu.org/devel/activities-0.8pre0.20251118.85.tar";
-        sha256 = "0v0s5vlfd2dv4shbmxqn37mcvfmfszdk0nwi1y184hwsp0bkvzqx";
+        sha256 = "0zzgx2w1mk1cgwg38lyyyqwyd5l8c5d670wjsh6ypzxivh87s4ic";
       };
       packageRequires = [ persist ];
       meta = {
@@ -101,7 +101,7 @@
       version = "8.1.0.0.20231018.91522";
       src = fetchurl {
         url = "https://elpa.gnu.org/devel/ada-mode-8.1.0.0.20231018.91522.tar";
-        sha256 = "07kd6dj1dbds68qmi4dh4w3fc8l18jyxrfbz4lxb5v9c59hk8c46";
+        sha256 = "1naq38wm939vf29nd32rl1kcix1ql3w9ffwhvl711vkvvksbnzmw";
       };
       packageRequires = [
         gnat-compiler
@@ -249,10 +249,10 @@
     elpaBuild {
       pname = "agitate";
       ename = "agitate";
-      version = "0.0.20260424.102016";
+      version = "0.0.20261016.53";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/agitate-0.0.20260424.102016.tar";
-        sha256 = "1sgzy52irfd1p5nppqrlna05fhrscchmclr3wj9s5qh3wdpfwqv8";
+        url = "https://elpa.gnu.org/devel/agitate-0.0.20261016.53.tar";
+        sha256 = "12vv0chfsadfdxj3m1hxz9m3w9y2yaablyy31w8xihxj49pjg37a";
       };
       packageRequires = [ ];
       meta = {
@@ -333,10 +333,10 @@
     elpaBuild {
       pname = "altcaps";
       ename = "altcaps";
-      version = "1.3.0.0.20260424.102117";
+      version = "1.3.0.0.20261016.8";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/altcaps-1.3.0.0.20260424.102117.tar";
-        sha256 = "00bjfrm5hyp53779fg40yjaldlqdli4frl4dmf7371zvpd63184z";
+        url = "https://elpa.gnu.org/devel/altcaps-1.3.0.0.20261016.8.tar";
+        sha256 = "0qc026d7vp4c4hwiigpfchnlmk31siaqkzx2bmp5fzf7kxsz21az";
       };
       packageRequires = [ ];
       meta = {
@@ -461,10 +461,10 @@
     elpaBuild {
       pname = "auctex";
       ename = "auctex";
-      version = "14.1.2.0.20260911.81";
+      version = "14.2.0.0.20261013.12";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/auctex-14.1.2.0.20260911.81.tar";
-        sha256 = "1wa9jhagw28q6ffcmjdcfknqs4xs7ymx77s8vpvkc3h2plvs4a6f";
+        url = "https://elpa.gnu.org/devel/auctex-14.2.0.0.20261013.12.tar";
+        sha256 = "1jjibmq2kxfb3wpzyqzchhl3c4knb3hs6laxm15fkcjca1m8fq3j";
       };
       packageRequires = [ ];
       meta = {
@@ -529,7 +529,7 @@
       version = "7.0.20221221.74552";
       src = fetchurl {
         url = "https://elpa.gnu.org/devel/aumix-mode-7.0.20221221.74552.tar";
-        sha256 = "0c3yhk8ir4adv3wy80iywbvl1sm86xssg0j0q4rym50pr4vqx60n";
+        sha256 = "0x4qfcparzfjl3gsmprsaz40v59syqqqlyfa1xxlmacidghj05dk";
       };
       packageRequires = [ ];
       meta = {
@@ -548,10 +548,10 @@
     elpaBuild {
       pname = "auth-source-xoauth2-plugin";
       ename = "auth-source-xoauth2-plugin";
-      version = "0.4.1.0.20260526.0";
+      version = "0.5.0.20261023.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/auth-source-xoauth2-plugin-0.4.1.0.20260526.0.tar";
-        sha256 = "058src50y1rynyrsfcdlrswbmsmf41ic1aa0bfkqg19dgaag81qy";
+        url = "https://elpa.gnu.org/devel/auth-source-xoauth2-plugin-0.5.0.20261023.0.tar";
+        sha256 = "00bib012qn9wwb9i5li8h6kp6365h20b0ahd8fh3xw24r39y92w0";
       };
       packageRequires = [ oauth2 ];
       meta = {
@@ -719,10 +719,10 @@
     elpaBuild {
       pname = "beframe";
       ename = "beframe";
-      version = "1.5.0.0.20260828.18";
+      version = "1.6.0.0.20261016.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/beframe-1.5.0.0.20260828.18.tar";
-        sha256 = "0871lrhvys4f7f1wxag6g8i8x21a0zab75nzz4wabkha079i13kp";
+        url = "https://elpa.gnu.org/devel/beframe-1.6.0.0.20261016.1.tar";
+        sha256 = "1b79li5m6fp2li09764wsl3lhzp1hi4ccfpg9900kv98q54g6qwb";
       };
       packageRequires = [ ];
       meta = {
@@ -740,10 +740,10 @@
     elpaBuild {
       pname = "bicep-ts-mode";
       ename = "bicep-ts-mode";
-      version = "0.1.4.0.20260825.88";
+      version = "0.1.4.0.20261022.89";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/bicep-ts-mode-0.1.4.0.20260825.88.tar";
-        sha256 = "1dyy30m69isncwj1366944s5lvi85gq5604canmnbvizw4jay1y0";
+        url = "https://elpa.gnu.org/devel/bicep-ts-mode-0.1.4.0.20261022.89.tar";
+        sha256 = "11dqxfpkylxrfmjzibah9m40x0rkm7ji8637a1f9sa7m86aa2vdn";
       };
       packageRequires = [ ];
       meta = {
@@ -1106,10 +1106,10 @@
     elpaBuild {
       pname = "cape";
       ename = "cape";
-      version = "2.9.0.20260905.2";
+      version = "2.10.0.20260927.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/cape-2.9.0.20260905.2.tar";
-        sha256 = "084ydlrcd5gqpkv7bbjbmwsvbia6i64x017a8mdp8gyv2n490pri";
+        url = "https://elpa.gnu.org/devel/cape-2.10.0.20260927.0.tar";
+        sha256 = "15w3xv735pb8274xhc2xgy5iq2cww33z7nrg7dcv4a7pm9gnpdlq";
       };
       packageRequires = [ compat ];
       meta = {
@@ -1342,10 +1342,10 @@
     elpaBuild {
       pname = "colorful-mode";
       ename = "colorful-mode";
-      version = "1.2.5.0.20260804.18";
+      version = "1.2.6.0.20261016.2";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/colorful-mode-1.2.5.0.20260804.18.tar";
-        sha256 = "1gggz1cp8wbq45r4fqzpxsw57dcdynn4nsb1cp8bvqylx7p9dk82";
+        url = "https://elpa.gnu.org/devel/colorful-mode-1.2.6.0.20261016.2.tar";
+        sha256 = "0nhir7rs0shki8g34wgkd2pmvddakxycwjmw00xja814amv37mf0";
       };
       packageRequires = [
         cl-lib
@@ -1414,10 +1414,10 @@
     elpaBuild {
       pname = "company";
       ename = "company";
-      version = "1.1.0.0.20260721.0";
+      version = "1.1.0.0.20261021.23";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/company-1.1.0.0.20260721.0.tar";
-        sha256 = "0zidihc9vrv7nb5pfciik8xvlg5j6gg7kdmvlcwcmwq79r1vcy83";
+        url = "https://elpa.gnu.org/devel/company-1.1.0.0.20261021.23.tar";
+        sha256 = "19fgmrqgklmjlykn18z48dxss1dsry15lzn4ymbgi6vr0gkqa5dy";
       };
       packageRequires = [ posframe ];
       meta = {
@@ -1509,10 +1509,10 @@
     elpaBuild {
       pname = "compat";
       ename = "compat";
-      version = "31.0.0.2.0.20260909.7";
+      version = "31.1.0.0.0.20260913.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/compat-31.0.0.2.0.20260909.7.tar";
-        sha256 = "19hb51wrkg3v49kd46h2xgcs12zajq0qyjp2pj341r68z11gwhjl";
+        url = "https://elpa.gnu.org/devel/compat-31.1.0.0.0.20260913.0.tar";
+        sha256 = "0lw9cmyj6s2y6h841s2pxvz2590rikmgazzibg9sbvqclmwf8hqp";
       };
       packageRequires = [ ];
       meta = {
@@ -1530,10 +1530,10 @@
     elpaBuild {
       pname = "cond-star";
       ename = "cond-star";
-      version = "1.0.0.20260523.114724";
+      version = "1.0.0.20260923.26";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/cond-star-1.0.0.20260523.114724.tar";
-        sha256 = "15gp54pkm50dq9141fknq4gy8ya6wrbr0nyzqax15rxz57gsf6cs";
+        url = "https://elpa.gnu.org/devel/cond-star-1.0.0.20260923.26.tar";
+        sha256 = "1mfd1nk3d5w3r2lv8kkcfaaqfngx5b7h0x2p9pn694179n3valvm";
       };
       packageRequires = [ ];
       meta = {
@@ -1573,10 +1573,10 @@
     elpaBuild {
       pname = "consult";
       ename = "consult";
-      version = "3.8.0.20260910.16";
+      version = "3.10.0.20261004.2";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/consult-3.8.0.20260910.16.tar";
-        sha256 = "0w6zaprkqkp4vmkr6wcysd63ykqigyalcls2jrap5n42diidx01y";
+        url = "https://elpa.gnu.org/devel/consult-3.10.0.20261004.2.tar";
+        sha256 = "1989la5hdgsgaizkbm84qr2mml846a8w86j9fv08c62v7m6bwmgj";
       };
       packageRequires = [ compat ];
       meta = {
@@ -1596,10 +1596,10 @@
     elpaBuild {
       pname = "consult-denote";
       ename = "consult-denote";
-      version = "0.5.1.0.20260704.0";
+      version = "0.5.1.0.20261016.2";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/consult-denote-0.5.1.0.20260704.0.tar";
-        sha256 = "0bfy6gzznxg356s1nqrv5ma26rlb9njf12dbkma6glpr8l7gpavv";
+        url = "https://elpa.gnu.org/devel/consult-denote-0.5.1.0.20261016.2.tar";
+        sha256 = "01257m8y6pbrm1hzpsndl89scxla60q01wg2czkpk9wz7yqzac1y";
       };
       packageRequires = [
         consult
@@ -1686,10 +1686,10 @@
     elpaBuild {
       pname = "corfu";
       ename = "corfu";
-      version = "2.15.0.20260905.2";
+      version = "2.16.0.20261014.2";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/corfu-2.15.0.20260905.2.tar";
-        sha256 = "1jm2la1i7mrqnzqwrl1748vgvh311zn0cwjg893yhcs9z32nvmy5";
+        url = "https://elpa.gnu.org/devel/corfu-2.16.0.20261014.2.tar";
+        sha256 = "07jhs6wpjbr0wlsirkwks8vv8q1q3vbdr8jlw6fbcn06ddsam3rb";
       };
       packageRequires = [ compat ];
       meta = {
@@ -1708,10 +1708,10 @@
     elpaBuild {
       pname = "coterm";
       ename = "coterm";
-      version = "1.6.0.20221015.160420";
+      version = "1.6.0.20261013.8";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/coterm-1.6.0.20221015.160420.tar";
-        sha256 = "1633q3vrqhjfv4ipirirgkpmal5j1rfh6jxkq3sm3qwlg8lgak4s";
+        url = "https://elpa.gnu.org/devel/coterm-1.6.0.20261013.8.tar";
+        sha256 = "08hq7h32g9ckj4g475q8174247pxdsmgffkd95j0zzhqfzsg7r5w";
       };
       packageRequires = [ compat ];
       meta = {
@@ -1731,10 +1731,10 @@
     elpaBuild {
       pname = "counsel";
       ename = "counsel";
-      version = "0.15.1.0.20260214.101027";
+      version = "0.15.1.0.20260913.36";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/counsel-0.15.1.0.20260214.101027.tar";
-        sha256 = "18p8sdlnva98vfzz8zdb9yp647r47q7gxxh2w1hqjvaw4802hxjv";
+        url = "https://elpa.gnu.org/devel/counsel-0.15.1.0.20260913.36.tar";
+        sha256 = "1disqds0fjfcv1i4wj9qyr8p9cxcchdz20bnrlcqjswx2r2g1yln";
       };
       packageRequires = [
         ivy
@@ -1924,10 +1924,10 @@
     elpaBuild {
       pname = "cursory";
       ename = "cursory";
-      version = "1.2.0.0.20260701.4";
+      version = "1.2.0.0.20261016.5";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/cursory-1.2.0.0.20260701.4.tar";
-        sha256 = "0087hsy0qzzlhj7zsasmc6x41w6gnh21sb0in7zyahy2x0qrqwi4";
+        url = "https://elpa.gnu.org/devel/cursory-1.2.0.0.20261016.5.tar";
+        sha256 = "1jz53v9f2713p5gvbhzh1i42wvqbwcy6nn4qq93n0f820nwv0g0c";
       };
       packageRequires = [ ];
       meta = {
@@ -1988,10 +1988,10 @@
     elpaBuild {
       pname = "dape";
       ename = "dape";
-      version = "0.27.1.0.20260719.8";
+      version = "0.27.1.0.20260924.10";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/dape-0.27.1.0.20260719.8.tar";
-        sha256 = "08y9z6l5qirz812v0wz1y3fklsqj9b0476scl2ziq8mvjdkv37bq";
+        url = "https://elpa.gnu.org/devel/dape-0.27.1.0.20260924.10.tar";
+        sha256 = "16bx2nx3rmhaky4kw1cygm79f7rqwvkq891wrjiqpfdrdh80cr8g";
       };
       packageRequires = [ jsonrpc ];
       meta = {
@@ -2122,10 +2122,10 @@
     elpaBuild {
       pname = "denote";
       ename = "denote";
-      version = "4.2.3.0.20260909.27";
+      version = "4.2.3.0.20261021.183";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/denote-4.2.3.0.20260909.27.tar";
-        sha256 = "02axlax19wlcnhrj1k0dnr217ir3f99r4v53razrhknf0rfjygql";
+        url = "https://elpa.gnu.org/devel/denote-4.2.3.0.20261021.183.tar";
+        sha256 = "0xhhklp59kizvjkibpl09i34d30kliv2fk72mh6krj86ybxq9xd6";
       };
       packageRequires = [ ];
       meta = {
@@ -2144,10 +2144,10 @@
     elpaBuild {
       pname = "denote-journal";
       ename = "denote-journal";
-      version = "0.3.0.0.20260520.123338";
+      version = "0.3.0.0.20261016.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/denote-journal-0.3.0.0.20260520.123338.tar";
-        sha256 = "11ad50v3p81vrana2dbnqi7xm07aly4iv03rw5kxblynjcarsd1i";
+        url = "https://elpa.gnu.org/devel/denote-journal-0.3.0.0.20261016.1.tar";
+        sha256 = "0j2081fkvhnj2rnyr67p9cs1dl80rrm5rvzkjbidhv2f7gggha8j";
       };
       packageRequires = [ denote ];
       meta = {
@@ -2166,10 +2166,10 @@
     elpaBuild {
       pname = "denote-markdown";
       ename = "denote-markdown";
-      version = "0.3.0.0.20260520.123211";
+      version = "0.3.0.0.20261016.3";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/denote-markdown-0.3.0.0.20260520.123211.tar";
-        sha256 = "0bbf5cycmjl5p6cl81x5cjac98y97cr9jkwnrgi5sy5rgxqfpj8k";
+        url = "https://elpa.gnu.org/devel/denote-markdown-0.3.0.0.20261016.3.tar";
+        sha256 = "0plc8brks7y4m20vjsr3g30x45lkcs0yzrpgvqq930wb1b74429r";
       };
       packageRequires = [ denote ];
       meta = {
@@ -2210,10 +2210,10 @@
     elpaBuild {
       pname = "denote-org";
       ename = "denote-org";
-      version = "0.3.0.0.20260904.5";
+      version = "0.3.0.0.20261016.7";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/denote-org-0.3.0.0.20260904.5.tar";
-        sha256 = "0mfza1g4s1qdyd248d2pqf8nln880bhypi01iakz1n4qhcsi1v0n";
+        url = "https://elpa.gnu.org/devel/denote-org-0.3.0.0.20261016.7.tar";
+        sha256 = "1xmaylw2mg8rlgmnfd8qxp6bcww86cpa69rhp9sbanhi8b9bx6in";
       };
       packageRequires = [ denote ];
       meta = {
@@ -2276,10 +2276,10 @@
     elpaBuild {
       pname = "denote-sequence";
       ename = "denote-sequence";
-      version = "0.3.3.0.20260523.202058";
+      version = "0.3.3.0.20261016.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/denote-sequence-0.3.3.0.20260523.202058.tar";
-        sha256 = "1iyfm6y37waq2vfb210kdwkkrr8gv9l443b4wq768f1kj4bns2gg";
+        url = "https://elpa.gnu.org/devel/denote-sequence-0.3.3.0.20261016.1.tar";
+        sha256 = "1vh4h18y61d9l4v4f97mfk6ssq5xjqaapi9q47vgdhaq1hnrx2kj";
       };
       packageRequires = [ denote ];
       meta = {
@@ -2298,10 +2298,10 @@
     elpaBuild {
       pname = "denote-silo";
       ename = "denote-silo";
-      version = "0.3.2.0.20260705.4";
+      version = "0.3.2.0.20261016.5";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/denote-silo-0.3.2.0.20260705.4.tar";
-        sha256 = "08zgg8jll6kdmzqrzx2j0q0g35sk6sfbp6qxd687sc8p9n9bx4yg";
+        url = "https://elpa.gnu.org/devel/denote-silo-0.3.2.0.20261016.5.tar";
+        sha256 = "17z1f2fq3kpaj3y28xdjb0qlg29cqbjbllrzbd3q1qhgqwrl8smh";
       };
       packageRequires = [ denote ];
       meta = {
@@ -2434,10 +2434,10 @@
     elpaBuild {
       pname = "diff-hl";
       ename = "diff-hl";
-      version = "1.11.1.0.20260909.3";
+      version = "1.11.2.0.20261001.4";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/diff-hl-1.11.1.0.20260909.3.tar";
-        sha256 = "1y7nx4bwkap2jflk51aqkizvflnm7kl7b2gpspmvfmq95wrp2hwk";
+        url = "https://elpa.gnu.org/devel/diff-hl-1.11.2.0.20261001.4.tar";
+        sha256 = "0qs69irkl3jrlm9z24yc7r7v359xdw2x9kphspagiw0f60cfnybs";
       };
       packageRequires = [ cl-lib ];
       meta = {
@@ -2561,10 +2561,10 @@
     elpaBuild {
       pname = "dired-preview";
       ename = "dired-preview";
-      version = "0.6.1.0.20260610.0";
+      version = "0.7.0.0.20261016.3";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/dired-preview-0.6.1.0.20260610.0.tar";
-        sha256 = "061b09z60jjd8gggjln9nr5fb0r3rvip31mi8l7r9b1f49k8x730";
+        url = "https://elpa.gnu.org/devel/dired-preview-0.7.0.0.20261016.3.tar";
+        sha256 = "0jqpll1cibg4hvivp63178scfbdkia3kgl3ddm2rii1vr07vj3dc";
       };
       packageRequires = [ ];
       meta = {
@@ -2795,10 +2795,10 @@
     elpaBuild {
       pname = "doric-themes";
       ename = "doric-themes";
-      version = "1.3.0.0.20260904.0";
+      version = "1.3.0.0.20261024.22";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/doric-themes-1.3.0.0.20260904.0.tar";
-        sha256 = "0imfb8g35rq9q6973k1mj2m9jvxk7yq3mh0c17d3h8vywznfvgns";
+        url = "https://elpa.gnu.org/devel/doric-themes-1.3.0.0.20261024.22.tar";
+        sha256 = "0a8554lp2zw232l33vnsdzmwylv3zpvkrcw3hxq9qiv77gsx9lj0";
       };
       packageRequires = [ ];
       meta = {
@@ -2997,10 +2997,10 @@
     elpaBuild {
       pname = "eev";
       ename = "eev";
-      version = "20260903.0.20260910.3";
+      version = "20260903.0.20260921.4";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/eev-20260903.0.20260910.3.tar";
-        sha256 = "1xzqdgd1ni6dksxcpg8z5wlr1189ncc6q30ksdvl4ggxsff95smm";
+        url = "https://elpa.gnu.org/devel/eev-20260903.0.20260921.4.tar";
+        sha256 = "0bfriqqzyqwjm9wifybg9hmb7vk5s6kd68ffxynsnwg583vli5sd";
       };
       packageRequires = [ ];
       meta = {
@@ -3019,10 +3019,10 @@
     elpaBuild {
       pname = "ef-themes";
       ename = "ef-themes";
-      version = "2.2.1.0.20260814.0";
+      version = "2.2.1.0.20261016.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/ef-themes-2.2.1.0.20260814.0.tar";
-        sha256 = "055g6fci2afg9v6crc8sw1s3cx7c87dhy240z7286w1nzcn2m6wz";
+        url = "https://elpa.gnu.org/devel/ef-themes-2.2.1.0.20261016.1.tar";
+        sha256 = "0xhaard6sc31gr8b77p6k89vxp4xdm83zw9laig7r8rxc6d4dv4x";
       };
       packageRequires = [ modus-themes ];
       meta = {
@@ -3047,10 +3047,10 @@
     elpaBuild {
       pname = "eglot";
       ename = "eglot";
-      version = "1.24.0.20260912.20";
+      version = "1.24.0.20261013.24";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/eglot-1.24.0.20260912.20.tar";
-        sha256 = "03973sk18jmpj0lpwlfhad7avn04bdivjknapm260zi7bj9mpvhh";
+        url = "https://elpa.gnu.org/devel/eglot-1.24.0.20261013.24.tar";
+        sha256 = "079vhpss8527diyi8y01pr8lzfij4lkr5nxpb9y3a2qrhjpvv84p";
       };
       packageRequires = [
         eldoc
@@ -3221,10 +3221,10 @@
     elpaBuild {
       pname = "ellama";
       ename = "ellama";
-      version = "1.32.1.0.20260812.1";
+      version = "1.33.1.0.20261007.8";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/ellama-1.32.1.0.20260812.1.tar";
-        sha256 = "1k5y4ljkd4plfyji4a0rihzr7yf6zwdmnln2gjpykr3slq4cm87l";
+        url = "https://elpa.gnu.org/devel/ellama-1.33.1.0.20261007.8.tar";
+        sha256 = "1vnjflsjlwmbnmxiqf9y6kdmn49dzjp0rg7y893lh1myglscsvxq";
       };
       packageRequires = [
         compat
@@ -3290,10 +3290,10 @@
     elpaBuild {
       pname = "emacs-lisp-intro-nl";
       ename = "emacs-lisp-intro-nl";
-      version = "0.0.20260909.47";
+      version = "0.0.20261006.52";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/emacs-lisp-intro-nl-0.0.20260909.47.tar";
-        sha256 = "0cydapq7bfssbfk6ii5ls8v136hj3hdwmlajccb8r3sb2981q09w";
+        url = "https://elpa.gnu.org/devel/emacs-lisp-intro-nl-0.0.20261006.52.tar";
+        sha256 = "055jqbiz8q2kd4l6rqyzgk5wvrs7578naq73ni7f01964v1j3bya";
       };
       packageRequires = [ ];
       meta = {
@@ -3489,10 +3489,10 @@
     elpaBuild {
       pname = "erc";
       ename = "erc";
-      version = "5.7snapshot0.20260821.27";
+      version = "5.7snapshot0.20261002.28";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/erc-5.7snapshot0.20260821.27.tar";
-        sha256 = "15v751rvawzvmkj89acqy33bzjf91b0dnxi4s5r4gmdqads99vv3";
+        url = "https://elpa.gnu.org/devel/erc-5.7snapshot0.20261002.28.tar";
+        sha256 = "1n5vg22hw6x61dzqz725fp16pr1bbby993scln9kapxq7vih3pv4";
       };
       packageRequires = [ compat ];
       meta = {
@@ -3536,10 +3536,10 @@
     elpaBuild {
       pname = "ess";
       ename = "ess";
-      version = "26.5.0.0.20260908.5";
+      version = "26.5.0.0.20260928.8";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/ess-26.5.0.0.20260908.5.tar";
-        sha256 = "08yqhlxwlilnyvjwad58i19jxwf6i4n6qqxmz1dr2770w7mjxc3k";
+        url = "https://elpa.gnu.org/devel/ess-26.5.0.0.20260928.8.tar";
+        sha256 = "11ra8rca40yhwbn662m1k4ajyg13hpdf439i31lqhjyd8l8mjpqz";
       };
       packageRequires = [ ];
       meta = {
@@ -3698,10 +3698,10 @@
     elpaBuild {
       pname = "ffs";
       ename = "ffs";
-      version = "0.2.3snapshot0.20260522.1";
+      version = "0.2.3.0.20260922.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/ffs-0.2.3snapshot0.20260522.1.tar";
-        sha256 = "1csx6sxdi4aa68ajjbgfymb1y2l3n6w1ig566n1lhxkpn2mh5xji";
+        url = "https://elpa.gnu.org/devel/ffs-0.2.3.0.20260922.0.tar";
+        sha256 = "08jkgl6aparw2ad46rbzd7y1kgp2vlkmxk8gvbxjbnycw3n2lqfp";
       };
       packageRequires = [ ];
       meta = {
@@ -3807,10 +3807,10 @@
     elpaBuild {
       pname = "flymake";
       ename = "flymake";
-      version = "1.4.7.0.20260912.3";
+      version = "1.4.7.0.20261010.11";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/flymake-1.4.7.0.20260912.3.tar";
-        sha256 = "1l75sh68cqinmjfn1g1415r8avw5dxk6lla6dxpyqb9lixpbkna0";
+        url = "https://elpa.gnu.org/devel/flymake-1.4.7.0.20261010.11.tar";
+        sha256 = "124rh1yfi0d36xdxyyjhjwvr0i8h7ny283bzmx95wn68hgq5613x";
       };
       packageRequires = [
         eldoc
@@ -3916,10 +3916,10 @@
     elpaBuild {
       pname = "fontaine";
       ename = "fontaine";
-      version = "3.1.0.0.20260629.0";
+      version = "3.1.0.0.20261016.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/fontaine-3.1.0.0.20260629.0.tar";
-        sha256 = "1d4jf8y02xp09c9gwa0rnp5c941rzpkpf9npk9zs07c6k1612j34";
+        url = "https://elpa.gnu.org/devel/fontaine-3.1.0.0.20261016.1.tar";
+        sha256 = "0l12808ydv7smnvznwzyq299b1afh0mqsgvn683q1f2zkscn1skd";
       };
       packageRequires = [ ];
       meta = {
@@ -4049,10 +4049,10 @@
     elpaBuild {
       pname = "futur";
       ename = "futur";
-      version = "2.0.0.20260822.4";
+      version = "2.1.0.20261016.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/futur-2.0.0.20260822.4.tar";
-        sha256 = "1v1gamlig0flcj7chya18nv3vy9iyrph8gr53l6l5i5sf78xdi6h";
+        url = "https://elpa.gnu.org/devel/futur-2.1.0.20261016.0.tar";
+        sha256 = "006jpwbhb4rx4skxiacd0hvrn02n7hl82vc8s3i869bhrq75h17g";
       };
       packageRequires = [ ];
       meta = {
@@ -4244,10 +4244,10 @@
     elpaBuild {
       pname = "gnosis";
       ename = "gnosis";
-      version = "0.10.6.0.20260707.26";
+      version = "0.13.0.0.20260927.22";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/gnosis-0.10.6.0.20260707.26.tar";
-        sha256 = "1s3mf539ri3d7rq0b9w6f6kla2ybkxrzwkqzq2mi92vzvypjmbv0";
+        url = "https://elpa.gnu.org/devel/gnosis-0.13.0.0.20260927.22.tar";
+        sha256 = "0s1b768zl999c3pfcvw6q89mj5wbwpbnqrw9g8dpg67kyg6ndin2";
       };
       packageRequires = [
         compat
@@ -4455,10 +4455,10 @@
     elpaBuild {
       pname = "greader";
       ename = "greader";
-      version = "0.19.5.0.20260627.0";
+      version = "0.19.6.0.20261009.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/greader-0.19.5.0.20260627.0.tar";
-        sha256 = "1c37viwmwvhha7hra6zraim58yy3mf68ds738xky448ddbimrvl0";
+        url = "https://elpa.gnu.org/devel/greader-0.19.6.0.20261009.0.tar";
+        sha256 = "0afw2h2717wabfk0md6b86dr84pli23qqagnyvqsmxzdfqzjfri1";
       };
       packageRequires = [
         compat
@@ -4717,10 +4717,10 @@
     elpaBuild {
       pname = "hyperbole";
       ename = "hyperbole";
-      version = "9.1.0.0.20260912.59";
+      version = "9.3.1.0.20261022.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/hyperbole-9.1.0.0.20260912.59.tar";
-        sha256 = "19jsr9n2ybxzd0mnh3irvfh1zfl8winsb1vywn6qmhk5kzy8dqvf";
+        url = "https://elpa.gnu.org/devel/hyperbole-9.3.1.0.20261022.1.tar";
+        sha256 = "1kyan2p3623p0rprsh2yia2b6v8hqdvlzk3ycvzw0lm4ak7p6brb";
       };
       packageRequires = [ ];
       meta = {
@@ -4857,6 +4857,27 @@
       };
     }
   ) { };
+  isbn = callPackage (
+    {
+      elpaBuild,
+      fetchurl,
+      lib,
+    }:
+    elpaBuild {
+      pname = "isbn";
+      ename = "isbn";
+      version = "0.2.0.0.20261019.1";
+      src = fetchurl {
+        url = "https://elpa.gnu.org/devel/isbn-0.2.0.0.20261019.1.tar";
+        sha256 = "0vr4abzxk8h4fdxj8k38ik87xg85n0jn4canbxksm8y52p2mv4lh";
+      };
+      packageRequires = [ ];
+      meta = {
+        homepage = "https://elpa.gnu.org/devel/isbn.html";
+        license = lib.licenses.free;
+      };
+    }
+  ) { };
   isearch-mb = callPackage (
     {
       elpaBuild,
@@ -4929,10 +4950,10 @@
     elpaBuild {
       pname = "ivy";
       ename = "ivy";
-      version = "0.15.1.0.20260413.210444";
+      version = "0.15.1.0.20260913.42";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/ivy-0.15.1.0.20260413.210444.tar";
-        sha256 = "1840hsmdaqh4p5l4fbdb9gj95xaga8439zmp39adbvy6xkkqqbl4";
+        url = "https://elpa.gnu.org/devel/ivy-0.15.1.0.20260913.42.tar";
+        sha256 = "164mkpw9yjsqh5b2h9p1accvp6g3csxxvr5jc6c2s2qhzfqi3bar";
       };
       packageRequires = [ ];
       meta = {
@@ -5136,10 +5157,10 @@
     elpaBuild {
       pname = "jinx";
       ename = "jinx";
-      version = "2.10.0.20260813.1";
+      version = "2.11.0.20260926.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/jinx-2.10.0.20260813.1.tar";
-        sha256 = "1yxnfs8q4nn9cx06hzyhrccdzd3mlicrnsfgrs8wfcsqpd0fzqz6";
+        url = "https://elpa.gnu.org/devel/jinx-2.11.0.20260926.0.tar";
+        sha256 = "1xw84jh51z9y6aw28y9w2fvdrw9dq3373fq4n2jhzn5lynb0awd9";
       };
       packageRequires = [ compat ];
       meta = {
@@ -5222,10 +5243,10 @@
     elpaBuild {
       pname = "jsonrpc";
       ename = "jsonrpc";
-      version = "1.0.29.0.20260623.0";
+      version = "1.0.29.0.20261014.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/jsonrpc-1.0.29.0.20260623.0.tar";
-        sha256 = "08l1xicms32yagpv20yi0b626nkyc5xwaljq4fda7ygndkhlm5a2";
+        url = "https://elpa.gnu.org/devel/jsonrpc-1.0.29.0.20261014.1.tar";
+        sha256 = "158zrqdl34cfqkn5w5hi8gg0kpxjhrp6aq3l897ji6qs0hvjx41q";
       };
       packageRequires = [ ];
       meta = {
@@ -5264,10 +5285,10 @@
     elpaBuild {
       pname = "keymap-popup";
       ename = "keymap-popup";
-      version = "0.4.3.0.20260904.4";
+      version = "0.4.5.0.20261005.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/keymap-popup-0.4.3.0.20260904.4.tar";
-        sha256 = "18cgikxkg8s3w27hkcvblvfaxmbwjkx7rc81qngambl3ipgsay91";
+        url = "https://elpa.gnu.org/devel/keymap-popup-0.4.5.0.20261005.0.tar";
+        sha256 = "05zngv02nsymxvxnc14vhfdqrq0in25qfjws6kyb5x97dklyv4sn";
       };
       packageRequires = [ ];
       meta = {
@@ -5394,10 +5415,10 @@
     elpaBuild {
       pname = "latex-table-wizard";
       ename = "latex-table-wizard";
-      version = "1.6.0.0.20260503.212802";
+      version = "1.6.2.0.20261007.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/latex-table-wizard-1.6.0.0.20260503.212802.tar";
-        sha256 = "0gsqgykvfg27c9gs83rjg8aaxm44a06r5d8ify7s7wcxpasdys1p";
+        url = "https://elpa.gnu.org/devel/latex-table-wizard-1.6.2.0.20261007.0.tar";
+        sha256 = "13hccypjzl0xzmnapqran8g5489y2nj2sgy4mzzjgh77x5gp50n5";
       };
       packageRequires = [
         auctex
@@ -5533,10 +5554,10 @@
     elpaBuild {
       pname = "lin";
       ename = "lin";
-      version = "2.0.0.0.20260424.102712";
+      version = "2.0.0.0.20261016.9";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/lin-2.0.0.0.20260424.102712.tar";
-        sha256 = "11l840kmy06f59n1p2cac59fmdwqmwqyn1d7sx10k4xfx2i8f3pp";
+        url = "https://elpa.gnu.org/devel/lin-2.0.0.0.20261016.9.tar";
+        sha256 = "0r5bvlf9msr346gx9zmvs5kd9ywlcp485rxbikx989n1p2w2y4x6";
       };
       packageRequires = [ ];
       meta = {
@@ -5556,10 +5577,10 @@
     elpaBuild {
       pname = "lisp-ts-mode";
       ename = "lisp-ts-mode";
-      version = "0.3.4.0.20260830.2";
+      version = "0.4.0.0.20261015.9";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/lisp-ts-mode-0.3.4.0.20260830.2.tar";
-        sha256 = "157zhr5d3d7bxkxv0i32l1id6bywz8x2l8yfmvs5n67mbqkmsr10";
+        url = "https://elpa.gnu.org/devel/lisp-ts-mode-0.4.0.0.20261015.9.tar";
+        sha256 = "11vkn2cqy8a57v33sixc7wshj3sxnpacrjz5rph6wcnjfdmj1aia";
       };
       packageRequires = [
         compat
@@ -5635,10 +5656,10 @@
     elpaBuild {
       pname = "llm";
       ename = "llm";
-      version = "0.32.1.0.20260906.1";
+      version = "0.34.0.0.20261015.3";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/llm-0.32.1.0.20260906.1.tar";
-        sha256 = "0jhmyfd9ww6w4251qmr2rfwfbz6la0ja068d9i4a8sv8nafa35z6";
+        url = "https://elpa.gnu.org/devel/llm-0.34.0.0.20261015.3.tar";
+        sha256 = "1p6v4fxx55asp67rb97mcgw6b5rcjwlixqfcgdwkld4svv841m2v";
       };
       packageRequires = [
         compat
@@ -5768,10 +5789,10 @@
     elpaBuild {
       pname = "logos";
       ename = "logos";
-      version = "1.2.0.0.20260424.102714";
+      version = "1.2.0.0.20261016.9";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/logos-1.2.0.0.20260424.102714.tar";
-        sha256 = "0wk6b064sl8kjnqn6ihcxaps6m7cpr4h78np3ls4w4018na90rmi";
+        url = "https://elpa.gnu.org/devel/logos-1.2.0.0.20261016.9.tar";
+        sha256 = "11d2hdsh3rf3vl3yg4995df9cn0hzpjdf61npjicl86c42bxi8hv";
       };
       packageRequires = [ ];
       meta = {
@@ -5875,10 +5896,10 @@
     elpaBuild {
       pname = "marginalia";
       ename = "marginalia";
-      version = "2.12.0.20260907.2";
+      version = "2.13.0.20261010.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/marginalia-2.12.0.20260907.2.tar";
-        sha256 = "1qrv729saqg7yj4s3w0aaxa49phmmaz937f1c288lij0j8gydpxc";
+        url = "https://elpa.gnu.org/devel/marginalia-2.13.0.20261010.1.tar";
+        sha256 = "1snwdjk5iai8p6bzd9dihy62ahxrmwfmdd4mxsmksl97b2y3gx61";
       };
       packageRequires = [ compat ];
       meta = {
@@ -5981,10 +6002,10 @@
     elpaBuild {
       pname = "matlab-mode";
       ename = "matlab-mode";
-      version = "8.2.0.0.20260428.134050";
+      version = "8.2.2.0.20260921.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/matlab-mode-8.2.0.0.20260428.134050.tar";
-        sha256 = "0caab8wxwn55zk6cd20qm20z2nkwff8a1y3jrwfd41i1kx18mcg4";
+        url = "https://elpa.gnu.org/devel/matlab-mode-8.2.2.0.20260921.0.tar";
+        sha256 = "077vzys9ny80dy8q96n8c321kb49102vcryhxvyimj6kbk84kk2j";
       };
       packageRequires = [ ];
       meta = {
@@ -6002,10 +6023,10 @@
     elpaBuild {
       pname = "mct";
       ename = "mct";
-      version = "1.1.1.0.20260903.2";
+      version = "1.1.1.0.20261016.3";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/mct-1.1.1.0.20260903.2.tar";
-        sha256 = "007mcb7b44c3qjyy002q5j5k2q6yy86rd657w60zcljfmr6mvl3l";
+        url = "https://elpa.gnu.org/devel/mct-1.1.1.0.20261016.3.tar";
+        sha256 = "1bszxxpsngjysh1q5yf808lps29cd25d9zp5k4azyxv8aryxmlb0";
       };
       packageRequires = [ ];
       meta = {
@@ -6200,10 +6221,10 @@
     elpaBuild {
       pname = "minuet";
       ename = "minuet";
-      version = "0.10.0.0.20260825.1";
+      version = "0.10.0.0.20261009.4";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/minuet-0.10.0.0.20260825.1.tar";
-        sha256 = "1h6fnnbb5ixjxi4bmd5aykcc15svjqqpsc5i34r5z2d03ni33xg0";
+        url = "https://elpa.gnu.org/devel/minuet-0.10.0.0.20261009.4.tar";
+        sha256 = "1gll3gc0zk1lrxl0sfg0adi8i4kwv01jnmi4avi53dfvgr6xzb03";
       };
       packageRequires = [
         dash
@@ -6267,10 +6288,10 @@
     elpaBuild {
       pname = "modus-themes";
       ename = "modus-themes";
-      version = "5.3.0.0.20260911.55";
+      version = "5.3.0.0.20261017.71";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/modus-themes-5.3.0.0.20260911.55.tar";
-        sha256 = "1pyacpnrx6q0z84r65gs0739y7hvn41zb7a9lkl2a7m2nqshbkhy";
+        url = "https://elpa.gnu.org/devel/modus-themes-5.3.0.0.20261017.71.tar";
+        sha256 = "066v8vmh0lbq8c8z9mpm9dc8yzby7hwb462lm388cizk3fwz6dzy";
       };
       packageRequires = [ ];
       meta = {
@@ -6288,10 +6309,10 @@
     elpaBuild {
       pname = "mpdired";
       ename = "mpdired";
-      version = "4pre0.20250502.1";
+      version = "4.0.20260915.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/mpdired-4pre0.20250502.1.tar";
-        sha256 = "1hrp0q5dql57hd40q838vbdrlbbyd1g7kfvf5w3zvhziq0dj61gx";
+        url = "https://elpa.gnu.org/devel/mpdired-4.0.20260915.0.tar";
+        sha256 = "0lba34sla3x68zz40gxr1mkp74aslmsl6gmljbhlq3jy4sadgnpp";
       };
       packageRequires = [ ];
       meta = {
@@ -6546,10 +6567,10 @@
     elpaBuild {
       pname = "nhexl-mode";
       ename = "nhexl-mode";
-      version = "1.5.0.20221215.152407";
+      version = "1.6.0.20261009.2";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/nhexl-mode-1.5.0.20221215.152407.tar";
-        sha256 = "0bdw6lycm1hclz3qzckcpnssrd4i52051dzbs87f9sv6f6v31373";
+        url = "https://elpa.gnu.org/devel/nhexl-mode-1.6.0.20261009.2.tar";
+        sha256 = "0i60ggwydva2laxlblvj1zwaz8b0dh5jwjssypjaxwpq144vkh2j";
       };
       packageRequires = [ ];
       meta = {
@@ -6609,10 +6630,10 @@
     elpaBuild {
       pname = "notmuch-indicator";
       ename = "notmuch-indicator";
-      version = "1.3.0.0.20260424.102728";
+      version = "1.3.0.0.20261016.4";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/notmuch-indicator-1.3.0.0.20260424.102728.tar";
-        sha256 = "0iz3rzzb4rq7j5dwvyrdfyn2j1hag882204bc7fdldglwinic5zx";
+        url = "https://elpa.gnu.org/devel/notmuch-indicator-1.3.0.0.20261016.4.tar";
+        sha256 = "0nk8ra2yzd02lja23skbni3lny5d3np07yf965l665m9w064kiz7";
       };
       packageRequires = [ ];
       meta = {
@@ -6801,10 +6822,10 @@
     elpaBuild {
       pname = "orderless";
       ename = "orderless";
-      version = "1.7.0.20260909.7";
+      version = "1.8.0.20261013.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/orderless-1.7.0.20260909.7.tar";
-        sha256 = "15bmkp75nxdcd2qbji25lad1h2ljqzzp67wadw4788c4qwcxh4s3";
+        url = "https://elpa.gnu.org/devel/orderless-1.8.0.20261013.1.tar";
+        sha256 = "1h734q76khv8lnq3sra0q7mvswr488hxz8my2cs6js1kzyyhmi1j";
       };
       packageRequires = [ compat ];
       meta = {
@@ -6815,6 +6836,7 @@
   ) { };
   org = callPackage (
     {
+      compat,
       elpaBuild,
       fetchurl,
       lib,
@@ -6822,12 +6844,12 @@
     elpaBuild {
       pname = "org";
       ename = "org";
-      version = "10.0pre0.20260912.549";
+      version = "10.0pre0.20261021.949";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/org-10.0pre0.20260912.549.tar";
-        sha256 = "0qr1b7argyzmfvn0ah3a6i91gxnhby3qxnwakghfv43kjwlvr4js";
+        url = "https://elpa.gnu.org/devel/org-10.0pre0.20261021.949.tar";
+        sha256 = "1d9zar93kvvij7fz7c9hsyhs6x9wi7agc6bfdkqpldva0n08qphx";
       };
-      packageRequires = [ ];
+      packageRequires = [ compat ];
       meta = {
         homepage = "https://elpa.gnu.org/devel/org.html";
         license = lib.licenses.free;
@@ -6844,10 +6866,10 @@
     elpaBuild {
       pname = "org-contacts";
       ename = "org-contacts";
-      version = "1.3.0.20260905.13";
+      version = "1.3.0.20260924.20";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/org-contacts-1.3.0.20260905.13.tar";
-        sha256 = "1wy1q9838kb31axyqsv1lwvkjlxsdlqamjw6s2igkh1i8gx4i57r";
+        url = "https://elpa.gnu.org/devel/org-contacts-1.3.0.20260924.20.tar";
+        sha256 = "0pgvsjic0yspya7y49qh9b11lsc6jaxni9ibjszd1lv4hffjbabd";
       };
       packageRequires = [ org ];
       meta = {
@@ -6993,10 +7015,10 @@
     elpaBuild {
       pname = "org-notify";
       ename = "org-notify";
-      version = "0.1.2.0.20251219.195448";
+      version = "0.1.4.0.20261012.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/org-notify-0.1.2.0.20251219.195448.tar";
-        sha256 = "0mxbqyc55506rhyqpv6phmms55c17axr10iqi7yzzl47vv4r5mzs";
+        url = "https://elpa.gnu.org/devel/org-notify-0.1.4.0.20261012.0.tar";
+        sha256 = "0d087bcb667g3xyf65ivcyiz2k056f951vg43rs4n4y7scg427hq";
       };
       packageRequires = [ ];
       meta = {
@@ -7426,10 +7448,10 @@
     elpaBuild {
       pname = "phps-mode";
       ename = "phps-mode";
-      version = "0.4.52.0.20260817.2";
+      version = "0.4.53.0.20260928.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/phps-mode-0.4.52.0.20260817.2.tar";
-        sha256 = "00rsi6pmqm0k11ly6ymkqxxnsxl3ybp45d2v7f8wrp9b9rgrdarm";
+        url = "https://elpa.gnu.org/devel/phps-mode-0.4.53.0.20260928.0.tar";
+        sha256 = "0hsy1gg55v3bzdirby5c7jgmc69lb8s6bqld4ygfjji41lhqgna5";
       };
       packageRequires = [ ];
       meta = {
@@ -7681,10 +7703,10 @@
     elpaBuild {
       pname = "posframe";
       ename = "posframe";
-      version = "1.5.2.0.20260908.6";
+      version = "1.5.4.0.20261021.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/posframe-1.5.2.0.20260908.6.tar";
-        sha256 = "001pqajgzckg8rk97s1n37k1lifd7pd3452jziy1l0dmxxj0awzs";
+        url = "https://elpa.gnu.org/devel/posframe-1.5.4.0.20261021.0.tar";
+        sha256 = "0wpkrk3pmj2kz3k09zb7bkaj4l47s85mz8vmjvrfv4mrgqq0izs5";
       };
       packageRequires = [ ];
       meta = {
@@ -7852,10 +7874,10 @@
     elpaBuild {
       pname = "pulsar";
       ename = "pulsar";
-      version = "1.4.1.0.20260904.7";
+      version = "1.4.1.0.20261016.8";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/pulsar-1.4.1.0.20260904.7.tar";
-        sha256 = "1sgdknjqkn8g4dk88dh74zdc36h227y5vgafi3jjwzyfr5i7h7ig";
+        url = "https://elpa.gnu.org/devel/pulsar-1.4.1.0.20261016.8.tar";
+        sha256 = "1i4ahfr5rj7mkmyrb4i81jb6z1vk3i49c45cfhyys9a6szq1ydw3";
       };
       packageRequires = [ ];
       meta = {
@@ -7922,10 +7944,10 @@
     elpaBuild {
       pname = "python";
       ename = "python";
-      version = "0.30.0.20260724.47";
+      version = "0.30.0.20260928.55";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/python-0.30.0.20260724.47.tar";
-        sha256 = "1jxvsq7fgz21xi5cy5cp10srknk8ivvg8xagi5pi2gii0glc1rf2";
+        url = "https://elpa.gnu.org/devel/python-0.30.0.20260928.55.tar";
+        sha256 = "1d3g8ml6gkbrigif15lbdaxkrlgrl4fd6hk8wfjcylb0jfh9h244";
       };
       packageRequires = [ compat ];
       meta = {
@@ -7943,10 +7965,10 @@
     elpaBuild {
       pname = "qrencode";
       ename = "qrencode";
-      version = "1.5beta4.0.20260906.0";
+      version = "1.6.0.20261007.2";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/qrencode-1.5beta4.0.20260906.0.tar";
-        sha256 = "0j2439ixyvv10lzzb84k428xn920k84alz41wsd0h515013s6lgs";
+        url = "https://elpa.gnu.org/devel/qrencode-1.6.0.20261007.2.tar";
+        sha256 = "0agql2smk4abnvyyz20nmb5nfbd9776y6cnsyxyzwx0pvhf4hs19";
       };
       packageRequires = [ ];
       meta = {
@@ -7998,6 +8020,27 @@
       };
     }
   ) { };
+  r-ts-mode = callPackage (
+    {
+      elpaBuild,
+      fetchurl,
+      lib,
+    }:
+    elpaBuild {
+      pname = "r-ts-mode";
+      ename = "r-ts-mode";
+      version = "1.2.0.0.20260915.0";
+      src = fetchurl {
+        url = "https://elpa.gnu.org/devel/r-ts-mode-1.2.0.0.20260915.0.tar";
+        sha256 = "09qsnk6pdfifa6jdvik4hqx3zqmvqzi9s5g81lpzjzqk18jznhfk";
+      };
+      packageRequires = [ ];
+      meta = {
+        homepage = "https://elpa.gnu.org/devel/r-ts-mode.html";
+        license = lib.licenses.free;
+      };
+    }
+  ) { };
   rainbow-mode = callPackage (
     {
       elpaBuild,
@@ -8657,10 +8700,10 @@
     elpaBuild {
       pname = "sendai-theme";
       ename = "sendai-theme";
-      version = "0.1.1snapshot0.20260701.2";
+      version = "0.1.1snapshot0.20261003.4";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/sendai-theme-0.1.1snapshot0.20260701.2.tar";
-        sha256 = "08xpcxs280mbipllcjl06hmrxmpdzrwkfzcrvq6n9k2dv62x1cki";
+        url = "https://elpa.gnu.org/devel/sendai-theme-0.1.1snapshot0.20261003.4.tar";
+        sha256 = "0xw2gpbli5c5ny71w98yif66gz316fsagmmjpggigm4znkmkn3w0";
       };
       packageRequires = [ ];
       meta = {
@@ -8825,10 +8868,10 @@
     elpaBuild {
       pname = "show-font";
       ename = "show-font";
-      version = "1.0.0.0.20260424.102736";
+      version = "1.0.0.0.20261016.3";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/show-font-1.0.0.0.20260424.102736.tar";
-        sha256 = "06kf0hivajpb7g7ba3sc8nkaz1pny6j1imsr5jqf1nawfyb24qrd";
+        url = "https://elpa.gnu.org/devel/show-font-1.0.0.0.20261016.3.tar";
+        sha256 = "12si2y5pz3gmwppgylpfzbja7fik3cx41ysps5n4fpqkcxv1j4ab";
       };
       packageRequires = [ ];
       meta = {
@@ -8900,6 +8943,27 @@
       };
     }
   ) { };
+  slang-ts-mode = callPackage (
+    {
+      elpaBuild,
+      fetchurl,
+      lib,
+    }:
+    elpaBuild {
+      pname = "slang-ts-mode";
+      ename = "slang-ts-mode";
+      version = "0.1.0.20261019.3";
+      src = fetchurl {
+        url = "https://elpa.gnu.org/devel/slang-ts-mode-0.1.0.20261019.3.tar";
+        sha256 = "02iqp9syvxjip0cw7xmln8lqy494slg2sq885qzfpv57q5x2hvch";
+      };
+      packageRequires = [ ];
+      meta = {
+        homepage = "https://elpa.gnu.org/devel/slang-ts-mode.html";
+        license = lib.licenses.free;
+      };
+    }
+  ) { };
   slime-volleyball = callPackage (
     {
       cl-lib ? null,
@@ -9102,10 +9166,10 @@
     elpaBuild {
       pname = "spacious-padding";
       ename = "spacious-padding";
-      version = "0.8.0.0.20260724.4";
+      version = "0.9.1.0.20261019.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/spacious-padding-0.8.0.0.20260724.4.tar";
-        sha256 = "0jdg8vmkzzibn8y3vql6sf6m2s03d2nh3w6bln6a9i9mb15j6sza";
+        url = "https://elpa.gnu.org/devel/spacious-padding-0.9.1.0.20261019.1.tar";
+        sha256 = "1jap1qv5g7n5qa9w6cqs944i6gw49j1f0cgkj5vkxay5ihl1s5j3";
       };
       packageRequires = [ ];
       meta = {
@@ -9299,10 +9363,10 @@
     elpaBuild {
       pname = "standard-themes";
       ename = "standard-themes";
-      version = "3.0.2.0.20260424.102741";
+      version = "3.0.2.0.20261016.33";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/standard-themes-3.0.2.0.20260424.102741.tar";
-        sha256 = "1h3q71b4g89av2a9i1864mhkww75669051xs2qzp78aglqnm8dr6";
+        url = "https://elpa.gnu.org/devel/standard-themes-3.0.2.0.20261016.33.tar";
+        sha256 = "1cn8ppbvkkdfywq8q3h44k5kn1al7dxpdm3pdrbb64ysxk3y0qvi";
       };
       packageRequires = [ modus-themes ];
       meta = {
@@ -9341,10 +9405,10 @@
     elpaBuild {
       pname = "substitute";
       ename = "substitute";
-      version = "0.6.1.0.20260825.3";
+      version = "0.6.1.0.20261016.4";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/substitute-0.6.1.0.20260825.3.tar";
-        sha256 = "1j91c8sg9zqm0lzriv1i5n9msby1544flngd17r3isz4ph8079a7";
+        url = "https://elpa.gnu.org/devel/substitute-0.6.1.0.20261016.4.tar";
+        sha256 = "1vk1758mk71j7wwfs4z7v69xrikkvp7w135z3w8capd41621pmqh";
       };
       packageRequires = [ ];
       meta = {
@@ -9492,10 +9556,10 @@
     elpaBuild {
       pname = "sxhkdrc-mode";
       ename = "sxhkdrc-mode";
-      version = "1.2.0.0.20260424.102746";
+      version = "1.2.0.0.20261016.20";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/sxhkdrc-mode-1.2.0.0.20260424.102746.tar";
-        sha256 = "1cr31122688fl5cyslqzawinaca7df64hxzqvszalzv32gimzm15";
+        url = "https://elpa.gnu.org/devel/sxhkdrc-mode-1.2.0.0.20261016.20.tar";
+        sha256 = "18yy0iyj5lsrsyqki8v5s1wxdki29jj27y9fl7wvd43072ly18ia";
       };
       packageRequires = [ ];
       meta = {
@@ -9863,10 +9927,10 @@
     elpaBuild {
       pname = "tmr";
       ename = "tmr";
-      version = "1.4.0.0.20260823.2";
+      version = "1.4.0.0.20261016.3";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/tmr-1.4.0.0.20260823.2.tar";
-        sha256 = "1lywrq0v5lfadd7ygrf70vyb4p55xi9zsdc78qjhln8ljaf996f1";
+        url = "https://elpa.gnu.org/devel/tmr-1.4.0.0.20261016.3.tar";
+        sha256 = "1aa2m2kk3b87nngy7d11hniv8mrhvq55rpgxdd1383fsvcvapfp4";
       };
       packageRequires = [ ];
       meta = {
@@ -9952,10 +10016,10 @@
     elpaBuild {
       pname = "tramp";
       ename = "tramp";
-      version = "2.8.2.2.0.20260830.0";
+      version = "2.8.2.3.0.20260929.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/tramp-2.8.2.2.0.20260830.0.tar";
-        sha256 = "1nx5n6ywk5ly28vgwfdq9phbksvw3xhmr7n94k55m3km89f89pyr";
+        url = "https://elpa.gnu.org/devel/tramp-2.8.2.3.0.20260929.0.tar";
+        sha256 = "04jdd5avhf7ziffa0f14xpg4k9w49813j2hywq2f1lh2srb8ycm0";
       };
       packageRequires = [ ];
       meta = {
@@ -10062,10 +10126,10 @@
     elpaBuild {
       pname = "transient";
       ename = "transient";
-      version = "0.13.8.0.20260909.1";
+      version = "0.13.8.0.20261024.17";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/transient-0.13.8.0.20260909.1.tar";
-        sha256 = "12d0npxpnyhqr328a1a1kg8ccwkk34rk4gd2a9rsknid6f7hlb52";
+        url = "https://elpa.gnu.org/devel/transient-0.13.8.0.20261024.17.tar";
+        sha256 = "0mqgllqax4rvb7xrd4va5rfmhb8dwgfzpvf5vsfyjpfivl2hl58s";
       };
       packageRequires = [
         compat
@@ -10158,10 +10222,10 @@
     elpaBuild {
       pname = "triples";
       ename = "triples";
-      version = "0.6.2.0.20260328.11006";
+      version = "0.7.1.0.20261018.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/triples-0.6.2.0.20260328.11006.tar";
-        sha256 = "18pbwmycy4d36ry7w572d2d2jqac3yf93ap5j77v4gnh84iv6zap";
+        url = "https://elpa.gnu.org/devel/triples-0.7.1.0.20261018.0.tar";
+        sha256 = "1ahbl7va274bl66a1ci3p5j3ybydlmz7h07lmqiynh5322pp8i11";
       };
       packageRequires = [ seq ];
       meta = {
@@ -10213,6 +10277,27 @@
       };
     }
   ) { };
+  typewriter = callPackage (
+    {
+      elpaBuild,
+      fetchurl,
+      lib,
+    }:
+    elpaBuild {
+      pname = "typewriter";
+      ename = "typewriter";
+      version = "1.2.1.0.20261002.1";
+      src = fetchurl {
+        url = "https://elpa.gnu.org/devel/typewriter-1.2.1.0.20261002.1.tar";
+        sha256 = "0dh2vdglv7dxikd3ma3vv2883akh8jkajl5ylrmcllm9y0n25w1g";
+      };
+      packageRequires = [ ];
+      meta = {
+        homepage = "https://elpa.gnu.org/devel/typewriter.html";
+        license = lib.licenses.free;
+      };
+    }
+  ) { };
   ulisp-repl = callPackage (
     {
       elpaBuild,
@@ -10394,10 +10479,10 @@
     elpaBuild {
       pname = "use-package";
       ename = "use-package";
-      version = "2.4.6.0.20260912.42";
+      version = "2.4.6.0.20260924.48";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/use-package-2.4.6.0.20260912.42.tar";
-        sha256 = "19r77k9cbfp74zcdkx4is6qh4c4npwbsys5q4k1g8p7c7swdj7ap";
+        url = "https://elpa.gnu.org/devel/use-package-2.4.6.0.20260924.48.tar";
+        sha256 = "0ccfamqs15zwh1mw3y4p08v4hi8lfac2qqgf6dnmcslmnmrh3iny";
       };
       packageRequires = [ bind-key ];
       meta = {
@@ -10642,10 +10727,10 @@
     elpaBuild {
       pname = "verilog-mode";
       ename = "verilog-mode";
-      version = "2026.4.14.10117132.0.20260816.1";
+      version = "2026.8.31.185049335.0.20260929.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/verilog-mode-2026.4.14.10117132.0.20260816.1.tar";
-        sha256 = "0hh06k0aa9f47y4ril1c6yifwilqzi74pfw9hnkmqiyzwj3r7sx7";
+        url = "https://elpa.gnu.org/devel/verilog-mode-2026.8.31.185049335.0.20260929.1.tar";
+        sha256 = "1ys3y8l9vcmp90kim60zlgxlbvir2hz9yf92qj8afwqi9nx969b3";
       };
       packageRequires = [ ];
       meta = {
@@ -10664,10 +10749,10 @@
     elpaBuild {
       pname = "vertico";
       ename = "vertico";
-      version = "2.14.0.20260907.4";
+      version = "2.15.0.20261011.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/vertico-2.14.0.20260907.4.tar";
-        sha256 = "0303a89xngpggqdllsgxl2kp9avscck16nk57ffa8iy6m91rpfkk";
+        url = "https://elpa.gnu.org/devel/vertico-2.15.0.20261011.1.tar";
+        sha256 = "1xpiixqgam7mhil9hn6ih09b4dzl10484wrdxnlvcmgmc4hx7fm2";
       };
       packageRequires = [ compat ];
       meta = {
@@ -10902,10 +10987,10 @@
     elpaBuild {
       pname = "websocket";
       ename = "websocket";
-      version = "1.16.0.20260228.205745";
+      version = "1.16.0.20261017.6";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/websocket-1.16.0.20260228.205745.tar";
-        sha256 = "1dlrd4fz8ir1jcla195nx9phhsk25495f35gs28drq9p3002b7kl";
+        url = "https://elpa.gnu.org/devel/websocket-1.16.0.20261017.6.tar";
+        sha256 = "001kvkh1ji91r316wdymvwr8d97vp5r94cj4fsa7aj52dn4blayq";
       };
       packageRequires = [ cl-lib ];
       meta = {
@@ -10944,10 +11029,10 @@
     elpaBuild {
       pname = "window-commander";
       ename = "window-commander";
-      version = "3.0.2.0.20240314.125442";
+      version = "3.1.0.20261020.0";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/window-commander-3.0.2.0.20240314.125442.tar";
-        sha256 = "082fwi8basfddwvi5yjgvdbf0f7xh58kmbvshnpim143pyxzgi9q";
+        url = "https://elpa.gnu.org/devel/window-commander-3.1.0.20261020.0.tar";
+        sha256 = "16j677iv2zvrwmp8a4b88mib9l239v7clwq5nshwf2ykldl3lr1j";
       };
       packageRequires = [ ];
       meta = {
@@ -11251,10 +11336,10 @@
     elpaBuild {
       pname = "xref";
       ename = "xref";
-      version = "1.7.0.0.20260906.47";
+      version = "1.7.0.0.20260929.51";
       src = fetchurl {
-        url = "https://elpa.gnu.org/devel/xref-1.7.0.0.20260906.47.tar";
-        sha256 = "0kpnir8837rh3x1hlf2m6px9mp7b9b1w2xflqy4rcpqsny8ab3fq";
+        url = "https://elpa.gnu.org/devel/xref-1.7.0.0.20260929.51.tar";
+        sha256 = "02c091v133c0yzvs53356rzrksmdidkbhhs2s8wh1rb9yn25lwl4";
       };
       packageRequires = [ ];
       meta = {

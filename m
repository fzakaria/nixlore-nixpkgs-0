From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nongnuPackages: update on 2026-10-25 (from emacs-overlay)
Date: Sun, 25 Oct 2026 08:19:58 +0000
Message-ID: <578661.patch.7556e1a51e43@nixpkgs.nixlore.dev>
In-Reply-To: <578661@nixpkgs.nixlore.dev>
References: <578661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578661/commits/7556e1a51e437852830e9873d78da70cdb0ea1ca
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

emacs-overlay commit: 74043dca0d642ab46f01881ee53c7a905eff5ee2
---
 .../emacs/elisp-packages/nongnu-generated.nix | 215 +++++++++++-------
 1 file changed, 127 insertions(+), 88 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/nongnu-generated.nix b/pkgs/applications/editors/emacs/elisp-packages/nongnu-generated.nix
index fd5b6f2c2f2c..eb5ad6a503c9 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/nongnu-generated.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/nongnu-generated.nix
@@ -501,10 +501,10 @@
     elpaBuild {
       pname = "buttercup";
       ename = "buttercup";
-      version = "1.40";
+      version = "1.41";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/buttercup-1.40.tar";
-        sha256 = "09r1yp05m7p6906isz1x6dhc7mrxsdisxa19a8py73gqsm1ymf1c";
+        url = "https://elpa.nongnu.org/nongnu/buttercup-1.41.tar";
+        sha256 = "0jkc5n01505aykk036hjp8sc3rsn476xpkng7ysal71dws1axlhq";
       };
       packageRequires = [ ];
       meta = {
@@ -694,10 +694,10 @@
     elpaBuild {
       pname = "codex-ide";
       ename = "codex-ide";
-      version = "0.1.3";
+      version = "0.2.1";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/codex-ide-0.1.3.tar";
-        sha256 = "104lgsm224d25rmxi79rf6z7w47c0x3224gyyxmyib2zsd8cp01a";
+        url = "https://elpa.nongnu.org/nongnu/codex-ide-0.2.1.tar";
+        sha256 = "1y1qqak4srkmfyyxzbiknqz0qrypz4mb45s7393jpjlx05xnsskp";
       };
       packageRequires = [
         compat
@@ -763,10 +763,10 @@
     elpaBuild {
       pname = "cond-let";
       ename = "cond-let";
-      version = "1.1.4";
+      version = "1.1.5";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/cond-let-1.1.4.tar";
-        sha256 = "1ycb83llj94d78v80l14snsk5ih748cw4q68fsmxwdrx77jvr492";
+        url = "https://elpa.nongnu.org/nongnu/cond-let-1.1.5.tar";
+        sha256 = "1rljnnzj9c8kn1hg4l07b2k14w7n0k9lkmx3c0nw2zxkmbzyn4nb";
       };
       packageRequires = [ ];
       meta = {
@@ -836,10 +836,10 @@
     elpaBuild {
       pname = "crux";
       ename = "crux";
-      version = "0.5.0";
+      version = "0.6.1";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/crux-0.5.0.tar";
-        sha256 = "0cykjwwhl6r02fsyam4vnmlxiyq8b8qsgncb1hjnz4gj7mxc9gg4";
+        url = "https://elpa.nongnu.org/nongnu/crux-0.6.1.tar";
+        sha256 = "1hvrbp5b5f5qw502biqj4qzyq5b5hgaxis26lxnq1rjhdw8r1zd0";
       };
       packageRequires = [ ];
       meta = {
@@ -1242,10 +1242,10 @@
     elpaBuild {
       pname = "ebuild-mode";
       ename = "ebuild-mode";
-      version = "1.88";
+      version = "1.89";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/ebuild-mode-1.88.tar";
-        sha256 = "1qjixn4l1rkar7lzm7irv2ygwfjxzlp7h7sbdfsjgvwvxspa3072";
+        url = "https://elpa.nongnu.org/nongnu/ebuild-mode-1.89.tar";
+        sha256 = "104ah4x2q5fl6dc637bdcz3g7m9y1naqiv2jw64v44wh4mm7kc49";
       };
       packageRequires = [ ];
       meta = {
@@ -1401,10 +1401,10 @@
     elpaBuild {
       pname = "elfeed";
       ename = "elfeed";
-      version = "4.2.0";
+      version = "4.2.1";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/elfeed-4.2.0.tar";
-        sha256 = "1qk1f27cz3l2wxdpicc07f47h28dxnc0h42gpp7gv7xcwy35gmnw";
+        url = "https://elpa.nongnu.org/nongnu/elfeed-4.2.1.tar";
+        sha256 = "1aw0dvv9kfzr50yx8nlj2li60nwqgks1g5capmpzp55imbgs0yfd";
       };
       packageRequires = [ compat ];
       meta = {
@@ -1492,10 +1492,10 @@
     elpaBuild {
       pname = "emacsql";
       ename = "emacsql";
-      version = "4.4.1";
+      version = "4.4.2";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/emacsql-4.4.1.tar";
-        sha256 = "1gja15jyalzrlcs85ng98p6g7b0id4rayj4shwf7x1ic30sv12p3";
+        url = "https://elpa.nongnu.org/nongnu/emacsql-4.4.2.tar";
+        sha256 = "0h6w3rb4fy883rkbzjvgxpkmh8pvfx3ak1cgmfbrmqhqjzyn3w1n";
       };
       packageRequires = [ ];
       meta = {
@@ -1845,10 +1845,10 @@
     elpaBuild {
       pname = "evil-matchit";
       ename = "evil-matchit";
-      version = "4.1.0";
+      version = "5.0.0";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/evil-matchit-4.1.0.tar";
-        sha256 = "10wdnk5mwfzyn78qaaf0via30bs3nf2r6hq41ml6dq6xvmkfbp4a";
+        url = "https://elpa.nongnu.org/nongnu/evil-matchit-5.0.0.tar";
+        sha256 = "1shvd9s2nhf3lk2f32i9isb1xqq89f1kca6jww1f6xmz0zpf81qz";
       };
       packageRequires = [ ];
       meta = {
@@ -1962,10 +1962,10 @@
     elpaBuild {
       pname = "evil-visualstar";
       ename = "evil-visualstar";
-      version = "0.2.0";
+      version = "0.2.2";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/evil-visualstar-0.2.0.tar";
-        sha256 = "03liavxxpawvlgwdsihzz3z08yv227zjjqyll1cbmbk0678kbl7m";
+        url = "https://elpa.nongnu.org/nongnu/evil-visualstar-0.2.2.tar";
+        sha256 = "0gpsdf48glcxv7cn2pbqv0qvfb8xzhnn0gk0qymym8cgikglqa3c";
       };
       packageRequires = [ evil ];
       meta = {
@@ -2026,10 +2026,10 @@
     elpaBuild {
       pname = "fedi";
       ename = "fedi";
-      version = "0.4";
+      version = "0.5";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/fedi-0.4.tar";
-        sha256 = "0zh2rkkj1wyj7csg72gg54mxlrd5kav54z3qhk6lp6j8h3zxkdvd";
+        url = "https://elpa.nongnu.org/nongnu/fedi-0.5.tar";
+        sha256 = "1fb2yz1cakiglhqyshmsl2a6zdzanyp54xz5b64vwbrqlb1zdnia";
       };
       packageRequires = [ markdown-mode ];
       meta = {
@@ -2040,6 +2040,7 @@
   ) { };
   fj = callPackage (
     {
+      compat,
       elpaBuild,
       fedi,
       fetchurl,
@@ -2051,12 +2052,13 @@
     elpaBuild {
       pname = "fj";
       ename = "fj";
-      version = "0.42";
+      version = "0.48";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/fj-0.42.tar";
-        sha256 = "0k967nd2iky2simr4sh48f7v74ksw2irynrnp9k3xa7zcbyvy5xd";
+        url = "https://elpa.nongnu.org/nongnu/fj-0.48.tar";
+        sha256 = "1pxgkry4gakdzy306qjmck4rhmv3d1dk164d5rxn7ghxyg93i8wg";
       };
       packageRequires = [
+        compat
         fedi
         magit
         tp
@@ -2091,7 +2093,6 @@
   ) { };
   flx = callPackage (
     {
-      cl-lib ? null,
       elpaBuild,
       fetchurl,
       lib,
@@ -2099,12 +2100,12 @@
     elpaBuild {
       pname = "flx";
       ename = "flx";
-      version = "0.6.3";
+      version = "0.6.4";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/flx-0.6.3.tar";
-        sha256 = "01dpzw3ghfprrcn8ankbawxis3xc9ri6pw5s33kgam3gimyvn5ad";
+        url = "https://elpa.nongnu.org/nongnu/flx-0.6.4.tar";
+        sha256 = "0mik7x5c89i67jq3xnxn8c9sv9w378z1iagjz76b2y7xnxckcvb7";
       };
-      packageRequires = [ cl-lib ];
+      packageRequires = [ ];
       meta = {
         homepage = "https://elpa.nongnu.org/nongnu/flx.html";
         license = lib.licenses.free;
@@ -2113,7 +2114,6 @@
   ) { };
   flx-ido = callPackage (
     {
-      cl-lib ? null,
       elpaBuild,
       fetchurl,
       flx,
@@ -2122,15 +2122,12 @@
     elpaBuild {
       pname = "flx-ido";
       ename = "flx-ido";
-      version = "0.6.3";
+      version = "0.6.4";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/flx-ido-0.6.3.tar";
-        sha256 = "0j30638d3kakg8ms5l2yh05gd1i41kjs7lgq2ca32zx4m52vjf56";
+        url = "https://elpa.nongnu.org/nongnu/flx-ido-0.6.4.tar";
+        sha256 = "17fl4c2hdqy2061mbwfhrnr7m9m669076755vhgxl597bxrczyhv";
       };
-      packageRequires = [
-        cl-lib
-        flx
-      ];
+      packageRequires = [ flx ];
       meta = {
         homepage = "https://elpa.nongnu.org/nongnu/flx-ido.html";
         license = lib.licenses.free;
@@ -2624,10 +2621,10 @@
     elpaBuild {
       pname = "git-modes";
       ename = "git-modes";
-      version = "1.5.0";
+      version = "1.5.1";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/git-modes-1.5.0.tar";
-        sha256 = "0fxvv451pf8izn5q16ly21dxjax43l2p7qav11hi7qmygrrhxsc6";
+        url = "https://elpa.nongnu.org/nongnu/git-modes-1.5.1.tar";
+        sha256 = "0qdpjnwa7km2p3235g1jh8byl4ah79wvkdqbrkgdam3rkmhpp3ia";
       };
       packageRequires = [ compat ];
       meta = {
@@ -3021,10 +3018,10 @@
     elpaBuild {
       pname = "helm";
       ename = "helm";
-      version = "4.0.7";
+      version = "4.0.8";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/helm-4.0.7.tar";
-        sha256 = "1x1wg3z6y5rb4r17ifwvz79pa3m6w9kkvxlfivznqh4ajgafrnn5";
+        url = "https://elpa.nongnu.org/nongnu/helm-4.0.8.tar";
+        sha256 = "0hkag6gknqh8wvzna3v6gzbidkk9mdai9w7v938y7zk2648f0zh9";
       };
       packageRequires = [
         helm-core
@@ -3046,10 +3043,10 @@
     elpaBuild {
       pname = "helm-core";
       ename = "helm-core";
-      version = "4.0.7";
+      version = "4.0.8";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/helm-core-4.0.7.tar";
-        sha256 = "1d7a61rbc7rlr144v9qm6c89dnchn7xwcv05gl6kdapb7gir9l8f";
+        url = "https://elpa.nongnu.org/nongnu/helm-core-4.0.8.tar";
+        sha256 = "0c3vj13s8mz7jn1gzybmpfxaplmd5rgr6c1rj7182r2dwps083l0";
       };
       packageRequires = [ async ];
       meta = {
@@ -3070,10 +3067,10 @@
     elpaBuild {
       pname = "hermes";
       ename = "hermes";
-      version = "0.7.0";
+      version = "0.9.0";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/hermes-0.7.0.tar";
-        sha256 = "0g2rqq1r1np0z1f0kqqfnrnixq729v84gq0frhc6d3rmrp6lv0z1";
+        url = "https://elpa.nongnu.org/nongnu/hermes-0.9.0.tar";
+        sha256 = "0r7ck2z7nfvmz8jbdnid03p98hxsmdgw6h82cy9lns9p2dj5kf9p";
       };
       packageRequires = [
         keymap-popup
@@ -3464,10 +3461,10 @@
     elpaBuild {
       pname = "jabber";
       ename = "jabber";
-      version = "0.14.0";
+      version = "0.15.0";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/jabber-0.14.0.tar";
-        sha256 = "1wbb1gn6xv0ag118ygys5f8rgkdq5b2lkhksiywfpsqqw9kf71yv";
+        url = "https://elpa.nongnu.org/nongnu/jabber-0.15.0.tar";
+        sha256 = "19mq1gli7ilygwcmkjbz7jwyhc86hgcn2rkln5iralk0ar4s5cr8";
       };
       packageRequires = [
         fsm
@@ -3646,10 +3643,10 @@
     elpaBuild {
       pname = "llama";
       ename = "llama";
-      version = "1.0.5";
+      version = "1.0.6";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/llama-1.0.5.tar";
-        sha256 = "10ysi2a7aifp9ixrhygfcas7zn9dfqy1zpiycwz3gamlzkvjzw2l";
+        url = "https://elpa.nongnu.org/nongnu/llama-1.0.6.tar";
+        sha256 = "0dq365k423mw9x11q7m5qxsgdskjgcxgzpkc4v0g5sw557rsdzpa";
       };
       packageRequires = [ compat ];
       meta = {
@@ -3897,6 +3894,27 @@
       };
     }
   ) { };
+  markdown-ts-appear = callPackage (
+    {
+      elpaBuild,
+      fetchurl,
+      lib,
+    }:
+    elpaBuild {
+      pname = "markdown-ts-appear";
+      ename = "markdown-ts-appear";
+      version = "0.3.1";
+      src = fetchurl {
+        url = "https://elpa.nongnu.org/nongnu/markdown-ts-appear-0.3.1.tar";
+        sha256 = "0r4nxszl2hkd8am95s41qaqai62skqj433s7z02dcikpbhrkclj6";
+      };
+      packageRequires = [ ];
+      meta = {
+        homepage = "https://elpa.nongnu.org/nongnu/markdown-ts-appear.html";
+        license = lib.licenses.free;
+      };
+    }
+  ) { };
   mastodon = callPackage (
     {
       compat,
@@ -3909,10 +3927,10 @@
     elpaBuild {
       pname = "mastodon";
       ename = "mastodon";
-      version = "2.1.4";
+      version = "2.1.8";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/mastodon-2.1.4.tar";
-        sha256 = "0zh8mskr7dzwl09cf1jza63skiq13xf84iqslww8scmyhhzmgnka";
+        url = "https://elpa.nongnu.org/nongnu/mastodon-2.1.8.tar";
+        sha256 = "1wq3h0k8wmni4k6vdlw0id546wffncn51sjxic7a60331nvqb0xq";
       };
       packageRequires = [
         compat
@@ -4152,6 +4170,27 @@
       };
     }
   ) { };
+  nightpanel-theme = callPackage (
+    {
+      elpaBuild,
+      fetchurl,
+      lib,
+    }:
+    elpaBuild {
+      pname = "nightpanel-theme";
+      ename = "nightpanel-theme";
+      version = "0.1.0";
+      src = fetchurl {
+        url = "https://elpa.nongnu.org/nongnu/nightpanel-theme-0.1.0.tar";
+        sha256 = "1v32k6flsvb5wq1zjrlf985nrsfjahgmzvgg2v12y2xdmpj6vh35";
+      };
+      packageRequires = [ ];
+      meta = {
+        homepage = "https://elpa.nongnu.org/nongnu/nightpanel-theme.html";
+        license = lib.licenses.free;
+      };
+    }
+  ) { };
   nix-mode = callPackage (
     {
       elpaBuild,
@@ -4366,10 +4405,10 @@
     elpaBuild {
       pname = "org-mime";
       ename = "org-mime";
-      version = "0.3.4";
+      version = "0.3.5";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/org-mime-0.3.4.tar";
-        sha256 = "06ard0fndp1iffd8lqqrf4dahbxkh76blava9s6xzxf75zzmlsyj";
+        url = "https://elpa.nongnu.org/nongnu/org-mime-0.3.5.tar";
+        sha256 = "1v8bfcaphqh4kdqv9rrqw5vjba0sihbx56miwxll8nxsvwdpq4p1";
       };
       packageRequires = [ ];
       meta = {
@@ -4483,10 +4522,10 @@
     elpaBuild {
       pname = "orgit";
       ename = "orgit";
-      version = "2.2.1";
+      version = "2.2.2";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/orgit-2.2.1.tar";
-        sha256 = "0qcc3yj2vkx9x4as57gasjlcbryvjxhdqsl014iac5b8q8fxvs6j";
+        url = "https://elpa.nongnu.org/nongnu/orgit-2.2.2.tar";
+        sha256 = "1nnly60zdpgn3flg026rgr3z9s5dhqwv77f5l477cpn55dpx0bvf";
       };
       packageRequires = [
         compat
@@ -4859,10 +4898,10 @@
     elpaBuild {
       pname = "project-nix-store";
       ename = "project-nix-store";
-      version = "0.12.0";
+      version = "0.13.0";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/project-nix-store-0.12.0.tar";
-        sha256 = "0648bq6i1lysk4y3ddq4yh2qy9113cyx6jvg2a0mypw4mb96y22j";
+        url = "https://elpa.nongnu.org/nongnu/project-nix-store-0.13.0.tar";
+        sha256 = "00h0lwnvnjp5qla09bw0p7hns71jlla48i835h9773wj0zi2xhi1";
       };
       packageRequires = [ ];
       meta = {
@@ -4946,10 +4985,10 @@
     elpaBuild {
       pname = "racket-mode";
       ename = "racket-mode";
-      version = "1.0.20260908.0";
+      version = "1.0.20260926.0";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/racket-mode-1.0.20260908.0.tar";
-        sha256 = "11b9rh6bzqav9pbsrms4v9qip3vlsl3gzcaq0pq70y8zcd7zc4c1";
+        url = "https://elpa.nongnu.org/nongnu/racket-mode-1.0.20260926.0.tar";
+        sha256 = "1mid31yixv42855h412sv2kc1azgxiyjgajh61jn0z42i59ajapl";
       };
       packageRequires = [ compat ];
       meta = {
@@ -5602,10 +5641,10 @@
     elpaBuild {
       pname = "subed";
       ename = "subed";
-      version = "1.5.2";
+      version = "1.5.4";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/subed-1.5.2.tar";
-        sha256 = "1qgcq06nkabw0rqsr478pj8cnfp114q83i1w69gm1y5qhhvpnwyn";
+        url = "https://elpa.nongnu.org/nongnu/subed-1.5.4.tar";
+        sha256 = "01bfj1ivb42gpnhqkfps031js0zx6cr69n57qbfvvdfaj14nwh8l";
       };
       packageRequires = [ ];
       meta = {
@@ -5993,10 +6032,10 @@
     elpaBuild {
       pname = "treeview";
       ename = "treeview";
-      version = "1.3.1";
+      version = "1.4.0";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/treeview-1.3.1.tar";
-        sha256 = "02xac8kfh5j6vz0k44wif5v9h9xzs7srwxk0jff21qw32wy4accl";
+        url = "https://elpa.nongnu.org/nongnu/treeview-1.4.0.tar";
+        sha256 = "079ym5d8q1lzmp450mdads1vi35s22qjnar3878j685kfyflwvjg";
       };
       packageRequires = [ ];
       meta = {
@@ -6226,10 +6265,10 @@
     elpaBuild {
       pname = "vm";
       ename = "vm";
-      version = "8.3.2";
+      version = "9.0.0";
       src = fetchurl {
-        url = "https://elpa.nongnu.org/nongnu/vm-8.3.2.tar";
-        sha256 = "0s2l4sjzgq4mm82dq6856wncsdvwsgk569i2rybbcsbw6v4hyvwv";
+        url = "https://elpa.nongnu.org/nongnu/vm-9.0.0.tar";
+        sha256 = "049wyyfsg4wcq9lz6fzilqwdbkkmxz2vxgjkcqvcppn4v81qr7hp";
       };
       packageRequires = [ vcard ];
       meta = {

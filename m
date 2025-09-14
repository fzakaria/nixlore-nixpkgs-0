From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] invidious: 2.20250504.0 -> 2.20250913.0
Date: Sun, 14 Sep 2025 09:02:10 +0000
Message-ID: <442858.patch.e687632294de@nixpkgs.nixlore.dev>
In-Reply-To: <442858@nixpkgs.nixlore.dev>
References: <442858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442858/commits/e687632294ded83a1e8ad441b2cabb75eaecf58c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/iv-org/invidious/compare/v2.20250517.0...v2.20250913.0

Changelog:
https://github.com/iv-org/invidious/releases/tag/v2.20250913.0
(cherry picked from commit 69d7b7e8fe44dc99481d5dfecd5f82b5825d4ddd)
---
 pkgs/by-name/in/invidious/shards.nix    | 37 +++++++++++--------------
 pkgs/by-name/in/invidious/versions.json |  8 +++---
 2 files changed, 20 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/in/invidious/shards.nix b/pkgs/by-name/in/invidious/shards.nix
index bdd058481148..10bf5a205d6d 100644
--- a/pkgs/by-name/in/invidious/shards.nix
+++ b/pkgs/by-name/in/invidious/shards.nix
@@ -1,65 +1,60 @@
 {
-  ameba = {
+  "ameba" = {
     url = "https://github.com/crystal-ameba/ameba.git";
     rev = "v1.6.1";
     sha256 = "1qlgqpgycfxvvrfzih7b9ayb6fvkffz5aw0msbj70z2q7wvsq29p";
   };
-  athena-negotiation = {
+  "athena-negotiation" = {
     url = "https://github.com/athena-framework/negotiation.git";
     rev = "v0.1.1";
     sha256 = "1vkk59lqrxb0l8kyzs114i3c18zb2bdiah2xhazkk8q7x6fz4yzk";
   };
-  backtracer = {
+  "backtracer" = {
     url = "https://github.com/sija/backtracer.cr.git";
     rev = "v1.2.2";
     sha256 = "1rknyylsi14m7i77x7c3138wdw27i4f6sd78m3srw851p47bwr20";
   };
-  db = {
+  "db" = {
     url = "https://github.com/crystal-lang/crystal-db.git";
     rev = "v0.13.1";
     sha256 = "02b79bdv5h460ay0vkpwi5q69b1qrm9z29z02p09xb03hijxskpd";
   };
-  exception_page = {
+  "exception_page" = {
     url = "https://github.com/crystal-loot/exception_page.git";
-    rev = "v0.2.2";
-    sha256 = "1c8askb9b7621jjz5pjj6b8pdbhw3r1l3dym6swg1saspf5j3jwi";
+    rev = "v0.4.1";
+    sha256 = "00vl6vgxhpwbzadlamjpq5zm8c4y0plj9kga63301isxc75vn4x1";
   };
-  http_proxy = {
+  "http_proxy" = {
     url = "https://github.com/mamantoha/http_proxy.git";
     rev = "v0.10.3";
     sha256 = "1hgghjy611m9bbmq8drvzs30mymkq2s4d18lp19543qls58h80vs";
   };
-  kemal = {
+  "kemal" = {
     url = "https://github.com/kemalcr/kemal.git";
-    rev = "v1.1.2";
-    sha256 = "1149q4qw0zrws5asqqr4snrdi67xsmisdcq58zcrbgqgsxgly9d0";
-  };
-  kilt = {
-    url = "https://github.com/jeromegn/kilt.git";
-    rev = "v0.6.1";
-    sha256 = "0dpc15y9m8c5l9zdfif6jlf7zmkrlm9w4m2igi5xa22fdjwamwfp";
+    rev = "v1.6.0";
+    sha256 = "1z64zaizzvb643rxxr70r23fzjrry2mvkwydngjyblcyvkrx074w";
   };
-  pg = {
+  "pg" = {
     url = "https://github.com/will/crystal-pg.git";
     rev = "v0.28.0";
     sha256 = "0g1kdpnz7sr7hpama0y3s70v5xjhi7jm2ypb1w503cfvr30qffpm";
   };
-  protodec = {
+  "protodec" = {
     url = "https://github.com/iv-org/protodec.git";
     rev = "v0.1.5";
     sha256 = "09cm36skv2mxqrlczp0j1g7cf8wsfdqr8q39nxyj3ggc3yadp8bc";
   };
-  radix = {
+  "radix" = {
     url = "https://github.com/luislavena/radix.git";
     rev = "v0.4.1";
     sha256 = "1l08cydkdidq9yyil1wl240hvk41iycv04jrg6nx5mkvzw4z1bzg";
   };
-  spectator = {
+  "spectator" = {
     url = "https://github.com/icy-arctic-fox/spectator.git";
     rev = "v0.10.6";
     sha256 = "0w6mv1q44is2m19pyspkyiwm84h55nchsm4pp82gdbb0j9ylhckx";
   };
-  sqlite3 = {
+  "sqlite3" = {
     url = "https://github.com/crystal-lang/crystal-sqlite3.git";
     rev = "v0.21.0";
     sha256 = "1mhg59l6qgmf14zjrais0jfn1h5jj9j32fy7fb0gkp9zhpa7x6vs";
diff --git a/pkgs/by-name/in/invidious/versions.json b/pkgs/by-name/in/invidious/versions.json
index dfd283f577de..01843afce6dc 100644
--- a/pkgs/by-name/in/invidious/versions.json
+++ b/pkgs/by-name/in/invidious/versions.json
@@ -1,9 +1,9 @@
 {
   "invidious": {
-    "hash": "sha256-JXcj5mh0WEetTt91cA+/pgqxNwyIRF+bISOBoHHVZf0=",
-    "version": "2.20250504.0",
-    "date": "2025.05.04",
-    "commit": "aa7de1ed"
+    "hash": "sha256-tVytYxFcHnGhI5mdZhZk9NBp++8q9PGdYbl8H6j7dAE=",
+    "version": "2.20250913.0",
+    "date": "2025.09.13",
+    "commit": "cf019e3b"
   },
   "videojs": {
     "hash": "sha256-jED3zsDkPN8i6GhBBJwnsHujbuwlHdsVpVqa1/pzSH4="

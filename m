From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: mark as broken on darwin (last successful Hydra build 2023)
Date: Mon, 14 Sep 2026 20:00:33 +0000
Message-ID: <563314.patch.c06a664bb219@nixpkgs.nixlore.dev>
In-Reply-To: <563314@nixpkgs.nixlore.dev>
References: <563314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563314/commits/c06a664bb219815b2ff03e52b4003064d12faa4c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deadpixi-sam-unstable/package.nix | 2 ++
 pkgs/by-name/de/deskew/package.nix                | 2 ++
 pkgs/by-name/di/dino/package.nix                  | 2 ++
 pkgs/by-name/ge/getxbook/package.nix              | 2 ++
 pkgs/by-name/lc/lcm/package.nix                   | 2 ++
 pkgs/by-name/li/liberal-crime-squad/package.nix   | 2 ++
 pkgs/by-name/li/libfsm/package.nix                | 2 ++
 pkgs/by-name/li/libinjection/package.nix          | 2 ++
 pkgs/by-name/mo/mosml/package.nix                 | 2 ++
 pkgs/by-name/ms/msieve/package.nix                | 2 ++
 pkgs/by-name/ne/netperf/package.nix               | 2 ++
 pkgs/by-name/rn/rnnoise-plugin/package.nix        | 2 ++
 pkgs/by-name/ta/talkfilters/package.nix           | 2 ++
 pkgs/by-name/vo/vorbisgain/package.nix            | 2 ++
 pkgs/by-name/xo/xob/package.nix                   | 2 ++
 pkgs/development/tools/kgt/default.nix            | 2 ++
 16 files changed, 32 insertions(+)

diff --git a/pkgs/by-name/de/deadpixi-sam-unstable/package.nix b/pkgs/by-name/de/deadpixi-sam-unstable/package.nix
index 0a9d81b10afc..d38784d1e8fd 100644
--- a/pkgs/by-name/de/deadpixi-sam-unstable/package.nix
+++ b/pkgs/by-name/de/deadpixi-sam-unstable/package.nix
@@ -48,6 +48,8 @@ stdenv.mkDerivation {
   '';
 
   meta = {
+    # last successful hydra build on darwin was in 2023
+    broken = stdenv.hostPlatform.isDarwin;
     homepage = "https://github.com/deadpixi/sam";
     description = "Updated version of the sam text editor";
     license = lib.licenses.lpl-102;
diff --git a/pkgs/by-name/de/deskew/package.nix b/pkgs/by-name/de/deskew/package.nix
index f56001da55c4..d749ee578139 100644
--- a/pkgs/by-name/de/deskew/package.nix
+++ b/pkgs/by-name/de/deskew/package.nix
@@ -41,6 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
+    # last successful hydra build on darwin was in 2023
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Command line tool for deskewing scanned text documents";
     homepage = "https://galfar.vevb.net/deskew";
     license = with lib.licenses; [
diff --git a/pkgs/by-name/di/dino/package.nix b/pkgs/by-name/di/dino/package.nix
index 7188b8965453..4f349dd13814 100644
--- a/pkgs/by-name/di/dino/package.nix
+++ b/pkgs/by-name/di/dino/package.nix
@@ -114,6 +114,8 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
+    # last successful hydra build on darwin was in 2023
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Modern Jabber/XMPP Client using GTK/Vala";
     mainProgram = "dino";
     homepage = "https://github.com/dino/dino";
diff --git a/pkgs/by-name/ge/getxbook/package.nix b/pkgs/by-name/ge/getxbook/package.nix
index 9bdf4e0958be..f1f67e65bdda 100644
--- a/pkgs/by-name/ge/getxbook/package.nix
+++ b/pkgs/by-name/ge/getxbook/package.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = [ "PREFIX=$(out)" ];
 
   meta = {
+    # last successful hydra build on darwin was in 2023
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Collection of tools to download books from Google Books";
     homepage = "https://njw.me.uk/getxbook/";
     license = lib.licenses.isc;
diff --git a/pkgs/by-name/lc/lcm/package.nix b/pkgs/by-name/lc/lcm/package.nix
index 56c17c318e1f..345642c7ecb6 100644
--- a/pkgs/by-name/lc/lcm/package.nix
+++ b/pkgs/by-name/lc/lcm/package.nix
@@ -34,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
+    # last successful hydra build on darwin was in 2023
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Lightweight Communications and Marshalling (LCM)";
     homepage = "https://github.com/lcm-proj/lcm";
     license = lib.licenses.lgpl21;
diff --git a/pkgs/by-name/li/liberal-crime-squad/package.nix b/pkgs/by-name/li/liberal-crime-squad/package.nix
index f8a2ca4420a2..998086b4c159 100644
--- a/pkgs/by-name/li/liberal-crime-squad/package.nix
+++ b/pkgs/by-name/li/liberal-crime-squad/package.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation {
   enableParallelBuilding = true;
 
   meta = {
+    # last successful hydra build on darwin was in 2023
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Humorous politically themed ncurses game";
     longDescription = ''
       Welcome to Liberal Crime Squad! The Conservatives have taken the Executive, Legislative, and Judicial branches of government. Over time, the Liberal laws of this nation will erode and turn the country into a BACKWOODS YET CORPORATE NIGHTMARE. To prevent this from happening, the Liberal Crime Squad was established. The mood of the country is shifting, and we need to turn things around. Go out on the streets and indoctrinate Conservative automatons. That is, let them see their True Liberal Nature. Then arm them and send them forth to Stop Evil.
diff --git a/pkgs/by-name/li/libfsm/package.nix b/pkgs/by-name/li/libfsm/package.nix
index b9e40e808ad3..4ce704c82cea 100644
--- a/pkgs/by-name/li/libfsm/package.nix
+++ b/pkgs/by-name/li/libfsm/package.nix
@@ -61,6 +61,8 @@ stdenv.mkDerivation rec {
   ];
 
   meta = {
+    # last successful hydra build on darwin was in 2023
+    broken = stdenv.hostPlatform.isDarwin;
     description = "DFA regular expression library & friends";
     homepage = "https://github.com/katef/libfsm";
     license = lib.licenses.bsd2;
diff --git a/pkgs/by-name/li/libinjection/package.nix b/pkgs/by-name/li/libinjection/package.nix
index e64a6a70b251..a7a7de2f2816 100644
--- a/pkgs/by-name/li/libinjection/package.nix
+++ b/pkgs/by-name/li/libinjection/package.nix
@@ -45,6 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
+    # last successful hydra build on darwin was in 2023
+    broken = stdenv.hostPlatform.isDarwin;
     description = "SQL / SQLI tokenizer parser analyzer";
     homepage = "https://github.com/client9/libinjection";
     license = lib.licenses.bsd3;
diff --git a/pkgs/by-name/mo/mosml/package.nix b/pkgs/by-name/mo/mosml/package.nix
index 335ae6f62c66..2daa132b973b 100644
--- a/pkgs/by-name/mo/mosml/package.nix
+++ b/pkgs/by-name/mo/mosml/package.nix
@@ -37,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
   dontPatchELF = true;
 
   meta = {
+    # last successful hydra build on darwin was in 2023
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Light-weight implementation of Standard ML";
     longDescription = ''
       Moscow ML is a light-weight implementation of Standard ML (SML), a strict
diff --git a/pkgs/by-name/ms/msieve/package.nix b/pkgs/by-name/ms/msieve/package.nix
index c80468d07815..82974cb01364 100644
--- a/pkgs/by-name/ms/msieve/package.nix
+++ b/pkgs/by-name/ms/msieve/package.nix
@@ -41,6 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
+    # last successful hydra build on darwin was in 2023
+    broken = stdenv.hostPlatform.isDarwin;
     description = "C library implementing a suite of algorithms to factor large integers";
     mainProgram = "msieve";
     license = lib.licenses.publicDomain;
diff --git a/pkgs/by-name/ne/netperf/package.nix b/pkgs/by-name/ne/netperf/package.nix
index ebcce6d49080..14a1ea246aad 100644
--- a/pkgs/by-name/ne/netperf/package.nix
+++ b/pkgs/by-name/ne/netperf/package.nix
@@ -48,6 +48,8 @@ stdenv.mkDerivation {
   enableParallelBuilding = true;
 
   meta = {
+    # last successful hydra build on darwin was in 2023
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Benchmark to measure the performance of many different types of networking";
     homepage = "https://github.com/HewlettPackard/netperf/";
     license = lib.licenses.mit;
diff --git a/pkgs/by-name/rn/rnnoise-plugin/package.nix b/pkgs/by-name/rn/rnnoise-plugin/package.nix
index 557baba05b08..3acad24ef8a5 100644
--- a/pkgs/by-name/rn/rnnoise-plugin/package.nix
+++ b/pkgs/by-name/rn/rnnoise-plugin/package.nix
@@ -60,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
+    # last successful hydra build on darwin was in 2023
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Real-time noise suppression plugin for voice based on Xiph's RNNoise";
     homepage = "https://github.com/werman/noise-suppression-for-voice";
     license = lib.licenses.gpl3;
diff --git a/pkgs/by-name/ta/talkfilters/package.nix b/pkgs/by-name/ta/talkfilters/package.nix
index 669e65fe3647..15ccf35a8a6e 100644
--- a/pkgs/by-name/ta/talkfilters/package.nix
+++ b/pkgs/by-name/ta/talkfilters/package.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation (finalAttrs: {
   hardeningDisable = [ "format" ];
 
   meta = {
+    # last successful hydra build on darwin was in 2023
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Converts English text into text that mimics a stereotyped or humorous dialect";
     homepage = "https://www.hyperrealm.com/talkfilters/talkfilters.html";
     license = lib.licenses.gpl2Plus;
diff --git a/pkgs/by-name/vo/vorbisgain/package.nix b/pkgs/by-name/vo/vorbisgain/package.nix
index 077f2697d707..4d889c9b9385 100644
--- a/pkgs/by-name/vo/vorbisgain/package.nix
+++ b/pkgs/by-name/vo/vorbisgain/package.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
+    # last successful hydra build on darwin was in 2023
+    broken = stdenv.hostPlatform.isDarwin;
     homepage = "https://sjeng.org/vorbisgain.html";
     description = "Utility that corrects the volume of an Ogg Vorbis file to a predefined standardized loudness";
     license = lib.licenses.gpl2Only;
diff --git a/pkgs/by-name/xo/xob/package.nix b/pkgs/by-name/xo/xob/package.nix
index 2426a9b92a63..5a486fca2a4c 100644
--- a/pkgs/by-name/xo/xob/package.nix
+++ b/pkgs/by-name/xo/xob/package.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = [ "prefix=$(out)" ];
 
   meta = {
+    # last successful hydra build on darwin was in 2023
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Lightweight overlay bar for the X Window System";
     longDescription = ''
       A lightweight configurable overlay volume/backlight/progress/anything bar
diff --git a/pkgs/development/tools/kgt/default.nix b/pkgs/development/tools/kgt/default.nix
index bdfaf883d443..ed5b905a0785 100644
--- a/pkgs/development/tools/kgt/default.nix
+++ b/pkgs/development/tools/kgt/default.nix
@@ -80,6 +80,8 @@ stdenv.mkDerivation {
   '';
 
   meta = {
+    # last successful hydra build on darwin was in 2023
+    broken = stdenv.hostPlatform.isDarwin;
     description = "BNF wrangling and railroad diagrams";
     mainProgram = "kgt";
     longDescription = ''

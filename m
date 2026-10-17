From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rxvt-unicode-plugins.*: convert all sha256 to hash in all fetchers
Date: Sat, 17 Oct 2026 07:37:19 +0000
Message-ID: <575163.patch.0d24cd09b46c@nixpkgs.nixlore.dev>
In-Reply-To: <575163@nixpkgs.nixlore.dev>
References: <575163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575163/commits/0d24cd09b46c98b6481e3a4081e8240272a618c5
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../urxvt-autocomplete-all-the-things/default.nix               | 2 +-
 .../rxvt-unicode-plugins/urxvt-bidi/default.nix                 | 2 +-
 .../rxvt-unicode-plugins/urxvt-font-size/default.nix            | 2 +-
 .../rxvt-unicode-plugins/urxvt-perl/default.nix                 | 2 +-
 .../rxvt-unicode-plugins/urxvt-perls/default.nix                | 2 +-
 .../rxvt-unicode-plugins/urxvt-resize-font/default.nix          | 2 +-
 .../rxvt-unicode-plugins/urxvt-tabbedex/default.nix             | 2 +-
 .../rxvt-unicode-plugins/urxvt-theme-switch/default.nix         | 2 +-
 .../rxvt-unicode-plugins/urxvt-vtwheel/default.nix              | 2 +-
 9 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-autocomplete-all-the-things/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-autocomplete-all-the-things/default.nix
index df3444d31e7d..70d92bf056f4 100644
--- a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-autocomplete-all-the-things/default.nix
+++ b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-autocomplete-all-the-things/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     owner = "Vifon";
     repo = "autocomplete-ALL-the-things";
     rev = version;
-    sha256 = "06xd59c6gd9rglwq4km93n2p078k7v4x300lqrg1f32vvnjvs7sr";
+    hash = "sha256-WR+9pd1bDBdexhSA0ck+Ex1whR2pToI5fTm1Z1gqrRs=";
   };
 
   installPhase = ''
diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-bidi/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-bidi/default.nix
index 5f890a3c003b..7788b7712ce0 100644
--- a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-bidi/default.nix
+++ b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-bidi/default.nix
@@ -12,7 +12,7 @@ perlPackages.buildPerlPackage rec {
 
   src = fetchurl {
     url = "mirror://cpan/authors/id/K/KA/KAMENSKY/Text-Bidi-${version}.tar.gz";
-    sha256 = "1w65xbi4mw5acsrpv3phyzv82ghb29kpbb3b1b1gcinlfxl6f61m";
+    hash = "sha256-NRhnaHfURvbCCmusdWcSCz6B9vfwjn2zZqrwSuLqxfA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-font-size/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-font-size/default.nix
index ce599232e49e..dadb8358a0a9 100644
--- a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-font-size/default.nix
+++ b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-font-size/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     owner = "majutsushi";
     repo = "urxvt-font-size";
     rev = "v${version}";
-    sha256 = "1526ap161cp3378f4ijd09nmsh71ld7bkxxhp8p6razdi2v8r16h";
+    hash = "sha256-0ISMtojtq2wuurD3uU6j4UBdbQJNRuLQGeOyYMJVRpQ=";
   };
 
   installPhase = ''
diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-perl/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-perl/default.nix
index b4b44ade5ec9..99feb02b384e 100644
--- a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-perl/default.nix
+++ b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-perl/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation {
     owner = "effigies";
     repo = "urxvt-perl";
     rev = "c3beb9ff09a7139591416c61f8e9458c8a23bea5";
-    sha256 = "1w1p8ng7bwq5hnaprjl1zf073y5l3hdsj7sz7cll6isjswcm6r0s";
+    hash = "sha256-GmRTGddSR0MpO18fqRsctPhxgPuBynyVhQXzdZ5FN/A=";
   };
 
   installPhase = ''
diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-perls/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-perls/default.nix
index 209249d6a305..85c58edc9d80 100644
--- a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-perls/default.nix
+++ b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-perls/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     owner = "muennich";
     repo = "urxvt-perls";
     rev = version;
-    sha256 = "0xvwfw7965ghhd9g6rl6y6fgpd444l46rjqmlgg0rfjypbh6c0p1";
+    hash = "sha256-4QJm4LpeugzeoxXLbAglhLT7nPGGZvNSg/AVkw53fHc=";
   };
 
   installPhase = ''
diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-resize-font/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-resize-font/default.nix
index 61758fefcb25..e8d83c1a3fec 100644
--- a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-resize-font/default.nix
+++ b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-resize-font/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation {
     owner = "simmel";
     repo = "urxvt-resize-font";
     rev = "e966a5d77264e9263bfc8a51e160fad24055776b";
-    sha256 = "18ab3bsfdkzzh1n9fpi2al5bksvv2b7fjmvxpx6fzqcy4bc64vkh";
+    hash = "sha256-cG5i2CKe4e9Mv31X6c4Se+u5ClUiXpdsgP/P5vQaS6E=";
   };
 
   installPhase = ''
diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-tabbedex/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-tabbedex/default.nix
index 3eca87ac0da7..e60de3853d27 100644
--- a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-tabbedex/default.nix
+++ b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-tabbedex/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     owner = "mina86";
     repo = "urxvt-tabbedex";
     rev = "v${version}";
-    sha256 = "sha256-e/t7AnP7nXkkazK6Oe6mw2Adf5wxR31/nFKeSaCpy/4";
+    hash = "sha256-e/t7AnP7nXkkazK6Oe6mw2Adf5wxR31/nFKeSaCpy/4";
   };
 
   nativeBuildInputs = [ perl ];
diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-theme-switch/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-theme-switch/default.nix
index e8420ce4790e..209dd5244f23 100644
--- a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-theme-switch/default.nix
+++ b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-theme-switch/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
     owner = "felixr";
     repo = "urxvt-theme-switch";
     rev = "cfcbcc3dd5a5b09a3fec0f6a1fea95f4a36a48c4";
-    sha256 = "0x27m1vdqprn3lqpwgxvffill7prmaj6j9rhgvkvi13mzl5wmlli";
+    hash = "sha256-kdLKC/11hLjnfjAnaaSq+R5Ko3O7P34xHTZf3HaoR3Q=";
   };
 
   installPhase = ''
diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-vtwheel/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-vtwheel/default.nix
index 5942037f861a..a786165a1788 100644
--- a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-vtwheel/default.nix
+++ b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-vtwheel/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation {
   src = fetchgit {
     url = "https://aur.archlinux.org/urxvt-vtwheel.git";
     rev = "36d3e861664aeae36a45f96100f10f8fe2218035";
-    sha256 = "1h3vrsbli5q9kr84j5ijbivlhpwlh3l8cv233pg362v2zz4ja8i7";
+    hash = "sha256-JyIlyf9iCzPeHUNshuiAlF9Id1wyFklQngmXSJfOe8A=";
   };
 
   installPhase = ''

From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.*: sha256 -> hash attribute
Date: Wed, 14 Oct 2026 09:54:09 +0000
Message-ID: <573958.patch.cdbbb70f12f7@nixpkgs.nixlore.dev>
In-Reply-To: <573958@nixpkgs.nixlore.dev>
References: <573958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573958/commits/cdbbb70f12f7b335901b401fd73f165d08e83911
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/babelfish.nix                 | 2 +-
 pkgs/shells/fish/plugins/ai.nix                | 2 +-
 pkgs/shells/fish/plugins/autopair.nix          | 2 +-
 pkgs/shells/fish/plugins/bobthefish.nix        | 2 +-
 pkgs/shells/fish/plugins/bobthefisher.nix      | 2 +-
 pkgs/shells/fish/plugins/clownfish.nix         | 2 +-
 pkgs/shells/fish/plugins/colored-man-pages.nix | 2 +-
 pkgs/shells/fish/plugins/fishtape.nix          | 2 +-
 pkgs/shells/fish/plugins/fishtape_3.nix        | 2 +-
 pkgs/shells/fish/plugins/fzf.nix               | 2 +-
 pkgs/shells/fish/plugins/grc.nix               | 2 +-
 pkgs/shells/fish/plugins/humantime-fish.nix    | 2 +-
 pkgs/shells/fish/plugins/sponge.nix            | 2 +-
 pkgs/shells/fish/plugins/z.nix                 | 2 +-
 14 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/shells/fish/babelfish.nix b/pkgs/shells/fish/babelfish.nix
index 640c45e9e223..1d80fb0bd80b 100644
--- a/pkgs/shells/fish/babelfish.nix
+++ b/pkgs/shells/fish/babelfish.nix
@@ -11,7 +11,7 @@ buildGoModule (finalAttrs: {
     owner = "bouk";
     repo = "babelfish";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-/rWX77n9wqWxkHG7gVOinCJ6ahuEfbAcGijC1oAxrno=";
+    hash = "sha256-/rWX77n9wqWxkHG7gVOinCJ6ahuEfbAcGijC1oAxrno=";
   };
 
   vendorHash = "sha256-HY9ejLfT6gj3vUMSzbNZ4QlpB+liigTtNDBNWCy8X38=";
diff --git a/pkgs/shells/fish/plugins/ai.nix b/pkgs/shells/fish/plugins/ai.nix
index f63d13ed9af6..1158313e333e 100644
--- a/pkgs/shells/fish/plugins/ai.nix
+++ b/pkgs/shells/fish/plugins/ai.nix
@@ -11,7 +11,7 @@ buildFishPlugin {
     owner = "derekstavis";
     repo = "fish-ai";
     rev = "b22952232fbf71287c56c8a09c8be2f938d33b51";
-    sha256 = "sha256-ogkbNX+e5qaEbW+iO3na8JC2Xfk/9BndXRm2AcHyOmc=";
+    hash = "sha256-ogkbNX+e5qaEbW+iO3na8JC2Xfk/9BndXRm2AcHyOmc=";
   };
 
   meta = {
diff --git a/pkgs/shells/fish/plugins/autopair.nix b/pkgs/shells/fish/plugins/autopair.nix
index 0c53dcc120a2..60136d27285e 100644
--- a/pkgs/shells/fish/plugins/autopair.nix
+++ b/pkgs/shells/fish/plugins/autopair.nix
@@ -12,7 +12,7 @@ buildFishPlugin rec {
     owner = "jorgebucaran";
     repo = "autopair.fish";
     rev = version;
-    sha256 = "sha256-s1o188TlwpUQEN3X5MxUlD/2CFCpEkWu83U9O+wg3VU=";
+    hash = "sha256-s1o188TlwpUQEN3X5MxUlD/2CFCpEkWu83U9O+wg3VU=";
   };
 
   meta = {
diff --git a/pkgs/shells/fish/plugins/bobthefish.nix b/pkgs/shells/fish/plugins/bobthefish.nix
index 608037ffc62e..107a89a5c265 100644
--- a/pkgs/shells/fish/plugins/bobthefish.nix
+++ b/pkgs/shells/fish/plugins/bobthefish.nix
@@ -11,7 +11,7 @@ buildFishPlugin {
     owner = "oh-my-fish";
     repo = "theme-bobthefish";
     rev = "72a89d424644d087c182843a48fbf0a43c796f31";
-    sha256 = "sha256-wzC+PNpKCJy4zRAdY9wagrgUulAMb8B6lrwc106P7Zc=";
+    hash = "sha256-wzC+PNpKCJy4zRAdY9wagrgUulAMb8B6lrwc106P7Zc=";
   };
 
   meta = {
diff --git a/pkgs/shells/fish/plugins/bobthefisher.nix b/pkgs/shells/fish/plugins/bobthefisher.nix
index 4242840c8252..a18139c4ac51 100644
--- a/pkgs/shells/fish/plugins/bobthefisher.nix
+++ b/pkgs/shells/fish/plugins/bobthefisher.nix
@@ -11,7 +11,7 @@ buildFishPlugin {
     owner = "Scrumplex";
     repo = "bobthefisher";
     rev = "f4179a14b087c7fbfc2e892da429adad40a39e44";
-    sha256 = "sha256-l1DHSZa40BX2/4GCjm5E53UOeFEnMioWbZtCW14WX6k=";
+    hash = "sha256-l1DHSZa40BX2/4GCjm5E53UOeFEnMioWbZtCW14WX6k=";
   };
 
   meta = {
diff --git a/pkgs/shells/fish/plugins/clownfish.nix b/pkgs/shells/fish/plugins/clownfish.nix
index 660eff3632ef..79345f73687e 100644
--- a/pkgs/shells/fish/plugins/clownfish.nix
+++ b/pkgs/shells/fish/plugins/clownfish.nix
@@ -12,7 +12,7 @@ buildFishPlugin {
     owner = "IlanCosman";
     repo = "clownfish";
     rev = "a0db28d8280d05561b8f48c0465480725feeca4c";
-    sha256 = "04xvikyrdm6yxh588vbpwvm04fas76pa7sigsaqrip7yh021xxab";
+    hash = "sha256-S/UeBID+3Jix0i/qo645WjkC6uZ3bYQK7N7Ulv2MuxM=";
   };
 
   meta = {
diff --git a/pkgs/shells/fish/plugins/colored-man-pages.nix b/pkgs/shells/fish/plugins/colored-man-pages.nix
index 8069143e8c5c..4ba126afcfec 100644
--- a/pkgs/shells/fish/plugins/colored-man-pages.nix
+++ b/pkgs/shells/fish/plugins/colored-man-pages.nix
@@ -12,7 +12,7 @@ buildFishPlugin {
     owner = "patrickf1";
     repo = "colored_man_pages.fish";
     rev = "f885c2507128b70d6c41b043070a8f399988bc7a";
-    sha256 = "0ifqdbaw09hd1ai0ykhxl8735fcsm0x2fwfzsk7my2z52ds60bwa";
+    hash = "sha256-ii9gdBPlC1/P1N9xJzqomrkyDqIdTg+iCg0mwNVq2EU=";
   };
 
   meta = {
diff --git a/pkgs/shells/fish/plugins/fishtape.nix b/pkgs/shells/fish/plugins/fishtape.nix
index 6bfe0dba1a7d..973f4c99bab1 100644
--- a/pkgs/shells/fish/plugins/fishtape.nix
+++ b/pkgs/shells/fish/plugins/fishtape.nix
@@ -12,7 +12,7 @@ buildFishPlugin rec {
     owner = "jorgebucaran";
     repo = "fishtape";
     rev = version;
-    sha256 = "0dxcyhs2shhgy5xnwcimqja8vqsyk841x486lgq13i3y1h0kp2kd";
+    hash = "sha256-bYo7AQx+xBHwowaRHgiaXuONlMQ1Mm578Q9CLTT0rDc=";
   };
 
   checkFunctionDirs = [ "./" ]; # fishtape is introspective
diff --git a/pkgs/shells/fish/plugins/fishtape_3.nix b/pkgs/shells/fish/plugins/fishtape_3.nix
index dcec083218a3..d35348ef5702 100644
--- a/pkgs/shells/fish/plugins/fishtape_3.nix
+++ b/pkgs/shells/fish/plugins/fishtape_3.nix
@@ -12,7 +12,7 @@ buildFishPlugin rec {
     owner = "jorgebucaran";
     repo = "fishtape";
     rev = version;
-    sha256 = "072a3qbk1lpxw53bxp91drsffylx8fbywhss3x0jbnayn9m8i7aa";
+    hash = "sha256-Sp2IarJe2SVBH1pD7pdDnXrndG4h3b5G4f3SMBceShw=";
   };
 
   checkFunctionDirs = [ "./functions" ]; # fishtape is introspective
diff --git a/pkgs/shells/fish/plugins/fzf.nix b/pkgs/shells/fish/plugins/fzf.nix
index 0edddc91f3f7..42f8d186531c 100644
--- a/pkgs/shells/fish/plugins/fzf.nix
+++ b/pkgs/shells/fish/plugins/fzf.nix
@@ -11,7 +11,7 @@ buildFishPlugin {
     owner = "jethrokuan";
     repo = "fzf";
     rev = "479fa67d7439b23095e01b64987ae79a91a4e283";
-    sha256 = "sha256-28QW/WTLckR4lEfHv6dSotwkAKpNJFCShxmKFGQQ1Ew=";
+    hash = "sha256-28QW/WTLckR4lEfHv6dSotwkAKpNJFCShxmKFGQQ1Ew=";
   };
 
   meta = {
diff --git a/pkgs/shells/fish/plugins/grc.nix b/pkgs/shells/fish/plugins/grc.nix
index da653483f91b..fc88e4c41707 100644
--- a/pkgs/shells/fish/plugins/grc.nix
+++ b/pkgs/shells/fish/plugins/grc.nix
@@ -12,7 +12,7 @@ buildFishPlugin {
     owner = "oh-my-fish";
     repo = "plugin-grc";
     rev = "61de7a8a0d7bda3234f8703d6e07c671992eb079";
-    sha256 = "sha256-NQa12L0zlEz2EJjMDhWUhw5cz/zcFokjuCK5ZofTn+Q=";
+    hash = "sha256-NQa12L0zlEz2EJjMDhWUhw5cz/zcFokjuCK5ZofTn+Q=";
   };
 
   postInstall = ''
diff --git a/pkgs/shells/fish/plugins/humantime-fish.nix b/pkgs/shells/fish/plugins/humantime-fish.nix
index 89be08861cdf..c9a173e571af 100644
--- a/pkgs/shells/fish/plugins/humantime-fish.nix
+++ b/pkgs/shells/fish/plugins/humantime-fish.nix
@@ -12,7 +12,7 @@ buildFishPlugin {
     owner = "jorgebucaran";
     repo = "humantime.fish";
     rev = "53b2adb4c6aff0da569c931a3cc006efcd0e7219";
-    sha256 = "sha256-792rPsf2WDIYcP8gn6TbHh9RZvskfOAL/oKfpilaLh0=";
+    hash = "sha256-792rPsf2WDIYcP8gn6TbHh9RZvskfOAL/oKfpilaLh0=";
   };
 
   checkPlugins = [ fishtape ];
diff --git a/pkgs/shells/fish/plugins/sponge.nix b/pkgs/shells/fish/plugins/sponge.nix
index ad6a9b088b58..981e4072e9cc 100644
--- a/pkgs/shells/fish/plugins/sponge.nix
+++ b/pkgs/shells/fish/plugins/sponge.nix
@@ -12,7 +12,7 @@ buildFishPlugin rec {
     owner = "meaningful-ooo";
     repo = "sponge";
     rev = version;
-    sha256 = "sha256-MdcZUDRtNJdiyo2l9o5ma7nAX84xEJbGFhAVhK+Zm1w=";
+    hash = "sha256-MdcZUDRtNJdiyo2l9o5ma7nAX84xEJbGFhAVhK+Zm1w=";
   };
 
   meta = {
diff --git a/pkgs/shells/fish/plugins/z.nix b/pkgs/shells/fish/plugins/z.nix
index 63b37396bc7f..328f8120d31a 100644
--- a/pkgs/shells/fish/plugins/z.nix
+++ b/pkgs/shells/fish/plugins/z.nix
@@ -11,7 +11,7 @@ buildFishPlugin {
     owner = "jethrokuan";
     repo = "z";
     rev = "85f863f20f24faf675827fb00f3a4e15c7838d76";
-    sha256 = "sha256-+FUBM7CodtZrYKqU542fQD+ZDGrd2438trKM0tIESs0=";
+    hash = "sha256-+FUBM7CodtZrYKqU542fQD+ZDGrd2438trKM0tIESs0=";
   };
 
   meta = {

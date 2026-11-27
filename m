From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discourse: 2026.10.2 -> 2026.10.3
Date: Fri, 27 Nov 2026 22:16:59 +0000
Message-ID: <594359.patch.1d6963d3e4ee@nixpkgs.nixlore.dev>
In-Reply-To: <594359@nixpkgs.nixlore.dev>
References: <594359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594359/commits/1d6963d3e4ee6605002c91ecd7052a71490b5f5b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://releases.discourse.org/changelog/v2026.10.3/

(cherry picked from commit ea958fdef01ad5a4631a1dc06812bc6517d6acaf)
---
 pkgs/servers/web-apps/discourse/default.nix          | 4 ++--
 pkgs/servers/web-apps/discourse/rubyEnv/Gemfile.lock | 4 ++--
 pkgs/servers/web-apps/discourse/rubyEnv/gemset.nix   | 4 ++--
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
index 23e2e3cfa2a9..6856cef5c65b 100644
--- a/pkgs/servers/web-apps/discourse/default.nix
+++ b/pkgs/servers/web-apps/discourse/default.nix
@@ -54,13 +54,13 @@
 }:
 
 let
-  version = "2026.10.2";
+  version = "2026.10.3";
 
   src = fetchFromGitHub {
     owner = "discourse";
     repo = "discourse";
     tag = "v${version}";
-    hash = "sha256-MhNm5htlCXXO/oCKzyr2EZxXQczqsWhjtM0KUcJ/S1Q=";
+    hash = "sha256-03JU1sLPfb4R1bdHhCZIrl78quqrrboJpKB8BakJ7GQ=";
   };
 
   pnpm = pnpm_12;
diff --git a/pkgs/servers/web-apps/discourse/rubyEnv/Gemfile.lock b/pkgs/servers/web-apps/discourse/rubyEnv/Gemfile.lock
index 084ac925b1a7..290c2123bb36 100644
--- a/pkgs/servers/web-apps/discourse/rubyEnv/Gemfile.lock
+++ b/pkgs/servers/web-apps/discourse/rubyEnv/Gemfile.lock
@@ -360,7 +360,7 @@ GEM
     matrix (0.4.3)
     maxminddb (0.1.22)
     memory_profiler (1.1.0)
-    message_bus (5.0.0)
+    message_bus (5.1.0)
       logger
       rack (> 2, < 4)
     messageformat-wrapper (1.1.0)
@@ -1155,7 +1155,7 @@ CHECKSUMS
   matrix (0.4.3) sha256=a0d5ab7ddcc1973ff690ab361b67f359acbb16958d1dc072b8b956a286564c5b
   maxminddb (0.1.22) sha256=50933be438fbed9dceabef4163eab41884bd8830d171fdb8f739bee769c4907e
   memory_profiler (1.1.0) sha256=79a17df7980a140c83c469785905409d3027ca614c42c086089d128b805aa8f8
-  message_bus (5.0.0) sha256=9bbb413b8103140885172db6d0674a2eb95c18c98faca0acfdc1126ec5a4c0cf
+  message_bus (5.1.0) sha256=5d8cf364a102d7359ca5f8974b7e8b065b694b3e24285b4990e5ddcc334ec175
   messageformat-wrapper (1.1.0) sha256=ecea879626e412d1bc841c457dacfcbb1a62cf88ca83573e4ea34bb371f160bc
   method_source (1.1.0) sha256=181301c9c45b731b4769bc81e8860e72f9161ad7d66dd99103c9ab84f560f5c5
   migrations-converters (0.0.1)
diff --git a/pkgs/servers/web-apps/discourse/rubyEnv/gemset.nix b/pkgs/servers/web-apps/discourse/rubyEnv/gemset.nix
index c6e43ba26a40..a520670547c7 100644
--- a/pkgs/servers/web-apps/discourse/rubyEnv/gemset.nix
+++ b/pkgs/servers/web-apps/discourse/rubyEnv/gemset.nix
@@ -1717,10 +1717,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ky0lk2nw4n1znna1b4gr4c5rf9f99kx1did2y2hh503h4xl3fwv";
+      sha256 = "0xf19qrwrpg5j14mna147r5njnq6idz4p5zqlnf3bmq2l5jg732x";
       type = "gem";
     };
-    version = "5.0.0";
+    version = "5.1.0";
   };
   messageformat-wrapper = {
     dependencies = [ "mini_racer" ];

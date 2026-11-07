From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chuckya: 0-unstable-2026-10-29 -> 0-unstable-2026-11-06
Date: Sat, 07 Nov 2026 07:01:04 +0000
Message-ID: <584314.patch.b0fc5dcb4c0a@nixpkgs.nixlore.dev>
In-Reply-To: <584314@nixpkgs.nixlore.dev>
References: <584314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584314/commits/b0fc5dcb4c0a40ee36657c2837c27bc6b342cc9c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chuckya/gemset.nix  | 20 ++++++++++----------
 pkgs/by-name/ch/chuckya/package.nix |  6 +++---
 2 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ch/chuckya/gemset.nix b/pkgs/by-name/ch/chuckya/gemset.nix
index d6e4110261ad..ada7030a5806 100644
--- a/pkgs/by-name/ch/chuckya/gemset.nix
+++ b/pkgs/by-name/ch/chuckya/gemset.nix
@@ -259,10 +259,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1by7h2lwziiblizpd5yx87jsq8ppdhzvwf08ga34wzqgcv1nmpvz";
+      sha256 = "0456x4wxahdscbld1z2lqr6kamdf06agnhfffl7261zfsvkwf5wi";
       type = "gem";
     };
-    version = "2.9.0";
+    version = "2.9.2";
   };
   aes_key_wrap = {
     groups = [ "default" ];
@@ -2117,10 +2117,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "062r891hxis58j5q735kk9sj5srxx0rv813f8m95bilsjm3gf1r0";
+      sha256 = "0p0qn2srqbak6x75qp2igv0bfcijb46m6q7m1pl7sancy3p18psl";
       type = "gem";
     };
-    version = "2.25.2";
+    version = "2.25.3";
   };
   mail = {
     dependencies = [
@@ -2408,10 +2408,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1d9safb4dly6qmc2g06444l0zifby52yy6j1a5fa1g4j3ihm3jah";
+      sha256 = "13rc09qp39964k79ciwhmfkasw6bvg20f694q0xw5496zj9727m6";
       type = "gem";
     };
-    version = "1.19.4";
+    version = "1.19.6";
   };
   omniauth = {
     dependencies = [
@@ -3233,10 +3233,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1dwgab330lsv4qppw3f52mc4ihr8lagxgll53mkmcdgr4hf3xqck";
+      sha256 = "1isfvhl6r55ddxwq8qsmn6zbljfmzjgq5zszjhm7mg1y8rgciv0z";
       type = "gem";
     };
-    version = "3.2.7";
+    version = "3.2.8";
   };
   rack-attack = {
     dependencies = [ "rack" ];
@@ -3421,10 +3421,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1hi25xz5ijz3kjx4vsiywqbq05mlkas7di8pwc3p6mhyn34sg5z7";
+      sha256 = "0914z9493y3bjhm1c5hn4yp8djqlfma3qiw24a7gqfb6g9dz87m2";
       type = "gem";
     };
-    version = "1.7.1";
+    version = "1.7.2";
   };
   rails-i18n = {
     dependencies = [
diff --git a/pkgs/by-name/ch/chuckya/package.nix b/pkgs/by-name/ch/chuckya/package.nix
index 2936cba8cb3c..f87bff642c67 100644
--- a/pkgs/by-name/ch/chuckya/package.nix
+++ b/pkgs/by-name/ch/chuckya/package.nix
@@ -14,14 +14,14 @@ let
   src = fetchFromGitHub {
     owner = "TheEssem";
     repo = "mastodon";
-    rev = "625e59bedbf82a66cd5200776c4b132a59fc151b";
-    hash = "sha256-7IESuhmfEAfU/TxhfzJgwKw2uYjt3Uesiq5BNBzsAh4=";
+    rev = "dc850e2434c3de2396b869d910193f8d3587ce73";
+    hash = "sha256-Mgc/48YTewqEr7gjqTxT3EDIWHl3qDXEVzOWTZXrDp4=";
   };
 in
 
 (mastodon.override {
   pname = "chuckya";
-  version = "0-unstable-2026-10-29";
+  version = "0-unstable-2026-11-06";
 
   srcOverride = applyPatches { inherit src patches; };
 

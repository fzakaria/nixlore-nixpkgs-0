From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop rht
Date: Fri, 22 May 2026 19:02:47 +0000
Message-ID: <523118.patch.cd537a1ebc65@nixpkgs.nixlore.dev>
In-Reply-To: <523118@nixpkgs.nixlore.dev>
References: <523118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523118/commits/cd537a1ebc65b18f5757195c7ab570e13f8dab88
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix             | 6 ------
 pkgs/by-name/br/brave/make-brave.nix        | 1 -
 pkgs/by-name/in/inconsolata-lgc/package.nix | 1 -
 pkgs/by-name/zc/zcash/package.nix           | 1 -
 4 files changed, 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e37ff00cb911..7ed4419a1b51 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23336,12 +23336,6 @@
     githubId = 6047658;
     name = "Ryan Horiguchi";
   };
-  rht = {
-    email = "rhtbot@protonmail.com";
-    github = "rht";
-    githubId = 395821;
-    name = "rht";
-  };
   rhydianjenkins = {
     name = "Rhydian Jenkins";
     github = "RhydianJenkins";
diff --git a/pkgs/by-name/br/brave/make-brave.nix b/pkgs/by-name/br/brave/make-brave.nix
index 35c3ea7e109e..497820c9f4cf 100644
--- a/pkgs/by-name/br/brave/make-brave.nix
+++ b/pkgs/by-name/br/brave/make-brave.nix
@@ -299,7 +299,6 @@ stdenv.mkDerivation {
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [
       uskudnik
-      rht
       jefflabonte
       nasirhm
       buckley310
diff --git a/pkgs/by-name/in/inconsolata-lgc/package.nix b/pkgs/by-name/in/inconsolata-lgc/package.nix
index 0cb86795a25d..8888a4e91e03 100644
--- a/pkgs/by-name/in/inconsolata-lgc/package.nix
+++ b/pkgs/by-name/in/inconsolata-lgc/package.nix
@@ -54,7 +54,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/MihailJP/Inconsolata-LGC";
     maintainers = with lib.maintainers; [
       avnik
-      rht
     ];
   };
 }
diff --git a/pkgs/by-name/zc/zcash/package.nix b/pkgs/by-name/zc/zcash/package.nix
index 2fb2eed14c55..f62290dfe9c0 100644
--- a/pkgs/by-name/zc/zcash/package.nix
+++ b/pkgs/by-name/zc/zcash/package.nix
@@ -108,7 +108,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Peer-to-peer, anonymous electronic cash system";
     homepage = "https://z.cash/";
     maintainers = with lib.maintainers; [
-      rht
       tkerber
       centromere
     ];

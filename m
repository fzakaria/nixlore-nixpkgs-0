From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postfix: 3.11.7 -> 3.11.8
Date: Mon, 23 Nov 2026 20:44:53 +0000
Message-ID: <592252.patch.39a05c44e7b0@nixpkgs.nixlore.dev>
In-Reply-To: <592252@nixpkgs.nixlore.dev>
References: <592252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592252/commits/39a05c44e7b06bb7405cb56a7cd0f8239014c94a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.postfix.org/announcements/postfix-3.11.8.html
(cherry picked from commit 12709567f2609dc9fdd7193dc255b0cbc88b7c9a)
---
 pkgs/by-name/po/postfix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/postfix/package.nix b/pkgs/by-name/po/postfix/package.nix
index 0a189739b1fb..b1daae5eb1d7 100644
--- a/pkgs/by-name/po/postfix/package.nix
+++ b/pkgs/by-name/po/postfix/package.nix
@@ -78,11 +78,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "postfix";
-  version = "3.11.7";
+  version = "3.11.8";
 
   src = fetchurl {
     url = "http://ftp.porcupine.org/mirrors/postfix-release/official/postfix-${finalAttrs.version}.tar.gz";
-    hash = "sha256-ovMkI0V1NEgHIXf66DwyKkA8kmNpaZZAYgEUXauOhiU=";
+    hash = "sha256-JEvKIIyG9nitCnL/H3ROyO+SLM8zEIUfbJkv9Eu1tP8=";
   };
 
   nativeBuildInputs = [

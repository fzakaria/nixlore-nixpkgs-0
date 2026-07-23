From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeswitch: 1.10.12 -> 1.11.1
Date: Thu, 23 Jul 2026 22:02:03 +0000
Message-ID: <545048.patch.104ddd0803f6@nixpkgs.nixlore.dev>
In-Reply-To: <545048@nixpkgs.nixlore.dev>
References: <545048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545048/commits/104ddd0803f67c0a20bd41dabb7c54f51e9092a3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 34bf0414d5fc6ea5e158dcda3fffbe71f9b07197)
---
 pkgs/by-name/fr/freeswitch/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fr/freeswitch/package.nix b/pkgs/by-name/fr/freeswitch/package.nix
index c80de735f401..f8a2d2e02dc9 100644
--- a/pkgs/by-name/fr/freeswitch/package.nix
+++ b/pkgs/by-name/fr/freeswitch/package.nix
@@ -12,7 +12,7 @@
   sqlite,
   libjpeg,
   speex,
-  pcre,
+  pcre2,
   libuuid,
   ldns,
   libedit,
@@ -109,12 +109,12 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "freeswitch";
-  version = "1.10.12";
+  version = "1.11.1";
   src = fetchFromGitHub {
     owner = "signalwire";
     repo = "freeswitch";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-uOO+TpKjJkdjEp4nHzxcHtZOXqXzpkIF3dno1AX17d8=";
+    hash = "sha256-uXn5MLEsGPfRzTQJ/v3Tq1yXVIWZQwNQIyvZulMxSqU=";
   };
 
   postPatch = ''
@@ -146,7 +146,7 @@ stdenv.mkDerivation (finalAttrs: {
     readline
     libjpeg
     sqlite
-    pcre
+    pcre2
     speex
     ldns
     libedit

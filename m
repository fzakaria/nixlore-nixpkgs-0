From: "Emmanuel Rosa" <emmanuelrosa@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bisq2: 2.1.13 -> 2.1.14
Date: Fri, 16 Oct 2026 13:40:05 +0000
Message-ID: <574848.patch.d2f575249dcf@nixpkgs.nixlore.dev>
In-Reply-To: <574848@nixpkgs.nixlore.dev>
References: <574848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574848/commits/d2f575249dcf4a012d14d897b5a25f0371e7905c
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bisq2/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bi/bisq2/package.nix b/pkgs/by-name/bi/bisq2/package.nix
index 375a4475aed4..cffcf06a56f4 100644
--- a/pkgs/by-name/bi/bisq2/package.nix
+++ b/pkgs/by-name/bi/bisq2/package.nix
@@ -26,7 +26,7 @@
 }:
 
 let
-  version = "2.1.13";
+  version = "2.1.14";
 
   jdk = zulu25.override { enableJavaFX = true; };
 
@@ -50,12 +50,12 @@ let
   publicKey = {
     "E222AA02" = fetchurl {
       url = "https://github.com/bisq-network/bisq2/releases/download/v${version}/E222AA02.asc";
-      hash = "sha256-31uBpe/+0QQwFyAsoCt1TUWRm0PHfCFOGOx1M16efoE=";
+      hash = "sha256-a+fUJT8nXqhOIULiXxdqVoTymE4qBIHiU7i0YJpI1RU=";
     };
 
     "387C8307" = fetchurl {
       url = "https://github.com/bisq-network/bisq2/releases/download/v${version}/387C8307.asc";
-      hash = "sha256-PrRYZLT0xv82dUscOBgQGKNf6zwzWUDhriAffZbNpmI=";
+      hash = "sha256-9tdyU9ezFRINlInvvAj6JrUQB8i4LIs9q7ZWQhDaenU=";
     };
   };
 
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
   # nixpkgs-update: no auto update
   src = fetchurl {
     url = "https://github.com/bisq-network/bisq2/releases/download/v${version}/Bisq-${version}.deb";
-    hash = "sha256-B708w9aC5ERXCE1QnIMPkvl8clJbhyKW7+GC7Fdkyno=";
+    hash = "sha256-Tp+0+XSnqlG736mpWoXleHi80j7Xq61iJ+unEUuVh0E=";
 
     # Verify the upstream Debian package prior to extraction.
     # See https://bisq.wiki/Bisq_2#Installation
@@ -102,7 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   signature = fetchurl {
     url = "https://github.com/bisq-network/bisq2/releases/download/v${version}/Bisq-${version}.deb.asc";
-    hash = "sha256-8FQ/HVWYENCbqtG4MD40QF6eQp3iUyqPNfZkRMAUc2A=";
+    hash = "sha256-Ia6Ps2ftzmquTQmDSg+Tr26yPdnvUqhRAlUmGOg+lEk=";
   };
 
   nativeBuildInputs = [

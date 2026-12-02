From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wpa_supplicant: 2.12 -> 2.12.1
Date: Wed, 02 Dec 2026 10:05:34 +0000
Message-ID: <596531.patch.c2fb81a1c9f0@nixpkgs.nixlore.dev>
In-Reply-To: <596531@nixpkgs.nixlore.dev>
References: <596531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596531/commits/c2fb81a1c9f05d0b69246a583943af175fdfb2c8
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://lists.infradead.org/pipermail/hostap/2026-December/046152.html
Assisted-by: OpenAI Codex (GPT-6.2 Sol)
---
 pkgs/by-name/wp/wpa_supplicant/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wp/wpa_supplicant/package.nix b/pkgs/by-name/wp/wpa_supplicant/package.nix
index 49f144995205..10c248f6a495 100644
--- a/pkgs/by-name/wp/wpa_supplicant/package.nix
+++ b/pkgs/by-name/wp/wpa_supplicant/package.nix
@@ -17,13 +17,13 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.12";
+  version = "2.12.1";
 
   pname = "wpa_supplicant";
 
   src = fetchurl {
     url = "https://w1.fi/releases/wpa_supplicant-${finalAttrs.version}.tar.gz";
-    hash = "sha256-COI5N+FtAVXlXKsrUfUfvhDYChqpHE4VRCZFBZtzfvY=";
+    hash = "sha256-BoX6bNyJ4i4MkNlPaukLEsj1Lb/EEXjWEzaVDjyNI9o=";
   };
 
   patches = [

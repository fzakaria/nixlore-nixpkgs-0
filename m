From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leafnode: pcre -> pcre2
Date: Sun, 26 Jul 2026 14:35:15 +0000
Message-ID: <545974.patch.f87a03b00a64@nixpkgs.nixlore.dev>
In-Reply-To: <545974@nixpkgs.nixlore.dev>
References: <545974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545974/commits/f87a03b00a645a143b4553e46163fcb775a8e75c
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leafnode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/leafnode/package.nix b/pkgs/by-name/le/leafnode/package.nix
index 312b567d49ad..c36524bec132 100644
--- a/pkgs/by-name/le/leafnode/package.nix
+++ b/pkgs/by-name/le/leafnode/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  pcre,
+  pcre2,
   libxcrypt,
 }:
 
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   buildInputs = [
-    pcre
+    pcre2
     libxcrypt
   ];
 

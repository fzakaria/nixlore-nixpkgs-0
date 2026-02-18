From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dovecot: add missing dependency libxcrypt
Date: Wed, 18 Feb 2026 22:34:18 +0000
Message-ID: <491890.patch.ac898ef18e16@nixpkgs.nixlore.dev>
In-Reply-To: <491890@nixpkgs.nixlore.dev>
References: <491890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491890/commits/ac898ef18e16af71ef936e7f1dfcaa97b985e910
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes `nixpkgs` issue 483259.
---
 pkgs/by-name/do/dovecot/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/do/dovecot/package.nix b/pkgs/by-name/do/dovecot/package.nix
index e223af418c3a..56b5ba4d9322 100644
--- a/pkgs/by-name/do/dovecot/package.nix
+++ b/pkgs/by-name/do/dovecot/package.nix
@@ -21,6 +21,7 @@
   icu75,
   libexttextcat,
   libsodium,
+  libxcrypt,
   libstemmer,
   cyrus_sasl,
   nixosTests,
@@ -67,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     icu75
     libexttextcat
     libsodium
+    libxcrypt
     libstemmer
     cyrus_sasl.dev
   ]

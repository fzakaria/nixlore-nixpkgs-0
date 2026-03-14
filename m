From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dovecot: add missing dependency libxcrypt
Date: Sat, 14 Mar 2026 02:02:50 +0000
Message-ID: <499731.patch.c3aa8fdacb81@nixpkgs.nixlore.dev>
In-Reply-To: <499731@nixpkgs.nixlore.dev>
References: <499731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499731/commits/c3aa8fdacb81f016efff84f7c4c6568cee3affea
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes `nixpkgs` issue 483259.

(cherry picked from commit ac898ef18e16af71ef936e7f1dfcaa97b985e910)
---
 pkgs/by-name/do/dovecot/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/do/dovecot/package.nix b/pkgs/by-name/do/dovecot/package.nix
index f1be12ea7e66..44e074b041f9 100644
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
@@ -67,6 +68,7 @@ stdenv.mkDerivation rec {
     icu75
     libexttextcat
     libsodium
+    libxcrypt
     libstemmer
     cyrus_sasl.dev
   ]

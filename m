From: "Leona Maroni" <lm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] gnutls: replace knot-resolver package with knot-resolver_5
Date: Sat, 06 Dec 2025 00:13:52 +0000
Message-ID: <468271.patch.5995e0387bfc@nixpkgs.nixlore.dev>
In-Reply-To: <468271@nixpkgs.nixlore.dev>
References: <468271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468271/commits/5995e0387bfc9f5fe8e677d7805005935239e63d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 77510ce97c170deae252f05d8bb199cec34634d1)
---
 pkgs/development/libraries/gnutls/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gnutls/default.nix b/pkgs/development/libraries/gnutls/default.nix
index 04f9ebec487d..64b41a684c59 100644
--- a/pkgs/development/libraries/gnutls/default.nix
+++ b/pkgs/development/libraries/gnutls/default.nix
@@ -32,7 +32,7 @@
   emacs,
   ffmpeg,
   haskellPackages,
-  knot-resolver,
+  knot-resolver_5,
   ngtcp2-gnutls,
   ocamlPackages,
   pkgsStatic,
@@ -203,7 +203,7 @@ stdenv.mkDerivation rec {
       ffmpeg
       emacs
       qemu
-      knot-resolver
+      knot-resolver_5
       samba
       openconnect
       ;

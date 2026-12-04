From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/42] breseq: libz -> zlib
Date: Fri, 04 Dec 2026 01:08:15 +0000
Message-ID: <597288.patch.5e3167599a53@nixpkgs.nixlore.dev>
In-Reply-To: <597288@nixpkgs.nixlore.dev>
References: <597288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597288/commits/5e3167599a531434703e67a12677c901683f2c5d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 98e74b1d181c7563ae08c4766820ef5e6629f3ab)
---
 pkgs/by-name/br/breseq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/br/breseq/package.nix b/pkgs/by-name/br/breseq/package.nix
index 6a1855c6d588..f170db4e3478 100644
--- a/pkgs/by-name/br/breseq/package.nix
+++ b/pkgs/by-name/br/breseq/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   callPackage,
   nix-update-script,
-  libz,
+  zlib,
   libtool,
   bash,
   perl,
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     bash
     perl
-    libz
+    zlib
     libtool
   ];
 

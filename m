From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limine-full: 12.11.1 -> 12.11.2
Date: Fri, 27 Nov 2026 23:30:54 +0000
Message-ID: <594385.patch.3fd1900a620f@nixpkgs.nixlore.dev>
In-Reply-To: <594385@nixpkgs.nixlore.dev>
References: <594385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594385/commits/3fd1900a620f55c70462466f9e161dac3e33b898
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9a4eb305af125bf010f77431f3acc645338d402d)
---
 pkgs/by-name/li/limine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index 4741944453b2..3bbda6482495 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -47,14 +47,14 @@ in
 # as bootloader for various platforms and corresponding binary and helper files.
 stdenv.mkDerivation (finalAttrs: {
   pname = "limine";
-  version = "12.11.1";
+  version = "12.11.2";
 
   # We don't use the Git source but the release tarball, as the source has a
   # `./bootstrap` script performing network access to download resources.
   # Packaging that in Nix is very cumbersome.
   src = fetchurl {
     url = "https://github.com/Limine-Bootloader/Limine/releases/download/v${finalAttrs.version}/limine-${finalAttrs.version}.tar.gz";
-    hash = "sha256-lbS1L7r+660U1fr55zv5dNpY9o1B0XE7zEUnErrd670=";
+    hash = "sha256-mFNB3sLlHpHlwOqHF6cFtR7SpPaUCRu61Ptkcx1SKq8=";
   };
 
   enableParallelBuilding = true;

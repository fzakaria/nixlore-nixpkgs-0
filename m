From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/42] bio-gappa: libz -> zlib
Date: Fri, 04 Dec 2026 01:08:12 +0000
Message-ID: <597288.patch.01a3884108be@nixpkgs.nixlore.dev>
In-Reply-To: <597288@nixpkgs.nixlore.dev>
References: <597288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597288/commits/01a3884108bee1f156d756033056cb7ce456d890
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 84d5056080dd6427906aa495ef848b8e287dbd17)
---
 pkgs/by-name/bi/bio-gappa/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bio-gappa/package.nix b/pkgs/by-name/bi/bio-gappa/package.nix
index 38f1de2b7f60..1cf62940f571 100644
--- a/pkgs/by-name/bi/bio-gappa/package.nix
+++ b/pkgs/by-name/bi/bio-gappa/package.nix
@@ -5,7 +5,7 @@
   cmake,
   autoconf,
   pkg-config,
-  libz,
+  zlib,
   bzip2,
   xz,
   versionCheckHook,
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    libz
+    zlib
     bzip2
     xz
   ];

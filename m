From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] undo mass rebuild so I can try to build gettext-tools
Date: Sun, 27 Sep 2026 13:11:20 +0000
Message-ID: <567488.patch.68d5aa5b95e8@nixpkgs.nixlore.dev>
In-Reply-To: <567488@nixpkgs.nixlore.dev>
References: <567488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567488/commits/68d5aa5b95e8eb09b230bf400fcf1e0707118d0d
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glibc/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index c8db93132e5a..4db1dac187ed 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -33,7 +33,7 @@
   libpng ? null,
   libidn2,
   bison,
-  gettext-tools,
+  gettext,
   python3Minimal,
 }:
 
@@ -243,7 +243,7 @@ stdenv.mkDerivation (
     depsBuildBuild = [ buildPackages.stdenv.cc ];
     nativeBuildInputs = [
       bison
-      gettext-tools
+      gettext
       python3Minimal
     ]
     ++ extraNativeBuildInputs;

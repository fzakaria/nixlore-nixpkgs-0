From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuned: add missing runtime dependencies
Date: Wed, 17 Sep 2025 20:01:26 +0000
Message-ID: <443851.patch.693751e3ee58@nixpkgs.nixlore.dev>
In-Reply-To: <443851@nixpkgs.nixlore.dev>
References: <443851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443851/commits/693751e3ee58fa2a7187202de7b9910c4f4885b6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a25966040ed3b8461d1c5bc39ec452e2ccec79f0)
---
 pkgs/by-name/tu/tuned/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/tu/tuned/package.nix b/pkgs/by-name/tu/tuned/package.nix
index 4a994a43c0f9..7d672f7cb888 100644
--- a/pkgs/by-name/tu/tuned/package.nix
+++ b/pkgs/by-name/tu/tuned/package.nix
@@ -10,6 +10,7 @@
   gobject-introspection,
   hdparm,
   iproute2,
+  kmod,
   nix-update-script,
   nixosTests,
   pkg-config,
@@ -19,6 +20,7 @@
   util-linux,
   versionCheckHook,
   virt-what,
+  wirelesstools,
   wrapGAppsHook3,
 }:
 
@@ -111,8 +113,10 @@ stdenv.mkDerivation (finalAttrs: {
       gawk
       hdparm
       iproute2
+      kmod
       util-linux
       virt-what
+      wirelesstools
     ])
   ];
 

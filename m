From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stereotool: fix build
Date: Fri, 29 May 2026 07:02:24 +0000
Message-ID: <525448.patch.11bc4f0115ac@nixpkgs.nixlore.dev>
In-Reply-To: <525448@nixpkgs.nixlore.dev>
References: <525448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525448/commits/11bc4f0115ac19effb623b9fd6a0d0c59cec42f7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9d4033cb3f0c37b3750463c6a9ae40089b512967)
---
 pkgs/by-name/st/stereotool/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/st/stereotool/package.nix b/pkgs/by-name/st/stereotool/package.nix
index 1a5ccb1e7446..5b9f743539c1 100644
--- a/pkgs/by-name/st/stereotool/package.nix
+++ b/pkgs/by-name/st/stereotool/package.nix
@@ -10,6 +10,8 @@
   zlib,
   kdePackages,
   libgcc,
+  libxfixes,
+  libjack2,
   makeWrapper,
   copyDesktopItems,
   makeDesktopItem,
@@ -156,6 +158,8 @@ stdenv.mkDerivation rec {
     bzip2
     zlib
     libxpm
+    libxfixes
+    libjack2
     libgcc
   ];
 

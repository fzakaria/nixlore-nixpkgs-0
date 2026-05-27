From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stereotool: fix build
Date: Wed, 27 May 2026 20:17:16 +0000
Message-ID: <524993.patch.9d4033cb3f0c@nixpkgs.nixlore.dev>
In-Reply-To: <524993@nixpkgs.nixlore.dev>
References: <524993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524993/commits/9d4033cb3f0c37b3750463c6a9ae40089b512967
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 

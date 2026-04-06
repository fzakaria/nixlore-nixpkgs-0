From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] libosmo-sigtran: 2.1.2 -> 2.2.1
Date: Mon, 06 Apr 2026 21:15:29 +0000
Message-ID: <507380.patch.3d21962d2b8b@nixpkgs.nixlore.dev>
In-Reply-To: <507380@nixpkgs.nixlore.dev>
References: <507380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507380/commits/3d21962d2b8bdbe9bcaea54d9f4468285c57f52c
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libosmo-sigtran/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libosmo-sigtran/package.nix b/pkgs/by-name/li/libosmo-sigtran/package.nix
index 116ccc5f7211..505de3c1bd41 100644
--- a/pkgs/by-name/li/libosmo-sigtran/package.nix
+++ b/pkgs/by-name/li/libosmo-sigtran/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libosmo-sigtran";
-  version = "2.1.2";
+  version = "2.2.1";
 
   # fetchFromGitea hangs
   src = fetchgit {
     url = "https://gitea.osmocom.org/osmocom/libosmo-sigtran.git";
     rev = finalAttrs.version;
-    hash = "sha256-/TxD7lc/htm1c24rKfnlYxGsVpxawi3nh7m34mRRhUA=";
+    hash = "sha256-EBBSoSX5tImTLRP7Klhjj/YM8+4RyyJClymIXQK8DgE=";
   };
 
   configureFlags = [ "--with-systemdsystemunitdir=$out" ];

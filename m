From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lhasa: 0.4.0 -> 0.5.0
Date: Sat, 02 Aug 2025 12:47:47 +0000
Message-ID: <430362.patch.1d616f33e40e@nixpkgs.nixlore.dev>
In-Reply-To: <430362@nixpkgs.nixlore.dev>
References: <430362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430362/commits/1d616f33e40efc9a176a974cf7d7c00d3e601f0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lh/lhasa/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lh/lhasa/package.nix b/pkgs/by-name/lh/lhasa/package.nix
index ee98f0ac5c61..418c2cb35c39 100644
--- a/pkgs/by-name/lh/lhasa/package.nix
+++ b/pkgs/by-name/lh/lhasa/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "lhasa";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchurl {
     url = "https://soulsphere.org/projects/lhasa/lhasa-${version}.tar.gz";
-    sha256 = "sha256-p/yIPDBMUIVi+5P6MHpMNCsMiG/MJl8ouS3Aw5IgxbM=";
+    sha256 = "sha256-v4eFxwYJ0h62K32ueJTxOIiPiJ086Xho1QL24Tp5Kxw=";
   };
 
   meta = with lib; {

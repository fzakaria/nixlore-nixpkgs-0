From: "Federico Barbieri" <barbieri.federico96@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmage: 1.4.58-dev_2025-10-06_20-40 -> 1.4.60-dev_2-26-06-28_13-19
Date: Thu, 02 Jul 2026 20:43:14 +0000
Message-ID: <537931.patch.35f3e189a453@nixpkgs.nixlore.dev>
In-Reply-To: <537931@nixpkgs.nixlore.dev>
References: <537931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537931/commits/35f3e189a453b61656021a7fb7d0262f38a07f37
X-GitHub-Login: L1NC5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmage/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xm/xmage/package.nix b/pkgs/by-name/xm/xmage/package.nix
index 9641b093e38b..e095fc9f99af 100644
--- a/pkgs/by-name/xm/xmage/package.nix
+++ b/pkgs/by-name/xm/xmage/package.nix
@@ -5,14 +5,13 @@
   jdk8,
   unzrip,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "xmage";
-  version = "1.4.58-dev_2025-10-06_20-40";
+  version = "1.4.60-dev_2026-06-28_13-19";
 
   src = fetchurl {
     url = "https://xmage.today/files/mage-full_${finalAttrs.version}.zip";
-    sha256 = "sha256-UOtxV+ykDIH+PLjLrC66Rut92IIw2iDHWwvJ2ytmUAs=";
+    sha256 = "sha256-n6g38rE19ZSyipoOp3cnLTsJirLRXeLF1ft7gvx3bVs=";
   };
 
   preferLocalBuild = true;
@@ -53,5 +52,4 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     homepage = "http://xmage.de/";
   };
-
 })

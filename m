From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lhasa: 0.5.0 -> 0.6.0
Date: Thu, 18 Jun 2026 12:41:39 +0000
Message-ID: <532964.patch.3e4117ee6e5e@nixpkgs.nixlore.dev>
In-Reply-To: <532964@nixpkgs.nixlore.dev>
References: <532964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532964/commits/3e4117ee6e5e374a73c072697b3dbe55d30dfa38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lh/lhasa/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lh/lhasa/package.nix b/pkgs/by-name/lh/lhasa/package.nix
index 652d97098f14..4184c917417f 100644
--- a/pkgs/by-name/lh/lhasa/package.nix
+++ b/pkgs/by-name/lh/lhasa/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lhasa";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchurl {
     url = "https://soulsphere.org/projects/lhasa/lhasa-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-v4eFxwYJ0h62K32ueJTxOIiPiJ086Xho1QL24Tp5Kxw=";
+    sha256 = "sha256-mEAVQ2f3Pp2cMZb5RKEhq005jYTpIcj+j8qKkxJ0rtc=";
   };
 
   meta = {

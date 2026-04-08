From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pounce: 3.1 -> 3.2
Date: Wed, 08 Apr 2026 12:37:42 +0000
Message-ID: <507941.patch.cab784bc72d0@nixpkgs.nixlore.dev>
In-Reply-To: <507941@nixpkgs.nixlore.dev>
References: <507941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507941/commits/cab784bc72d0f967e2b1d788a2debf344b73c347
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pounce/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/pounce/package.nix b/pkgs/by-name/po/pounce/package.nix
index c8fd34f67d25..71709003900e 100644
--- a/pkgs/by-name/po/pounce/package.nix
+++ b/pkgs/by-name/po/pounce/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pounce";
-  version = "3.1";
+  version = "3.2";
 
   src = fetchzip {
     url = "https://git.causal.agency/pounce/snapshot/pounce-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-6PGiaU5sOwqO4V2PKJgIi3kI2jXsBOldEH51D7Sx9tg=";
+    sha256 = "sha256-7FAB5kNOg465x8MFTyndJD4pqxJ6Wu3av+CbXGZuxWA=";
   };
 
   buildInputs = [

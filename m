From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] biglybt: 4.1.0.0 -> 4.2.0.0
Date: Wed, 25 Nov 2026 03:03:07 +0000
Message-ID: <592800.patch.dece34a00019@nixpkgs.nixlore.dev>
In-Reply-To: <592800@nixpkgs.nixlore.dev>
References: <592800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592800/commits/dece34a00019e819c1d5ceda5aaf5e24cae3420a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/biglybt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/biglybt/package.nix b/pkgs/by-name/bi/biglybt/package.nix
index 7bacb6b2ff67..d6ca93fc3065 100644
--- a/pkgs/by-name/bi/biglybt/package.nix
+++ b/pkgs/by-name/bi/biglybt/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "biglybt";
-  version = "4.1.0.0";
+  version = "4.2.0.0";
 
   src = fetchurl {
     url = "https://github.com/BiglySoftware/BiglyBT/releases/download/v${finalAttrs.version}/GitHub_BiglyBT_unix.tar.gz";
-    hash = "sha256-P9CscKANZUZd49tPelT8fZVVaf5P5CKnq5eAbE7H6eU=";
+    hash = "sha256-kI96ZlI/BWcqRQfKPdog8m6ANq/le2/aQoaBxMdfGBo=";
   };
 
   nativeBuildInputs = [

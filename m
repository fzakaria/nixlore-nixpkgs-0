From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgpool: 4.6.4 -> 4.7.1
Date: Thu, 18 Dec 2025 16:37:34 +0000
Message-ID: <472100.patch.794114f5808e@nixpkgs.nixlore.dev>
In-Reply-To: <472100@nixpkgs.nixlore.dev>
References: <472100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472100/commits/794114f5808ecaa34b65c0c2a93a6923f416ce14
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgpool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pg/pgpool/package.nix b/pkgs/by-name/pg/pgpool/package.nix
index b6acefeccc1f..079cf7228759 100644
--- a/pkgs/by-name/pg/pgpool/package.nix
+++ b/pkgs/by-name/pg/pgpool/package.nix
@@ -11,12 +11,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pgpool-II";
-  version = "4.6.4";
+  version = "4.7.1";
 
   src = fetchurl {
     url = "https://www.pgpool.net/mediawiki/download.php?f=pgpool-II-${finalAttrs.version}.tar.gz";
     name = "pgpool-II-${finalAttrs.version}.tar.gz";
-    hash = "sha256-7w0ukamhHXN8ZHYkchnmefcYvsU1UGRhiVlO+a79KY0=";
+    hash = "sha256-nuVWQt1EUBkaZFKgqm3m0cX3F6xky8oLk2e3xYCK4UI=";
   };
 
   buildInputs = [

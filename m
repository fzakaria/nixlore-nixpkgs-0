From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ngircd: 28 -> 29
Date: Sat, 28 Nov 2026 01:23:04 +0000
Message-ID: <594416.patch.728d2b8e81d4@nixpkgs.nixlore.dev>
In-Reply-To: <594416@nixpkgs.nixlore.dev>
References: <594416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594416/commits/728d2b8e81d468c674d8056eef6895af0168e31d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngircd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ng/ngircd/package.nix b/pkgs/by-name/ng/ngircd/package.nix
index 198d4f344d8e..bbc107899336 100644
--- a/pkgs/by-name/ng/ngircd/package.nix
+++ b/pkgs/by-name/ng/ngircd/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ngircd";
-  version = "28";
+  version = "29";
 
   src = fetchurl {
     url = "https://ngircd.barton.de/pub/ngircd/ngircd-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-tIujIKkx1EWuM1xH+IqUBqIPXHHGI77l93VdBSLUNe4=";
+    sha256 = "sha256-TWgQdGGShMIwhC+GWiWG5J4WajUt5uV3/sppLSGy1fU=";
   };
 
   configureFlags = [

From: "Sir0ne" <vivian@hausofwong.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] fcitx5-ilo-sitelen: format
Date: Wed, 10 Jun 2026 09:34:23 +0000
Message-ID: <530279.patch.8d13159559a2@nixpkgs.nixlore.dev>
In-Reply-To: <530279@nixpkgs.nixlore.dev>
References: <530279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530279/commits/8d13159559a2595a72cd0700fcc59ce145a7762a
X-GitHub-Login: Sir0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-ilo-sitelen/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-ilo-sitelen/package.nix b/pkgs/by-name/fc/fcitx5-ilo-sitelen/package.nix
index e5c49d339a28..ad20c7079ce4 100644
--- a/pkgs/by-name/fc/fcitx5-ilo-sitelen/package.nix
+++ b/pkgs/by-name/fc/fcitx5-ilo-sitelen/package.nix
@@ -30,10 +30,9 @@ stdenv.mkDerivation {
   buildInputs = [
     fcitx5
   ];
-  
+
   strictDeps = true;
   __structuredAttrs = true;
-  
 
   meta = {
     description = "Input method for Sitelen Pona";

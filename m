From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adminer: 6.3.0 -> 6.3.2
Date: Mon, 07 Dec 2026 21:55:10 +0000
Message-ID: <598968.patch.7ee84c189674@nixpkgs.nixlore.dev>
In-Reply-To: <598968@nixpkgs.nixlore.dev>
References: <598968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598968/commits/7ee84c1896741ed065f718bf4223ee92eb341eaa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adminer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adminer/package.nix b/pkgs/by-name/ad/adminer/package.nix
index 38317a1463e5..435c4d5e9c91 100644
--- a/pkgs/by-name/ad/adminer/package.nix
+++ b/pkgs/by-name/ad/adminer/package.nix
@@ -9,12 +9,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "adminer";
-  version = "6.3.0";
+  version = "6.3.2";
 
   # not using fetchFromGitHub as the git repo relies on submodules that are included in the tar file
   src = fetchurl {
     url = "https://github.com/vrana/adminer/releases/download/v${finalAttrs.version}/adminer-${finalAttrs.version}.zip";
-    hash = "sha256-EebiRCrhqKsalcYy7/WCc65BKch72CJM4o3R7uAc3U8=";
+    hash = "sha256-OcCXk+kVztHOKW6GQGiYcvRcT6PYizT681GuSDdmNZI=";
   };
 
   nativeBuildInputs = [

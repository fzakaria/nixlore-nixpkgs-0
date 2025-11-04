From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] di: 6.0.0 -> 6.2.2.2
Date: Tue, 04 Nov 2025 00:36:32 +0000
Message-ID: <458292.patch.0b1226098e8a@nixpkgs.nixlore.dev>
In-Reply-To: <458292@nixpkgs.nixlore.dev>
References: <458292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458292/commits/0b1226098e8a768313d72c871c6db0b86033bf3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/di/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/di/package.nix b/pkgs/by-name/di/di/package.nix
index 0e37012325dd..fe45f1438216 100644
--- a/pkgs/by-name/di/di/package.nix
+++ b/pkgs/by-name/di/di/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "di";
-  version = "6.0.0";
+  version = "6.2.2.2";
 
   src = fetchurl {
     url = "mirror://sourceforge/diskinfo-di/${pname}-${version}.tar.gz";
-    sha256 = "sha256-e2Y+TbBEsfpJhr0Bj4J8GOlv5tH5o2cy3LsEUOf1GMs=";
+    sha256 = "sha256-Ge7rfrytMGGueBTNrlWTrM+yuyYc4keVpgSigsv8YP4=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kreya: 1.19.0 -> 1.19.1
Date: Sat, 14 Mar 2026 01:18:18 +0000
Message-ID: <499725.patch.c0c720d864b4@nixpkgs.nixlore.dev>
In-Reply-To: <499725@nixpkgs.nixlore.dev>
References: <499725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499725/commits/c0c720d864b4881545787c5204084d08dd7e1079
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/kreya/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kr/kreya/package.nix b/pkgs/by-name/kr/kreya/package.nix
index 5743473e71ce..be353c90ee5a 100644
--- a/pkgs/by-name/kr/kreya/package.nix
+++ b/pkgs/by-name/kr/kreya/package.nix
@@ -23,11 +23,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "kreya";
-  version = "1.19.0";
+  version = "1.19.1";
 
   src = fetchurl {
     url = "https://stable-downloads.kreya.app/${finalAttrs.version}/Kreya-linux-x64.tar.gz";
-    hash = "sha256-JyUdTLW6dYwYTVlyhCph7LDuCF4mdrQTnhcv/qmeuIc=";
+    hash = "sha256-l1LeQv2QKI57bXwqi9KMCDtuDiuawLLq1ysx6SbmHKI=";
   };
 
   nativeBuildInputs = [

From: "DamareonC" <markeec2002@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] railway-wallet: 5.22.4 -> 5.24.13
Date: Fri, 23 Jan 2026 04:09:41 +0000
Message-ID: <482917.patch.160fbbd9d9ab@nixpkgs.nixlore.dev>
In-Reply-To: <482917@nixpkgs.nixlore.dev>
References: <482917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482917/commits/160fbbd9d9abe56769d67c5676f0cc95b7546041
X-GitHub-Login: DamareonC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/railway-wallet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/railway-wallet/package.nix b/pkgs/by-name/ra/railway-wallet/package.nix
index d49aaec2096a..d21f4a4149b4 100644
--- a/pkgs/by-name/ra/railway-wallet/package.nix
+++ b/pkgs/by-name/ra/railway-wallet/package.nix
@@ -5,11 +5,11 @@
 }:
 appimageTools.wrapType2 rec {
   pname = "railway-wallet";
-  version = "5.22.4";
+  version = "5.24.13";
 
   src = fetchurl {
-    url = "https://github.com/Railway-Wallet/Railway-Wallet/releases/download/v${version}/Railway-v${version}-linux-x86_64.AppImage";
-    hash = "sha256-ikVDbUQOAx1626qtmzObu5Uzppz/PZPTPB4/LWoWZmI=";
+    url = "https://github.com/Railway-Wallet/Railway-Wallet/releases/download/v${version}/Railway.linux.x86_64.AppImage";
+    hash = "sha256-e1itj0wxlX2WqyDynxBeLi06bzxwz2/cR9RuOfCLxF8=";
   };
 
   meta = {

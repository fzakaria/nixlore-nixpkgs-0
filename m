From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rambox: 3.1.2 -> 3.2.0
Date: Fri, 13 Nov 2026 02:45:37 +0000
Message-ID: <587481.patch.827455e538ad@nixpkgs.nixlore.dev>
In-Reply-To: <587481@nixpkgs.nixlore.dev>
References: <587481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587481/commits/827455e538ad72ba78f54d60f416d6705cd2ae58
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rambox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rambox/package.nix b/pkgs/by-name/ra/rambox/package.nix
index 4b9ef52c7834..a4f54add4e06 100644
--- a/pkgs/by-name/ra/rambox/package.nix
+++ b/pkgs/by-name/ra/rambox/package.nix
@@ -7,11 +7,11 @@
 
 appimageTools.wrapType2 rec {
   pname = "rambox";
-  version = "3.1.2";
+  version = "3.2.0";
 
   src = fetchurl {
     url = "https://github.com/ramboxapp/download/releases/download/v${version}/Rambox-${version}-linux-x64.AppImage";
-    hash = "sha256-pkEcISP1DbiaBQk2tqjpnAlTHMqdb4n3vjMsBLu5+3c=";
+    hash = "sha256-v+zf28sn2LlEs33ZQBsNgvIO6aTcM6EJJVwrcJoArwE=";
   };
 
   desktopItem = makeDesktopItem {

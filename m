From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lunar-client: 3.7.25 -> 3.7.29
Date: Mon, 02 Nov 2026 01:41:26 +0000
Message-ID: <582042.patch.ea05c9e02c77@nixpkgs.nixlore.dev>
In-Reply-To: <582042@nixpkgs.nixlore.dev>
References: <582042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582042/commits/ea05c9e02c7736f9f303c0920909ec08f6f24c3f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lunar-client/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lu/lunar-client/package.nix b/pkgs/by-name/lu/lunar-client/package.nix
index 41ce92dd7c63..1870c5d0721d 100644
--- a/pkgs/by-name/lu/lunar-client/package.nix
+++ b/pkgs/by-name/lu/lunar-client/package.nix
@@ -7,11 +7,11 @@
 
 appimageTools.wrapType2 rec {
   pname = "lunarclient";
-  version = "3.7.25";
+  version = "3.7.29";
 
   src = fetchurl {
-    url = "https://launcher-releases.lunarclientprod.com/master/6e18b5a4f4ebbd4c7ecff572f1700cedce1f248bcb157adce5ec49be9e081a23/Lunar%20Client-3.7.25-ow.AppImage";
-    hash = "sha512-QNa9MMFBX4VPjsG4PaO5t8UIevwep4f9CwME6/3j/NhG3I1xbM7LSklVZEUGEX7rMy//QbcnCKyzwB7luGXH7A==";
+    url = "https://launcher-releases.lunarclientprod.com/master/6e18b5a4f4ebbd4c7ecff572f1700cedce1f248bcb157adce5ec49be9e081a23/Lunar%20Client-3.7.29-ow.AppImage";
+    hash = "sha512-dUXEKkyhJ39JgCxQwP4W5qQ608aIhVP+vOHOhxkdfff77ZCia9nczLoPXm2Ijpy9KI0V5/KKu1FMBp50z7Lt5g==";
   };
 
   nativeBuildInputs = [ makeWrapper ];

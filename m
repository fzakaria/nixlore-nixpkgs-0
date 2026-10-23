From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lunar-client: 3.7.17 -> 3.7.25
Date: Fri, 23 Oct 2026 10:50:03 +0000
Message-ID: <577755.patch.5024fe7bcbd9@nixpkgs.nixlore.dev>
In-Reply-To: <577755@nixpkgs.nixlore.dev>
References: <577755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577755/commits/5024fe7bcbd9c73c0af9d021c3f8afb9929892a1
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lunar-client/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lu/lunar-client/package.nix b/pkgs/by-name/lu/lunar-client/package.nix
index 4d8c80897256..41ce92dd7c63 100644
--- a/pkgs/by-name/lu/lunar-client/package.nix
+++ b/pkgs/by-name/lu/lunar-client/package.nix
@@ -7,11 +7,11 @@
 
 appimageTools.wrapType2 rec {
   pname = "lunarclient";
-  version = "3.7.17";
+  version = "3.7.25";
 
   src = fetchurl {
-    url = "https://launcherupdates.lunarclientcdn.com/Lunar%20Client-${version}-ow.AppImage";
-    hash = "sha512-qAiOVtqZJMRi1dWPtHhy/MeUAoGcVw+WzUM1U8sSn3Ojf+7SFJgaz451kVKPDyBT0jelwy4bZ6nmaEyiy0wZwQ==";
+    url = "https://launcher-releases.lunarclientprod.com/master/6e18b5a4f4ebbd4c7ecff572f1700cedce1f248bcb157adce5ec49be9e081a23/Lunar%20Client-3.7.25-ow.AppImage";
+    hash = "sha512-QNa9MMFBX4VPjsG4PaO5t8UIevwep4f9CwME6/3j/NhG3I1xbM7LSklVZEUGEX7rMy//QbcnCKyzwB7luGXH7A==";
   };
 
   nativeBuildInputs = [ makeWrapper ];

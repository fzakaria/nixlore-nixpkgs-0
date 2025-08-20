From: =?utf-8?q?Alexander_Lagerstr=C3=B6m?= <edika32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odafileconverter: 25.12.0.0 -> 26.7.0.0
Date: Wed, 20 Aug 2025 14:17:29 +0000
Message-ID: <435275.patch.526a6fed057c@nixpkgs.nixlore.dev>
In-Reply-To: <435275@nixpkgs.nixlore.dev>
References: <435275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435275/commits/526a6fed057c619f2e585e9706ac8956f07eda7a
X-GitHub-Login: lagerstrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odafileconverter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/od/odafileconverter/package.nix b/pkgs/by-name/od/odafileconverter/package.nix
index 78d18506c27f..60ba539566ae 100644
--- a/pkgs/by-name/od/odafileconverter/package.nix
+++ b/pkgs/by-name/od/odafileconverter/package.nix
@@ -22,12 +22,12 @@ stdenv.mkDerivation rec {
   # To obtain the version you will need to run the following command:
   #
   # dpkg-deb -I ${odafileconverter.src} | grep Version
-  version = "25.12.0.0";
+  version = "26.7.0.0";
 
   src = fetchurl {
     # NB: this URL is not stable (i.e. the underlying file and the corresponding version will change over time)
-    url = "https://www.opendesign.com/guestfiles/get?filename=ODAFileConverter_QT6_lnxX64_8.3dll_25.12.deb";
-    hash = "sha256-bc5gFg7101GKqiKAx1w7DpoO24d3JpFccPKUUAfOrdw=";
+    url = "https://www.opendesign.com/guestfiles/get?filename=ODAFileConverter_QT6_lnxX64_8.3dll_26.7.deb";
+    hash = "sha256-MqST9Se66OJ+L0IKzuZkkFjCl3nb07gTO17j+lOWrHI=";
   };
 
   buildInputs = [

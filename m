From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cups-kyocera-ecosys-m552x-p502x: fix URL
Date: Tue, 25 Nov 2025 10:49:46 +0000
Message-ID: <464884.patch.fe15a175dd73@nixpkgs.nixlore.dev>
In-Reply-To: <464884@nixpkgs.nixlore.dev>
References: <464884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464884/commits/fe15a175dd7304ad12aa90d7910c2806d85784f6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e04687d8ee7bc1e747380a8f580f5989bbb0a9c4)
---
 pkgs/by-name/cu/cups-kyocera-ecosys-m552x-p502x/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/cups-kyocera-ecosys-m552x-p502x/package.nix b/pkgs/by-name/cu/cups-kyocera-ecosys-m552x-p502x/package.nix
index 04f09967942c..6d401f9c97fa 100644
--- a/pkgs/by-name/cu/cups-kyocera-ecosys-m552x-p502x/package.nix
+++ b/pkgs/by-name/cu/cups-kyocera-ecosys-m552x-p502x/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation {
   version = "8.1602";
 
   src = fetchzip {
-    url = "https://www.kyoceradocumentsolutions.de/content/download-center/de/drivers/all/Linux_8_1602_ECOSYS_M5521_5526_P5021_5026_zip.download.zip";
+    url = "https://www.kyoceradocumentsolutions.de/content/dam/download-center-cf/de/drivers/all/Linux_8_1602_ECOSYS_M5521_5526_P5021_5026_zip.download.zip";
     sha256 = "sha256-XDH5deZmWNghfoO7JaYYvnVq++mbQ8RwLY57L2CKYaY=";
   };
 

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.rtw88: 0-unstable-2025-08-09 -> 0-unstable-2025-09-05
Date: Sun, 07 Sep 2025 20:45:20 +0000
Message-ID: <441038.patch.65f13dbba1fc@nixpkgs.nixlore.dev>
In-Reply-To: <441038@nixpkgs.nixlore.dev>
References: <441038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441038/commits/65f13dbba1fc31fedb8f5c57ecab3f319e8fc4cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rtw88/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rtw88/default.nix b/pkgs/os-specific/linux/rtw88/default.nix
index f501e5c6a317..12b10c58c598 100644
--- a/pkgs/os-specific/linux/rtw88/default.nix
+++ b/pkgs/os-specific/linux/rtw88/default.nix
@@ -12,13 +12,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "rtw88";
-  version = "0-unstable-2025-08-09";
+  version = "0-unstable-2025-09-05";
 
   src = fetchFromGitHub {
     owner = "lwfinger";
     repo = "rtw88";
-    rev = "52072d874840f28c247b27f5d799f2c5c88a7e61";
-    hash = "sha256-Lu3ol0iKfM9/SJ5lieh4A28h02Stc971ZypfiB2BWJ0=";
+    rev = "bb0ed9d5709afd30e928d2d11f7b650e03c8c72b";
+    hash = "sha256-ySIj9ZSIwdsn3WDFZ48xUGTFLA1BMU+hjvpDwifq4k4=";
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;

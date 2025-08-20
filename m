From: "Maxim Moskalets" <Maxim.Moskalets@kaspersky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yandex-music: fix broken hashes and json content
Date: Wed, 20 Aug 2025 20:12:07 +0000
Message-ID: <435378.patch.91300767b76a@nixpkgs.nixlore.dev>
In-Reply-To: <435378@nixpkgs.nixlore.dev>
References: <435378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435378/commits/91300767b76aa420768fb798140333e9aa40d873
X-GitHub-Login: maxmosk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yandex-music/package.nix  | 2 +-
 pkgs/by-name/ya/yandex-music/ym_info.json | 8 ++++----
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ya/yandex-music/package.nix b/pkgs/by-name/ya/yandex-music/package.nix
index f00570d168aa..f4162f4d0bd8 100644
--- a/pkgs/by-name/ya/yandex-music/package.nix
+++ b/pkgs/by-name/ya/yandex-music/package.nix
@@ -35,7 +35,7 @@ stdenvNoCC.mkDerivation rec {
     owner = "cucumber-sp";
     repo = "yandex-music-linux";
     rev = "v${version}";
-    hash = "sha256-/PpIlje7wXHTEI/ymbPsX3k7uYNKMrcjHrmfnr6QNo4=";
+    hash = "sha256-R9RjbjxrBCEN3G9oSmg22SsxKEpzdPCwIRdfe3XrRzU=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ya/yandex-music/ym_info.json b/pkgs/by-name/ya/yandex-music/ym_info.json
index fbb598419f3b..de1342564f7f 100644
--- a/pkgs/by-name/ya/yandex-music/ym_info.json
+++ b/pkgs/by-name/ya/yandex-music/ym_info.json
@@ -1,6 +1,6 @@
 {
-  "version": "5.57.0",
-  "exe_name": "Yandex_Music_x64_5.57.0.exe",
-  "exe_link": "https://music-desktop-application.s3.yandex.net/stable/Yandex_Music_x64_5.57.0.exe",
-  "exe_hash": "sha256-FIr77eH0ksKSLDJBbyTSd/Qkwd1UFc/VFJ3GEnbOD90="
+  "version": "5.61.1",
+  "exe_name": "Yandex_Music_x64_5.61.1.exe",
+  "exe_link": "https://music-desktop-application.s3.yandex.net/stable/Yandex_Music_x64_5.61.1.exe",
+  "exe_hash": "sha256-towDiKd7mYK/z32vwVgKvgdC/xMtoFSi3S1HTMAvgjo="
 }

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.rtw88: 0-unstable-2025-12-28 -> 0-unstable-2026-02-12
Date: Tue, 17 Feb 2026 00:34:59 +0000
Message-ID: <491219.patch.4f52463b9ac1@nixpkgs.nixlore.dev>
In-Reply-To: <491219@nixpkgs.nixlore.dev>
References: <491219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491219/commits/4f52463b9ac17784a1bf682ed249d83f8ccdd0e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rtw88/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rtw88/default.nix b/pkgs/os-specific/linux/rtw88/default.nix
index d3f8d6cea807..07434bbf4a5b 100644
--- a/pkgs/os-specific/linux/rtw88/default.nix
+++ b/pkgs/os-specific/linux/rtw88/default.nix
@@ -12,13 +12,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "rtw88";
-  version = "0-unstable-2025-12-28";
+  version = "0-unstable-2026-02-12";
 
   src = fetchFromGitHub {
     owner = "lwfinger";
     repo = "rtw88";
-    rev = "2dd31d98c8a26e156f06bbcfb7a957fb452e2f83";
-    hash = "sha256-vqOBRfbzMtQ27T9Bmeop8KDw7c83scM4c/n3VjKKHSI=";
+    rev = "4e777cb6088f95c16ab3da9458ef78db43010d04";
+    hash = "sha256-8qDSDz6pliZMal1Nt/KufZ42TYHlQuMgZwhm23Qr9pk=";
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;

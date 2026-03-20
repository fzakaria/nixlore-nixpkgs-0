From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.rtw88: 0-unstable-2026-02-12 -> 0-unstable-2026-10-24
Date: Fri, 20 Mar 2026 14:03:00 +0000
Message-ID: <501645.patch.d9535bc469e3@nixpkgs.nixlore.dev>
In-Reply-To: <501645@nixpkgs.nixlore.dev>
References: <501645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501645/commits/d9535bc469e32d8ca19b39529095de9ee445127a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rtw88/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rtw88/default.nix b/pkgs/os-specific/linux/rtw88/default.nix
index 9ab37ecad449..b6562fc4f388 100644
--- a/pkgs/os-specific/linux/rtw88/default.nix
+++ b/pkgs/os-specific/linux/rtw88/default.nix
@@ -12,13 +12,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "rtw88";
-  version = "0-unstable-2026-02-12";
+  version = "0-unstable-2026-10-24";
 
   src = fetchFromGitHub {
     owner = "lwfinger";
     repo = "rtw88";
-    rev = "4e777cb6088f95c16ab3da9458ef78db43010d04";
-    hash = "sha256-8qDSDz6pliZMal1Nt/KufZ42TYHlQuMgZwhm23Qr9pk=";
+    rev = "f1dd7c3a5b87478ab23c3dbb1f8f0d6b82f3f71c";
+    hash = "sha256-KPTfbRW2Hl2EUeY9CkcveBX1mxluJSwf4JWJ+xkwEqE=";
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;

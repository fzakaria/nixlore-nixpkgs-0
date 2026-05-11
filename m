From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttf-tw-moe: 2020-11-14 -> 2026-05-11
Date: Mon, 11 May 2026 19:02:32 +0000
Message-ID: <519113.patch.57b1bf0f3096@nixpkgs.nixlore.dev>
In-Reply-To: <519113@nixpkgs.nixlore.dev>
References: <519113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519113/commits/57b1bf0f30968f386137d72e6b04b99f46bd7cbe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttf-tw-moe/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tt/ttf-tw-moe/package.nix b/pkgs/by-name/tt/ttf-tw-moe/package.nix
index 6d9964d0581c..db9b43789c67 100644
--- a/pkgs/by-name/tt/ttf-tw-moe/package.nix
+++ b/pkgs/by-name/tt/ttf-tw-moe/package.nix
@@ -6,11 +6,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "ttf-tw-moe";
-  version = "2020-11-14";
+  version = "2026-05-11";
 
   src = fetchzip {
     url = "https://github.com/Jiehong/TW-fonts/archive/${version}.zip";
-    hash = "sha256-9gy8xO93ViIPmpg1du0DbXVCR2FowourLH8nP9d6HK0=";
+    hash = "sha256-IlAYR0/wxL+tOI7X4t5eypTMqxMCLpTp9jCM7512SNk=";
   };
 
   installPhase = ''

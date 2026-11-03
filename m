From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alacritty-theme: 0-unstable-2026-09-11 -> 0-unstable-2026-10-29
Date: Tue, 03 Nov 2026 11:52:03 +0000
Message-ID: <582654.patch.94a02ecc15b2@nixpkgs.nixlore.dev>
In-Reply-To: <582654@nixpkgs.nixlore.dev>
References: <582654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582654/commits/94a02ecc15b2af5ea5bd8a616c4d0228f59a280b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alacritty-theme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alacritty-theme/package.nix b/pkgs/by-name/al/alacritty-theme/package.nix
index a1662517296d..3cc8b1a2eb16 100644
--- a/pkgs/by-name/al/alacritty-theme/package.nix
+++ b/pkgs/by-name/al/alacritty-theme/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "alacritty-theme";
-  version = "0-unstable-2026-09-11";
+  version = "0-unstable-2026-10-29";
 
   src = fetchFromGitHub {
     owner = "alacritty";
     repo = "alacritty-theme";
-    rev = "ab88d5a80d676b5dc6157e91aba8067f2078dc94";
-    hash = "sha256-fNkRZhb+dfWXnb1iq3dS9ntwodKQ3lgTbUZ+VQGvffA=";
+    rev = "95615789c5eddee1c5407a520cd9959a86fa4716";
+    hash = "sha256-2csu0UVt5o8lVp6YO4A7Va35QV4ZqkMd3JZSNBus1hk=";
     sparseCheckout = [ "themes" ];
   };
 

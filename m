From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-wallpaperengine: 0-unstable-2026-06-09 -> 0.0.1-unstable-2026-06-09
Date: Wed, 05 Aug 2026 04:41:54 +0000
Message-ID: <549387.patch.ad45f86426e5@nixpkgs.nixlore.dev>
In-Reply-To: <549387@nixpkgs.nixlore.dev>
References: <549387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549387/commits/ad45f86426e5fce42721bcb1804252ea7afb4d99
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linux-wallpaperengine/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/linux-wallpaperengine/package.nix b/pkgs/by-name/li/linux-wallpaperengine/package.nix
index d7769047dd3d..eb899fee9a2c 100644
--- a/pkgs/by-name/li/linux-wallpaperengine/package.nix
+++ b/pkgs/by-name/li/linux-wallpaperengine/package.nix
@@ -54,7 +54,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "linux-wallpaperengine";
-  version = "0-unstable-2026-06-09";
+  version = "0.0.1-unstable-2026-06-09";
 
   src = fetchFromGitHub {
     owner = "Almamu";

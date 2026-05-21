From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eww: 0.6.0-unstable-2026-03-05 -> 0-unstable-2026-03-05
Date: Thu, 21 May 2026 01:22:53 +0000
Message-ID: <522445.patch.cafb0c38490b@nixpkgs.nixlore.dev>
In-Reply-To: <522445@nixpkgs.nixlore.dev>
References: <522445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522445/commits/cafb0c38490b8eec8a6cbb0ed8efe6c15f77137e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ew/eww/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ew/eww/package.nix b/pkgs/by-name/ew/eww/package.nix
index b079226da18d..4a5e21b747de 100644
--- a/pkgs/by-name/ew/eww/package.nix
+++ b/pkgs/by-name/ew/eww/package.nix
@@ -15,7 +15,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "eww";
-  version = "0.6.0-unstable-2026-03-05";
+  version = "0-unstable-2026-03-05";
 
   src = fetchFromGitHub {
     owner = "elkowar";

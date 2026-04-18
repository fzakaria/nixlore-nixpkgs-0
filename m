From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] retroarch-assets: 1.22.0-unstable-2026-04-09 -> 1.22.0-unstable-2026-04-11
Date: Sat, 18 Apr 2026 18:20:31 +0000
Message-ID: <511199.patch.edf1e54ca552@nixpkgs.nixlore.dev>
In-Reply-To: <511199@nixpkgs.nixlore.dev>
References: <511199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511199/commits/edf1e54ca5526aa64f3546c2b274d1ef7089670c
X-GitHub-Login: svenpol08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retroarch-assets/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/retroarch-assets/package.nix b/pkgs/by-name/re/retroarch-assets/package.nix
index ae22101f70b0..13c945338674 100644
--- a/pkgs/by-name/re/retroarch-assets/package.nix
+++ b/pkgs/by-name/re/retroarch-assets/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "retroarch-assets";
-  version = "1.22.0-unstable-2026-04-09";
+  version = "1.22.0-unstable-2026-04-11";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "retroarch-assets";
-    rev = "9ba4071d04cbd00404a52b5c6c41cf9d3cf218fb";
-    hash = "sha256-K3EtqRStUSJwRxX0OeFPtnjuX0aV5DHcr/d4YvZgb1c=";
+    rev = "cd17f64cff4eaff187a0702d17520ccb9a760fe3";
+    hash = "sha256-v+zHGv7hMZ0Esq36hb+CvfnxEUtDjCAWwrRxmtLiiGY=";
   };
 
   makeFlags = [

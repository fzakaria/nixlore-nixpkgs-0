From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mt-st: 1.8 -> 1.9
Date: Sat, 14 Nov 2026 19:50:59 +0000
Message-ID: <588319.patch.44c1740df7b6@nixpkgs.nixlore.dev>
In-Reply-To: <588319@nixpkgs.nixlore.dev>
References: <588319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588319/commits/44c1740df7b67f11eed26ca99bec9fa67bfd52e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mt/mt-st/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mt/mt-st/package.nix b/pkgs/by-name/mt/mt-st/package.nix
index c5725bc4c6e0..b10cf26c995a 100644
--- a/pkgs/by-name/mt/mt-st/package.nix
+++ b/pkgs/by-name/mt/mt-st/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mt-st";
-  version = "1.8";
+  version = "1.9";
 
   src = fetchFromGitHub {
     owner = "iustin";
     repo = "mt-st";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Sl+/v+ko3K4npY/M49H1YDxqOMy923qcAkTohi5Xg70=";
+    hash = "sha256-AptSSnCKpQOF7kRkGbKyHgwMDVn3c4kgNBOF2g++06Y=";
   };
 
   installFlags = [

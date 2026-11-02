From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffoscope: 335 -> 336
Date: Mon, 02 Nov 2026 21:09:50 +0000
Message-ID: <582413.patch.1f509957c2d9@nixpkgs.nixlore.dev>
In-Reply-To: <582413@nixpkgs.nixlore.dev>
References: <582413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582413/commits/1f509957c2d9a9bf204b31dc416b01014d9b9e17
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diffoscope/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index 50a92830e0aa..9d4f66a2eba4 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -112,12 +112,12 @@ in
 # Note: when upgrading this package, please run the list-missing-tools.sh script as described below!
 python.pkgs.buildPythonApplication rec {
   pname = "diffoscope";
-  version = "335";
+  version = "336";
   pyproject = true;
 
   src = fetchurl {
     url = "https://diffoscope.org/archive/diffoscope-${version}.tar.bz2";
-    hash = "sha256-p75RLa6IHlUqBlkp/lQT8LCZUUQrM9TGuhlC5HB2mwg=";
+    hash = "sha256-cN/fO+kNzEEEu1tM4fOIk+iXugRWD74pSYQx2/5G4yI=";
   };
 
   outputs = [

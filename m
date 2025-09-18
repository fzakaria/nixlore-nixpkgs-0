From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpiboot: 20250227-132106 -> 20250908-162618-bookworm
Date: Thu, 18 Sep 2025 23:07:45 +0000
Message-ID: <444159.patch.c83627fa3071@nixpkgs.nixlore.dev>
In-Reply-To: <444159@nixpkgs.nixlore.dev>
References: <444159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444159/commits/c83627fa307172b844f4b320e44e58a9f4a21c71
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpiboot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rp/rpiboot/package.nix b/pkgs/by-name/rp/rpiboot/package.nix
index 373362a2c02c..06b26c3fe863 100644
--- a/pkgs/by-name/rp/rpiboot/package.nix
+++ b/pkgs/by-name/rp/rpiboot/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "rpiboot";
-  version = "20250227-132106";
+  version = "20250908-162618-bookworm";
 
   src = fetchFromGitHub {
     owner = "raspberrypi";
     repo = "usbboot";
     tag = version;
-    hash = "sha256-WccnaIUF5M080M4vg5NzBCLpLVcE7ts/oJJE8CLRi8A=";
+    hash = "sha256-BJOm8VBEbrUasYwuV8NqwmsolJzmaqIaxYqj9EkU5hc=";
     fetchSubmodules = true;
   };
 

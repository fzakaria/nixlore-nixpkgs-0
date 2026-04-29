From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psftools: 1.1.2 -> 1.1.3
Date: Wed, 29 Apr 2026 12:56:46 +0000
Message-ID: <514728.patch.776365d626e6@nixpkgs.nixlore.dev>
In-Reply-To: <514728@nixpkgs.nixlore.dev>
References: <514728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514728/commits/776365d626e6ea098e7b9692bb67431c0d071ce3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psftools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ps/psftools/package.nix b/pkgs/by-name/ps/psftools/package.nix
index d9d3bbf003e3..a715e656b220 100644
--- a/pkgs/by-name/ps/psftools/package.nix
+++ b/pkgs/by-name/ps/psftools/package.nix
@@ -5,10 +5,10 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "psftools";
-  version = "1.1.2";
+  version = "1.1.3";
   src = fetchurl {
     url = "https://www.seasip.info/Unix/PSF/psftools-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-d/XlKPqYy9x8KNT+8G6zv9ST/uU53Tg4pYrlA17Jh94=";
+    sha256 = "sha256-uiPWgJblAMKpM79L1FrJg4RzJ0D/XenkfUXNTmvq9B8=";
   };
   outputs = [
     "out"

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wdiff: 1.2.2 -> 1.2.3
Date: Thu, 13 Aug 2026 12:36:52 +0000
Message-ID: <552279.patch.3a7d81a10221@nixpkgs.nixlore.dev>
In-Reply-To: <552279@nixpkgs.nixlore.dev>
References: <552279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552279/commits/3a7d81a1022112513357dceceed2d210284cc8e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wd/wdiff/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wd/wdiff/package.nix b/pkgs/by-name/wd/wdiff/package.nix
index 42780f91dc81..edbe0208e31c 100644
--- a/pkgs/by-name/wd/wdiff/package.nix
+++ b/pkgs/by-name/wd/wdiff/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wdiff";
-  version = "1.2.2";
+  version = "1.2.3";
 
   src = fetchurl {
     url = "mirror://gnu/wdiff/wdiff-${finalAttrs.version}.tar.gz";
-    sha256 = "0sxgg0ms5lhi4aqqvz1rj4s77yi9wymfm3l3gbjfd1qchy66kzrl";
+    sha256 = "sha256-KaRFfrDtNckC5nMtcfJeHWx/5/oO2g+2w3HtZ3m0n9Y=";
   };
 
   # for makeinfo

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddcutil: 2.2.7 -> 3.0.2
Date: Fri, 06 Nov 2026 06:36:14 +0000
Message-ID: <583884.patch.7c4669be93ed@nixpkgs.nixlore.dev>
In-Reply-To: <583884@nixpkgs.nixlore.dev>
References: <583884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583884/commits/7c4669be93edb04d65c704e4e0b1e4568fa5df1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddcutil/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dd/ddcutil/package.nix b/pkgs/by-name/dd/ddcutil/package.nix
index ee07d11f47ea..f5c7bc5e768b 100644
--- a/pkgs/by-name/dd/ddcutil/package.nix
+++ b/pkgs/by-name/dd/ddcutil/package.nix
@@ -18,11 +18,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ddcutil";
-  version = "2.2.7";
+  version = "3.0.2";
 
   src = fetchurl {
     url = "https://www.ddcutil.com/tarballs/ddcutil-${finalAttrs.version}.tar.gz";
-    hash = "sha256-GaxmBM8Rd7pWZm+KaCWB5x6Jc70Gx8jc8DNnTkqqpkg=";
+    hash = "sha256-Lrzwx17iHiL8wYbXPcOKLcTNeilqwf72bXQOeV2sgNk=";
   };
 
   nativeBuildInputs = [

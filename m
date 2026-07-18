From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdiff3: 1.12.4 -> 1.12.6
Date: Sat, 18 Jul 2026 01:37:00 +0000
Message-ID: <543098.patch.f82cde464b9a@nixpkgs.nixlore.dev>
In-Reply-To: <543098@nixpkgs.nixlore.dev>
References: <543098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543098/commits/f82cde464b9adecebbb03a44cf70ec6f70c094d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kd/kdiff3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kd/kdiff3/package.nix b/pkgs/by-name/kd/kdiff3/package.nix
index e3000e2143b6..9175c6114565 100644
--- a/pkgs/by-name/kd/kdiff3/package.nix
+++ b/pkgs/by-name/kd/kdiff3/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kdiff3";
-  version = "1.12.4";
+  version = "1.12.6";
 
   src = fetchurl {
     url = "mirror://kde/stable/kdiff3/kdiff3-${finalAttrs.version}.tar.xz";
-    hash = "sha256-RpCjWqkzsZJ1HdWQprT1P+86qVAkY3ERKtbocvaybss=";
+    hash = "sha256-7eqiMTy3S2UJWNJM2YswC3MXOsipyHBn3mK6vwK6o3w=";
   };
 
   nativeBuildInputs = [

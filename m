From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfe: 2.1.11 -> 2.1.13
Date: Mon, 12 Oct 2026 12:48:55 +0000
Message-ID: <573184.patch.63b2ad59fee4@nixpkgs.nixlore.dev>
In-Reply-To: <573184@nixpkgs.nixlore.dev>
References: <573184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573184/commits/63b2ad59fee4ac9c1676464f3982b6a1c95467c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfe/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfe/package.nix b/pkgs/by-name/xf/xfe/package.nix
index 30d9ba2a966e..02b0997f0c90 100644
--- a/pkgs/by-name/xf/xfe/package.nix
+++ b/pkgs/by-name/xf/xfe/package.nix
@@ -18,11 +18,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfe";
-  version = "2.1.11";
+  version = "2.1.13";
 
   src = fetchurl {
     url = "mirror://sourceforge/xfe/xfe-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-6ooSp7A7wOCHZZZ/n9jipr0MXrkAkvfwIMf5x2RWqO0=";
+    sha256 = "sha256-Unh1Dz7341sH3+ugawCc3NIWJgCbEx1bwUeapDUF5vI=";
   };
 
   nativeBuildInputs = [

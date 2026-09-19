From: "mm14141" <278230841+mm14141@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krita: 6.0.3 -> 6.0.4
Date: Sat, 19 Sep 2026 21:13:26 +0000
Message-ID: <565048.patch.43b4c43cf9f6@nixpkgs.nixlore.dev>
In-Reply-To: <565048@nixpkgs.nixlore.dev>
References: <565048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565048/commits/43b4c43cf9f6e853197a797d79e9596e43a2b151
X-GitHub-Login: mm14141
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/krita-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kr/krita-unwrapped/package.nix b/pkgs/by-name/kr/krita-unwrapped/package.nix
index 89be7215ef54..a08ef57dd1cb 100644
--- a/pkgs/by-name/kr/krita-unwrapped/package.nix
+++ b/pkgs/by-name/kr/krita-unwrapped/package.nix
@@ -37,10 +37,10 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "krita-unwrapped";
 
-  version = "6.0.3";
+  version = "6.0.4";
   src = fetchurl {
     url = "mirror://kde/stable/krita/${finalAttrs.version}/krita-${finalAttrs.version}.tar.gz";
-    hash = "sha256-Bjl5l6O2cA1RZwaNwPUMw1bYIBhhHtNwh6FWZ5C3Iag=";
+    hash = "sha256-kEFp/3Fz///8Jkuy7KQhRDGHGrPRfwtNRhz25BRo5ys=";
   };
 
   nativeBuildInputs = [

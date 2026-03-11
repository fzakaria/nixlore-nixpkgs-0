From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sane-airscan: 0.99.36 -> 0.99.37
Date: Wed, 11 Mar 2026 00:56:45 +0000
Message-ID: <498688.patch.eca8373e9edb@nixpkgs.nixlore.dev>
In-Reply-To: <498688@nixpkgs.nixlore.dev>
References: <498688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498688/commits/eca8373e9edb7c09cb9506028fbda4653d4ce154
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sane-airscan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/sane-airscan/package.nix b/pkgs/by-name/sa/sane-airscan/package.nix
index 717c0f25acfe..1928c775f549 100644
--- a/pkgs/by-name/sa/sane-airscan/package.nix
+++ b/pkgs/by-name/sa/sane-airscan/package.nix
@@ -15,7 +15,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "sane-airscan";
-  version = "0.99.36";
+  version = "0.99.37";
 
   nativeBuildInputs = [
     meson
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "alexpevzner";
     repo = "sane-airscan";
     rev = finalAttrs.version;
-    sha256 = "sha256-vpTUZVD5ONcQeDnjPmQDY9Qf/bmDqZMnxA+I8ALOB7Y=";
+    sha256 = "sha256-Vm6t4i2UDAzMULM8d0m1W8vNtOh+i4X8oXOEdguudfw=";
   };
 
   meta = {

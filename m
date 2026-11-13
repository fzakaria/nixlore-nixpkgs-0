From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbus: 1.16.2 -> 1.16.4
Date: Fri, 13 Nov 2026 00:43:59 +0000
Message-ID: <587449.patch.e0ef0279d7f0@nixpkgs.nixlore.dev>
In-Reply-To: <587449@nixpkgs.nixlore.dev>
References: <587449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587449/commits/e0ef0279d7f03ce4510df73937e183f099e05576
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/db/dbus/package.nix b/pkgs/by-name/db/dbus/package.nix
index 2e1f36b7831e..3365f016ed9e 100644
--- a/pkgs/by-name/db/dbus/package.nix
+++ b/pkgs/by-name/db/dbus/package.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dbus";
-  version = "1.16.2";
+  version = "1.16.4";
 
   outputs = [
     "out"
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://dbus.freedesktop.org/releases/dbus/dbus-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-C6KhpLFq/nvOssB+nOmajCw1COXewpDbtkM4S9a+t+I=";
+    sha256 = "sha256-0IsFUmwst5ZqX7eSENYRKxrKPRNfMVwbMC4UtLApfaw=";
   };
 
   patches = [

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] din: 65 -> 66.2
Date: Fri, 30 Oct 2026 13:02:41 +0000
Message-ID: <580972.patch.a9314aa4199a@nixpkgs.nixlore.dev>
In-Reply-To: <580972@nixpkgs.nixlore.dev>
References: <580972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580972/commits/a9314aa4199a6a2c3e8e4da2ae7d31066dc44e06
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/din/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/din/package.nix b/pkgs/by-name/di/din/package.nix
index 8006b438cb53..d4ee8cd7f443 100644
--- a/pkgs/by-name/di/din/package.nix
+++ b/pkgs/by-name/di/din/package.nix
@@ -29,7 +29,7 @@ assert lib.assertMsg (
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "din";
-  version = "65";
+  version = "66.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://dinisnoise.org/files/din-${finalAttrs.version}.tar.gz";
-    hash = "sha256-Iij8GGbeNVHCkrHc/on5pV5TU20+pQbI+oAnAXFsSmQ=";
+    hash = "sha256-y4cVx9Q+g9susOZ/lZexvKVYw2bnO76/YMtWFVFrJG0=";
   };
 
   nativeBuildInputs = [

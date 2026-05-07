From: "wattmto" <93639059+wattmto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] macskk: 1.11.0 -> 2.14.0
Date: Thu, 07 May 2026 11:34:01 +0000
Message-ID: <517641.patch.c9b4fe3a8173@nixpkgs.nixlore.dev>
In-Reply-To: <517641@nixpkgs.nixlore.dev>
References: <517641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517641/commits/c9b4fe3a8173f1ec296d401143d1e43338241851
X-GitHub-Login: wattmto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macskk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/macskk/package.nix b/pkgs/by-name/ma/macskk/package.nix
index a48119182d0b..0eaae8672d03 100644
--- a/pkgs/by-name/ma/macskk/package.nix
+++ b/pkgs/by-name/ma/macskk/package.nix
@@ -11,11 +11,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "macskk";
-  version = "1.11.0";
+  version = "2.14.0";
 
   src = fetchurl {
     url = "https://github.com/mtgto/macSKK/releases/download/${finalAttrs.version}/macSKK-${finalAttrs.version}.dmg";
-    hash = "sha256-CqtW6bfSuAo+9VRmRTgx0aKpBKBEDIxidOh7V5vD7ww=";
+    hash = "sha256-fjvrH/sd6A0d4ye7L/YMb+j4G6yxIZkxY4CN6z/n5JE=";
   };
 
   nativeBuildInputs = [

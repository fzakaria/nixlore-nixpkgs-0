From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] botan3: 3.13.0 -> 3.14.1
Date: Thu, 05 Nov 2026 08:50:00 +0000
Message-ID: <583520.patch.0211fe519328@nixpkgs.nixlore.dev>
In-Reply-To: <583520@nixpkgs.nixlore.dev>
References: <583520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583520/commits/0211fe51932859cd65135cee41e89df78e66ed67
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://botan.randombit.net/news.html#version-3-14-1-2026-11-06

Assisted-by: Claude Code (claude-opus-5-5)
Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/by-name/bo/botan3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/botan3/package.nix b/pkgs/by-name/bo/botan3/package.nix
index 14094f2f65c9..0964cae4b7b4 100644
--- a/pkgs/by-name/bo/botan3/package.nix
+++ b/pkgs/by-name/bo/botan3/package.nix
@@ -60,7 +60,7 @@ let
       '';
 in
 stdenv.mkDerivation (finalAttrs: {
-  version = "3.13.0";
+  version = "3.14.1";
   pname = "botan";
 
   __structuredAttrs = true;
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "randombit";
     repo = "botan";
     tag = finalAttrs.version;
-    hash = "sha256-q4NqsonQw9/lZM27je/CkdxhX9VD8/Iij22aREIMD1A=";
+    hash = "sha256-A9OBDsBB1DGQiNaMZXs76XlSo2wEV/XzxjwkaDsmYlM=";
   };
 
   nativeBuildInputs = [

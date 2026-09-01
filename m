From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exiv2: 0.28.8 -> 0.28.9
Date: Tue, 01 Sep 2026 09:56:40 +0000
Message-ID: <558743.patch.2aade44c22eb@nixpkgs.nixlore.dev>
In-Reply-To: <558743@nixpkgs.nixlore.dev>
References: <558743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558743/commits/2aade44c22eb3598e36d287373d46ff3569ee9de
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 26d11d19f51f4450fce71fb25641a435b7c94d1f)
---
 pkgs/by-name/ex/exiv2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exiv2/package.nix b/pkgs/by-name/ex/exiv2/package.nix
index ab7eebe1d3fa..2baaf9a46804 100644
--- a/pkgs/by-name/ex/exiv2/package.nix
+++ b/pkgs/by-name/ex/exiv2/package.nix
@@ -20,7 +20,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "exiv2";
-  version = "0.28.8";
+  version = "0.28.9";
 
   outputs = [
     "out"
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "exiv2";
     repo = "exiv2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9Qe+lNBO24qQyKDXe7RMCqoDa61iha2QFhRpLJlCSMo=";
+    hash = "sha256-ESRiiBBckGIhnhSOMmcF/m1PYi2sLGv1xxE0b22nl5M=";
   };
 
   nativeBuildInputs = [

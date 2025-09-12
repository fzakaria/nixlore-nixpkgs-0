From: "Olivier Deckers" <olivierdeckers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update mill to 1.0.4
Date: Fri, 12 Sep 2025 21:05:35 +0000
Message-ID: <442475.patch.1ce858528763@nixpkgs.nixlore.dev>
In-Reply-To: <442475@nixpkgs.nixlore.dev>
References: <442475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442475/commits/1ce85852876323f4331c0e768ac62052829f2249
X-GitHub-Login: olivierdeckers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mill/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mill/package.nix b/pkgs/by-name/mi/mill/package.nix
index 4968f0cffd84..8bb41c9c7d45 100644
--- a/pkgs/by-name/mi/mill/package.nix
+++ b/pkgs/by-name/mi/mill/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mill";
-  version = "0.12.14";
+  version = "1.0.4";
 
   src = fetchurl {
     url = "https://repo1.maven.org/maven2/com/lihaoyi/mill-dist/${finalAttrs.version}/mill-dist-${finalAttrs.version}.exe";
-    hash = "sha256-2MyufFcgKH/bxVB83qXNESByAdgbzhyIHqAr36Bb9o0=";
+    hash = "sha256-0w0qjzlmqs6g1vkwkl6fdbfxdfprdq84ljbh9jja4v56adlpgrll";
   };
 
   nativeBuildInputs = [ makeWrapper ];

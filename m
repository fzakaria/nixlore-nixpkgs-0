From: "Olivier Deckers" <1965514+olivierdeckers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix hash
Date: Fri, 12 Sep 2025 21:05:36 +0000
Message-ID: <442475.patch.cfc62d0bb903@nixpkgs.nixlore.dev>
In-Reply-To: <442475@nixpkgs.nixlore.dev>
References: <442475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442475/commits/cfc62d0bb9036fa55eaf27ae80ffe1194383066f
X-GitHub-Login: olivierdeckers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mill/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/mill/package.nix b/pkgs/by-name/mi/mill/package.nix
index 8bb41c9c7d45..f25c5e3e344c 100644
--- a/pkgs/by-name/mi/mill/package.nix
+++ b/pkgs/by-name/mi/mill/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://repo1.maven.org/maven2/com/lihaoyi/mill-dist/${finalAttrs.version}/mill-dist-${finalAttrs.version}.exe";
-    hash = "sha256-0w0qjzlmqs6g1vkwkl6fdbfxdfprdq84ljbh9jja4v56adlpgrll";
+    sha256 = "0w0qjzlmqs6g1vkwkl6fdbfxdfprdq84ljbh9jja4v56adlpgrll";
   };
 
   nativeBuildInputs = [ makeWrapper ];

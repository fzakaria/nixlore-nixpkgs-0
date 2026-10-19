From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/84] jpmml-evaluator: update mvnHash after maven package update
Date: Mon, 19 Oct 2026 11:49:57 +0000
Message-ID: <575970.patch.cd02526d849f@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/cd02526d849fa4718c0939f64579aa3011370bf9
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jp/jpmml-evaluator/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jp/jpmml-evaluator/package.nix b/pkgs/by-name/jp/jpmml-evaluator/package.nix
index 9436fcc34834..8c16c4ebef38 100644
--- a/pkgs/by-name/jp/jpmml-evaluator/package.nix
+++ b/pkgs/by-name/jp/jpmml-evaluator/package.nix
@@ -37,7 +37,7 @@ maven.buildMavenPackage (finalAttrs: {
         '<guava.version>33.5.0-jre</guava.version>'
   '';
 
-  mvnHash = "sha256-xnFwQGjLEX59zeYKX+R7+F9hRRmRXtkP6Xw2hRi6Jbc=";
+  mvnHash = "sha256-+sgeNjZs1bWCqdi2JQ2LxoW6BC3+0EQMr/cjWh1NbZA=";
 
   nativeBuildInputs = [
     makeBinaryWrapper

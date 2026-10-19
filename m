From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/84] secp256k1-jdk: update mvnHash after maven package update
Date: Mon, 19 Oct 2026 11:50:28 +0000
Message-ID: <575970.patch.2f12562bdd1b@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/2f12562bdd1b9d14f6bd288c15aca6fb06eb4da5
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/secp256k1-jdk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/secp256k1-jdk/package.nix b/pkgs/by-name/se/secp256k1-jdk/package.nix
index 12568cc370bd..ea2800834b16 100644
--- a/pkgs/by-name/se/secp256k1-jdk/package.nix
+++ b/pkgs/by-name/se/secp256k1-jdk/package.nix
@@ -22,7 +22,7 @@ maven.buildMavenPackage (finalAttrs: {
   mvnOffline = false; # We need actions not allowed in Maven offline mode, but Nix sandboxing will still be enforced
   # make snapshot builds reproducible, disable Kotlin compiler daemon
   mvnParameters = "-Drevision=${finalAttrs.version} -Dkotlin.compiler.daemon=false";
-  mvnHash = "sha256-a62jDFapnYV/mguZ/5PDzI5Unz7BnuvieLmpsocYMO4=";
+  mvnHash = "sha256-RedwILMEz1UKkzNugcUvlzRojV7Mdx0Wbf58hxxANpA=";
 
   strictDeps = true;
   __structuredAttrs = true;

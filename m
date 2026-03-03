From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jchempaint: 3.4-SNAPSHOT-2025-10-15 -> 3.4b
Date: Tue, 03 Mar 2026 00:42:16 +0000
Message-ID: <496034.patch.9cae36a14019@nixpkgs.nixlore.dev>
In-Reply-To: <496034@nixpkgs.nixlore.dev>
References: <496034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496034/commits/9cae36a1401905d456c8fd34295884cfbe4f3206
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jc/jchempaint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jc/jchempaint/package.nix b/pkgs/by-name/jc/jchempaint/package.nix
index 179f52abcb5b..3274cdd21259 100644
--- a/pkgs/by-name/jc/jchempaint/package.nix
+++ b/pkgs/by-name/jc/jchempaint/package.nix
@@ -13,7 +13,7 @@
 
 maven.buildMavenPackage {
   pname = "jchempaint";
-  version = "3.4-SNAPSHOT-2025-10-15"; # "3.4-SNAPSHOT" is the version given in the pom.xml
+  version = "3.4b"; # "3.4-SNAPSHOT" is the version given in the pom.xml
 
   src = fetchFromGitHub {
     owner = "JChemPaint";
@@ -22,7 +22,7 @@ maven.buildMavenPackage {
     hash = "sha256-1wcJ1qP8yZg1qe4YkpCRGidHUXc1/1eUabR3NoM6kjc=";
   };
 
-  mvnHash = "sha256-AGDyXyEEDMjPHMlbcxninkciZ7V/ALMUS/OkgBnni18=";
+  mvnHash = "sha256-/UUKeVnD/LloM+BwVn+XJNGq5QGkC9x+wneeUq7WoHA=";
 
   nativeBuildInputs = [
     makeWrapper

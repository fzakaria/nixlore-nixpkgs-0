From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotlin: 2.4.21 -> 2.5.0
Date: Wed, 02 Dec 2026 16:05:36 +0000
Message-ID: <596689.patch.1b601b829723@nixpkgs.nixlore.dev>
In-Reply-To: <596689@nixpkgs.nixlore.dev>
References: <596689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596689/commits/1b601b829723fefc35792534021504497f444954
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kotlin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/kotlin/package.nix b/pkgs/by-name/ko/kotlin/package.nix
index 38d43bc24260..fb3260fe7e9e 100644
--- a/pkgs/by-name/ko/kotlin/package.nix
+++ b/pkgs/by-name/ko/kotlin/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kotlin";
-  version = "2.4.21";
+  version = "2.5.0";
 
   src = fetchurl {
     url = "https://github.com/JetBrains/kotlin/releases/download/v${finalAttrs.version}/kotlin-compiler-${finalAttrs.version}.zip";
-    sha256 = "sha256-fMFA522vQWoEJKVVf5mv18qJ69Rj6hEBJh4+AcM+dc0=";
+    sha256 = "sha256-7tPgyZTXWI0n906AxWI6lxGABteO0sW7dWr5eQOBWic=";
   };
 
   propagatedBuildInputs = [ jre ];

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fatou: 0.25.0 -> 0.26.1
Date: Tue, 17 Nov 2026 13:57:12 +0000
Message-ID: <589522.patch.cc4b3dd7ba25@nixpkgs.nixlore.dev>
In-Reply-To: <589522@nixpkgs.nixlore.dev>
References: <589522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589522/commits/cc4b3dd7ba252c6f765edb6c021d56bc8df51841
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fatou/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fatou/package.nix b/pkgs/by-name/fa/fatou/package.nix
index 692d845f6ff9..b46ec6a78d34 100644
--- a/pkgs/by-name/fa/fatou/package.nix
+++ b/pkgs/by-name/fa/fatou/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fatou";
-  version = "0.25.0";
+  version = "0.26.1";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jolars";
     repo = "fatou";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SzNNvJkUx8EESwgga+Wlb3nesY4M+lJNfs5RqfRB+fc=";
+    hash = "sha256-SQa7bm9H6vsMu91vaXNUgBdU0GFACTYBFd/s8Kfa1eI=";
   };
 
-  cargoHash = "sha256-NkMDdDidS96fJ9RHYkxea4S56swvN8SfRDWBxLGMSMg=";
+  cargoHash = "sha256-iCvN+qdbeYmFKY3Yi+dMLoar47bDNRi8MG2huWuVdcA=";
 
   nativeBuildInputs = [
     installShellFiles

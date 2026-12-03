From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clang-uml: 0.6.3 -> 0.7.0
Date: Thu, 03 Dec 2026 10:41:56 +0000
Message-ID: <597020.patch.b16b872bf5b0@nixpkgs.nixlore.dev>
In-Reply-To: <597020@nixpkgs.nixlore.dev>
References: <597020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597020/commits/b16b872bf5b0fcfa431a4218af12a24a61d70017
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 60801f700413696fb2edce2a95bbca180cbb14bb)
---
 pkgs/by-name/cl/clang-uml/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clang-uml/package.nix b/pkgs/by-name/cl/clang-uml/package.nix
index 746c96f003a5..7f86bcfa290f 100644
--- a/pkgs/by-name/cl/clang-uml/package.nix
+++ b/pkgs/by-name/cl/clang-uml/package.nix
@@ -17,13 +17,13 @@
 }:
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "clang-uml";
-  version = "0.6.3";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "bkryza";
     repo = "clang-uml";
     rev = finalAttrs.version;
-    hash = "sha256-t0z9VcPkdX9qKt/gA24G50+62Teh4eVF4etd4f6HzoQ=";
+    hash = "sha256-XZ3rk0YssNEc3S+xB0FWlctQqjEPimEIYsF8MOfUd68=";
   };
 
   patches = [

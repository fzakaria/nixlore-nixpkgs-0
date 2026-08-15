From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] arc-theme: 20221218 -> 20221218-unstable-2025-10-18
Date: Sat, 15 Aug 2026 19:32:08 +0000
Message-ID: <553074.patch.e7e16c247e7a@nixpkgs.nixlore.dev>
In-Reply-To: <553074@nixpkgs.nixlore.dev>
References: <553074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553074/commits/e7e16c247e7a0a07e189dfdffb4318fe730a2dfd
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arc-theme/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ar/arc-theme/package.nix b/pkgs/by-name/ar/arc-theme/package.nix
index 3e4d23450304..dcbb3a989795 100644
--- a/pkgs/by-name/ar/arc-theme/package.nix
+++ b/pkgs/by-name/ar/arc-theme/package.nix
@@ -14,15 +14,15 @@
   nix-update-script,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation {
   pname = "arc-theme";
-  version = "20221218";
+  version = "20221218-unstable-2025-10-18";
 
   src = fetchFromGitHub {
     owner = "jnsh";
     repo = "arc-theme";
-    tag = finalAttrs.version;
-    hash = "sha256-7VmqsUCeG5GwmrVdt9BJj0eZ/1v+no/05KwGFb7E9ns=";
+    rev = "94ac8c7d67d68de0cc688bbd4c3105b9815b446e";
+    hash = "sha256-vvZvJmsmeYcJT3xVQLg4tmYXEgHprWJls1fbxA3Jxnw=";
   };
 
   nativeBuildInputs = [
@@ -68,4 +68,4 @@ stdenv.mkDerivation (finalAttrs: {
       romildo
     ];
   };
-})
+}

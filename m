From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sub-store-frontend: 2.34.3 -> 2.34.6
Date: Wed, 02 Dec 2026 18:42:46 +0000
Message-ID: <596751.patch.6e406fed3198@nixpkgs.nixlore.dev>
In-Reply-To: <596751@nixpkgs.nixlore.dev>
References: <596751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596751/commits/6e406fed319895183c507939e1cdfe6655f30987
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fd29c62bd0493c5f8f33042b05294a4607a26b90)
---
 pkgs/by-name/su/sub-store-frontend/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/sub-store-frontend/package.nix b/pkgs/by-name/su/sub-store-frontend/package.nix
index c092ae7bd7e9..2f0bb010550c 100644
--- a/pkgs/by-name/su/sub-store-frontend/package.nix
+++ b/pkgs/by-name/su/sub-store-frontend/package.nix
@@ -14,13 +14,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "sub-store-frontend";
-  version = "2.34.3";
+  version = "2.34.6";
 
   src = fetchFromGitHub {
     owner = "sub-store-org";
     repo = "Sub-Store-Front-End";
     tag = finalAttrs.version;
-    hash = "sha256-iTK36/28XftnJLzhrN7rMLeuYr0rHXkY15fI0xx2Yvg=";
+    hash = "sha256-RnYM7Rh2m+O0Syk5CECZ14pq1PKkzQpn38EQj0xAdsM=";
   };
 
   nativeBuildInputs = [

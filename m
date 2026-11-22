From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sub-store-frontend: 2.34.2 -> 2.34.3
Date: Sun, 22 Nov 2026 14:11:23 +0000
Message-ID: <591745.patch.24f881b6798a@nixpkgs.nixlore.dev>
In-Reply-To: <591745@nixpkgs.nixlore.dev>
References: <591745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591745/commits/24f881b6798acc3013476c06bc1e1368470fe006
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sub-store-frontend/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/sub-store-frontend/package.nix b/pkgs/by-name/su/sub-store-frontend/package.nix
index 8ffb610260d1..c092ae7bd7e9 100644
--- a/pkgs/by-name/su/sub-store-frontend/package.nix
+++ b/pkgs/by-name/su/sub-store-frontend/package.nix
@@ -14,13 +14,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "sub-store-frontend";
-  version = "2.34.2";
+  version = "2.34.3";
 
   src = fetchFromGitHub {
     owner = "sub-store-org";
     repo = "Sub-Store-Front-End";
     tag = finalAttrs.version;
-    hash = "sha256-nrUtfYMbbNjGNllL56NogJb2wsvAR46uBkSl7S2SHYI=";
+    hash = "sha256-iTK36/28XftnJLzhrN7rMLeuYr0rHXkY15fI0xx2Yvg=";
   };
 
   nativeBuildInputs = [

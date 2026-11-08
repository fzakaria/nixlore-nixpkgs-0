From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] botan3: 3.12.0 -> 3.13.0
Date: Sun, 08 Nov 2026 13:10:39 +0000
Message-ID: <584942.patch.e2dfae31004a@nixpkgs.nixlore.dev>
In-Reply-To: <584942@nixpkgs.nixlore.dev>
References: <584942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584942/commits/e2dfae31004a75dcbc4f44099f7b02ef234f08eb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 16902dbdeaecc59456e55b5da012a40d78e9831b)
---
 pkgs/by-name/bo/botan3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/botan3/package.nix b/pkgs/by-name/bo/botan3/package.nix
index 665977d0123d..14094f2f65c9 100644
--- a/pkgs/by-name/bo/botan3/package.nix
+++ b/pkgs/by-name/bo/botan3/package.nix
@@ -60,7 +60,7 @@ let
       '';
 in
 stdenv.mkDerivation (finalAttrs: {
-  version = "3.12.0";
+  version = "3.13.0";
   pname = "botan";
 
   __structuredAttrs = true;
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "randombit";
     repo = "botan";
     tag = finalAttrs.version;
-    hash = "sha256-2ODTjqsWSmlornOKh5m6pOX7cNOBHS3+ALblRyC8lPw=";
+    hash = "sha256-q4NqsonQw9/lZM27je/CkdxhX9VD8/Iij22aREIMD1A=";
   };
 
   nativeBuildInputs = [

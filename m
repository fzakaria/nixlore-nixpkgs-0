From: "Berk D. Demir" <bdd@mindcast.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blisp: 0.0.4 -> 0.0.5
Date: Fri, 01 Aug 2025 05:18:59 +0000
Message-ID: <430031.patch.6428768e431c@nixpkgs.nixlore.dev>
In-Reply-To: <430031@nixpkgs.nixlore.dev>
References: <430031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430031/commits/6428768e431ceb72ef46f3056c7360f1fdd2ca1e
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blisp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blisp/package.nix b/pkgs/by-name/bl/blisp/package.nix
index e59750000393..ef62eaf4ea1f 100644
--- a/pkgs/by-name/bl/blisp/package.nix
+++ b/pkgs/by-name/bl/blisp/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "blisp";
-  version = "0.0.4";
+  version = "0.0.5";
 
   src = fetchFromGitHub {
     owner = "pine64";
     repo = "blisp";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-cN35VLbdQFA3KTZ8PxgpbsLGXqfFhw5eh3nEBRZqAm4=";
+    hash = "sha256-qjZ5BNQR57J78Y6MT9I388OCLOiYTevPJ2btgmtkpJw=";
   };
 
   nativeBuildInputs = [

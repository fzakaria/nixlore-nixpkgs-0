From: "Tert0" <tert0byte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] velocity: 3.4.0-unstable-2025-11-09 -> 3.4.0-unstable-2025-12-07
Date: Sat, 27 Dec 2025 10:33:09 +0000
Message-ID: <474534.patch.f1717609d12a@nixpkgs.nixlore.dev>
In-Reply-To: <474534@nixpkgs.nixlore.dev>
References: <474534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474534/commits/f1717609d12a3c520a86dc0f3fef9f99edb00e07
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/velocity/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/velocity/package.nix b/pkgs/by-name/ve/velocity/package.nix
index 84fd3db46008..54053a9a21c7 100644
--- a/pkgs/by-name/ve/velocity/package.nix
+++ b/pkgs/by-name/ve/velocity/package.nix
@@ -34,13 +34,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "velocity";
-  version = "3.4.0-unstable-2025-11-09";
+  version = "3.4.0-unstable-2025-12-07";
 
   src = fetchFromGitHub {
     owner = "PaperMC";
     repo = "Velocity";
-    rev = "6cc1be7746ec49d2b600b1af1dcec99584750d38";
-    hash = "sha256-zDB9bIkclEBf+NdBkufmsmKM8Qo8uqeZ26OUdyzczi8=";
+    rev = "8f65a8142029717d3af09ecf82792f7345dc873a";
+    hash = "sha256-51n5ztuvGzWqvIfFOteV/CsvcInE7/aZmEeLCGonfLE=";
   };
 
   nativeBuildInputs = [

From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unnamed-sdvx-clone: 0.6.0 -> 0.6.0-unstable-2025-07-31
Date: Sun, 19 Oct 2025 22:34:42 +0000
Message-ID: <453634.patch.c1588394c29c@nixpkgs.nixlore.dev>
In-Reply-To: <453634@nixpkgs.nixlore.dev>
References: <453634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453634/commits/c1588394c29c0e82abf445e27fbd90d85a942d83
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Drewol/unnamed-sdvx-clone/compare/260b050569413a04db9d437c5158d2a032873ad6...2472fcc5c8b6b8bc7323dc61ea80b3b1899dd45f

Contains a CMake 4 fix from upstream.
---
 pkgs/by-name/un/unnamed-sdvx-clone/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unnamed-sdvx-clone/package.nix b/pkgs/by-name/un/unnamed-sdvx-clone/package.nix
index 363aec592a94..5ae151e0cf69 100644
--- a/pkgs/by-name/un/unnamed-sdvx-clone/package.nix
+++ b/pkgs/by-name/un/unnamed-sdvx-clone/package.nix
@@ -25,14 +25,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "unnamed-sdvx-clone";
-  version = "0.6.0";
+  version = "0.6.0-unstable-2025-07-31";
 
   src = fetchFromGitHub {
     owner = "Drewol";
     repo = "unnamed-sdvx-clone";
-    tag = "v${finalAttrs.version}";
+    rev = "2472fcc5c8b6b8bc7323dc61ea80b3b1899dd45f";
     fetchSubmodules = true;
-    hash = "sha256-wuf7xZztoxzNQJzlJOfH/Dc25/717NevBx7E0RDybho=";
+    hash = "sha256-Z0eU3xNzVmv2PwUvS2HoRe2TQzQ8seL0R/YAYCQWR28=";
   };
 
   nativeBuildInputs = [

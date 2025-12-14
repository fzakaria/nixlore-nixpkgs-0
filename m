From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sioyek: 2.0.0-unstable-2025-12-05 -> 2.0.0-unstable-2025-12-11
Date: Sun, 14 Dec 2025 01:37:19 +0000
Message-ID: <470579.patch.379a3a151039@nixpkgs.nixlore.dev>
In-Reply-To: <470579@nixpkgs.nixlore.dev>
References: <470579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470579/commits/379a3a151039aefcdebf6e972edeeb1d309eb28d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sioyek/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sioyek/package.nix b/pkgs/by-name/si/sioyek/package.nix
index b5d52713e4ae..5a45725cd13f 100644
--- a/pkgs/by-name/si/sioyek/package.nix
+++ b/pkgs/by-name/si/sioyek/package.nix
@@ -15,13 +15,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "sioyek";
-  version = "2.0.0-unstable-2025-12-05";
+  version = "2.0.0-unstable-2025-12-11";
 
   src = fetchFromGitHub {
     owner = "ahrm";
     repo = "sioyek";
-    rev = "8a980c7a6095f84da2452db036bcef0489531d3e";
-    hash = "sha256-Zlrlz3K5z/9DFUeAMKSiB6DyQCYQp3ogQz3r/rWz8bM=";
+    rev = "642670b09dc03458725a86e27452039e5a8e2dcc";
+    hash = "sha256-rx9aP1+JqwIV1teprMpbrUGQytH/z9m+PF6e4VXz0Yw=";
   };
 
   buildInputs = [

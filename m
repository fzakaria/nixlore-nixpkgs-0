From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sioyek: 2.0.0-unstable-2025-11-14 -> 2.0.0-unstable-2025-12-05
Date: Sun, 07 Dec 2025 13:07:41 +0000
Message-ID: <468673.patch.b2346714d268@nixpkgs.nixlore.dev>
In-Reply-To: <468673@nixpkgs.nixlore.dev>
References: <468673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468673/commits/b2346714d268b9fc58ecce8ee010b2eea4345efd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sioyek/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sioyek/package.nix b/pkgs/by-name/si/sioyek/package.nix
index 132aafe49c95..98f4178e6a33 100644
--- a/pkgs/by-name/si/sioyek/package.nix
+++ b/pkgs/by-name/si/sioyek/package.nix
@@ -15,13 +15,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "sioyek";
-  version = "2.0.0-unstable-2025-11-14";
+  version = "2.0.0-unstable-2025-12-05";
 
   src = fetchFromGitHub {
     owner = "ahrm";
     repo = "sioyek";
-    rev = "f0dfb35aa35518acd489ea2239a0e52260db23ca";
-    hash = "sha256-fKxP4febum5XqAKMKVMc1uXiieXbZfJiKBOj2K99mkU=";
+    rev = "8a980c7a6095f84da2452db036bcef0489531d3e";
+    hash = "sha256-Zlrlz3K5z/9DFUeAMKSiB6DyQCYQp3ogQz3r/rWz8bM=";
   };
 
   buildInputs = [

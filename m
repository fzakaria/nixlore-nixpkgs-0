From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s7: 11.7-unstable-2025-11-12 -> 11.7-unstable-2025-11-18
Date: Wed, 19 Nov 2025 16:10:33 +0000
Message-ID: <463224.patch.7b6350bfab2d@nixpkgs.nixlore.dev>
In-Reply-To: <463224@nixpkgs.nixlore.dev>
References: <463224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463224/commits/7b6350bfab2d3b5c0716f6bbc2a92234f8b5ca44
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s7/s7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
index e89a16e6b066..77c33f1bc18c 100644
--- a/pkgs/by-name/s7/s7/package.nix
+++ b/pkgs/by-name/s7/s7/package.nix
@@ -26,14 +26,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "s7";
-  version = "11.7-unstable-2025-11-12";
+  version = "11.7-unstable-2025-11-18";
 
   src = fetchFromGitLab {
     domain = "cm-gitlab.stanford.edu";
     owner = "bil";
     repo = "s7";
-    rev = "5de700554e7aeeb538605874e0c292babe702736";
-    hash = "sha256-PFdIdSKzWKyiLV1oo1t8JaCsyNOOXFqA62s7tZNSpdI=";
+    rev = "25525633c61f6dc9b71a15a2ffad01c860757cfb";
+    hash = "sha256-SaMViWdYGG5wtIHqmZTPAaAl6p2e5qBR6Zz4eXS5O7Y=";
   };
 
   buildInputs =

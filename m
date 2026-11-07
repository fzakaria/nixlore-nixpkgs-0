From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snazy: 0.59.0 -> 0.59.1
Date: Sat, 07 Nov 2026 11:11:26 +0000
Message-ID: <584384.patch.c1060c1eb547@nixpkgs.nixlore.dev>
In-Reply-To: <584384@nixpkgs.nixlore.dev>
References: <584384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584384/commits/c1060c1eb547973170dbf68afcc513ab4b87a033
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snazy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snazy/package.nix b/pkgs/by-name/sn/snazy/package.nix
index 348bfa587467..48a28c4192e4 100644
--- a/pkgs/by-name/sn/snazy/package.nix
+++ b/pkgs/by-name/sn/snazy/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "snazy";
-  version = "0.59.0";
+  version = "0.59.1";
 
   src = fetchFromGitHub {
     owner = "chmouel";
     repo = "snazy";
     rev = finalAttrs.version;
-    hash = "sha256-IFe7NodbeSwz931ja2SK3nhvJ9S1uRuKB61N6q+/F9M=";
+    hash = "sha256-qbfj54TnMIkoU2PSmzF+4GcDzy5nGWSNlRwIBgTixQw=";
   };
 
-  cargoHash = "sha256-JV1xVRAiex3fx27atuy3MylsnogwG2JYWU5Rt7Gty5o=";
+  cargoHash = "sha256-R26DUgqjS0sGlkZIN6MkL0ERXaqG89GLBfAfUsN7Bag=";
 
   nativeBuildInputs = [ installShellFiles ];
 

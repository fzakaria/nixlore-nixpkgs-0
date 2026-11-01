From: "MrAbhi19" <214151262+MrAbhi19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netgen-vlsi: 1.5.325 -> 1.5.326
Date: Sun, 01 Nov 2026 13:08:36 +0000
Message-ID: <581749.patch.38bd44ce919f@nixpkgs.nixlore.dev>
In-Reply-To: <581749@nixpkgs.nixlore.dev>
References: <581749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581749/commits/38bd44ce919fe12ac6bf720f95686e07d9c40e39
X-GitHub-Login: MrAbhi19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netgen-vlsi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netgen-vlsi/package.nix b/pkgs/by-name/ne/netgen-vlsi/package.nix
index 1953693df98d..60cb4af95e4d 100644
--- a/pkgs/by-name/ne/netgen-vlsi/package.nix
+++ b/pkgs/by-name/ne/netgen-vlsi/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "netgen";
-  version = "1.5.325";
+  version = "1.5.326";
 
   src = fetchFromGitHub {
     owner = "RTimothyEdwards";
     repo = "netgen";
     tag = finalAttrs.version;
-    hash = "sha256-kIf9ctMaP2GZQob5dRTbynKU4/cRBJ+wK0wf5nAepGM=";
+    hash = "sha256-c+0iOylUJLIGudoEQH7JqsjY2tHJEPrKagsD3wZEu9c=";
   };
 
   strictDeps = true;

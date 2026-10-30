From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] r2modman: 3.2.20 -> 3.2.21
Date: Fri, 30 Oct 2026 16:41:22 +0000
Message-ID: <581047.patch.3d1ac6031ba7@nixpkgs.nixlore.dev>
In-Reply-To: <581047@nixpkgs.nixlore.dev>
References: <581047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581047/commits/3d1ac6031ba75c97552658dd7d9bf08b89463f1d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/r2/r2modman/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/r2/r2modman/package.nix b/pkgs/by-name/r2/r2modman/package.nix
index b76cb41e396b..3f494ab66942 100644
--- a/pkgs/by-name/r2/r2modman/package.nix
+++ b/pkgs/by-name/r2/r2modman/package.nix
@@ -19,13 +19,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "r2modman";
-  version = "3.2.20";
+  version = "3.2.21";
 
   src = fetchFromGitHub {
     owner = "ebkr";
     repo = "r2modmanPlus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7zigBXnHiUYL9matqT6da5c+cXwQH8CdqpSrsrOURYE=";
+    hash = "sha256-uWr/t8+Fo0fMIwbUUeZPmY7L1psqTjuf5bk2vnKxSs8=";
   };
 
   pnpmDeps = fetchPnpmDeps {

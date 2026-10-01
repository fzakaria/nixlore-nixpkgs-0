From: "novalkun" <novalkun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: 1.18.33 -> 1.18.34
Date: Thu, 01 Oct 2026 16:09:31 +0000
Message-ID: <569080.patch.3d2758d48499@nixpkgs.nixlore.dev>
In-Reply-To: <569080@nixpkgs.nixlore.dev>
References: <569080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569080/commits/3d2758d484997f0375e6c3c1d19964c9ea60b47f
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index c25407c52ff0..3c95c74cfcff 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -84,7 +84,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencode";
-  version = "1.18.33";
+  version = "1.18.34";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -93,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "anomalyco";
     repo = "opencode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-x1ZG4/zsL1/EfpelNByRMi5mSHumXfmoq/LPQ3+jhrc=";
+    hash = "sha256-ygTBG79utH0A1Dmg+tjEeTA633bLO0OfDdi6AwwQnZw=";
   };
 
   postPatch =

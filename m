From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensplat: 1.1.5 -> 1.2.2
Date: Fri, 27 Nov 2026 22:51:10 +0000
Message-ID: <594367.patch.3571bfd0eb5b@nixpkgs.nixlore.dev>
In-Reply-To: <594367@nixpkgs.nixlore.dev>
References: <594367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594367/commits/3571bfd0eb5b84f997e7ff4429dbfd559f3190ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensplat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opensplat/package.nix b/pkgs/by-name/op/opensplat/package.nix
index af856ddc5b56..3fd1d49bf361 100644
--- a/pkgs/by-name/op/opensplat/package.nix
+++ b/pkgs/by-name/op/opensplat/package.nix
@@ -28,7 +28,7 @@ let
 in
 stdenv'.mkDerivation (finalAttrs: {
   pname = "opensplat";
-  version = "1.1.5";
+  version = "1.2.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -37,7 +37,7 @@ stdenv'.mkDerivation (finalAttrs: {
     owner = "WebODM";
     repo = "OpenSplat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-quMsTtW0NeYxxGU3DRINuzxqPo1VR4Auhq5P5+X9VTA=";
+    hash = "sha256-e+gmQtENbN5FHcr8QXNpF8A8vCUWDgEeV8ojAlaTpMk=";
   };
 
   postPatch = lib.optionalString rocmSupport (

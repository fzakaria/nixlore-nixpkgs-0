From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jolt-physics: 5.6.0 -> 5.7.0
Date: Fri, 11 Dec 2026 05:19:37 +0000
Message-ID: <600629.patch.ca68740090fe@nixpkgs.nixlore.dev>
In-Reply-To: <600629@nixpkgs.nixlore.dev>
References: <600629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600629/commits/ca68740090fe49eb791de5d99d3a60f569b87288
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jolt-physics/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jo/jolt-physics/package.nix b/pkgs/by-name/jo/jolt-physics/package.nix
index ccaa6e420a84..d8f672c0c891 100644
--- a/pkgs/by-name/jo/jolt-physics/package.nix
+++ b/pkgs/by-name/jo/jolt-physics/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jolt-physics";
-  version = "5.6.0";
+  version = "5.7.0";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "jrouwe";
     repo = "JoltPhysics";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-igPNGwYtXjR2BXKD20/uzfn7x7JwBdbVjMQIk957+TU=";
+    hash = "sha256-Kld0Mf9VBjMfIlv2ehtRLcoLzeWELnFa7/PZiAdTfj8=";
   };
 
   cmakeDir = "../Build";

From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clboss: move upstream
Date: Wed, 21 Oct 2026 14:34:39 +0000
Message-ID: <576867.patch.4b29a459ab00@nixpkgs.nixlore.dev>
In-Reply-To: <576867@nixpkgs.nixlore.dev>
References: <576867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576867/commits/4b29a459ab00ace1b2e0e23c2aebe5df19d5d934
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(the old upstream was redirect to new upstream for some time anyway)
---
 pkgs/by-name/cl/clboss/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clboss/package.nix b/pkgs/by-name/cl/clboss/package.nix
index ddd81f5f0200..b2fcf91d0bd1 100644
--- a/pkgs/by-name/cl/clboss/package.nix
+++ b/pkgs/by-name/cl/clboss/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # The release tarball includes the pre-generated file `commit_hash.h` that is required for building
   src = fetchzip {
-    url = "https://github.com/ZmnSCPxj/clboss/releases/download/v${finalAttrs.version}/clboss-v${finalAttrs.version}.tar.gz";
+    url = "https://github.com/ksedgwic/clboss/releases/download/v${finalAttrs.version}/clboss-v${finalAttrs.version}.tar.gz";
     hash = "sha256-o9JZKyrMk9hT9qpnpvTDgmYofL3tEp1bfx1kgxjR6nM=";
   };
 
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Automated C-Lightning Node Manager";
-    homepage = "https://github.com/ZmnSCPxj/clboss";
+    homepage = "https://github.com/ksedgwic/clboss";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ prusnak ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;

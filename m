From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lasuite-drive: 0.18.0 -> 0.19.0
Date: Tue, 14 Jul 2026 14:24:09 +0000
Message-ID: <541811.patch.c35837d7f78b@nixpkgs.nixlore.dev>
In-Reply-To: <541811@nixpkgs.nixlore.dev>
References: <541811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541811/commits/c35837d7f78b1e22100502d99c1543f29b8562dd
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/suitenumerique/drive/releases/tag/v0.19.0
https://github.com/suitenumerique/drive/compare/v0.18.0...v0.19.0
---
 pkgs/by-name/la/lasuite-drive/frontend.nix | 2 +-
 pkgs/by-name/la/lasuite-drive/package.nix  | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/lasuite-drive/frontend.nix b/pkgs/by-name/la/lasuite-drive/frontend.nix
index 5ed9033ec82e..1387b44b7b62 100644
--- a/pkgs/by-name/la/lasuite-drive/frontend.nix
+++ b/pkgs/by-name/la/lasuite-drive/frontend.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   offlineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/src/frontend/yarn.lock";
-    hash = "sha256-yUKJp6yUTxpvkaA+YuQC3r1t4LBvuYMv1xesLewbK/U=";
+    hash = "sha256-W0Sp8G7Lt9UMND8+ZLD8oxrNCgGpQph23AvQpynYWYI=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/la/lasuite-drive/package.nix b/pkgs/by-name/la/lasuite-drive/package.nix
index 61d77e62b6a8..9023f462b61f 100644
--- a/pkgs/by-name/la/lasuite-drive/package.nix
+++ b/pkgs/by-name/la/lasuite-drive/package.nix
@@ -7,13 +7,13 @@
   nixosTests,
 }:
 let
-  version = "0.18.0";
+  version = "0.19.0";
 
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "drive";
     tag = "v${version}";
-    hash = "sha256-JoOHbwZR4salfLB9Gg7kfRMDcDA/Srn8qwUqLAZtsz8=";
+    hash = "sha256-y9lvGYTIxpuTA0mFDl616JxX+RF5+5Ea8k/NWlLjrZk=";
   };
 
   meta = {

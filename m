From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: 0-unstable-2025-11-04 -> 0-unstable-2025-11-07
Date: Fri, 07 Nov 2025 15:26:57 +0000
Message-ID: <459491.patch.bab71f1e3f34@nixpkgs.nixlore.dev>
In-Reply-To: <459491@nixpkgs.nixlore.dev>
References: <459491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459491/commits/bab71f1e3f3492ada972319a2395150a802dd84e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index f7baee7d47eb..14562b396bfd 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -8,12 +8,12 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "models-dev";
-  version = "0-unstable-2025-11-04";
+  version = "0-unstable-2025-11-07";
   src = fetchFromGitHub {
     owner = "sst";
     repo = "models.dev";
-    rev = "234ba091f2d37ea925e4e38fecd7b3ed661b52a9";
-    hash = "sha256-7djp/VoAWK29tcwD9mDPCTZiGeJKB8puOnlbEMgOqKQ=";
+    rev = "d563290c51a98c8c5a6329e419a9181572f82894";
+    hash = "sha256-FOz5vRasFmd6WwJvOWRL2LnUZh7j/H8HCWSqex2YRto=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {

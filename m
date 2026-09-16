From: "mulatta" <67085791+mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextflow: 25.10.2 -> 25.10.6, fix CVE-2026-48722
Date: Wed, 16 Sep 2026 12:46:45 +0000
Message-ID: <563884.patch.4a1dc244bf96@nixpkgs.nixlore.dev>
In-Reply-To: <563884@nixpkgs.nixlore.dev>
References: <563884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563884/commits/4a1dc244bf963c9b41e2457247d0df9ee35ba46e
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the 25.10 release line to fix CVE-2026-48722, which allowed other
local users to read Seqera authentication tokens on shared systems.

https://github.com/nextflow-io/nextflow/releases/tag/v25.10.6

Not-cherry-picked-because: unstable is already on 26.04.4
---
 pkgs/by-name/ne/nextflow/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nextflow/package.nix b/pkgs/by-name/ne/nextflow/package.nix
index 0567008ed940..509d9c2ef280 100644
--- a/pkgs/by-name/ne/nextflow/package.nix
+++ b/pkgs/by-name/ne/nextflow/package.nix
@@ -20,13 +20,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "nextflow";
-  version = "25.10.2";
+  version = "25.10.6";
 
   src = fetchFromGitHub {
     owner = "nextflow-io";
     repo = "nextflow";
-    rev = "c03082c9b816774c799660d22c2b56d72218fddc";
-    hash = "sha256-k8B393GOsU1gs+ZS5x3VZUmz+n8lH8/cmXkpzU301lY=";
+    rev = "d48e9beed7fcda769c04652c926f74b9d6efba9e";
+    hash = "sha256-XsL1oR2YeF8i9CLe8oCDvYwswmK3w2f9hQPFfLiHte8=";
   };
 
   nativeBuildInputs = [

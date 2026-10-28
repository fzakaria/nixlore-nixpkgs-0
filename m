From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinnamon-control-center: 6.6.0 -> 6.8.1
Date: Wed, 28 Oct 2026 00:56:51 +0000
Message-ID: <579872.patch.ad62a882dee3@nixpkgs.nixlore.dev>
In-Reply-To: <579872@nixpkgs.nixlore.dev>
References: <579872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579872/commits/ad62a882dee37eeb525ffcf766c2174f6554fed1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cinnamon-control-center/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cinnamon-control-center/package.nix b/pkgs/by-name/ci/cinnamon-control-center/package.nix
index 6bb69dd84c82..46911431b60f 100644
--- a/pkgs/by-name/ci/cinnamon-control-center/package.nix
+++ b/pkgs/by-name/ci/cinnamon-control-center/package.nix
@@ -30,13 +30,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cinnamon-control-center";
-  version = "6.6.0";
+  version = "6.8.1";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "cinnamon-control-center";
     tag = finalAttrs.version;
-    hash = "sha256-TjTwtTFbiC4A4qe9TIyZJtGrSymujhEgM8SpZQ92RZA=";
+    hash = "sha256-8GnvwU1XLA8EA14QHdjb6DA0KDSUaGJv728HIVdGVSU=";
   };
 
   buildInputs = [

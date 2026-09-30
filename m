From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbgpd: 9.2 -> 9.3
Date: Wed, 30 Sep 2026 12:42:16 +0000
Message-ID: <568648.patch.dae339ccca34@nixpkgs.nixlore.dev>
In-Reply-To: <568648@nixpkgs.nixlore.dev>
References: <568648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568648/commits/dae339ccca34d1bf2751dab077dec5e872c4aa28
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbgpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openbgpd/package.nix b/pkgs/by-name/op/openbgpd/package.nix
index 37d71660ee1e..80e1cc52f619 100644
--- a/pkgs/by-name/op/openbgpd/package.nix
+++ b/pkgs/by-name/op/openbgpd/package.nix
@@ -9,11 +9,11 @@
 # that the entire compilation is more tested using clang from an upstream POV.
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "openbgpd";
-  version = "9.2";
+  version = "9.3";
 
   src = fetchurl {
     url = "mirror://openbsd/OpenBGPD/openbgpd-${finalAttrs.version}.tar.gz";
-    hash = "sha256-TiGrX0eO/ImGQJZqkRXZtr5C+r4RTqYA3Jwiz04PA6o=";
+    hash = "sha256-tDwXLtw4D4cXHvHNE3tPzhy47sZQtUtk8YmhrlLSHHI=";
   };
 
   buildInputs = [

From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.marknote: 1.4.1 -> 1.6.0
Date: Sun, 23 Aug 2026 09:28:05 +0000
Message-ID: <555694.patch.2a600b0dda2b@nixpkgs.nixlore.dev>
In-Reply-To: <555694@nixpkgs.nixlore.dev>
References: <555694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555694/commits/2a600b0dda2b5db03595fd83d6b20eb033236418
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build after Gear 26.08 moved kmime.
---
 pkgs/kde/misc/marknote/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/kde/misc/marknote/default.nix b/pkgs/kde/misc/marknote/default.nix
index 554ac2a8ba0c..740c8d493b71 100644
--- a/pkgs/kde/misc/marknote/default.nix
+++ b/pkgs/kde/misc/marknote/default.nix
@@ -9,11 +9,11 @@
 }:
 mkKdeDerivation rec {
   pname = "marknote";
-  version = "1.4.1";
+  version = "1.6.0";
 
   src = fetchurl {
     url = "mirror://kde/stable/marknote/marknote-${version}.tar.xz";
-    hash = "sha256-lsL1UcPZoJzbwtbMJC5ks6nIEd9/KUENW4WHHsKtJ5k=";
+    hash = "sha256-07s5YU4i/RqN3XS8+0w4TL/+JWhewBEW9pTkcIFihKk=";
   };
 
   extraBuildInputs = [

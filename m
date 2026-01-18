From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rocm-modules/release-attrPaths-gen.nix: fix import
Date: Sun, 18 Jan 2026 15:22:11 +0000
Message-ID: <481345.patch.058fad713502@nixpkgs.nixlore.dev>
In-Reply-To: <481345@nixpkgs.nixlore.dev>
References: <481345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481345/commits/058fad713502066eaf29849d95229e9685c4d51d
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have been moved to a different folder, so that the
relative path wasn't correct anymore.
---
 pkgs/development/rocm-modules/release-attrPaths-gen.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/rocm-modules/release-attrPaths-gen.nix b/pkgs/development/rocm-modules/release-attrPaths-gen.nix
index 0c6bcb43d19d..074cf2fe4c9d 100644
--- a/pkgs/development/rocm-modules/release-attrPaths-gen.nix
+++ b/pkgs/development/rocm-modules/release-attrPaths-gen.nix
@@ -2,7 +2,7 @@
   variant,
 }:
 let
-  pkgs = import ../../../../. { config.allowAliases = false; };
+  pkgs = import ../../../. { config.allowAliases = false; };
   lib = pkgs.lib;
   optionalsWithSuccess =
     toTry: next:

From: "Jonathan Stacks" <jonstacks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sprite: 2026-10-20 -> 2026-10-20-hotfix.1
Date: Tue, 20 Oct 2026 05:53:59 +0000
Message-ID: <576253.patch.5f27f2e842f5@nixpkgs.nixlore.dev>
In-Reply-To: <576253@nixpkgs.nixlore.dev>
References: <576253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576253/commits/5f27f2e842f5c4f85af72c38c20294b40acc5343
X-GitHub-Login: jonstacks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run update.sh to update to latest version

Signed-off-by: Jonathan Stacks <jonstacks@users.noreply.github.com>
---
 pkgs/by-name/sp/sprite/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/sprite/package.nix b/pkgs/by-name/sp/sprite/package.nix
index 8e0ab3c9a0f8..0bd176347f0e 100644
--- a/pkgs/by-name/sp/sprite/package.nix
+++ b/pkgs/by-name/sp/sprite/package.nix
@@ -9,7 +9,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "sprite";
-  version = "2026-10-20";
+  version = "2026-10-20-hotfix.1";
 
   src = fetchurl {
     url = "https://sprites.dev/dl/client/${finalAttrs.version}/sprite-${
@@ -17,9 +17,9 @@ stdenv.mkDerivation (finalAttrs: {
     }-${if stdenv.hostPlatform.isx86_64 then "x86_64" else "aarch64"}";
     hash =
       {
-        aarch64-darwin = "sha256-K1BuaGDZM2VKF26rU1WlYV8gi7lAh8RLbk/Nfw4trEU=";
-        aarch64-linux = "sha256-wklCt9euTfY0Iu/RHU3/7rw3Fuk5FpGL6KJa0IiE3Fw=";
-        x86_64-linux = "sha256-0SSkCc/bcyHvswm5flFZkftbDn5fEZ5jYdf94qLUCC8=";
+        aarch64-darwin = "sha256-PwqCYRBuq9BHaHsqELdeTrFIsMF3ONgqHRur2G7d9mg=";
+        aarch64-linux = "sha256-QPaJYk09BLcWC+6fSjVjgYvvqShmyfRmytr/vRxdDyI=";
+        x86_64-linux = "sha256-c0j1RlL7zK6nnX60tXJC5h89ZXOSfeqqFCfbRGHQorI=";
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };

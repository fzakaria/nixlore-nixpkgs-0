From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flashprog: 1.5 -> 1.6
Date: Wed, 19 Aug 2026 22:35:12 +0000
Message-ID: <554502.patch.52ebc2c9b2e0@nixpkgs.nixlore.dev>
In-Reply-To: <554502@nixpkgs.nixlore.dev>
References: <554502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554502/commits/52ebc2c9b2e01ed64ce052932885678fd893e5b5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://flashprog.org/wiki/Flashprog/v1.6

Signed-off-by: Felix Singer <felixsinger@posteo.net>
(cherry picked from commit 8ec13bd8e05165a6492743c814cd370089c41862)
---
 pkgs/by-name/fl/flashprog/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
index 3f7d9aa58be8..6483464e89d7 100644
--- a/pkgs/by-name/fl/flashprog/package.nix
+++ b/pkgs/by-name/fl/flashprog/package.nix
@@ -17,12 +17,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flashprog";
-  version = "1.5";
+  version = "1.6";
 
   src = fetchgit {
     url = "https://review.sourcearcade.org/flashprog";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-laU2S7SPFCso/HzPSpbEM6hAE5/XYkNoBqFTT4PU8TU=";
+    hash = "sha256-Ih6cRUbmKIKRt8dIGNBbaLDomNvVdcl5P/lRBAzwwTI=";
   };
 
   nativeBuildInputs = [

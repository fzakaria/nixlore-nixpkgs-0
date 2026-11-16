From: "DarkOnion0" <darkonion0@clapot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appflowy: 0.14.11 -> 0.15.1
Date: Mon, 16 Nov 2026 21:17:59 +0000
Message-ID: <589175.patch.bea7c8cfc944@nixpkgs.nixlore.dev>
In-Reply-To: <589175@nixpkgs.nixlore.dev>
References: <589175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589175/commits/bea7c8cfc944f0b572a2698ecd3b3f6d0fd5911a
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/appflowy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/appflowy/package.nix b/pkgs/by-name/ap/appflowy/package.nix
index 778efdcae99d..e51d6f36e041 100644
--- a/pkgs/by-name/ap/appflowy/package.nix
+++ b/pkgs/by-name/ap/appflowy/package.nix
@@ -22,11 +22,11 @@ let
     {
       x86_64-linux = {
         urlSuffix = "linux-x86_64.tar.gz";
-        hash = "sha256-GzP4/7j+zFS2XByQI4jtbplFPz2d2xuy9zbMSfqF3f0=";
+        hash = "sha256-SLGfDKr+dmRIxU+iguJComdfaPuwoIOQlkXf7v17p8I=";
       };
       aarch64-darwin = {
         urlSuffix = "macos-universal.zip";
-        hash = "sha256-zbIIOpzOiL3gmrCg0DpVtYnZMr12ZTNUZhnNMcWLj7g=";
+        hash = "sha256-R6pSJLcWW4ieEjQq4y/NufE4IroIX3iCNXgxNXg2Rzk=";
       };
     }
     ."${stdenvNoCC.hostPlatform.system}"
@@ -34,7 +34,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "appflowy";
-  version = "0.14.11";
+  version = "0.15.1";
 
   src = fetchzip {
     url = "https://github.com/AppFlowy-IO/appflowy/releases/download/${finalAttrs.version}/AppFlowy-${finalAttrs.version}-${dist.urlSuffix}";

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bittensor-core: 0.1.3 -> 0.1.5
Date: Sun, 11 Oct 2026 02:06:44 +0000
Message-ID: <572659.patch.1640f0864b1f@nixpkgs.nixlore.dev>
In-Reply-To: <572659@nixpkgs.nixlore.dev>
References: <572659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572659/commits/1640f0864b1f4b0bacd7d72e1dfe1ee89572d764
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bittensor-core/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/bittensor-core/default.nix b/pkgs/development/python-modules/bittensor-core/default.nix
index fab4773a2247..fff724f28cc4 100644
--- a/pkgs/development/python-modules/bittensor-core/default.nix
+++ b/pkgs/development/python-modules/bittensor-core/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bittensor-core";
-  version = "0.1.3";
+  version = "0.1.5";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -18,12 +18,12 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "bittensor_core";
     inherit (finalAttrs) version;
-    hash = "sha256-yKSz88Vgu12cI8Y1pOABIsPvQls6oAgyAIeOswYNKkc=";
+    hash = "sha256-u2F1ZD7zUeivxQWcuQe28TCDvsdSWtKHwabbML6e6YA=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-SxQGYwlrGpOX8J1yNGFjdR1YYoUvZbERHgX0IjzyJW4=";
+    hash = "sha256-5K5aQxkIO3g9/xhncBX80Nes4xd2AG0bsOgTPCuvMFQ=";
   };
 
   nativeBuildInputs = [

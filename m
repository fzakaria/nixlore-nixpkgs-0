From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] cudaPackages.buildRedist: remove outdated comment and format
Date: Fri, 07 Nov 2025 09:39:22 +0000
Message-ID: <459416.patch.eca21ba0990d@nixpkgs.nixlore.dev>
In-Reply-To: <459416@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416/commits/eca21ba0990d1a2cf3c22643bf8eb01944ff4b72
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../cuda-modules/buildRedist/buildRedistHook.bash            | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/cuda-modules/buildRedist/buildRedistHook.bash b/pkgs/development/cuda-modules/buildRedist/buildRedistHook.bash
index 30b5ab5ca1e8..afd838df4e31 100644
--- a/pkgs/development/cuda-modules/buildRedist/buildRedistHook.bash
+++ b/pkgs/development/cuda-modules/buildRedist/buildRedistHook.bash
@@ -161,11 +161,8 @@ checkCudaHasStubsIffIncludeRemoveStubsFromRunpathHook() {
       hasStubs=1
     fi
 
-    # The dependency should be recorded in both propagated-native-build-inputs and propagated-build-inputs, so the
-    # hook is propagated regardless of which dependency array includes the stubs-providing output.
     hasRemoveStubsFromRunpathHook=0
-    if grep --silent --no-messages removeStubsFromRunpathHook "${!outputName:?}/nix-support/propagated-build-inputs"
-    then
+    if grep --silent --no-messages removeStubsFromRunpathHook "${!outputName:?}/nix-support/propagated-build-inputs"; then
       hasRemoveStubsFromRunpathHook=1
     fi
 

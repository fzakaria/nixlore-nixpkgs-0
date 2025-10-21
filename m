From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] cudaPackages.nsight_systems: don't use qt6.full
Date: Tue, 21 Oct 2025 10:14:35 +0000
Message-ID: <454156.patch.99fe7bea35ed@nixpkgs.nixlore.dev>
In-Reply-To: <454156@nixpkgs.nixlore.dev>
References: <454156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454156/commits/99fe7bea35ed3ca8de66188d2337cb3e7c6e83e7
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/_cuda/fixups/nsight_systems.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/cuda-modules/_cuda/fixups/nsight_systems.nix b/pkgs/development/cuda-modules/_cuda/fixups/nsight_systems.nix
index 9983f880b58b..2967fa89470a 100644
--- a/pkgs/development/cuda-modules/_cuda/fixups/nsight_systems.nix
+++ b/pkgs/development/cuda-modules/_cuda/fixups/nsight_systems.nix
@@ -87,14 +87,14 @@ in
   buildInputs =
     prevAttrs.buildInputs or [ ]
     ++ [
-      (qt6.qtdeclarative or qt6.full)
-      (qt6.qtsvg or qt6.full)
-      (qt6.qtimageformats or qt6.full)
-      (qt6.qtpositioning or qt6.full)
-      (qt6.qtscxml or qt6.full)
-      (qt6.qttools or qt6.full)
-      (qt6.qtwebengine or qt6.full)
-      (qt6.qtwayland or qt6.full)
+      qt6.qtdeclarative
+      qt6.qtsvg
+      qt6.qtimageformats
+      qt6.qtpositioning
+      qt6.qtscxml
+      qt6.qttools
+      qt6.qtwebengine
+      qt6.qtwayland
       boost178
       cuda_cudart.stubs
       e2fsprogs

From: "Henry-Hiles" <henry@henryhiles.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] flutter350: 3.50.1 -> 3.50.2
Date: Tue, 08 Dec 2026 16:35:03 +0000
Message-ID: <599480.patch.5387d7dcf0fd@nixpkgs.nixlore.dev>
In-Reply-To: <599480@nixpkgs.nixlore.dev>
References: <599480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599480/commits/5387d7dcf0fd577109d0d9174d57d8eda52a053f
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/flutter/versions/3_50/data.json | 62 +++++++++----------
 1 file changed, 31 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/compilers/flutter/versions/3_50/data.json b/pkgs/development/compilers/flutter/versions/3_50/data.json
index dd35d5081971..920da18fb7e7 100644
--- a/pkgs/development/compilers/flutter/versions/3_50/data.json
+++ b/pkgs/development/compilers/flutter/versions/3_50/data.json
@@ -1,54 +1,54 @@
 {
-  "version": "3.50.1",
-  "engineVersion": "4d35714800b9266b6693a58e1225ecd7e9e45ed7",
+  "version": "3.50.2",
+  "engineVersion": "243fd893673d44defeb76ee3f6d310a5f386b419",
   "channel": "stable",
-  "dartVersion": "3.14.0",
+  "dartVersion": "3.14.2",
   "dartHash": {
-    "x86_64-linux": "sha256-kPf9df4h4WQ3d434gvKAkQ2bvUgJyQAk8h3oJDXd7R0=",
-    "aarch64-linux": "sha256-K7mhlBjO2Nn1zJ5/qi3LvH3JOIKyh7jNjbhZ76GRyIg=",
-    "aarch64-darwin": "sha256-hM5+UPGKck1qKbM69cShaxYOn7ZGIuEtV1s8njQgUJs="
+    "x86_64-linux": "sha256-DNR6B+u43EXZethFFEjAjbVFRBAFtFknc0QeWGQKzWE=",
+    "aarch64-linux": "sha256-9lBne912hr+LxWkytX4hmDpXDzJ6PAiaJKPopisi61M=",
+    "aarch64-darwin": "sha256-LYiT6synCnvf2tgr5x3luKNttvvS8F/QQBH0x7cWJnk="
   },
-  "flutterHash": "sha256-kz5dbZ2qghWzx7cyppY4lqwk/U1fxjTtE0CDC+cSO64=",
+  "flutterHash": "sha256-SM1fmhK/gIXqzHsFKMZBevPYGtFwP1m5yIhx4qM81V4=",
   "artifactHashes": {
     "android": {
-      "aarch64-darwin": "sha256-Z+UNFk5jK1Op1dJxj5EfAapUa3r4QvibU+sZr8Ni918=",
-      "aarch64-linux": "sha256-5N0392cTFUVt0bCLQPoRSWGIM2xKDRkS+qqI4dlZdWw=",
-      "x86_64-linux": "sha256-5N0392cTFUVt0bCLQPoRSWGIM2xKDRkS+qqI4dlZdWw="
+      "aarch64-darwin": "sha256-mPVx0my3oQurT+gY2LnI+cC8oAszj6Y0NymV5FLUBEE=",
+      "aarch64-linux": "sha256-2wbeyNRzEuBnxb3N/MOU7nWUfKCSxE779Ecw6ew3a9Y=",
+      "x86_64-linux": "sha256-2wbeyNRzEuBnxb3N/MOU7nWUfKCSxE779Ecw6ew3a9Y="
     },
     "fuchsia": {
-      "aarch64-darwin": "sha256-VVXts714ynEI0mfibJMYBoLGugD7U9pApean8+jV3cU=",
-      "aarch64-linux": "sha256-VVXts714ynEI0mfibJMYBoLGugD7U9pApean8+jV3cU=",
-      "x86_64-linux": "sha256-VVXts714ynEI0mfibJMYBoLGugD7U9pApean8+jV3cU="
+      "aarch64-darwin": "sha256-LcZPQKZxlD/rwqX1D78ZwarXWRyd5mNIujNhouNae88=",
+      "aarch64-linux": "sha256-LcZPQKZxlD/rwqX1D78ZwarXWRyd5mNIujNhouNae88=",
+      "x86_64-linux": "sha256-LcZPQKZxlD/rwqX1D78ZwarXWRyd5mNIujNhouNae88="
     },
     "ios": {
-      "aarch64-darwin": "sha256-c5A5FaeGubfrF2pGe9BZ/3zPsyyGPzFuwtYGSiHJkPQ=",
-      "aarch64-linux": "sha256-c5A5FaeGubfrF2pGe9BZ/3zPsyyGPzFuwtYGSiHJkPQ=",
-      "x86_64-linux": "sha256-c5A5FaeGubfrF2pGe9BZ/3zPsyyGPzFuwtYGSiHJkPQ="
+      "aarch64-darwin": "sha256-pC3feBKEzNQQkqGzMWfLvn143uaXmGLVJIIhW4L8gkg=",
+      "aarch64-linux": "sha256-pC3feBKEzNQQkqGzMWfLvn143uaXmGLVJIIhW4L8gkg=",
+      "x86_64-linux": "sha256-pC3feBKEzNQQkqGzMWfLvn143uaXmGLVJIIhW4L8gkg="
     },
     "linux": {
-      "aarch64-darwin": "sha256-qwBWDM9HO+WOESkFd8RuUrS2ViCKwCkTp/Pt8y7gFP0=",
-      "aarch64-linux": "sha256-qwBWDM9HO+WOESkFd8RuUrS2ViCKwCkTp/Pt8y7gFP0=",
-      "x86_64-linux": "sha256-3GnKHLrI/Nm8/PXk39kr/a7vpnWc2UOHxnwZ1JVxbeY="
+      "aarch64-darwin": "sha256-tJnHyEkVL/vYi1j3SO0owLbR/MBiKFgZ5YEI/+RdufY=",
+      "aarch64-linux": "sha256-tJnHyEkVL/vYi1j3SO0owLbR/MBiKFgZ5YEI/+RdufY=",
+      "x86_64-linux": "sha256-urjKGT4wAftIo3yIof2yiQRUHxgy4GfX7DGMmFk3QVM="
     },
     "macos": {
-      "aarch64-darwin": "sha256-4y1nCKRUioujFxNyRD9PexBT3QwfHOlInEYd0/8UZ8U=",
-      "aarch64-linux": "sha256-4y1nCKRUioujFxNyRD9PexBT3QwfHOlInEYd0/8UZ8U=",
-      "x86_64-linux": "sha256-4y1nCKRUioujFxNyRD9PexBT3QwfHOlInEYd0/8UZ8U="
+      "aarch64-darwin": "sha256-O3dL4tF6Tn2IeaWj6hqrB4/oY3ojQ5ENVM30aYFyPdA=",
+      "aarch64-linux": "sha256-O3dL4tF6Tn2IeaWj6hqrB4/oY3ojQ5ENVM30aYFyPdA=",
+      "x86_64-linux": "sha256-O3dL4tF6Tn2IeaWj6hqrB4/oY3ojQ5ENVM30aYFyPdA="
     },
     "universal": {
-      "aarch64-darwin": "sha256-+Q8DRs+p8Qpmcl+NWZRh62Tet9FWHWpfW9F3fRioncM=",
-      "aarch64-linux": "sha256-bGAQwvhSDh197vrGwpOOd829WqTQM9OUD7s1kZVY04w=",
-      "x86_64-linux": "sha256-+4QmfA4QfyvvtkdaTxvSgd3JZnPmGsBkbjzuTYKmHmA="
+      "aarch64-darwin": "sha256-dI1dlH1chOpC47ghQaH4B2s8p/FpEcsXTVvnrpXVSEc=",
+      "aarch64-linux": "sha256-h783Lft96Uj2M6QWToX/GVfBwrAPlglOoF1uu/RsMjM=",
+      "x86_64-linux": "sha256-3MDTwUSyoBhT/7CwnTmd8i6VPHPCuiyDRIgsRvnEQnE="
     },
     "web": {
-      "aarch64-darwin": "sha256-kBN9qmYyK+pP54+5XuFqwuctNKudeBiKSGymw/dwy+k=",
-      "aarch64-linux": "sha256-kBN9qmYyK+pP54+5XuFqwuctNKudeBiKSGymw/dwy+k=",
-      "x86_64-linux": "sha256-kBN9qmYyK+pP54+5XuFqwuctNKudeBiKSGymw/dwy+k="
+      "aarch64-darwin": "sha256-XdB6cDyXGKVOyfujQIm5rHPsNbgh1C+UXikxCNVmepU=",
+      "aarch64-linux": "sha256-XdB6cDyXGKVOyfujQIm5rHPsNbgh1C+UXikxCNVmepU=",
+      "x86_64-linux": "sha256-XdB6cDyXGKVOyfujQIm5rHPsNbgh1C+UXikxCNVmepU="
     },
     "windows": {
-      "aarch64-darwin": "sha256-KzGN9su3g8MpJBuS/RQLX2N+U/OhpfYNbw/+V28/sco=",
-      "aarch64-linux": "sha256-KzGN9su3g8MpJBuS/RQLX2N+U/OhpfYNbw/+V28/sco=",
-      "x86_64-linux": "sha256-Q3kLwApUBaP1/55B5davCLXWnrLl0KqCoFQMLl4WcMw="
+      "aarch64-darwin": "sha256-xyGvQ3HqvQteEpa2wQek/GkBiENjAorkzJA0bKSlYD0=",
+      "aarch64-linux": "sha256-xyGvQ3HqvQteEpa2wQek/GkBiENjAorkzJA0bKSlYD0=",
+      "x86_64-linux": "sha256-T0VGxcvcF3KHyw2tJebqFWJJI3lorjwo/KdCFdWKy6o="
     }
   },
   "pubspecLock": {

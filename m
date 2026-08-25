From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter: 3.47.0 -> 3.47.4
Date: Tue, 25 Aug 2026 14:40:14 +0000
Message-ID: <556426.patch.83b08b585e64@nixpkgs.nixlore.dev>
In-Reply-To: <556426@nixpkgs.nixlore.dev>
References: <556426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556426/commits/83b08b585e64281fad3c8fbddef4ef565d5321f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/flutter/versions/3_47/data.json | 62 +++++++++----------
 1 file changed, 31 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/compilers/flutter/versions/3_47/data.json b/pkgs/development/compilers/flutter/versions/3_47/data.json
index edacf2e7461d..453d1389015a 100644
--- a/pkgs/development/compilers/flutter/versions/3_47/data.json
+++ b/pkgs/development/compilers/flutter/versions/3_47/data.json
@@ -1,54 +1,54 @@
 {
-  "version": "3.47.0",
-  "engineVersion": "5f77625673248ee5846fbcaf5d3e1a3878386fd7",
+  "version": "3.47.4",
+  "engineVersion": "06a2e2a110089dff50fe635cffd2a61e1b24fbcd",
   "channel": "stable",
-  "dartVersion": "3.13.0",
+  "dartVersion": "3.13.3",
   "dartHash": {
-    "x86_64-linux": "sha256-h5Alc/rNisrKx+4f5z+o0GaOBgZQFgaOLtbFyZxrHuA=",
-    "aarch64-linux": "sha256-IBQaBlMyeTm7IMS4eyMSJr66ESjYqa7bswy1rxonkNQ=",
-    "aarch64-darwin": "sha256-GBLWAq7Qqc9ygck/UUoeGuz2DcNFxDN9uk/yj6jTmMo="
+    "x86_64-linux": "sha256-VJwYLP+9xoZN91CcFv7GRsc/5suKGMLLVy2xKS8wDNc=",
+    "aarch64-linux": "sha256-xZxTViPzq5cX6HVSN99pXxU/s687+w9sKBsutP7+Zp4=",
+    "aarch64-darwin": "sha256-xwO8uyXKDMXfkQn7gnLVJ4asFHgkN72eNloBmFJzwcw="
   },
-  "flutterHash": "sha256-UI0QwBIbwa8WIg3do3ctv+/9XdgWFbwNkTz3xeOxTKs=",
+  "flutterHash": "sha256-9AJI6DJnP6ZFlgOgyhMjsQdCBjwhQfymRGVC9y5js+s=",
   "artifactHashes": {
     "android": {
-      "aarch64-darwin": "sha256-gxOVXVzaooofJu2QY9Y33xRLPbq/5Sih9rX6XYOeVMg=",
-      "aarch64-linux": "sha256-hbyWNOD6YLSKJWYSjtNgmKrleh62BqikAbdMLd4w+Es=",
-      "x86_64-linux": "sha256-hbyWNOD6YLSKJWYSjtNgmKrleh62BqikAbdMLd4w+Es="
+      "aarch64-darwin": "sha256-zJsZIxEL27d8areToXL/gF1/ywI2EPGXWzqCFHBLhrc=",
+      "aarch64-linux": "sha256-VrEdFA4gGwacrFxzVCHab33gjd6yfTQMyd4LQsqQOtU=",
+      "x86_64-linux": "sha256-VrEdFA4gGwacrFxzVCHab33gjd6yfTQMyd4LQsqQOtU="
     },
     "fuchsia": {
-      "aarch64-darwin": "sha256-8lP0zSOWb1Ra+C/EJioQNN+AMnG6PH1RNXcJT/5Zkdo=",
-      "aarch64-linux": "sha256-8lP0zSOWb1Ra+C/EJioQNN+AMnG6PH1RNXcJT/5Zkdo=",
-      "x86_64-linux": "sha256-8lP0zSOWb1Ra+C/EJioQNN+AMnG6PH1RNXcJT/5Zkdo="
+      "aarch64-darwin": "sha256-PfqiaULfgE9W33NKJ/xcmiOpxfv+hIbt2xNhb+Zsxg0=",
+      "aarch64-linux": "sha256-PfqiaULfgE9W33NKJ/xcmiOpxfv+hIbt2xNhb+Zsxg0=",
+      "x86_64-linux": "sha256-PfqiaULfgE9W33NKJ/xcmiOpxfv+hIbt2xNhb+Zsxg0="
     },
     "ios": {
-      "aarch64-darwin": "sha256-f2wU9wkogt2ByWnIeOa8i4+f1ZoJT/MnI4UjNPNrw9U=",
-      "aarch64-linux": "sha256-f2wU9wkogt2ByWnIeOa8i4+f1ZoJT/MnI4UjNPNrw9U=",
-      "x86_64-linux": "sha256-f2wU9wkogt2ByWnIeOa8i4+f1ZoJT/MnI4UjNPNrw9U="
+      "aarch64-darwin": "sha256-uIQxxFQlvZPK7kEJOTg6DTzkO83EJ7Iq7R8znmunbWw=",
+      "aarch64-linux": "sha256-uIQxxFQlvZPK7kEJOTg6DTzkO83EJ7Iq7R8znmunbWw=",
+      "x86_64-linux": "sha256-uIQxxFQlvZPK7kEJOTg6DTzkO83EJ7Iq7R8znmunbWw="
     },
     "linux": {
-      "aarch64-darwin": "sha256-b+70ax/GeP6pAXOejPcpwt1CN7hLFL/1xj2rKFWyvdU=",
-      "aarch64-linux": "sha256-b+70ax/GeP6pAXOejPcpwt1CN7hLFL/1xj2rKFWyvdU=",
-      "x86_64-linux": "sha256-9hhmo/w/8mv3QVv0W+2Tkz5h0HQqQ6z5dfctmvvldOo="
+      "aarch64-darwin": "sha256-DrO0MI7aC5DXDnSaAMJE+S7fd4RJYvko3YXww/T4y+8=",
+      "aarch64-linux": "sha256-DrO0MI7aC5DXDnSaAMJE+S7fd4RJYvko3YXww/T4y+8=",
+      "x86_64-linux": "sha256-WCauovQQ6LPUbfbLl4slCO+6wea18469Res2s+3erX0="
     },
     "macos": {
-      "aarch64-darwin": "sha256-7UDjHQ6u88gMT1AghTxuxHPUl3dEoBvxOLTnRaViPY0=",
-      "aarch64-linux": "sha256-7UDjHQ6u88gMT1AghTxuxHPUl3dEoBvxOLTnRaViPY0=",
-      "x86_64-linux": "sha256-7UDjHQ6u88gMT1AghTxuxHPUl3dEoBvxOLTnRaViPY0="
+      "aarch64-darwin": "sha256-3csYc6v7JQUQlusJ+OhYs3gK5R84nU+dFSHBqlqxovY=",
+      "aarch64-linux": "sha256-3csYc6v7JQUQlusJ+OhYs3gK5R84nU+dFSHBqlqxovY=",
+      "x86_64-linux": "sha256-3csYc6v7JQUQlusJ+OhYs3gK5R84nU+dFSHBqlqxovY="
     },
     "universal": {
-      "aarch64-darwin": "sha256-JNMUgnMn89WlNXqoYJA42J7zmutHz4WI845Z4O2Jsy4=",
-      "aarch64-linux": "sha256-r1y7KANJziEP0PAMmwZaj6wKLMg0ijunYvA8VO6UDxo=",
-      "x86_64-linux": "sha256-cfBb5bFjq4gf0zc6I7r2CajZOad1X3zYFdqvsoIzOlM="
+      "aarch64-darwin": "sha256-RSyXHLtS8Ai1YWYiNvc1cw/TiG+VQIQGrDFF+xK4aqQ=",
+      "aarch64-linux": "sha256-AHuEm/ZnhamiGSJdhYwchpUlmviI6zcKPjR2IQHBzeA=",
+      "x86_64-linux": "sha256-7y8wSMwsmEnac2FYJXqv94NY03mFFwiZ/dD4uDhovGc="
     },
     "web": {
-      "aarch64-darwin": "sha256-2ew9goqJs/CLSDehL+sE2eI9iQEvnxEYatqDucDc1YA=",
-      "aarch64-linux": "sha256-2ew9goqJs/CLSDehL+sE2eI9iQEvnxEYatqDucDc1YA=",
-      "x86_64-linux": "sha256-2ew9goqJs/CLSDehL+sE2eI9iQEvnxEYatqDucDc1YA="
+      "aarch64-darwin": "sha256-Gmi8YpI6F5J+eQfJArGowQh8aECGT8wBrjE81K+HVjc=",
+      "aarch64-linux": "sha256-Gmi8YpI6F5J+eQfJArGowQh8aECGT8wBrjE81K+HVjc=",
+      "x86_64-linux": "sha256-Gmi8YpI6F5J+eQfJArGowQh8aECGT8wBrjE81K+HVjc="
     },
     "windows": {
-      "aarch64-darwin": "sha256-RcwABWmCizfVQbVds/JRDPLihA/ieauwutvcSZvKy2A=",
-      "aarch64-linux": "sha256-RcwABWmCizfVQbVds/JRDPLihA/ieauwutvcSZvKy2A=",
-      "x86_64-linux": "sha256-KMtl3vrs7N28JKzAQPp23SUVlLM2OhO9p6h0fU8G2Sw="
+      "aarch64-darwin": "sha256-TkislgPc3zFB+7WDP+4K4f5+C5UHca3u8Dws2qEK6Yw=",
+      "aarch64-linux": "sha256-TkislgPc3zFB+7WDP+4K4f5+C5UHca3u8Dws2qEK6Yw=",
+      "x86_64-linux": "sha256-l20AwkuwN242ihuaMBHPpVLEpAPTNdMq8ZbY+mq0pbw="
     }
   },
   "pubspecLock": {

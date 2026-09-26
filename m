From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter: 3.47.4 -> 3.47.9
Date: Sat, 26 Sep 2026 02:06:15 +0000
Message-ID: <567033.patch.b2a67d8a5024@nixpkgs.nixlore.dev>
In-Reply-To: <567033@nixpkgs.nixlore.dev>
References: <567033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567033/commits/b2a67d8a502480b6f27e7a1b77b84aa97b3252c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/flutter/versions/3_47/data.json | 70 +++++++++----------
 1 file changed, 35 insertions(+), 35 deletions(-)

diff --git a/pkgs/development/compilers/flutter/versions/3_47/data.json b/pkgs/development/compilers/flutter/versions/3_47/data.json
index 453d1389015a..5cc42d72406d 100644
--- a/pkgs/development/compilers/flutter/versions/3_47/data.json
+++ b/pkgs/development/compilers/flutter/versions/3_47/data.json
@@ -1,54 +1,54 @@
 {
-  "version": "3.47.4",
-  "engineVersion": "06a2e2a110089dff50fe635cffd2a61e1b24fbcd",
+  "version": "3.47.9",
+  "engineVersion": "89c39edfdfae2949f6806e4a315c0c08522238b7",
   "channel": "stable",
-  "dartVersion": "3.13.3",
+  "dartVersion": "3.13.7",
   "dartHash": {
-    "x86_64-linux": "sha256-VJwYLP+9xoZN91CcFv7GRsc/5suKGMLLVy2xKS8wDNc=",
-    "aarch64-linux": "sha256-xZxTViPzq5cX6HVSN99pXxU/s687+w9sKBsutP7+Zp4=",
-    "aarch64-darwin": "sha256-xwO8uyXKDMXfkQn7gnLVJ4asFHgkN72eNloBmFJzwcw="
+    "x86_64-linux": "sha256-65mu0mbvvLYVxq4hwS9Sz+k1ufIIvMxf6n9kwh6Gcik=",
+    "aarch64-linux": "sha256-iHy7djvEodbz18NKbqCPDwUhGAer+YwG1uQmOQfMrBo=",
+    "aarch64-darwin": "sha256-n5cu4eETnLT4RfNcfHe+8mndLscnsjn7F6Lry2bQ+y8="
   },
-  "flutterHash": "sha256-9AJI6DJnP6ZFlgOgyhMjsQdCBjwhQfymRGVC9y5js+s=",
+  "flutterHash": "sha256-JBauGMdb1lmply2yAekkeonIX7+duVFixiHEREg+EG8=",
   "artifactHashes": {
     "android": {
-      "aarch64-darwin": "sha256-zJsZIxEL27d8areToXL/gF1/ywI2EPGXWzqCFHBLhrc=",
-      "aarch64-linux": "sha256-VrEdFA4gGwacrFxzVCHab33gjd6yfTQMyd4LQsqQOtU=",
-      "x86_64-linux": "sha256-VrEdFA4gGwacrFxzVCHab33gjd6yfTQMyd4LQsqQOtU="
+      "aarch64-darwin": "sha256-qfXiKzuI5g2/5FA5L4g9IGxm5qFLcfkLt21ZkeVFfQY=",
+      "aarch64-linux": "sha256-/c6sB60g+84ReArjuHR6/c514dzc4UHJhpvbAeX3E1c=",
+      "x86_64-linux": "sha256-/c6sB60g+84ReArjuHR6/c514dzc4UHJhpvbAeX3E1c="
     },
     "fuchsia": {
-      "aarch64-darwin": "sha256-PfqiaULfgE9W33NKJ/xcmiOpxfv+hIbt2xNhb+Zsxg0=",
-      "aarch64-linux": "sha256-PfqiaULfgE9W33NKJ/xcmiOpxfv+hIbt2xNhb+Zsxg0=",
-      "x86_64-linux": "sha256-PfqiaULfgE9W33NKJ/xcmiOpxfv+hIbt2xNhb+Zsxg0="
+      "aarch64-darwin": "sha256-pfKi8b+yMuEL3p0PZEM1yJ6QuIQsaYUWH0/IV5x5wMI=",
+      "aarch64-linux": "sha256-pfKi8b+yMuEL3p0PZEM1yJ6QuIQsaYUWH0/IV5x5wMI=",
+      "x86_64-linux": "sha256-pfKi8b+yMuEL3p0PZEM1yJ6QuIQsaYUWH0/IV5x5wMI="
     },
     "ios": {
-      "aarch64-darwin": "sha256-uIQxxFQlvZPK7kEJOTg6DTzkO83EJ7Iq7R8znmunbWw=",
-      "aarch64-linux": "sha256-uIQxxFQlvZPK7kEJOTg6DTzkO83EJ7Iq7R8znmunbWw=",
-      "x86_64-linux": "sha256-uIQxxFQlvZPK7kEJOTg6DTzkO83EJ7Iq7R8znmunbWw="
+      "aarch64-darwin": "sha256-vR46/GLZHIJI59MqHkksRkMoPhWGiTZdXA5bN0+CB1g=",
+      "aarch64-linux": "sha256-vR46/GLZHIJI59MqHkksRkMoPhWGiTZdXA5bN0+CB1g=",
+      "x86_64-linux": "sha256-vR46/GLZHIJI59MqHkksRkMoPhWGiTZdXA5bN0+CB1g="
     },
     "linux": {
-      "aarch64-darwin": "sha256-DrO0MI7aC5DXDnSaAMJE+S7fd4RJYvko3YXww/T4y+8=",
-      "aarch64-linux": "sha256-DrO0MI7aC5DXDnSaAMJE+S7fd4RJYvko3YXww/T4y+8=",
-      "x86_64-linux": "sha256-WCauovQQ6LPUbfbLl4slCO+6wea18469Res2s+3erX0="
+      "aarch64-darwin": "sha256-VPtSLsMJe55gokxBOTsiAjbCA4a/d4Zrx/DSuBnXfDY=",
+      "aarch64-linux": "sha256-VPtSLsMJe55gokxBOTsiAjbCA4a/d4Zrx/DSuBnXfDY=",
+      "x86_64-linux": "sha256-Zv772L5KvosN3HVc8VSC6JF6+7b46QaKbETddtt6krg="
     },
     "macos": {
-      "aarch64-darwin": "sha256-3csYc6v7JQUQlusJ+OhYs3gK5R84nU+dFSHBqlqxovY=",
-      "aarch64-linux": "sha256-3csYc6v7JQUQlusJ+OhYs3gK5R84nU+dFSHBqlqxovY=",
-      "x86_64-linux": "sha256-3csYc6v7JQUQlusJ+OhYs3gK5R84nU+dFSHBqlqxovY="
+      "aarch64-darwin": "sha256-yruoaCNIKgN/DVwyt1pG105yqhDTBEzK2XnjxQUx5Xk=",
+      "aarch64-linux": "sha256-yruoaCNIKgN/DVwyt1pG105yqhDTBEzK2XnjxQUx5Xk=",
+      "x86_64-linux": "sha256-yruoaCNIKgN/DVwyt1pG105yqhDTBEzK2XnjxQUx5Xk="
     },
     "universal": {
-      "aarch64-darwin": "sha256-RSyXHLtS8Ai1YWYiNvc1cw/TiG+VQIQGrDFF+xK4aqQ=",
-      "aarch64-linux": "sha256-AHuEm/ZnhamiGSJdhYwchpUlmviI6zcKPjR2IQHBzeA=",
-      "x86_64-linux": "sha256-7y8wSMwsmEnac2FYJXqv94NY03mFFwiZ/dD4uDhovGc="
+      "aarch64-darwin": "sha256-8pMwMLn0dlI7gLOxvWn0sz0kwoR91Oj9KfsjzfIZjlk=",
+      "aarch64-linux": "sha256-y1TDnNELwBJuo7BcxWfZw0h7q15XHQcESrbm/FEt/Ss=",
+      "x86_64-linux": "sha256-W0gnbSYZCHIHEVuL+AdOoAqcl4SJnFiB6AYQgjvk3s8="
     },
     "web": {
-      "aarch64-darwin": "sha256-Gmi8YpI6F5J+eQfJArGowQh8aECGT8wBrjE81K+HVjc=",
-      "aarch64-linux": "sha256-Gmi8YpI6F5J+eQfJArGowQh8aECGT8wBrjE81K+HVjc=",
-      "x86_64-linux": "sha256-Gmi8YpI6F5J+eQfJArGowQh8aECGT8wBrjE81K+HVjc="
+      "aarch64-darwin": "sha256-lVVYFRLp5dC+pbyqGfrevM4/nLebVdPWougr64AS26I=",
+      "aarch64-linux": "sha256-lVVYFRLp5dC+pbyqGfrevM4/nLebVdPWougr64AS26I=",
+      "x86_64-linux": "sha256-lVVYFRLp5dC+pbyqGfrevM4/nLebVdPWougr64AS26I="
     },
     "windows": {
-      "aarch64-darwin": "sha256-TkislgPc3zFB+7WDP+4K4f5+C5UHca3u8Dws2qEK6Yw=",
-      "aarch64-linux": "sha256-TkislgPc3zFB+7WDP+4K4f5+C5UHca3u8Dws2qEK6Yw=",
-      "x86_64-linux": "sha256-l20AwkuwN242ihuaMBHPpVLEpAPTNdMq8ZbY+mq0pbw="
+      "aarch64-darwin": "sha256-7dnnhHvFyjBCpuJ/JwdUfSzKe7XLJQSztZ+3+N/L+Q4=",
+      "aarch64-linux": "sha256-7dnnhHvFyjBCpuJ/JwdUfSzKe7XLJQSztZ+3+N/L+Q4=",
+      "x86_64-linux": "sha256-98YNwWhpCGKq+u5Lo8DF8ThV2m9ADpb9PpZjByZdVzo="
     }
   },
   "pubspecLock": {
@@ -297,11 +297,11 @@
         "dependency": "direct main",
         "description": {
           "name": "dds",
-          "sha256": "6673c5b29e502fd44dbf5836685e7c7c16b11c0fa7f91ef241e0cbf0638c8794",
+          "sha256": "f8e875dcd7b5e5073a7bfe54095144c70487f18e2f8e47fa51c09dd67eccfb0c",
           "url": "https://pub.dev"
         },
         "source": "hosted",
-        "version": "5.3.0"
+        "version": "5.4.0"
       },
       "dds_service_extensions": {
         "dependency": "direct main",
@@ -317,11 +317,11 @@
         "dependency": "direct main",
         "description": {
           "name": "devtools_shared",
-          "sha256": "2daf7a9fba6a470668b26ecbd04200f7bf992aad81a2c31d12457c7791419dea",
+          "sha256": "13df2c17d5f21dd7c92d08145386d45e1153364c04e531e994afb0ee7b67554b",
           "url": "https://pub.dev"
         },
         "source": "hosted",
-        "version": "12.1.0"
+        "version": "13.1.0"
       },
       "dtd": {
         "dependency": "direct main",

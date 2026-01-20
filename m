From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/22] python3Packages.jax: 0.9.0 -> 0.9.0.1
Date: Tue, 20 Jan 2026 23:37:59 +0000
Message-ID: <482118.patch.8e747a6c0ae8@nixpkgs.nixlore.dev>
In-Reply-To: <482118@nixpkgs.nixlore.dev>
References: <482118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482118/commits/8e747a6c0ae88a982ec176888cf66c9f89b9d4c6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/jax/compare/jax-v0.9.0...jax-v0.9.0.1

Changelog: https://docs.jax.dev/en/latest/changelog.html
---
 .../jax-cuda12-pjrt/default.nix               |  4 +--
 .../jax-cuda12-plugin/default.nix             | 16 ++++++------
 .../python-modules/jax/default.nix            |  4 +--
 .../development/python-modules/jaxlib/bin.nix | 26 +++++++++----------
 4 files changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/python-modules/jax-cuda12-pjrt/default.nix b/pkgs/development/python-modules/jax-cuda12-pjrt/default.nix
index 574e158f816d..1187bddb3704 100644
--- a/pkgs/development/python-modules/jax-cuda12-pjrt/default.nix
+++ b/pkgs/development/python-modules/jax-cuda12-pjrt/default.nix
@@ -50,8 +50,8 @@ buildPythonPackage (finalAttrs: {
       .${stdenv.hostPlatform.system};
     hash =
       {
-        x86_64-linux = "sha256-vbPqvuQ1rJZ6/4su7aL3uc2B7QA/En301vHlX6XZRoQ=";
-        aarch64-linux = "sha256-I+V0uCdbYBUoV0JyDxrX28bw4VlcsJ47sh2HgXlTlT8=";
+        x86_64-linux = "sha256-nNvDxXNoWnJ0R8fItiimuDpZZS+2/0c+ehhjYEUWepY=";
+        aarch64-linux = "sha256-griB7iY3VWLtbknERLVLL5JNdiqslfUeW9eUy9H+oEQ=";
       }
       .${stdenv.hostPlatform.system};
   };
diff --git a/pkgs/development/python-modules/jax-cuda12-plugin/default.nix b/pkgs/development/python-modules/jax-cuda12-plugin/default.nix
index 841eecbd0448..b5c3f8eae966 100644
--- a/pkgs/development/python-modules/jax-cuda12-plugin/default.nix
+++ b/pkgs/development/python-modules/jax-cuda12-plugin/default.nix
@@ -39,42 +39,42 @@ let
     "3.11-x86_64-linux" = getSrcFromPypi {
       platform = "manylinux_2_27_x86_64";
       dist = "cp311";
-      hash = "sha256-iTh3d+FyGqq97aGKV3r8fP5O4KscN7MmG9Ryq43wcvc=";
+      hash = "sha256-0uHOs02KZ+MS2F5A5pqaI0Z1KffcagwsTRoY6x68tCk=";
     };
     "3.11-aarch64-linux" = getSrcFromPypi {
       platform = "manylinux_2_27_aarch64";
       dist = "cp311";
-      hash = "sha256-ocPzEElPn3vmLyuEJXBcPEZvKmIbTk29v7Fa2aevvcA=";
+      hash = "sha256-oAxosFJqTpbx9tzJrwy+PkwwlpBq9+VLbY3JBkjAubs=";
     };
     "3.12-x86_64-linux" = getSrcFromPypi {
       platform = "manylinux_2_27_x86_64";
       dist = "cp312";
-      hash = "sha256-NJNtd+1oWdoIwugYpRVMx++1hFHZ0Ew+zVtE02BfvfI=";
+      hash = "sha256-BE8rr9OR6CTQvt9AbVcpQ6zd8p3AZZw4T69Kim0HKsg=";
     };
     "3.12-aarch64-linux" = getSrcFromPypi {
       platform = "manylinux_2_27_aarch64";
       dist = "cp312";
-      hash = "sha256-3i6vpuutVBA/CccRAOTkb36gl+jRGUWe+R6OWxTLn6I=";
+      hash = "sha256-TkEvqionVUPOFMn2AMRzOxvFHysNdlBgyF0EtV8hcFg=";
     };
     "3.13-x86_64-linux" = getSrcFromPypi {
       platform = "manylinux_2_27_x86_64";
       dist = "cp313";
-      hash = "sha256-ZnkKIJR/f2RqKkqcXvghdW0sM/uZ3iqA5hKIwI3BeJo=";
+      hash = "sha256-3LeOJhu5Efvxds8xGBdsAwz5aqqlKO7HViEGJseO9oM=";
     };
     "3.13-aarch64-linux" = getSrcFromPypi {
       platform = "manylinux_2_27_aarch64";
       dist = "cp313";
-      hash = "sha256-mNfwbW7TH/5Ug2A1gv/fyAsTG9fjl+YStiTiG/ad4uI=";
+      hash = "sha256-r1Jg0LnX1y+IvZGc7VR3+lEwUImbFvgQN35K5Oh2feg=";
     };
     "3.14-x86_64-linux" = getSrcFromPypi {
       platform = "manylinux_2_27_x86_64";
       dist = "cp314";
-      hash = "sha256-lELFh5/7QAfiU7p+cThmQls7pwg2PNuxoRM4KZwye70=";
+      hash = "sha256-mq3bsTWgPJ6CbUfMoz+4rmHWi6wZyIGkM3TOqEIGNw8=";
     };
     "3.14-aarch64-linux" = getSrcFromPypi {
       platform = "manylinux_2_27_aarch64";
       dist = "cp314";
-      hash = "sha256-6pHYc/E6Y8QBwoOk9e6HC4EcsrgSLi9qp9Wr+iRBDzM=";
+      hash = "sha256-t6cxqMF7nwpkD5TEI3k1ZdSK/m4of8nZ4K97Ei5CesE=";
     };
   };
 in
diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
index 5332327123e3..f3e1a52294a1 100644
--- a/pkgs/development/python-modules/jax/default.nix
+++ b/pkgs/development/python-modules/jax/default.nix
@@ -41,7 +41,7 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "jax";
-  version = "0.9.0";
+  version = "0.9.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -49,7 +49,7 @@ buildPythonPackage (finalAttrs: {
     repo = "jax";
     # google/jax contains tags for jax and jaxlib. Only use jax tags!
     tag = "jax-v${finalAttrs.version}";
-    hash = "sha256-XbwtXtozkCoQDiioqBmAWfmYuZOtBQGUr4JDNLu6RH0=";
+    hash = "sha256-6JFXDUeDPLKgl/+5O1WQm1LCvxmp8Kje9L647m9EtiM=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/jaxlib/bin.nix b/pkgs/development/python-modules/jaxlib/bin.nix
index 9ce41ccfb766..e9ceb012fc48 100644
--- a/pkgs/development/python-modules/jaxlib/bin.nix
+++ b/pkgs/development/python-modules/jaxlib/bin.nix
@@ -18,7 +18,7 @@
 }:
 
 let
-  version = "0.9.0";
+  version = "0.9.0.1";
   inherit (python) pythonVersion;
 
   # As of 2023-06-06, google/jax upstream is no longer publishing CPU-only wheels to their GCS bucket. Instead the
@@ -49,65 +49,65 @@ let
       "3.11-x86_64-linux" = getSrcFromPypi {
         platform = "manylinux_2_27_x86_64";
         dist = "cp311";
-        hash = "sha256-n566AUWQQ1zsX6H2ryMQoaBduY1hMx0Y1rJ4/1QkzTM=";
+        hash = "sha256-3JXuMq4r1O2UetAhj9ZXa1CmDORbYHFNf/L9n6GV7Z4=";
       };
       "3.11-aarch64-linux" = getSrcFromPypi {
         platform = "manylinux_2_27_aarch64";
         dist = "cp311";
-        hash = "sha256-HyGRW0O3EfCrs8NdJjVr3NFqaCYdV/yP7+NwvG38q0o=";
+        hash = "sha256-xKw8/XqqzDfzemozLuAJ3uOeO1CBu0tHP0EFg0Nr5VM=";
       };
       "3.11-aarch64-darwin" = getSrcFromPypi {
         platform = "macosx_11_0_arm64";
         dist = "cp311";
-        hash = "sha256-J3DiJQ55IxEfXiiBPlk0kv3j30AYW1C9yLxBuGa5mo4=";
+        hash = "sha256-X/LFUNqyECeO06O5ZFSxkQigLgeVYlvlbcpaGByYM8k=";
       };
 
       "3.12-x86_64-linux" = getSrcFromPypi {
         platform = "manylinux_2_27_x86_64";
         dist = "cp312";
-        hash = "sha256-kyWOi7+tOPkgemSXl+B79uf7MKjezmexSF+dVQxZEh8=";
+        hash = "sha256-4OSgok75jsAhuROZH72gmuuWSBsbwOUwCgM5qtIWsiY=";
       };
       "3.12-aarch64-linux" = getSrcFromPypi {
         platform = "manylinux_2_27_aarch64";
         dist = "cp312";
-        hash = "sha256-oZ4K03UWEZAHPRIiGzULPaKfl9nnKwvGQA0Nvxcc2l8=";
+        hash = "sha256-Xqjr1iFltvGPibAvq3SeAvXFhMKhxwPwRZLU2AP56YE=";
       };
       "3.12-aarch64-darwin" = getSrcFromPypi {
         platform = "macosx_11_0_arm64";
         dist = "cp312";
-        hash = "sha256-PI0TvXSlX55UNVh3MLHuBnsX/EwpuJf0Z8CVADxjs30=";
+        hash = "sha256-Nwe/ClhBDafAU8Fexu/uH+EucDYUFuBV5BCbgEH0EZs=";
       };
 
       "3.13-x86_64-linux" = getSrcFromPypi {
         platform = "manylinux_2_27_x86_64";
         dist = "cp313";
-        hash = "sha256-aroYQYLEXkA7YtwmmgR0faVdoR2XWGJpcQGZIEJi1Ow=";
+        hash = "sha256-VN0tNMa+xPCZ+Iii94lQaaR8O6hqqnewt46cP575SPE=";
       };
       "3.13-aarch64-linux" = getSrcFromPypi {
         platform = "manylinux_2_27_aarch64";
         dist = "cp313";
-        hash = "sha256-fali/L38GAk+o3HPtUIPxwtR0xYNFb7wt4DmMSatJcA=";
+        hash = "sha256-tzuF+SfZsAbwdiLVZ2CS6rkWZFxIBP7WVo2l+0pUHfw=";
       };
       "3.13-aarch64-darwin" = getSrcFromPypi {
         platform = "macosx_11_0_arm64";
         dist = "cp313";
-        hash = "sha256-q89Qyp8PAV91YDX/AIA/XQT0KWR3X5NkINevvyO2HFw=";
+        hash = "sha256-6FfK/dEuGEk9ltSikO0xqp2ZoNwwVrS0KXTA80LJuww=";
       };
 
       "3.14-x86_64-linux" = getSrcFromPypi {
         platform = "manylinux_2_27_x86_64";
         dist = "cp314";
-        hash = "sha256-iB24QkNe1AZjwFB0X97PT3tIULFzinU4hQ0U6JR5gRU=";
+        hash = "sha256-5h6IAy7rMTOccurZ7WDGFTzSIiUSYkyq3qZ8NQx4Qy4=";
       };
       "3.14-aarch64-linux" = getSrcFromPypi {
         platform = "manylinux_2_27_aarch64";
         dist = "cp314";
-        hash = "sha256-trHqCQKTwuYt9kw/1NRvhfYLsYuCU7NYemLuU60UaQ8=";
+        hash = "sha256-gjSM7hUh1hIwOMTDvur6IHbI9K4pojO4q/+dbci0QUU=";
       };
       "3.14-aarch64-darwin" = getSrcFromPypi {
         platform = "macosx_11_0_arm64";
         dist = "cp314";
-        hash = "sha256-MEYIFOhebP2hQnJv/LBtQhq2AJPKJIxyVsLs/RCoH9Y=";
+        hash = "sha256-QycuUuXInbxPAsfMtv+l1YegmsjbUWPLDEPhJbcHUSk=";
       };
     };
 in

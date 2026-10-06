From: "Alberto Nidasio" <alberto.nidasio@exploration.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel_9: 9.1.1 -> 9.2.0
Date: Tue, 06 Oct 2026 10:14:07 +0000
Message-ID: <570828.patch.345fcad85873@nixpkgs.nixlore.dev>
In-Reply-To: <570828@nixpkgs.nixlore.dev>
References: <570828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570828/commits/345fcad858736c6fea9af2af0fc57e8ef1664556
X-GitHub-Login: NidasioAlberto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazel_9/examples.nix | 12 ++++++------
 pkgs/by-name/ba/bazel_9/package.nix  |  4 ++--
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ba/bazel_9/examples.nix b/pkgs/by-name/ba/bazel_9/examples.nix
index 97b262d983b5..9bee2307f3cc 100644
--- a/pkgs/by-name/ba/bazel_9/examples.nix
+++ b/pkgs/by-name/ba/bazel_9/examples.nix
@@ -62,9 +62,9 @@ in
     bazelVendorDepsFOD = {
       outputHash =
         {
-          aarch64-darwin = "sha256-Jth981+r20azC/CqoWN3LK5USm8zUIpL9Xt88+TcL1o=";
-          aarch64-linux = "sha256-4E/QCSOXTN/dW65xz/n47tXW0PlHUOP1UP+TwJfMueI=";
-          x86_64-linux = "sha256-HzgFpbEBZ8efA5pwUsGZjt9bKiAXslB17OZQcm3cspc=";
+          aarch64-darwin = "sha256-eWWo7AiZSPSnWNaK3f8rCnu7uGiq6zoYT2YYTLrEMXY";
+          aarch64-linux = "sha256-AFG9Xyru6/m5bZrO4FPCMRnVuq4kpj2OqangxdHQXXM=";
+          x86_64-linux = "sha256-qviZ9GVXA3t3DihlBthpaMO01/oxotDlXSRYF/w/zvY=";
         }
         .${stdenv.hostPlatform.system};
       outputHashAlgo = "sha256";
@@ -137,9 +137,9 @@ in
     bazelVendorDepsFOD = {
       outputHash =
         {
-          aarch64-darwin = "sha256-uUl7PpR3jAKvj6VWspPE3IR4Gr/V2VrBv1MlTzOIZJs=";
-          aarch64-linux = "sha256-uhcIwDk8NAZDBynzxWk+0fLP/2XadKQRl5BlFPjf4/8=";
-          x86_64-linux = "sha256-YURF8Zjueq3BN5GfEx5L+C4hGmr5qfJc7OngqZ17384=";
+          aarch64-darwin = "sha256-sO+LN53wkSpC8XYHzIKveWANhz1znOciS/F7muu7Vp0=";
+          aarch64-linux = "sha256-Ed5asDMPeSODDFzMN+kyYfwxVovRLqkUpWXyyaRPLtQ=";
+          x86_64-linux = "sha256-vU7cvmWvD/nyN8VKX66PWePw5yA/teRjUSlCcjXC+Rw=";
         }
         .${stdenv.hostPlatform.system};
       outputHashAlgo = "sha256";
diff --git a/pkgs/by-name/ba/bazel_9/package.nix b/pkgs/by-name/ba/bazel_9/package.nix
index 4513ec119b2a..70ebc60e7a66 100644
--- a/pkgs/by-name/ba/bazel_9/package.nix
+++ b/pkgs/by-name/ba/bazel_9/package.nix
@@ -29,7 +29,7 @@
   cctools,
   # Allow to independently override the jdks used to build and run respectively
   jdk_headless,
-  version ? "9.1.1",
+  version ? "9.2.0",
 }:
 
 let
@@ -89,7 +89,7 @@ let
 
   src = fetchzip {
     url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel-${version}-dist.zip";
-    hash = "sha256-NwZQcycUMAzos1wLdSlwv2EjhDcPVJgQTkLT57AjFvI=";
+    hash = "sha256-sL6fIV2K/00nx1+SrQTWnsPqfg6amHx4053UZNwgg0o=";
     stripRoot = false;
   };
 

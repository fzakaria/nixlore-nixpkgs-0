From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.lttng-modules: 2.14.3 -> 2.16.0
Date: Fri, 23 Oct 2026 14:34:38 +0000
Message-ID: <577900.patch.f24f4aae3cc9@nixpkgs.nixlore.dev>
In-Reply-To: <577900@nixpkgs.nixlore.dev>
References: <577900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577900/commits/f24f4aae3cc921da9d956c034c3b6818b9a3eae9
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the build against newer Linux versions.
---
 pkgs/os-specific/linux/lttng-modules/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/lttng-modules/default.nix b/pkgs/os-specific/linux/lttng-modules/default.nix
index dd43b8352079..1f149bb068b1 100644
--- a/pkgs/os-specific/linux/lttng-modules/default.nix
+++ b/pkgs/os-specific/linux/lttng-modules/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lttng-modules-${kernel.version}";
-  version = "2.14.3";
+  version = "2.16.0";
 
   src = fetchFromGitHub {
     owner = "lttng";
     repo = "lttng-modules";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-W9mfCMboVkImqBtUlTxoBkn3IHjjfbZiSaeoeFX5IcM=";
+    hash = "sha256-HAzQaMU6j/YFG1o2q88yAg8JSnzOQDykMYwYBx3JeP4=";
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;

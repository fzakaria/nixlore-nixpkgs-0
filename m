From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpu-x: remove unused pcre dependency
Date: Mon, 11 May 2026 08:59:37 +0000
Message-ID: <518979.patch.00139410bb23@nixpkgs.nixlore.dev>
In-Reply-To: <518979@nixpkgs.nixlore.dev>
References: <518979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518979/commits/00139410bb23580312bf5b308fb716911708235c
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpu-x/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/cp/cpu-x/package.nix b/pkgs/by-name/cp/cpu-x/package.nix
index dc2f55303da9..70889d8a0758 100644
--- a/pkgs/by-name/cp/cpu-x/package.nix
+++ b/pkgs/by-name/cp/cpu-x/package.nix
@@ -18,7 +18,6 @@
   vulkan-loader,
   glfw,
   libxdmcp,
-  pcre,
   util-linux,
   libselinux,
   libsepol,
@@ -70,7 +69,6 @@ stdenv.mkDerivation (finalAttrs: {
     opencl-headers
     ocl-icd
     libxdmcp
-    pcre
     util-linux
     libselinux
     libsepol

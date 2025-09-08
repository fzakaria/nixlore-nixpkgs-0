From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.hiprt: 2.5.a21e075.3 -> 3.0.9ba63f3
Date: Mon, 08 Sep 2025 12:23:41 +0000
Message-ID: <441196.patch.d0665dd66940@nixpkgs.nixlore.dev>
In-Reply-To: <441196@nixpkgs.nixlore.dev>
References: <441196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441196/commits/d0665dd6694040444c100f9ae4f77875a8eec1d6
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/hiprt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/hiprt/default.nix b/pkgs/development/rocm-modules/6/hiprt/default.nix
index 01deca5685bd..8186c1223840 100644
--- a/pkgs/development/rocm-modules/6/hiprt/default.nix
+++ b/pkgs/development/rocm-modules/6/hiprt/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hiprt";
-  version = "2.5.a21e075.3";
+  version = "3.0.9ba63f3";
 
   src = fetchFromGitHub {
     owner = "GPUOpen-LibrariesAndSDKs";
     repo = "HIPRT";
     tag = finalAttrs.version;
-    sha256 = "sha256-3yGhwIsFHlFMCEzuYnXuXNzs99m7f2LTkYaTGs0GEcI=";
+    sha256 = "sha256-At5BZTNR3ks0hRoxIfNnKWThhf40RAq6GWYnVzAh9Zg=";
   };
 
   postPatch = ''

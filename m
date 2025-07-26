From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] khronos-ocl-icd-loader: 2024.10.24 -> 2025.07.22
Date: Sat, 26 Jul 2025 09:29:57 +0000
Message-ID: <428558.patch.383c5e5dcadc@nixpkgs.nixlore.dev>
In-Reply-To: <428558@nixpkgs.nixlore.dev>
References: <428558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428558/commits/383c5e5dcadc85461668fbab46e6eacbf7379d1c
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kh/khronos-ocl-icd-loader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kh/khronos-ocl-icd-loader/package.nix b/pkgs/by-name/kh/khronos-ocl-icd-loader/package.nix
index 60fb02025d95..0632ad6a08f6 100644
--- a/pkgs/by-name/kh/khronos-ocl-icd-loader/package.nix
+++ b/pkgs/by-name/kh/khronos-ocl-icd-loader/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "opencl-icd-loader";
-  version = "2024.10.24";
+  version = "2025.07.22";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "OpenCL-ICD-Loader";
     rev = "v${version}";
-    hash = "sha256-A+Rd/3LyBoUW2MrRDMOcwsTqTADuNxSQdF1HHgfq3mY=";
+    hash = "sha256-jwviNwX7C7b9lqIS4oZ4YLEFBfBdmQfXHxW3FPPYxYs=";
   };
 
   nativeBuildInputs = [ cmake ];

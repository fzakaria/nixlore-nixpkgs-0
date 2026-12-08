From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cudaPackages.libnvshmem: 3.8.0-0 -> 3.9.1-0
Date: Tue, 08 Dec 2026 10:40:06 +0000
Message-ID: <599174.patch.929c762e4645@nixpkgs.nixlore.dev>
In-Reply-To: <599174@nixpkgs.nixlore.dev>
References: <599174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599174/commits/929c762e46455c62cab14b6a0c3664b8e21b07fa
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208104006.MUmDitq8TBhvdUYKXb5y7lty8lQgE8HMXs6b9Ihxr6o@z>

Diff: https://github.com/NVIDIA/nvshmem/compare/v3.8.0-0...v3.9.1-0

Changelog: https://github.com/NVIDIA/nvshmem/releases/tag/v3.9.1-0
---
 pkgs/development/cuda-modules/packages/libnvshmem.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/libnvshmem.nix b/pkgs/development/cuda-modules/packages/libnvshmem.nix
index 0673666fbe1e..26438751d353 100644
--- a/pkgs/development/cuda-modules/packages/libnvshmem.nix
+++ b/pkgs/development/cuda-modules/packages/libnvshmem.nix
@@ -64,13 +64,13 @@ backendStdenv.mkDerivation (finalAttrs: {
   # NOTE: Depends on the CUDA package set, so use cudaNamePrefix.
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
   pname = "libnvshmem";
-  version = "3.8.0-0";
+  version = "3.9.1-0";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "nvshmem";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Md2MGj0MB8O3o5KjDhYQzeeu6XH6R7JowaCQA6gF3rk=";
+    hash = "sha256-zrfqQW+3hVvFcZHO+/ubheObachz5HtkfDc2gABUEAk=";
   };
 
   # The examples and perftest binaries are most of the install, so they get outputs of their own.

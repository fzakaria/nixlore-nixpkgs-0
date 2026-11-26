From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.nccl: 2.32.6-1 -> 2.32.7-1
Date: Thu, 26 Nov 2026 23:37:35 +0000
Message-ID: <593903.patch.5788b2e1455f@nixpkgs.nixlore.dev>
In-Reply-To: <593903@nixpkgs.nixlore.dev>
References: <593903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593903/commits/5788b2e1455f21639223f7f0b9a36600268a9764
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/nccl/compare/v2.32.6-1...v2.32.7-1

Changelog: https://github.com/NVIDIA/nccl/releases/tag/v2.32.7-1
---
 pkgs/development/cuda-modules/packages/nccl.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/nccl.nix b/pkgs/development/cuda-modules/packages/nccl.nix
index 72235fa29998..1eb190a74720 100644
--- a/pkgs/development/cuda-modules/packages/nccl.nix
+++ b/pkgs/development/cuda-modules/packages/nccl.nix
@@ -57,7 +57,7 @@ backendStdenv.mkDerivation (finalAttrs: {
   #   newer versions of NCCL than what we provide here.
   version =
     if cudaAtLeast "12.0" then
-      "2.32.6-1"
+      "2.32.7-1"
     else if cudaAtLeast "11.7" then
       "2.28.7-1"
     else if cudaAtLeast "11.6" then
@@ -70,7 +70,7 @@ backendStdenv.mkDerivation (finalAttrs: {
     repo = "nccl";
     tag = "v${finalAttrs.version}";
     hash = getAttr finalAttrs.version {
-      "2.32.6-1" = "sha256-GgYG84IUJwIPCJGsg2xEGB6kbYakvutI5mH4GGytbNA=";
+      "2.32.7-1" = "sha256-MlUF8m2yBTGcfq0t6Fd5W3rpsmQNC38EXctdfY/eVYs=";
       "2.28.7-1" = "sha256-NM19OiBBGmv3cGoVoRLKSh9Y59hiDoei9NIrRnTqWeA=";
       "2.26.6-1" = "sha256-vkWMGXCy+dIpYCecdafmOAGlnfRxIQ5Y2ZQuMjinraI=";
       "2.25.1-1" = "sha256-3snh0xdL9I5BYqdbqdl+noizJoI38mZRVOJChgEE1I8=";

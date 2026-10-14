From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cudaPackages.nvtx: add GaetanLepage to maintainers
Date: Wed, 14 Oct 2026 00:56:21 +0000
Message-ID: <573836.patch.7f7bd476cef5@nixpkgs.nixlore.dev>
In-Reply-To: <573836@nixpkgs.nixlore.dev>
References: <573836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573836/commits/7f7bd476cef53c5f50d266b31f614d1926bce0b6
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/packages/nvtx/source.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/nvtx/source.nix b/pkgs/development/cuda-modules/packages/nvtx/source.nix
index 98a6f3d85bec..544b2be3beaa 100644
--- a/pkgs/development/cuda-modules/packages/nvtx/source.nix
+++ b/pkgs/development/cuda-modules/packages/nvtx/source.nix
@@ -136,7 +136,10 @@ stdenv.mkDerivation (finalAttrs: {
       "aarch64-linux"
       "x86_64-linux"
     ];
-    maintainers = [ lib.maintainers.connorbaker ];
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      connorbaker
+    ];
     teams = [ lib.teams.cuda ];
   };
 })

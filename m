From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/60] python3Packages.cupy: add libcusparse_lt now that it is available
Date: Thu, 09 Oct 2025 22:41:15 +0000
Message-ID: <450477.patch.53c209f310d5@nixpkgs.nixlore.dev>
In-Reply-To: <450477@nixpkgs.nixlore.dev>
References: <450477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450477/commits/53c209f310d5b43094182e4fa83e192c899802e3
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/development/python-modules/cupy/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
index f1527a2dd8cf..1ac1baf78fa3 100644
--- a/pkgs/development/python-modules/cupy/default.nix
+++ b/pkgs/development/python-modules/cupy/default.nix
@@ -38,9 +38,7 @@ let
     libcurand
     libcusolver
     libcusparse
-
-    # Missing:
-    # cusparselt
+    libcusparse_lt
   ];
   cudatoolkit-joined = symlinkJoin {
     name = "cudatoolkit-joined-${cudaPackages.cudaMajorMinorVersion}";

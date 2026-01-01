From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312.pkgs.datasets: reorder arguments
Date: Thu, 01 Jan 2026 15:56:06 +0000
Message-ID: <475935.patch.819ba16283fa@nixpkgs.nixlore.dev>
In-Reply-To: <475935@nixpkgs.nixlore.dev>
References: <475935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475935/commits/819ba16283fa0fb969039045536cc26e03a2037d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datasets/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/datasets/default.nix b/pkgs/development/python-modules/datasets/default.nix
index 7986fe8ff6bb..88f4af44d8ee 100644
--- a/pkgs/development/python-modules/datasets/default.nix
+++ b/pkgs/development/python-modules/datasets/default.nix
@@ -1,9 +1,13 @@
 {
   lib,
-  aiohttp,
   buildPythonPackage,
-  dill,
   fetchFromGitHub,
+  # build-system
+  setuptools,
+
+  # dependencies
+  aiohttp,
+  dill,
   fsspec,
   huggingface-hub,
   multiprocess,
@@ -13,7 +17,6 @@
   pyarrow,
   requests,
   responses,
-  setuptools,
   tqdm,
   xxhash,
 }:

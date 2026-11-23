From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torchbenchmark: 0-unstable-2026-03-06 -> 0-unstable-2026-08-21
Date: Mon, 23 Nov 2026 18:01:17 +0000
Message-ID: <592205.patch.2d2f7be7bbb5@nixpkgs.nixlore.dev>
In-Reply-To: <592205@nixpkgs.nixlore.dev>
References: <592205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592205/commits/2d2f7be7bbb5fee976d90aed8321d6a93a119b37
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchbenchmark/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/torchbenchmark/default.nix b/pkgs/development/python-modules/torchbenchmark/default.nix
index d6ae8b29ddd8..7cc84310a755 100644
--- a/pkgs/development/python-modules/torchbenchmark/default.nix
+++ b/pkgs/development/python-modules/torchbenchmark/default.nix
@@ -62,15 +62,15 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "torchbenchmark";
-  version = "0-unstable-2026-03-06";
+  version = "0-unstable-2026-08-21";
   pyproject = true;
 
   # PyTorch pins the TorchBench commit its CI runs against; this is the pin for torch 2.14
   src = fetchFromGitHub {
     owner = "pytorch";
     repo = "benchmark";
-    rev = "0fff8bf35400ec7b733d5080628fc79551205e36";
-    hash = "sha256-SKXkSAXSU/hHlZzgN8vDShZAeKG6YmB0X1+Hs6YgURI=";
+    rev = "c5ea24d7b94f95f6e8b2c402152583b5892eecab";
+    hash = "sha256-hIZKJc2uQOYX2JmuQnTTn9PdBx6eNPHQcUtVAW7kckk=";
   };
 
   postPatch =

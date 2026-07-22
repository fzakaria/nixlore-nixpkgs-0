From: "Tony Wasserka" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flashinfer: add missing `requests` dependency
Date: Wed, 22 Jul 2026 21:26:11 +0000
Message-ID: <544692.patch.227c3aace04d@nixpkgs.nixlore.dev>
In-Reply-To: <544692@nixpkgs.nixlore.dev>
References: <544692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544692/commits/227c3aace04dccff42f0d6a2217e508e006bd254
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was always missing but had previously been masked by torch covering the
library.
---
 pkgs/development/python-modules/flashinfer/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/flashinfer/default.nix b/pkgs/development/python-modules/flashinfer/default.nix
index c5a98af591e3..795db6d46c0b 100644
--- a/pkgs/development/python-modules/flashinfer/default.nix
+++ b/pkgs/development/python-modules/flashinfer/default.nix
@@ -24,6 +24,7 @@
   einops,
   numpy,
   nvidia-ml-py,
+  requests,
   tabulate,
   torch,
   tqdm,
@@ -92,6 +93,7 @@ buildPythonPackage (finalAttrs: {
     einops
     numpy
     nvidia-ml-py
+    requests
     tabulate
     torch
     tqdm

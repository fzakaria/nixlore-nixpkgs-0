From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.accelerate: add torchvision to test dependencies
Date: Mon, 06 Apr 2026 09:05:47 +0000
Message-ID: <507217.patch.39b4a2cfbf1a@nixpkgs.nixlore.dev>
In-Reply-To: <507217@nixpkgs.nixlore.dev>
References: <507217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507217/commits/39b4a2cfbf1aa3495f738d3dfde7bd909bd9cf93
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/accelerate/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
index d38a2fe1e37f..e90ed4ddfe38 100644
--- a/pkgs/development/python-modules/accelerate/default.nix
+++ b/pkgs/development/python-modules/accelerate/default.nix
@@ -25,6 +25,7 @@
   evaluate,
   parameterized,
   pytestCheckHook,
+  torchvision,
   transformers,
   config,
   cudatoolkit,
@@ -62,6 +63,7 @@ buildPythonPackage (finalAttrs: {
     evaluate
     parameterized
     pytestCheckHook
+    torchvision
     transformers
     writableTmpDirAsHomeHook
   ];

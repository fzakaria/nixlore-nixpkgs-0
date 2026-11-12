From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-webencodings: 0.6.0.20260907 -> 0.6.0.20261104
Date: Thu, 12 Nov 2026 08:26:48 +0000
Message-ID: <587063.patch.450412f50aee@nixpkgs.nixlore.dev>
In-Reply-To: <587063@nixpkgs.nixlore.dev>
References: <587063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587063/commits/450412f50aee28f79bd715e06bc5975abe4922b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/types-webencodings/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-webencodings/default.nix b/pkgs/development/python-modules/types-webencodings/default.nix
index aa843a73b8ba..26dd125f5d6c 100644
--- a/pkgs/development/python-modules/types-webencodings/default.nix
+++ b/pkgs/development/python-modules/types-webencodings/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-webencodings";
-  version = "0.6.0.20260907";
+  version = "0.6.0.20261104";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_webencodings";
     inherit (finalAttrs) version;
-    hash = "sha256-76hbxRFEGe1FrsInylBRzKY/o+K9E/z3kBfuQQdgPvw=";
+    hash = "sha256-MCHX6nARpKUaQ7LcTA5IVsjZsbsaGj0lAKsXciQiWwg=";
   };
 
   build-system = [ setuptools ];

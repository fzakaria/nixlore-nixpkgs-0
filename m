From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sentence-transformers: 6.0.1 -> 6.1.0
Date: Fri, 18 Sep 2026 16:20:47 +0000
Message-ID: <564643.patch.724a48be73ad@nixpkgs.nixlore.dev>
In-Reply-To: <564643@nixpkgs.nixlore.dev>
References: <564643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564643/commits/724a48be73ad84b3202b6a75aec3fcb2abae6f3c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/sentence-transformers/compare/v6.0.1...v6.1.0

Changelog: https://github.com/huggingface/sentence-transformers/releases/tag/v6.1.0
---
 .../python-modules/sentence-transformers/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sentence-transformers/default.nix b/pkgs/development/python-modules/sentence-transformers/default.nix
index 441d0c5fd0aa..20db7606562f 100644
--- a/pkgs/development/python-modules/sentence-transformers/default.nix
+++ b/pkgs/development/python-modules/sentence-transformers/default.nix
@@ -34,7 +34,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sentence-transformers";
-  version = "6.0.1";
+  version = "6.1.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -42,7 +42,7 @@ buildPythonPackage (finalAttrs: {
     owner = "huggingface";
     repo = "sentence-transformers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SKN9n9rYku3VUzafSiDflkz02V0NV7pXPHZIbKURoTk=";
+    hash = "sha256-65ImwbtYh07BeztkXd/wbiYMTFRg8yYRmJcrLyjU1V0=";
   };
 
   build-system = [ setuptools ];

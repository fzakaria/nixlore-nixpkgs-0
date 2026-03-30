From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vllm: 0.16.0 -> 0.18.1
Date: Mon, 30 Mar 2026 12:14:19 +0000
Message-ID: <504975.patch.473d1b66c467@nixpkgs.nixlore.dev>
In-Reply-To: <504975@nixpkgs.nixlore.dev>
References: <504975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504975/commits/473d1b66c467e710f31f23ade52d647ee11f7d9a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vllm-project/vllm/compare/v0.16.0...v0.18.1

Changelog: https://github.com/vllm-project/vllm/releases/tag/v0.18.1
---
 pkgs/development/python-modules/vllm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 4db1e66064ce..ab25483dd242 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -335,14 +335,14 @@ in
 
 buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
   pname = "vllm";
-  version = "0.16.0";
+  version = "0.18.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vllm-project";
     repo = "vllm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7E67xVRlKmm+Hbp5nphhwH8SQC9LpCFNBfF2ZAOt79k=";
+    hash = "sha256-X9bvzKar0NCdAHOQuQvHCCyFwU5VIMhWpBsI6P2DDIc=";
   };
 
   patches = [

From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.hyper-connections: 0.4.7 -> 0.4.9
Date: Wed, 06 May 2026 06:19:19 +0000
Message-ID: <517146.patch.deb7fe62be57@nixpkgs.nixlore.dev>
In-Reply-To: <517146@nixpkgs.nixlore.dev>
References: <517146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517146/commits/deb7fe62be579553c66c75225ae62b2f36fb2865
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hyper-connections/default.nix            | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hyper-connections/default.nix b/pkgs/development/python-modules/hyper-connections/default.nix
index 2a10d0d38e9c..2a79418a5826 100644
--- a/pkgs/development/python-modules/hyper-connections/default.nix
+++ b/pkgs/development/python-modules/hyper-connections/default.nix
@@ -6,18 +6,19 @@
   hatchling,
   pytestCheckHook,
   torch,
+  torch-einops-utils,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "hyper-connections";
-  version = "0.4.7";
+  version = "0.4.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lucidrains";
     repo = "hyper-connections";
     tag = finalAttrs.version;
-    hash = "sha256-x1Yx9Fnow9154kFGLmjeCBLYJsbv6oJiC6Rk1XudqJQ=";
+    hash = "sha256-RDwnRtHUWilyqsDmdiV+kRg7BqTS1yghiu9RAM+MNjE=";
   };
 
   build-system = [ hatchling ];
@@ -25,6 +26,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     einops
     torch
+    torch-einops-utils
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];

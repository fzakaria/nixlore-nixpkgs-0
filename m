From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] python3Packages.pyzonneplan: 0.2.0 -> 0.3.0
Date: Fri, 06 Nov 2026 01:24:26 +0000
Message-ID: <583840.patch.5ad41abefda2@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/5ad41abefda29999121bc3c80fa060ac1941dcc5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyzonneplan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyzonneplan/default.nix b/pkgs/development/python-modules/pyzonneplan/default.nix
index 906a4b1cd810..a3fbe50976f0 100644
--- a/pkgs/development/python-modules/pyzonneplan/default.nix
+++ b/pkgs/development/python-modules/pyzonneplan/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyzonneplan";
-  version = "0.2.0";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "erwindouna";
     repo = "pyzonneplan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uvNp/yP6k+qLlBXQmh0gM4kbFS8uAZfyonMGCvxbn38=";
+    hash = "sha256-BL1Nik4zDOt8b0bw2y1mX+T3Ze6gqQS1EVszaTfUVaQ=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];

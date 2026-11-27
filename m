From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyportainer: 1.0.51 -> 1.0.53
Date: Fri, 27 Nov 2026 19:09:36 +0000
Message-ID: <594309.patch.675cb0526ebe@nixpkgs.nixlore.dev>
In-Reply-To: <594309@nixpkgs.nixlore.dev>
References: <594309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594309/commits/675cb0526ebe111a842b649dcc22f9c7ac2703a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyportainer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyportainer/default.nix b/pkgs/development/python-modules/pyportainer/default.nix
index 21870da30e2d..7be0b6552805 100644
--- a/pkgs/development/python-modules/pyportainer/default.nix
+++ b/pkgs/development/python-modules/pyportainer/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyportainer";
-  version = "1.0.51";
+  version = "1.0.53";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "erwindouna";
     repo = "pyportainer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TZey9Xyk9fZdmupncL1k+wBhmJTJf6vnMbJijdNTvsY=";
+    hash = "sha256-E7SfK4lGSDGQlmMQEbaAElXRuBrWyF6afN+RMh9tWB0=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];

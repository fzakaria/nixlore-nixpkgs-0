From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyintelliclima: 0.3.1 -> 0.4.1
Date: Wed, 05 Aug 2026 04:06:29 +0000
Message-ID: <549381.patch.e2b06240cd43@nixpkgs.nixlore.dev>
In-Reply-To: <549381@nixpkgs.nixlore.dev>
References: <549381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549381/commits/e2b06240cd4369079f5bbb4a20840394575392af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyintelliclima/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyintelliclima/default.nix b/pkgs/development/python-modules/pyintelliclima/default.nix
index 0880ae038b66..49b323ab2b4d 100644
--- a/pkgs/development/python-modules/pyintelliclima/default.nix
+++ b/pkgs/development/python-modules/pyintelliclima/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyintelliclima";
-  version = "0.3.1";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dvdinth";
     repo = "pyintelliclima";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EHcnrynvNIfo31vZyh8tS/5JfFuEQGVlYzu4XyD3XCI=";
+    hash = "sha256-9Ny+muA1fYSZu3Y6fA6Z3Pwk5T9wVRG+UalcMxMOjxo=";
   };
 
   pythonRelaxDeps = [ "dacite" ];

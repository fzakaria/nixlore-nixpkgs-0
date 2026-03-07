From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modelscan: relax tomlkit
Date: Sat, 07 Mar 2026 10:23:51 +0000
Message-ID: <497511.patch.6191e2ce09ab@nixpkgs.nixlore.dev>
In-Reply-To: <497511@nixpkgs.nixlore.dev>
References: <497511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497511/commits/6191e2ce09abcfb1e69c53e5ee9d10b12dee4566
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/modelscan/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/modelscan/package.nix b/pkgs/by-name/mo/modelscan/package.nix
index d506e3d3211d..d6d26b950e93 100644
--- a/pkgs/by-name/mo/modelscan/package.nix
+++ b/pkgs/by-name/mo/modelscan/package.nix
@@ -16,7 +16,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-mN2X6Zbai7xm8bdr2hi9fwzIsfQtukeGcOIS32G4hA0=";
   };
 
-  pythonRelaxDeps = [ "rich" ];
+  pythonRelaxDeps = [
+    "rich"
+    "tomlkit"
+  ];
 
   build-system = with python3.pkgs; [
     poetry-core

From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ironcalc: fix eval
Date: Fri, 31 Jul 2026 04:07:50 +0000
Message-ID: <547632.patch.f5e5e18251f4@nixpkgs.nixlore.dev>
In-Reply-To: <547632@nixpkgs.nixlore.dev>
References: <547632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547632/commits/f5e5e18251f431da8f97760e130a54907bf27100
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ir/ironcalc/python.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ir/ironcalc/python.nix b/pkgs/by-name/ir/ironcalc/python.nix
index 8bff79b33c64..8ef3e505032f 100644
--- a/pkgs/by-name/ir/ironcalc/python.nix
+++ b/pkgs/by-name/ir/ironcalc/python.nix
@@ -1,5 +1,5 @@
 {
-  python3,
+  python,
   buildPythonPackage,
   rustPlatform,
   pkg-config,
@@ -29,7 +29,7 @@ buildPythonPackage {
 
   cargoRoot = "../..";
 
-  env.PYO3_PYTHON = "${python3}/bin/python3";
+  env.PYO3_PYTHON = "${python}/bin/python3";
 
   nativeBuildInputs = [
     rustPlatform.cargoSetupHook

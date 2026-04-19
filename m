From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencryptoki: 3.25.0 -> 3.26.0-unstable-2026-04-09
Date: Sun, 19 Apr 2026 17:36:18 +0000
Message-ID: <511503.patch.86b0b5c04589@nixpkgs.nixlore.dev>
In-Reply-To: <511503@nixpkgs.nixlore.dev>
References: <511503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511503/commits/86b0b5c04589fecca1576c59b5f64c65c24ad8ed
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/opencryptoki/opencryptoki/compare/v3.25.0...ed378f463ef73364c89feb0fc923f4dc867332a3

fixes: CVE-2026-40253
(cherry picked from commit e390b6c148abde9014a92d8da245efc956c3cfbc)
---
 pkgs/by-name/op/opencryptoki/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opencryptoki/package.nix b/pkgs/by-name/op/opencryptoki/package.nix
index fec8f764047c..6d4ca5a70087 100644
--- a/pkgs/by-name/op/opencryptoki/package.nix
+++ b/pkgs/by-name/op/opencryptoki/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencryptoki";
-  version = "3.25.0";
+  version = "3.26.0-unstable-2026-04-09";
 
   src = fetchFromGitHub {
     owner = "opencryptoki";
     repo = "opencryptoki";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-JIDy5LY2rJqMM1uWDWn6Q62kJ+7pYU4G7zptkbyvf9Q=";
+    rev = "ed378f463ef73364c89feb0fc923f4dc867332a3";
+    hash = "sha256-1DxlsjPoK3kIQkfguhOlzP2d7dneYRz/Qwp4cH30AhU=";
   };
 
   nativeBuildInputs = [

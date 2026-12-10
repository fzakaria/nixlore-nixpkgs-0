From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-synapse-unwrapped: 1.165.0 -> 1.167.0
Date: Thu, 10 Dec 2026 10:36:25 +0000
Message-ID: <600275.patch.895274fc16e6@nixpkgs.nixlore.dev>
In-Reply-To: <600275@nixpkgs.nixlore.dev>
References: <600275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600275/commits/895274fc16e6c581985f0e19b50e017be1f02706
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/element-hq/synapse/blob/release-v1.167/CHANGES.md
Full changelog: https://github.com/element-hq/synapse/compare/v1.165.0...v1.167.0

(cherry picked from commit c5253b3aa1c042000b9dbdb3f1867da4a16a88b7)
---
 pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix b/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
index 873f178590c5..d89d3acb9468 100644
--- a/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
+++ b/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
@@ -14,14 +14,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "matrix-synapse";
-  version = "1.165.0";
+  version = "1.167.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "element-hq";
     repo = "synapse";
     rev = "v${version}";
-    hash = "sha256-9ued/q+FbdXyf/P41Mx/JkKNrpyPSAvmGLydOn8F2ig=";
+    hash = "sha256-T8VxGB4sRgyBqidCXGJmQBFWgUzNuHHb4z9WAdUMTtA=";
   };
 
   patches = [
@@ -32,7 +32,7 @@ python3Packages.buildPythonApplication rec {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-zs6nvOvCh45GDyEIsqMn9PwqibjEx2f91sXqqmQVZRQ=";
+    hash = "sha256-y+wJCnLT1o8m0ZZvtEZcdMxXgTkXD6wHTeCPJPlDGUA=";
   };
 
   build-system =

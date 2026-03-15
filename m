From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.quil: 0.34.0 -> 0.35.0
Date: Sun, 15 Mar 2026 14:15:56 +0000
Message-ID: <500086.patch.969dbdbbc5c7@nixpkgs.nixlore.dev>
In-Reply-To: <500086@nixpkgs.nixlore.dev>
References: <500086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500086/commits/969dbdbbc5c79d70eb7d29b35a421425df394d03
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rigetti/quil-rs/compare/quil-rs/v0.34.0...quil-rs/v0.35.0

Changelog: https://github.com/rigetti/quil-rs/blob/quil-rs/v0.35.0/quil-rs/CHANGELOG.md
---
 pkgs/development/python-modules/quil/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/quil/default.nix b/pkgs/development/python-modules/quil/default.nix
index cc6a83b48352..575b62ec9621 100644
--- a/pkgs/development/python-modules/quil/default.nix
+++ b/pkgs/development/python-modules/quil/default.nix
@@ -10,19 +10,19 @@
 
 buildPythonPackage rec {
   pname = "quil";
-  version = "0.34.0";
+  version = "0.35.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rigetti";
     repo = "quil-rs";
     tag = "quil-rs/v${version}";
-    hash = "sha256-to6eKStXiJPqP22kN+gNiroiBUFiK7Q84BuTZHMr5SI=";
+    hash = "sha256-QWW8+cup81eyedDTU3jgslNanaj0+D2jI5XQMS3ZUIo=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-vNa4RUIecCHDb9rvMdiC8jtBdM/6C2bKagX1YkSMuhk=";
+    hash = "sha256-cIWnTuxoFqkl+0W6NH9DwNokq7RKdNggFLwPYgkbHho=";
   };
 
   buildAndTestSubdir = "quil-rs";

From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] python3Packages.soco: 0.30.12 -> 0.30.13
Date: Sat, 20 Dec 2025 10:31:26 +0000
Message-ID: <472664.patch.a42294e1c289@nixpkgs.nixlore.dev>
In-Reply-To: <472664@nixpkgs.nixlore.dev>
References: <472664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472664/commits/a42294e1c289abd30caaa97b6b7b9ddd404565e4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SoCo/SoCo/compare/v0.30.12...v0.30.13

Changelog: https://github.com/SoCo/SoCo/releases/tag/v0.30.13
---
 pkgs/development/python-modules/soco/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/soco/default.nix b/pkgs/development/python-modules/soco/default.nix
index 879d8bb26ab5..8749afd27c9c 100644
--- a/pkgs/development/python-modules/soco/default.nix
+++ b/pkgs/development/python-modules/soco/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "soco";
-  version = "0.30.12";
+  version = "0.30.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SoCo";
     repo = "SoCo";
     tag = "v${version}";
-    hash = "sha256-PczdR6lG4oKsg5eRIPSjRgYMERyvDeLnXpeOj/1aY24=";
+    hash = "sha256-AmkYEsvVEEzCJYZf0c9OQqb4EzoZT47Pn94n4dlVW1w=";
   };
 
   build-system = [ setuptools ];

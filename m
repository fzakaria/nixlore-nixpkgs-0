From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.imeon-inverter-api: 0.4.0 -> 0.4.1
Date: Sun, 26 Oct 2025 18:41:08 +0000
Message-ID: <455970.patch.37baa5384ffa@nixpkgs.nixlore.dev>
In-Reply-To: <455970@nixpkgs.nixlore.dev>
References: <455970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455970/commits/37baa5384ffa7d4db30a79c295adc7d6b849962a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Imeon-Inverters-for-Home-Assistant/inverter-api/compare/0.4.0...0.4.1

Changelog: https://github.com/Imeon-Inverters-for-Home-Assistant/inverter-api/releases/tag/0.4.1
---
 .../development/python-modules/imeon-inverter-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/imeon-inverter-api/default.nix b/pkgs/development/python-modules/imeon-inverter-api/default.nix
index ccb608ae2186..85fef418a007 100644
--- a/pkgs/development/python-modules/imeon-inverter-api/default.nix
+++ b/pkgs/development/python-modules/imeon-inverter-api/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "imeon-inverter-api";
-  version = "0.4.0";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Imeon-Inverters-for-Home-Assistant";
     repo = "inverter-api";
     tag = version;
-    hash = "sha256-8tecWWDYFq+kAqWM9vKhM15LKnEVqaDBkH6jh0xwIsE=";
+    hash = "sha256-+LIDrbSAGVkakofHZsyNJh8vPV87qA6VCW9eY1DhWEU=";
   };
 
   build-system = [ pdm-pep517 ];

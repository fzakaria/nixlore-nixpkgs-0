From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.openccu-loom-client: 2026.11.0 -> 2026.11.15
Date: Sun, 29 Nov 2026 22:44:44 +0000
Message-ID: <595263.patch.9ff046a60a22@nixpkgs.nixlore.dev>
In-Reply-To: <595263@nixpkgs.nixlore.dev>
References: <595263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595263/commits/9ff046a60a2292dfed12dc98554da1aa9331587d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/openccu-loom-client/compare/2026.11.0...2026.11.15

Changelog: https://github.com/SukramJ/openccu-loom-client/blob/2026.11.15/changelog.md
---
 .../python-modules/openccu-loom-client/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openccu-loom-client/default.nix b/pkgs/development/python-modules/openccu-loom-client/default.nix
index dc8e6ab3364e..7cf203821e0c 100644
--- a/pkgs/development/python-modules/openccu-loom-client/default.nix
+++ b/pkgs/development/python-modules/openccu-loom-client/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openccu-loom-client";
-  version = "2026.11.0";
+  version = "2026.11.15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SukramJ";
     repo = "openccu-loom-client";
     tag = finalAttrs.version;
-    hash = "sha256-FHcRrzQXpJ8DDV/wsTiy6OHl0EXYA/JRSlr4PHpeBzc=";
+    hash = "sha256-+h5qZRFE0TbT0fzrl/D3G+thHmsxwkx0EtLqltiLan4=";
   };
 
   build-system = [ setuptools ];

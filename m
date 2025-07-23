From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] theharvester: 4.8.1 -> 4.8.2
Date: Wed, 23 Jul 2025 19:42:32 +0000
Message-ID: <427844.patch.511684046a44@nixpkgs.nixlore.dev>
In-Reply-To: <427844@nixpkgs.nixlore.dev>
References: <427844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427844/commits/511684046a44c17f166d0bded5610b3738fce0ef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/laramies/theharvester/compare/refs/tags/4.8.1...refs/tags/4.8.2

Changelog: https://github.com/laramies/theHarvester/releases/tag/4.8.2
---
 pkgs/by-name/th/theharvester/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/theharvester/package.nix b/pkgs/by-name/th/theharvester/package.nix
index e8cbda800e81..f3913ee6bd05 100644
--- a/pkgs/by-name/th/theharvester/package.nix
+++ b/pkgs/by-name/th/theharvester/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "theharvester";
-  version = "4.8.1";
+  version = "4.8.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "laramies";
     repo = "theharvester";
     tag = version;
-    hash = "sha256-RrpfbMTjcExV9UDshRitrZ6DbSkDu5M/m5vssDxwSUo=";
+    hash = "sha256-Sui9PKpp+iMxCUbFcZE2OVDiBCxXLwR9iuXFIbd0P0k=";
   };
 
   pythonRelaxDeps = true;

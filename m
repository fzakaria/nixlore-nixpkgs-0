From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aioelectricitymaps: 1.1.0 -> 1.1.1
Date: Sun, 24 Aug 2025 07:38:42 +0000
Message-ID: <436390.patch.09ab794379be@nixpkgs.nixlore.dev>
In-Reply-To: <436390@nixpkgs.nixlore.dev>
References: <436390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436390/commits/09ab794379be9d87f5e3f07dfd8cc662e94831f5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jpbede/aioelectricitymaps/compare/v1.1.0...v1.1.1

Changelog: https://github.com/jpbede/aioelectricitymaps/releases/tag/v1.1.1
---
 .../development/python-modules/aioelectricitymaps/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioelectricitymaps/default.nix b/pkgs/development/python-modules/aioelectricitymaps/default.nix
index af761db4b26f..1f487500e3bc 100644
--- a/pkgs/development/python-modules/aioelectricitymaps/default.nix
+++ b/pkgs/development/python-modules/aioelectricitymaps/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "aioelectricitymaps";
-  version = "1.1.0";
+  version = "1.1.1";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "jpbede";
     repo = "aioelectricitymaps";
     tag = "v${version}";
-    hash = "sha256-YYoWdI+m+WiBCC7lPBm0x0jYL/+02iT/4Z5sdxBPvHY=";
+    hash = "sha256-6d9StqUMOGWyK5KAY+S0QE0c6Mi+XDUUAyzRt9RG52Q=";
   };
 
   postPatch = ''

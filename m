From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] audiness: 1.0.1 -> 1.1.0
Date: Wed, 26 Aug 2026 12:40:00 +0000
Message-ID: <556725.patch.93764d8d975b@nixpkgs.nixlore.dev>
In-Reply-To: <556725@nixpkgs.nixlore.dev>
References: <556725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556725/commits/93764d8d975b268987e10a679292fe15bf427249
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/audius/audiness/compare/1.0.1...1.1.0

Changelog: https://github.com/audius/audiness/releases/tag/1.1.0
---
 pkgs/by-name/au/audiness/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/audiness/package.nix b/pkgs/by-name/au/audiness/package.nix
index 80fd8022434d..4eff54b16075 100644
--- a/pkgs/by-name/au/audiness/package.nix
+++ b/pkgs/by-name/au/audiness/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "audiness";
-  version = "1.0.1";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "audius";
     repo = "audiness";
     tag = finalAttrs.version;
-    hash = "sha256-zru37eNQyY9AcbALge1qlINuxzVKq3RTNypm5Pyhkz8=";
+    hash = "sha256-Fy5T2WyC5MGYzNDEJpgtuvSnoTS0EzAcXR9qpHYT6aM=";
   };
 
   pythonRelaxDeps = [

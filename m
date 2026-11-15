From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] troubadix: 26.10.2 -> 26.11.0
Date: Sun, 15 Nov 2026 02:28:33 +0000
Message-ID: <588443.patch.7303144f34de@nixpkgs.nixlore.dev>
In-Reply-To: <588443@nixpkgs.nixlore.dev>
References: <588443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588443/commits/7303144f34dee62715ea92ac48d6f5cc8ded7a15
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/greenbone/troubadix/compare/v26.10.2...v26.11.0

Changelog: https://github.com/greenbone/troubadix/releases/tag/v26.11.0
---
 pkgs/by-name/tr/troubadix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/troubadix/package.nix b/pkgs/by-name/tr/troubadix/package.nix
index 852c8b794150..9268444a4fda 100644
--- a/pkgs/by-name/tr/troubadix/package.nix
+++ b/pkgs/by-name/tr/troubadix/package.nix
@@ -8,14 +8,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "troubadix";
-  version = "26.10.2";
+  version = "26.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "greenbone";
     repo = "troubadix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LFSdUD8OjSjOet+g4MD/Pg3dPCPom53Ec/WNGCSrtOg=";
+    hash = "sha256-w05VRVNS4zLd0FyhknVUNKTtvy5ZNyVZ2+6p4pBQrtg=";
   };
 
   pythonRelaxDeps = [

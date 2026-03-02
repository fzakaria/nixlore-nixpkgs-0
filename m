From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.arviz-stats: 0.8.0 -> 1.1.0
Date: Mon, 02 Mar 2026 23:47:57 +0000
Message-ID: <496016.patch.07e8c3e71b3c@nixpkgs.nixlore.dev>
In-Reply-To: <496016@nixpkgs.nixlore.dev>
References: <496016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496016/commits/07e8c3e71b3c8d4ba7db02060b10b6e5de93fedc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/arviz-devs/arviz-stats/compare/v0.8.0...v1.1.0

Changelog:
https://github.com/arviz-devs/arviz-stats/blob/v1.1.0/CHANGELOG.md
---
 pkgs/development/python-modules/arviz-stats/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/arviz-stats/default.nix b/pkgs/development/python-modules/arviz-stats/default.nix
index f3627df9b35d..490f7bdacb23 100644
--- a/pkgs/development/python-modules/arviz-stats/default.nix
+++ b/pkgs/development/python-modules/arviz-stats/default.nix
@@ -38,14 +38,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "arviz-stats";
-  version = "0.8.0";
+  version = "1.1.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "arviz-devs";
     repo = "arviz-stats";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FAZXnKxNb/DPkcpIRJRIzSbthS8Djf75hd5WMxegdhY=";
+    hash = "sha256-81duRavbPUKsqTWaeD0G6ieWLtyoZm7sRk06QkG5dKQ=";
   };
 
   build-system = [

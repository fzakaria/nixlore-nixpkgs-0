From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] beetsPackages.alternatives: 0.13.3 -> 0.13.4
Date: Mon, 22 Sep 2025 11:58:09 +0000
Message-ID: <445208.patch.bb6fedd1c1e1@nixpkgs.nixlore.dev>
In-Reply-To: <445208@nixpkgs.nixlore.dev>
References: <445208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445208/commits/bb6fedd1c1e191a2afdb54a7542725d1b5ba3262
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/geigerzaehler/beets-alternatives/compare/v0.13.3...v0.13.4

Changelog: https://github.com/geigerzaehler/beets-alternatives/blob/v0.13.4/CHANGELOG.md
---
 pkgs/tools/audio/beets/plugins/alternatives.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/audio/beets/plugins/alternatives.nix b/pkgs/tools/audio/beets/plugins/alternatives.nix
index 15599ce56c7a..9e5a8182e47b 100644
--- a/pkgs/tools/audio/beets/plugins/alternatives.nix
+++ b/pkgs/tools/audio/beets/plugins/alternatives.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "beets-alternatives";
-  version = "0.13.3";
+  version = "0.13.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "beets-alternatives";
     owner = "geigerzaehler";
     tag = "v${version}";
-    hash = "sha256-j56AzbpZFACXy5KqafE8PCC+zM6pXrxr/rWy9UjZPQg=";
+    hash = "sha256-jGHRoBBXqJq0r/Gbp7gkuaEFPVMGE6cqQRi84AHTXxQ=";
   };
 
   nativeBuildInputs = [
@@ -33,6 +33,7 @@ python3Packages.buildPythonApplication rec {
       pytest-cov-stub
       mock
       pillow
+      tomli
       typeguard
     ]
     ++ [

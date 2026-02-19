From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.vllm: 0.14.0 -> 0.14.1
Date: Thu, 19 Feb 2026 13:17:57 +0000
Message-ID: <492092.patch.4ca863b859ed@nixpkgs.nixlore.dev>
In-Reply-To: <492092@nixpkgs.nixlore.dev>
References: <492092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492092/commits/4ca863b859ed2427b51a68e5df24ea03bf75f287
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vllm-project/vllm/compare/v0.14.0...v0.14.1

Changelog: https://github.com/vllm-project/vllm/releases/tag/v0.14.1
(cherry picked from commit a1fe3d6f7e61ae658f7626f0176210e716f53631)
---
 pkgs/development/python-modules/vllm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index fb030ed2665b..1e16592f0871 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -299,7 +299,7 @@ in
 
 buildPythonPackage rec {
   pname = "vllm";
-  version = "0.11.2";
+  version = "0.14.1";
   pyproject = true;
 
   stdenv = torch.stdenv;
@@ -307,8 +307,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "vllm-project";
     repo = "vllm";
-    tag = "v${version}";
-    hash = "sha256-DoSlkFmR3KKEtfSfdRB++0CZeeXgxmM3zZjONlxbe8U=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qoC3RpjnqbMR3JwkJfquIyuXhLyW+uGG+zSCCek4G2U=";
   };
 
   patches = [

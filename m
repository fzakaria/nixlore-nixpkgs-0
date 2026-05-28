From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] immich-machine-learning: unpin insightface
Date: Thu, 28 May 2026 20:32:06 +0000
Message-ID: <525339.patch.7c8f41fd54ac@nixpkgs.nixlore.dev>
In-Reply-To: <525339@nixpkgs.nixlore.dev>
References: <525339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525339/commits/7c8f41fd54ac04a483a3736ced51c18c3d58cb3a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream did so in https://github.com/immich-app/immich/pull/28595
without any code changes.
---
 pkgs/by-name/im/immich-machine-learning/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
index d56a22565a18..9c968802d3fd 100644
--- a/pkgs/by-name/im/immich-machine-learning/package.nix
+++ b/pkgs/by-name/im/immich-machine-learning/package.nix
@@ -18,6 +18,7 @@ python.pkgs.buildPythonApplication rec {
 
   pythonRelaxDeps = [
     "huggingface-hub"
+    "insightface"
     "numpy"
     "pillow"
     "pydantic-settings"

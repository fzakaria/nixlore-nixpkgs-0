From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] immich-machine-learning: relax numpy
Date: Fri, 15 Aug 2025 01:54:36 +0000
Message-ID: <433868.patch.c11ccf7f1a61@nixpkgs.nixlore.dev>
In-Reply-To: <433868@nixpkgs.nixlore.dev>
References: <433868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433868/commits/c11ccf7f1a612ba6e74123f5484a215311f23e0d
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immich-machine-learning/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
index a86f85bb21b0..ce78b6c6c49a 100644
--- a/pkgs/by-name/im/immich-machine-learning/package.nix
+++ b/pkgs/by-name/im/immich-machine-learning/package.nix
@@ -17,6 +17,7 @@ python.pkgs.buildPythonApplication rec {
   pyproject = true;
 
   pythonRelaxDeps = [
+    "numpy"
     "pillow"
     "pydantic-settings"
   ];

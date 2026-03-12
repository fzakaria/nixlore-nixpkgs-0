From: "chordtoll" <git@chordtoll.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.untangle: update hash to reflect upstream modifications
Date: Thu, 12 Mar 2026 05:44:23 +0000
Message-ID: <499152.patch.e1383596474d@nixpkgs.nixlore.dev>
In-Reply-To: <499152@nixpkgs.nixlore.dev>
References: <499152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499152/commits/e1383596474db2cca0a52b04b9d5d71d0aa3de43
X-GitHub-Login: chordtoll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/untangle/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/untangle/default.nix b/pkgs/development/python-modules/untangle/default.nix
index e28e8c57110a..8f9f8d3d469f 100644
--- a/pkgs/development/python-modules/untangle/default.nix
+++ b/pkgs/development/python-modules/untangle/default.nix
@@ -14,9 +14,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "stchris";
     repo = "untangle";
-    # 1.1.1 is not tagged on GitHub
     tag = version;
-    hash = "sha256-cJkN8vT5hW5hRuLxr/6udwMO4GVH1pJhAc6qmPO2EEI=";
+    hash = "sha256-i7B37Rj46ZVlN8vaMq7FoqS9dOoC680AqASdGk6pBJU=";
   };
 
   propagatedBuildInputs = [ defusedxml ];

From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tsplib95: fix build
Date: Mon, 23 Mar 2026 04:59:56 +0000
Message-ID: <502403.patch.43e5df5755bc@nixpkgs.nixlore.dev>
In-Reply-To: <502403@nixpkgs.nixlore.dev>
References: <502403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502403/commits/43e5df5755bc90abe44911cb20bba77ec5862065
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tsplib95/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/tsplib95/default.nix b/pkgs/development/python-modules/tsplib95/default.nix
index a2e862444e6f..8c85f48cc664 100644
--- a/pkgs/development/python-modules/tsplib95/default.nix
+++ b/pkgs/development/python-modules/tsplib95/default.nix
@@ -42,6 +42,7 @@ buildPythonPackage rec {
   '';
 
   pythonRelaxDeps = [
+    "deprecated"
     "networkx"
     "tabulate"
   ];

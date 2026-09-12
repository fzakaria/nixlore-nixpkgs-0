From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.plastexdepgraph: add pythonImportsCheck
Date: Sat, 12 Sep 2026 10:09:43 +0000
Message-ID: <562546.patch.cc1e464fa9d3@nixpkgs.nixlore.dev>
In-Reply-To: <562546@nixpkgs.nixlore.dev>
References: <562546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562546/commits/cc1e464fa9d32ffa1615812167b213bb2cd06eea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plastexdepgraph/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/plastexdepgraph/default.nix b/pkgs/development/python-modules/plastexdepgraph/default.nix
index b40cc41e0716..75b527513d5c 100644
--- a/pkgs/development/python-modules/plastexdepgraph/default.nix
+++ b/pkgs/development/python-modules/plastexdepgraph/default.nix
@@ -30,6 +30,8 @@ buildPythonPackage rec {
     plasTeX
   ];
 
+  pythonImportsCheck = [ "plastexdepgraph" ];
+
   meta = {
     description = "PlasTeX plugin allowing to build dependency graphs";
     homepage = "https://github.com/PatrickMassot/plastexdepgraph";

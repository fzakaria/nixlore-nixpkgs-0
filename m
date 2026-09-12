From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.plastexdepgraph: add changelog to meta
Date: Sat, 12 Sep 2026 10:09:44 +0000
Message-ID: <562546.patch.63073b2dc10f@nixpkgs.nixlore.dev>
In-Reply-To: <562546@nixpkgs.nixlore.dev>
References: <562546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562546/commits/63073b2dc10f49b61f56423ef84cccf4de2e4a11
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plastexdepgraph/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/plastexdepgraph/default.nix b/pkgs/development/python-modules/plastexdepgraph/default.nix
index 75b527513d5c..0b30cf4e3215 100644
--- a/pkgs/development/python-modules/plastexdepgraph/default.nix
+++ b/pkgs/development/python-modules/plastexdepgraph/default.nix
@@ -35,6 +35,7 @@ buildPythonPackage rec {
   meta = {
     description = "PlasTeX plugin allowing to build dependency graphs";
     homepage = "https://github.com/PatrickMassot/plastexdepgraph";
+    changelog = "https://github.com/PatrickMassot/plastexdepgraph/releases/tag/${version}";
     maintainers = with lib.maintainers; [ niklashh ];
     license = lib.licenses.asl20;
   };

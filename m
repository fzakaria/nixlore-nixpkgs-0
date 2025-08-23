From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.claripy: 9.2.193 -> 9.3.7
Date: Sat, 23 Aug 2025 05:15:03 +0000
Message-ID: <436082.patch.ad529c34c943@nixpkgs.nixlore.dev>
In-Reply-To: <436082@nixpkgs.nixlore.dev>
References: <436082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436082/commits/ad529c34c94310146ed4fdced1a00fddf071a133
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/claripy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/claripy/default.nix b/pkgs/development/python-modules/claripy/default.nix
index e48bc9bfa047..f54366d4d228 100644
--- a/pkgs/development/python-modules/claripy/default.nix
+++ b/pkgs/development/python-modules/claripy/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "claripy";
-  version = "9.2.193";
+  version = "9.3.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "angr";
     repo = "claripy";
     tag = "v${version}";
-    hash = "sha256-nZ7ORbhi0R79pcHpkx/lRVdfUsoutCqU+zHX8AICTUE=";
+    hash = "sha256-TjZ06LfVe7N8a2g/t1X+xkSRXAzKyhsflPrdbcr8kME=";
   };
 
   # z3 does not provide a dist-info, so python-runtime-deps-check will fail

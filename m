From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/23] python313Packages.pysigma-backend-sqlite: relax pysigma
Date: Mon, 22 Dec 2025 19:31:29 +0000
Message-ID: <473396.patch.a0b2dc8462c0@nixpkgs.nixlore.dev>
In-Reply-To: <473396@nixpkgs.nixlore.dev>
References: <473396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473396/commits/a0b2dc8462c0122f45ece4f4598cf69de3805c7e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysigma-backend-sqlite/default.nix           | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pysigma-backend-sqlite/default.nix b/pkgs/development/python-modules/pysigma-backend-sqlite/default.nix
index 5b07672b606d..917c2032b050 100644
--- a/pkgs/development/python-modules/pysigma-backend-sqlite/default.nix
+++ b/pkgs/development/python-modules/pysigma-backend-sqlite/default.nix
@@ -20,6 +20,8 @@ buildPythonPackage rec {
     hash = "sha256-NBgpLP3/UUrW/qM24jUyV4MH5c/uCVAfInZ6AKcl1X0=";
   };
 
+  pythonRelaxDeps = [ "pysigma" ];
+
   build-system = [ poetry-core ];
 
   dependencies = [ pysigma ];

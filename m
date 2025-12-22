From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/23] python313Packages.pysigma-backend-loki: 0.12.4 -> 0.13.0
Date: Mon, 22 Dec 2025 19:31:16 +0000
Message-ID: <473396.patch.cfcb7956ab2d@nixpkgs.nixlore.dev>
In-Reply-To: <473396@nixpkgs.nixlore.dev>
References: <473396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473396/commits/cfcb7956ab2debbc29a293dd46936d70f1792989
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysigma-backend-loki/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma-backend-loki/default.nix b/pkgs/development/python-modules/pysigma-backend-loki/default.nix
index 85f37140a336..718448392362 100644
--- a/pkgs/development/python-modules/pysigma-backend-loki/default.nix
+++ b/pkgs/development/python-modules/pysigma-backend-loki/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pysigma-backend-loki";
-  version = "0.12.4";
+  version = "0.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "pySigma-backend-loki";
     tag = "v${version}";
-    hash = "sha256-2VgrIJocFtMFZCTyPQZcSnNJ5XgfD+nbmJ1wvesrQoE=";
+    hash = "sha256-36fdFuvUSAeGyV5z55/MGcdMiCNz12EbiRw87MjmaKY=";
   };
 
   build-system = [ poetry-core ];

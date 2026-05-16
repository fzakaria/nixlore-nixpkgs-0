From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lacrosse-view: 1.1.1 -> 1.1.2
Date: Sat, 16 May 2026 12:04:29 +0000
Message-ID: <520876.patch.9369ff993318@nixpkgs.nixlore.dev>
In-Reply-To: <520876@nixpkgs.nixlore.dev>
References: <520876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520876/commits/9369ff993318df501ef1164e4531760ba50a658c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lacrosse-view/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lacrosse-view/default.nix b/pkgs/development/python-modules/lacrosse-view/default.nix
index c5749c31867d..3dcc86c398ca 100644
--- a/pkgs/development/python-modules/lacrosse-view/default.nix
+++ b/pkgs/development/python-modules/lacrosse-view/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "lacrosse-view";
-  version = "1.1.1";
+  version = "1.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "IceBotYT";
     repo = "lacrosse_view";
     tag = "v${version}";
-    hash = "sha256-fIeVRqGEL79pOl/zAk3nrrgOgfvlujjK3sFfPVWfUxM=";
+    hash = "sha256-KU3/w/LpbDNmrE70wj7j1ztKn+k4wP6RzvUU1p50i2A=";
   };
 
   build-system = [ setuptools ];

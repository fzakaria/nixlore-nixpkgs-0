From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pysigma-backend-loki: 0.13.0 -> 0.14.0
Date: Thu, 01 Oct 2026 08:14:19 +0000
Message-ID: <568928.patch.24873de14bef@nixpkgs.nixlore.dev>
In-Reply-To: <568928@nixpkgs.nixlore.dev>
References: <568928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568928/commits/24873de14bef511c333327d398e66632b5b7ad57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysigma-backend-loki/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma-backend-loki/default.nix b/pkgs/development/python-modules/pysigma-backend-loki/default.nix
index 718448392362..3e565526697f 100644
--- a/pkgs/development/python-modules/pysigma-backend-loki/default.nix
+++ b/pkgs/development/python-modules/pysigma-backend-loki/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pysigma-backend-loki";
-  version = "0.13.0";
+  version = "0.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "pySigma-backend-loki";
     tag = "v${version}";
-    hash = "sha256-36fdFuvUSAeGyV5z55/MGcdMiCNz12EbiRw87MjmaKY=";
+    hash = "sha256-2kSzJGr9Xokq3mHeFQ1+0aRqdr47tyWUQivap5CVL4k=";
   };
 
   build-system = [ poetry-core ];

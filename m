From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.elastic-apm: 6.25.0 -> 6.26.1
Date: Wed, 31 Dec 2025 06:21:40 +0000
Message-ID: <475496.patch.8cfe71f38c7b@nixpkgs.nixlore.dev>
In-Reply-To: <475496@nixpkgs.nixlore.dev>
References: <475496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475496/commits/8cfe71f38c7b65dd58531ee8fb3123b19767810f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/elastic-apm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/elastic-apm/default.nix b/pkgs/development/python-modules/elastic-apm/default.nix
index add1d5724f05..81730dea94c3 100644
--- a/pkgs/development/python-modules/elastic-apm/default.nix
+++ b/pkgs/development/python-modules/elastic-apm/default.nix
@@ -32,14 +32,14 @@
 
 buildPythonPackage rec {
   pname = "elastic-apm";
-  version = "6.25.0";
+  version = "6.26.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "elastic";
     repo = "apm-agent-python";
     tag = "v${version}";
-    hash = "sha256-0RNZqQqXVI7CkzcKE0qA+iOBkjkH0s7Tre/a38LPW7c=";
+    hash = "sha256-Tk/IFs7A6/ZRcB+87eq4Sjj38pDoBebsdMO2raxgyBU=";
   };
 
   build-system = [ setuptools ];

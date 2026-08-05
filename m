From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python3Packages.pyairnow: 1.3.1 -> 1.4.1
Date: Wed, 05 Aug 2026 17:37:39 +0000
Message-ID: <549606.patch.fc46dfcadd26@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/fc46dfcadd26ca1d863b705fd34165c67d10df48
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/asymworks/pyairnow/blob/v1.4.1/CHANGELOG.md
---
 pkgs/development/python-modules/pyairnow/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyairnow/default.nix b/pkgs/development/python-modules/pyairnow/default.nix
index 42773a8aec73..eedbcd4fdb8f 100644
--- a/pkgs/development/python-modules/pyairnow/default.nix
+++ b/pkgs/development/python-modules/pyairnow/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pyairnow";
-  version = "1.3.1";
+  version = "1.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "asymworks";
     repo = "pyairnow";
     tag = "v${version}";
-    hash = "sha256-BGTtDMq5SnYrk1qT6OkGa1tkxYH5umbMC5Udmffyf+g=";
+    hash = "sha256-g2WuknWP7FKhjM+mCJ92gsfXO2NrAkBbFOExoztudnA=";
   };
 
   build-system = [ poetry-core ];

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zope-proxy: 7.1 -> 7.4
Date: Wed, 31 Dec 2025 09:56:09 +0000
Message-ID: <475537.patch.824b559698ab@nixpkgs.nixlore.dev>
In-Reply-To: <475537@nixpkgs.nixlore.dev>
References: <475537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475537/commits/824b559698ab2fc5676225299a30a1d83e4ec0ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zope-proxy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zope-proxy/default.nix b/pkgs/development/python-modules/zope-proxy/default.nix
index d2fe8eb17674..df38727a5639 100644
--- a/pkgs/development/python-modules/zope-proxy/default.nix
+++ b/pkgs/development/python-modules/zope-proxy/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "zope-proxy";
-  version = "7.1";
+  version = "7.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zopefoundation";
     repo = "zope.proxy";
     tag = version;
-    hash = "sha256-p5uDHNF7kZJkFibNbM0JLrw5BYqs+qnNH3t0UBt0Krg=";
+    hash = "sha256-2Qtt0YuT1HmGPXPJT5Hbmrk4HYsLDBonU9IpZARqksc=";
   };
 
   build-system = [ setuptools ];

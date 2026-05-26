From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydal: 20260313.1 -> 20260520.0
Date: Tue, 26 May 2026 12:20:35 +0000
Message-ID: <524424.patch.c4f7d7558fdf@nixpkgs.nixlore.dev>
In-Reply-To: <524424@nixpkgs.nixlore.dev>
References: <524424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524424/commits/c4f7d7558fdf2efe9ca7310311062413c34fc08b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydal/default.nix b/pkgs/development/python-modules/pydal/default.nix
index a20fb2a8f041..7150fc60b2ee 100644
--- a/pkgs/development/python-modules/pydal/default.nix
+++ b/pkgs/development/python-modules/pydal/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "pydal";
-  version = "20260313.1";
+  version = "20260520.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-LfjeQV3aiCHwopHNZkWfuImyhFjuZQF3j2guVVMIR+k=";
+    hash = "sha256-oaAdKGVSMbfgiTyhPpySCEVJ93YQQuGunvcNNxRnN8Q=";
   };
 
   build-system = [ setuptools ];

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scp: 0.16.1 -> 0.16.2
Date: Sun, 19 Jul 2026 07:18:20 +0000
Message-ID: <543431.patch.d5d0558755af@nixpkgs.nixlore.dev>
In-Reply-To: <543431@nixpkgs.nixlore.dev>
References: <543431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543431/commits/d5d0558755af883fb94b097729fa2f24cdaf15e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scp/default.nix b/pkgs/development/python-modules/scp/default.nix
index b3873b670685..ec69df2b0801 100644
--- a/pkgs/development/python-modules/scp/default.nix
+++ b/pkgs/development/python-modules/scp/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "scp";
-  version = "0.16.1";
+  version = "0.16.2";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-PysmC/m9TCtoV/aXodfo7cJvpWkoK3cCfoSd/h5IWAo=";
+    hash = "sha256-0En5qnfbQELES5Is7KvpfvBxb7M0qVcB1o0ceZFoT8I=";
   };
 
   propagatedBuildInputs = [ paramiko ];

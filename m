From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.targ: 0.6.0 -> 0.7.0
Date: Tue, 28 Jul 2026 17:11:42 +0000
Message-ID: <546759.patch.45f9f9733e72@nixpkgs.nixlore.dev>
In-Reply-To: <546759@nixpkgs.nixlore.dev>
References: <546759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546759/commits/45f9f9733e7267d5e8e814c5f2deeef9e40464d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/targ/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/targ/default.nix b/pkgs/development/python-modules/targ/default.nix
index 1e56fa49d012..6a2d540c1990 100644
--- a/pkgs/development/python-modules/targ/default.nix
+++ b/pkgs/development/python-modules/targ/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "targ";
-  version = "0.6.0";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "piccolo-orm";
     repo = "targ";
     tag = version;
-    hash = "sha256-myQe8Gpnx5CqKnYNK0PZ2P7o+eVWKLInjyTaZd30WxU=";
+    hash = "sha256-1Xv2d/5R1lXcJ90GF353hhiKh7MdaJzJBRlu+DnUyfc=";
   };
 
   build-system = [ setuptools ];

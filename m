From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-paramiko: 5.1.0.20261030 -> 5.1.0.20261125
Date: Mon, 30 Nov 2026 16:36:02 +0000
Message-ID: <595657.patch.b88205bb3263@nixpkgs.nixlore.dev>
In-Reply-To: <595657@nixpkgs.nixlore.dev>
References: <595657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595657/commits/b88205bb326352353e3ffbd70949c535039de721
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-paramiko/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-paramiko/default.nix b/pkgs/development/python-modules/types-paramiko/default.nix
index 401cc8832e46..bfb9bd2be207 100644
--- a/pkgs/development/python-modules/types-paramiko/default.nix
+++ b/pkgs/development/python-modules/types-paramiko/default.nix
@@ -7,13 +7,13 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "types-paramiko";
-  version = "5.1.0.20261030";
+  version = "5.1.0.20261125";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_paramiko";
     inherit (finalAttrs) version;
-    hash = "sha256-+7LnuNkBU31Q6Fq134qxmuxMeLXw7G//E0iNcMis9E8=";
+    hash = "sha256-FO+EJoRGGR3LrhMDifyKHNAPoT7BwoTnpNFs5/GOfsg=";
   };
 
   build-system = [ setuptools ];

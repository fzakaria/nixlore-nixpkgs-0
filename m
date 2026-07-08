From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.py-nymta: unpin gtfs-realtime-bindings
Date: Wed, 08 Jul 2026 13:53:28 +0000
Message-ID: <539618.patch.3f877fce06dc@nixpkgs.nixlore.dev>
In-Reply-To: <539618@nixpkgs.nixlore.dev>
References: <539618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539618/commits/3f877fce06dc8638f3e5bbdfb35d472df2f72499
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-nymta/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/py-nymta/default.nix b/pkgs/development/python-modules/py-nymta/default.nix
index e7c1e7de1f0e..add160580ec8 100644
--- a/pkgs/development/python-modules/py-nymta/default.nix
+++ b/pkgs/development/python-modules/py-nymta/default.nix
@@ -25,6 +25,10 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    "gtfs-realtime-bindings"
+  ];
+
   dependencies = [
     aiofiles
     aiohttp

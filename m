From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.daqp: 0.9.1 -> 0.12.0
Date: Sun, 06 Dec 2026 11:45:13 +0000
Message-ID: <598290.patch.9fcbd1a253f3@nixpkgs.nixlore.dev>
In-Reply-To: <598290@nixpkgs.nixlore.dev>
References: <598290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598290/commits/9fcbd1a253f3ad48dcc8c45a2e6a0c9cddf2e7d7
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/darnstrom/daqp/compare/v0.9.1...v0.12.0
---
 pkgs/development/python-modules/daqp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/daqp/default.nix b/pkgs/development/python-modules/daqp/default.nix
index 64400265384f..8fdb07d321ce 100644
--- a/pkgs/development/python-modules/daqp/default.nix
+++ b/pkgs/development/python-modules/daqp/default.nix
@@ -9,14 +9,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "daqp";
-  version = "0.9.1";
+  version = "0.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "darnstrom";
     repo = "daqp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ms+N/m33zqO0qgtQykOI++eCkDPf50qf8lbi+tO5ae0=";
+    hash = "sha256-vlO15bsU5UezbXVTxLFSQYvPkt+Zs85ktlVA8G6FMn8=";
   };
 
   # Don't try to `rmtree` to "Cleanup C-source"

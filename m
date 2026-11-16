From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.daqp: 0.9.1 -> 0.11.2
Date: Mon, 16 Nov 2026 13:59:42 +0000
Message-ID: <589035.patch.45199a70893c@nixpkgs.nixlore.dev>
In-Reply-To: <589035@nixpkgs.nixlore.dev>
References: <589035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589035/commits/45199a70893c3bf046daa67fa524ec80a280f0d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/daqp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/daqp/default.nix b/pkgs/development/python-modules/daqp/default.nix
index 64400265384f..962e264ea816 100644
--- a/pkgs/development/python-modules/daqp/default.nix
+++ b/pkgs/development/python-modules/daqp/default.nix
@@ -9,14 +9,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "daqp";
-  version = "0.9.1";
+  version = "0.11.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "darnstrom";
     repo = "daqp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ms+N/m33zqO0qgtQykOI++eCkDPf50qf8lbi+tO5ae0=";
+    hash = "sha256-QWLH9v2AJhmc19C2rlUo/IPgtugRMvnVMHFMmw0FrUs=";
   };
 
   # Don't try to `rmtree` to "Cleanup C-source"

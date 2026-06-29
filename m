From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyexcel-io: 0.6.7.1 -> 0.6.8
Date: Mon, 29 Jun 2026 00:28:59 +0000
Message-ID: <536487.patch.a106657bf5c3@nixpkgs.nixlore.dev>
In-Reply-To: <536487@nixpkgs.nixlore.dev>
References: <536487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536487/commits/a106657bf5c313d0676a83138758535ae24913a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyexcel-io/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyexcel-io/default.nix b/pkgs/development/python-modules/pyexcel-io/default.nix
index 8ec7dad0213c..88f35658102b 100644
--- a/pkgs/development/python-modules/pyexcel-io/default.nix
+++ b/pkgs/development/python-modules/pyexcel-io/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pyexcel-io";
-  version = "0.6.7.1";
+  version = "0.6.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyexcel";
     repo = "pyexcel-io";
     tag = "v${version}";
-    hash = "sha256-DBiHHiKXR26/WPJDmEZpRgjvJitFaidbV41Tvn0etLY=";
+    hash = "sha256-UPUMj9x6Vbecht6K/TfkM3/BZeTSnIoS2k74YYVSVWI=";
   };
 
   build-system = [ setuptools ];

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyexiv2: 2.16.0 -> 2.16.1
Date: Tue, 17 Nov 2026 12:05:30 +0000
Message-ID: <589486.patch.15be173c2774@nixpkgs.nixlore.dev>
In-Reply-To: <589486@nixpkgs.nixlore.dev>
References: <589486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589486/commits/15be173c2774baed0e3216167ed4e57bf05b00bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyexiv2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyexiv2/default.nix b/pkgs/development/python-modules/pyexiv2/default.nix
index 822ad20b1a2f..dbf6dd4755f6 100644
--- a/pkgs/development/python-modules/pyexiv2/default.nix
+++ b/pkgs/development/python-modules/pyexiv2/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyexiv2";
-  version = "2.16.0";
+  version = "2.16.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LeoHsiao1";
     repo = "pyexiv2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FH5nbbh0vaErJzBl6L2HPh0SQXkQ558abTBml7nSLU8=";
+    hash = "sha256-B8U4MHnsrJbXG2LJzVmuOf+5xwz+TiTSQW4svrLchAM=";
   };
 
   build-system = [

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plotext: 5.3.2 -> 6.1.0
Date: Sun, 20 Sep 2026 07:30:52 +0000
Message-ID: <565159.patch.59e7ef069993@nixpkgs.nixlore.dev>
In-Reply-To: <565159@nixpkgs.nixlore.dev>
References: <565159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565159/commits/59e7ef069993a69a4cc6fb850bdb6114f8bba40d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plotext/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plotext/default.nix b/pkgs/development/python-modules/plotext/default.nix
index a7bc9449c64b..448e0c01c475 100644
--- a/pkgs/development/python-modules/plotext/default.nix
+++ b/pkgs/development/python-modules/plotext/default.nix
@@ -6,14 +6,14 @@
 
 buildPythonPackage rec {
   pname = "plotext";
-  version = "5.3.2";
+  version = "6.1.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "piccolomo";
     repo = "plotext";
     tag = version;
-    hash = "sha256-4cuStXnZFTlOoBp9w+LrTZavCWEaQdZMY4apGNKvBXE=";
+    hash = "sha256-K8OSufoYsQmjeBDtpxtYuNGipWF1FM53EoGNolsgVmQ=";
   };
 
   # Package does not have a conventional test suite that can be run with either

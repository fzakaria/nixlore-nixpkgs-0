From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plotext: 5.3.2 -> 6.1.0
Date: Tue, 11 Aug 2026 18:46:04 +0000
Message-ID: <551576.patch.4775264319df@nixpkgs.nixlore.dev>
In-Reply-To: <551576@nixpkgs.nixlore.dev>
References: <551576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551576/commits/4775264319df56f223f6e79663353e7ce85d6298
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

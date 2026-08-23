From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aioeagle: 1.1.0 -> 1.1.1
Date: Sun, 23 Aug 2026 10:04:21 +0000
Message-ID: <555705.patch.e1e62b9bbaae@nixpkgs.nixlore.dev>
In-Reply-To: <555705@nixpkgs.nixlore.dev>
References: <555705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555705/commits/e1e62b9bbaae96ce1fc5dfec610aa0a61f46764a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioeagle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioeagle/default.nix b/pkgs/development/python-modules/aioeagle/default.nix
index e3d8691d2bd4..8bd0ad4db2e2 100644
--- a/pkgs/development/python-modules/aioeagle/default.nix
+++ b/pkgs/development/python-modules/aioeagle/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "aioeagle";
-  version = "1.1.0";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "aioeagle";
     tag = version;
-    hash = "sha256-ZO5uODCGebggItsEVKtis0uwU67dmSxc7DHzzkBZ9oQ=";
+    hash = "sha256-MJTq8mWdn+QvLhagPwmdXVcGnDB8Y+2ivBFV6h9vnDU=";
   };
 
   build-system = [ setuptools ];

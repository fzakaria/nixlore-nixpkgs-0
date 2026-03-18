From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dlms-cosem: 25.1.0 -> 2026.1.0
Date: Wed, 18 Mar 2026 19:36:37 +0000
Message-ID: <501115.patch.cc4044541642@nixpkgs.nixlore.dev>
In-Reply-To: <501115@nixpkgs.nixlore.dev>
References: <501115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501115/commits/cc404454164227024c5fc1c7873c1c0c0d87c84e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dlms-cosem/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dlms-cosem/default.nix b/pkgs/development/python-modules/dlms-cosem/default.nix
index 43a2da0ef092..6d8c47105e05 100644
--- a/pkgs/development/python-modules/dlms-cosem/default.nix
+++ b/pkgs/development/python-modules/dlms-cosem/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "dlms-cosem";
-  version = "25.1.0";
+  version = "2026.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pwitab";
     repo = "dlms-cosem";
     tag = version;
-    hash = "sha256-ZsF+GUVG9bZNZE5daROQJIZZgqpjAkB/bFyre2oGu+E=";
+    hash = "sha256-HlOU/yOED7HqjeYDIsXA6nWBBrywKdLaWe/uan57jIw=";
   };
 
   build-system = [ setuptools ];

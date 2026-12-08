From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypalazzetti: 0.2.1 -> 0.3.0
Date: Tue, 08 Dec 2026 12:55:33 +0000
Message-ID: <599230.patch.336972a46fde@nixpkgs.nixlore.dev>
In-Reply-To: <599230@nixpkgs.nixlore.dev>
References: <599230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599230/commits/336972a46fdea7eb45cc1f2669d885acac4a07e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypalazzetti/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypalazzetti/default.nix b/pkgs/development/python-modules/pypalazzetti/default.nix
index 4bc74835ebea..e3ff657bea84 100644
--- a/pkgs/development/python-modules/pypalazzetti/default.nix
+++ b/pkgs/development/python-modules/pypalazzetti/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pypalazzetti";
-  version = "0.2.1";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dotvav";
     repo = "py-palazzetti-api";
     tag = "v${version}";
-    hash = "sha256-t4mTCJZny6FkG1Mz6lKJqJf95yhNq9u6BGSZX/679ls=";
+    hash = "sha256-0qMTQiA+K0Xx6wZrUun/Bf2vbGWjYQzYzIzK1SzAiBc=";
   };
 
   build-system = [ setuptools ];

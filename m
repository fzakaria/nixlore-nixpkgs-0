From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyopensprinkler: 0.7.17 -> 0.7.18
Date: Thu, 30 Jul 2026 13:29:12 +0000
Message-ID: <547402.patch.0cb9069b31a3@nixpkgs.nixlore.dev>
In-Reply-To: <547402@nixpkgs.nixlore.dev>
References: <547402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547402/commits/0cb9069b31a3826694a0a5567680c28a8a8a73f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyopensprinkler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyopensprinkler/default.nix b/pkgs/development/python-modules/pyopensprinkler/default.nix
index e94d337a50d5..f9a853fc46ad 100644
--- a/pkgs/development/python-modules/pyopensprinkler/default.nix
+++ b/pkgs/development/python-modules/pyopensprinkler/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pyopensprinkler";
-  version = "0.7.17";
+  version = "0.7.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vinteo";
     repo = "py-opensprinkler";
     rev = version;
-    hash = "sha256-5iGvC7S1DdowkT4MZCkI5toy1AKYiMITwy84VYwW/0U=";
+    hash = "sha256-sicp/n1eG46Ha+EnWiKIMKRGrMlzIv/zL94qTBnbpj0=";
   };
 
   build-system = [ setuptools ];

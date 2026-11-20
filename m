From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylacus: 1.28.0 -> 1.28.1
Date: Fri, 20 Nov 2026 16:49:53 +0000
Message-ID: <590912.patch.242a306de8dd@nixpkgs.nixlore.dev>
In-Reply-To: <590912@nixpkgs.nixlore.dev>
References: <590912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590912/commits/242a306de8dd00185ff73fdee08f318e11396214
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylacus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylacus/default.nix b/pkgs/development/python-modules/pylacus/default.nix
index ef769cb3775f..3fba3d5fc418 100644
--- a/pkgs/development/python-modules/pylacus/default.nix
+++ b/pkgs/development/python-modules/pylacus/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pylacus";
-  version = "1.28.0";
+  version = "1.28.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ail-project";
     repo = "PyLacus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/nquSgYIJwFVQIYJMG9zBtpccYXWsibm5yNbY81BvzU=";
+    hash = "sha256-DDb2n9hs6jrxi5wxO8eeFtwtjPbuRhsPZh720S2HSt8=";
   };
 
   build-system = [ poetry-core ];

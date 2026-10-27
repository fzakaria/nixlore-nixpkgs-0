From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylacus: 1.27.0 -> 1.28.0
Date: Tue, 27 Oct 2026 16:27:10 +0000
Message-ID: <579697.patch.4e30cabd6241@nixpkgs.nixlore.dev>
In-Reply-To: <579697@nixpkgs.nixlore.dev>
References: <579697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579697/commits/4e30cabd62417a96ca238085f3c6a59403acc339
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylacus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylacus/default.nix b/pkgs/development/python-modules/pylacus/default.nix
index ba768ba4f1f9..ef769cb3775f 100644
--- a/pkgs/development/python-modules/pylacus/default.nix
+++ b/pkgs/development/python-modules/pylacus/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pylacus";
-  version = "1.27.0";
+  version = "1.28.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ail-project";
     repo = "PyLacus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4plXvT5L4PgfKzOq45yZWgV88XsX+Qm2LqpDt4V2Hls=";
+    hash = "sha256-/nquSgYIJwFVQIYJMG9zBtpccYXWsibm5yNbY81BvzU=";
   };
 
   build-system = [ poetry-core ];

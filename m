From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hg-evolve: 11.1.10 -> 12.0.0
Date: Sun, 01 Feb 2026 13:57:02 +0000
Message-ID: <485940.patch.6903b9db030b@nixpkgs.nixlore.dev>
In-Reply-To: <485940@nixpkgs.nixlore.dev>
References: <485940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485940/commits/6903b9db030badf7dbe046ddf7fd385f97296062
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hg-evolve/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hg-evolve/default.nix b/pkgs/development/python-modules/hg-evolve/default.nix
index 30f0893788b9..b3557524aeb9 100644
--- a/pkgs/development/python-modules/hg-evolve/default.nix
+++ b/pkgs/development/python-modules/hg-evolve/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "hg-evolve";
-  version = "11.1.10";
+  version = "12.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "hg_evolve";
     inherit version;
-    hash = "sha256-ccFq7sASkOkFJ4Or5dhZpfKR0FdZAmbziDfK3FGcaYM=";
+    hash = "sha256-WQp1raCE+hpmjutvXVWDh5dUNy+fEI6vXJsthLiY9dA=";
   };
 
   build-system = [ setuptools ];

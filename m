From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rope: 1.14.0 -> 1.15.0
Date: Wed, 30 Sep 2026 21:09:36 +0000
Message-ID: <568783.patch.25421bec0498@nixpkgs.nixlore.dev>
In-Reply-To: <568783@nixpkgs.nixlore.dev>
References: <568783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568783/commits/25421bec049804f771597deacf9e5bd6afb8a3df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rope/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rope/default.nix b/pkgs/development/python-modules/rope/default.nix
index 72e4c2276055..bbc9eed4bc6f 100644
--- a/pkgs/development/python-modules/rope/default.nix
+++ b/pkgs/development/python-modules/rope/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "rope";
-  version = "1.14.0";
+  version = "1.15.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-rope";
     repo = "rope";
     tag = version;
-    hash = "sha256-LcxpJhMtyk0kT759ape9zQzdwmL1321Spdbg9zuuXtI=";
+    hash = "sha256-gKoLfEjYmXEWrST4PuzpTx5m63LJh49/OMoop6p3drk=";
   };
 
   build-system = [ setuptools ];

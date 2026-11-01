From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-testmon: 2.2.0 -> 2.4.1
Date: Sun, 01 Nov 2026 02:14:53 +0000
Message-ID: <581618.patch.5b8855e8ff65@nixpkgs.nixlore.dev>
In-Reply-To: <581618@nixpkgs.nixlore.dev>
References: <581618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581618/commits/5b8855e8ff656283d16bcaa7e93952a6f51a681f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-testmon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-testmon/default.nix b/pkgs/development/python-modules/pytest-testmon/default.nix
index 3cd1ada86ad3..d9394cbb18ad 100644
--- a/pkgs/development/python-modules/pytest-testmon/default.nix
+++ b/pkgs/development/python-modules/pytest-testmon/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pytest-testmon";
-  version = "2.2.0";
+  version = "2.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tarpas";
     repo = "pytest-testmon";
     tag = "v${version}";
-    hash = "sha256-BVQ7rEusbW0G1C6cUeHH7fZWndSErcBQfGNdw0/4eTg=";
+    hash = "sha256-uRNlW2qrB5uVUKq8Njn4ICfRmGMNTujKCmNmS9pOzTM=";
   };
 
   build-system = [ setuptools ];

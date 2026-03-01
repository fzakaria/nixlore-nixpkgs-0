From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyhive-integration: 1.0.7 -> 1.0.8
Date: Sun, 01 Mar 2026 09:07:16 +0000
Message-ID: <495468.patch.765e3889b9fa@nixpkgs.nixlore.dev>
In-Reply-To: <495468@nixpkgs.nixlore.dev>
References: <495468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495468/commits/765e3889b9fa4762235c188bef6cf26fc785c42d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Pyhass/Pyhiveapi/releases/tag/1.0.8
---
 .../development/python-modules/pyhive-integration/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyhive-integration/default.nix b/pkgs/development/python-modules/pyhive-integration/default.nix
index d8e54e02eda2..ccb4591bf563 100644
--- a/pkgs/development/python-modules/pyhive-integration/default.nix
+++ b/pkgs/development/python-modules/pyhive-integration/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage rec {
   pname = "pyhive-integration";
-  version = "1.0.7";
+  version = "1.0.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Pyhass";
     repo = "Pyhiveapi";
-    tag = "v${version}";
+    tag = version;
     hash = "sha256-9qcRvkRV/3GT66jlnkdKk+J3frEcsJ3C+Oio5gbRi5s=";
   };
 

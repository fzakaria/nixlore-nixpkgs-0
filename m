From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pyfunctional: fix version
Date: Sat, 11 Oct 2025 17:35:15 +0000
Message-ID: <451070.patch.bffb9c633106@nixpkgs.nixlore.dev>
In-Reply-To: <451070@nixpkgs.nixlore.dev>
References: <451070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451070/commits/bffb9c6331063c1aea342fbf8e98339bd861a34d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyfunctional/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyfunctional/default.nix b/pkgs/development/python-modules/pyfunctional/default.nix
index e3a42ca3cd59..704870e9e14f 100644
--- a/pkgs/development/python-modules/pyfunctional/default.nix
+++ b/pkgs/development/python-modules/pyfunctional/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage {
   pname = "pyfunctional";
-  version = "1.4.3";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {

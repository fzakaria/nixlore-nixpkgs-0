From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cli-helpers: 2.10.0 -> 2.14.0
Date: Wed, 25 Feb 2026 04:32:49 +0000
Message-ID: <493910.patch.91bce7a3657a@nixpkgs.nixlore.dev>
In-Reply-To: <493910@nixpkgs.nixlore.dev>
References: <493910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493910/commits/91bce7a3657a878f748a9de4c0f07aabc3fa433b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cli-helpers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cli-helpers/default.nix b/pkgs/development/python-modules/cli-helpers/default.nix
index eaac95161e88..923e7155452c 100644
--- a/pkgs/development/python-modules/cli-helpers/default.nix
+++ b/pkgs/development/python-modules/cli-helpers/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "cli-helpers";
-  version = "2.10.0";
+  version = "2.14.0";
   format = "setuptools";
 
   src = fetchPypi {
     pname = "cli_helpers";
     inherit version;
-    hash = "sha256-Dgk2F5t4bADGtzhjtbklKIn3pUUl8UAU7HJ+Qf8iryg=";
+    hash = "sha256-eY4HMfL01CV2fLEqOtlmvyi13nelZRZiBhu0pmvujzU=";
   };
 
   propagatedBuildInputs = [

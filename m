From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coiled: 1.135.1 -> 1.135.3
Date: Fri, 25 Sep 2026 02:53:11 +0000
Message-ID: <566700.patch.986c36672187@nixpkgs.nixlore.dev>
In-Reply-To: <566700@nixpkgs.nixlore.dev>
References: <566700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566700/commits/986c36672187df1b143fd8e389764480d6a877af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/coiled/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coiled/default.nix b/pkgs/development/python-modules/coiled/default.nix
index 7c5fa6eed4b7..89b102e01727 100644
--- a/pkgs/development/python-modules/coiled/default.nix
+++ b/pkgs/development/python-modules/coiled/default.nix
@@ -39,13 +39,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "coiled";
-  version = "1.135.1";
+  version = "1.135.3";
   pyproject = true;
   __structuredAttrs = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-dI3AT4hogMHLAg7jyXuJNPHeJG9U0nEwwN+MQ+UgxTA=";
+    hash = "sha256-iUIG17UbsIwF0psy7pSZ8EvHUNxIbwKXivcQ04EjWhA=";
   };
 
   build-system = [

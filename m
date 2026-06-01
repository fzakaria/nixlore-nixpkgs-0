From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xnatpy: 0.7.2 -> 0.8.1
Date: Mon, 01 Jun 2026 21:51:58 +0000
Message-ID: <526889.patch.2b9cb5cb126b@nixpkgs.nixlore.dev>
In-Reply-To: <526889@nixpkgs.nixlore.dev>
References: <526889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526889/commits/2b9cb5cb126b79f3f0a2f557b4cc13742f7d65d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xnatpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xnatpy/default.nix b/pkgs/development/python-modules/xnatpy/default.nix
index 9a73b35d35fa..05e5310a1ee0 100644
--- a/pkgs/development/python-modules/xnatpy/default.nix
+++ b/pkgs/development/python-modules/xnatpy/default.nix
@@ -17,13 +17,13 @@
 
 buildPythonPackage rec {
   pname = "xnatpy";
-  version = "0.7.2";
+  version = "0.8.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "xnat";
     inherit version;
-    hash = "sha256-YbZJl6lvhuhpmeC+0LikZghIEsR2OYe0Om6IRxZcBwg=";
+    hash = "sha256-2hU+fUu058G+z/ecncQJd1D1b3e+9KpbnCxEb+VPWa0=";
   };
 
   build-system = [

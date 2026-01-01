From: "dmyTRUEk" <25669613+dmyTRUEk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mk-python-derivation: fix typo
Date: Thu, 01 Jan 2026 12:17:38 +0000
Message-ID: <475876.patch.2c7ad722418d@nixpkgs.nixlore.dev>
In-Reply-To: <475876@nixpkgs.nixlore.dev>
References: <475876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475876/commits/2c7ad722418d1714d2d3cc2ad121928bca36c982
X-GitHub-Login: dmyTRUEk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/mk-python-derivation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 4092c64ba713..82c59397cbb3 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -223,7 +223,7 @@ let
         else if format != null then
           format
         else
-          throw "${name} does not configure a `format`. To build with setuptools as before, set `pyproject = true` and `build-system = [ setuptools ]`.`";
+          throw "${name} does not configure a `format`. To build with setuptools as before, set `pyproject = true` and `build-system = [ setuptools ]`.";
 
       withDistOutput = withDistOutput' format';
 

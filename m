From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.ffmpy: move uv-build to build-system
Date: Fri, 18 Jul 2025 11:16:29 +0000
Message-ID: <426347.patch.e4036c96603c@nixpkgs.nixlore.dev>
In-Reply-To: <426347@nixpkgs.nixlore.dev>
References: <426347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426347/commits/e4036c96603c59b7bb08efed45e5838792bd8b69
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ffmpy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ffmpy/default.nix b/pkgs/development/python-modules/ffmpy/default.nix
index e6960e89473a..c5c0a27be5be 100644
--- a/pkgs/development/python-modules/ffmpy/default.nix
+++ b/pkgs/development/python-modules/ffmpy/default.nix
@@ -45,7 +45,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "ffmpy" ];
 
-  nativeBuildInputs = [ uv-build ];
+  build-system = [ uv-build ];
 
   nativeCheckInputs = [
     pytestCheckHook

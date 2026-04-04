From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-togglebutton: 0.4.4 -> 0.4.5
Date: Sat, 04 Apr 2026 10:05:50 +0000
Message-ID: <506558.patch.abd5a162c1de@nixpkgs.nixlore.dev>
In-Reply-To: <506558@nixpkgs.nixlore.dev>
References: <506558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506558/commits/abd5a162c1de5ddb2800d40a1c42536006838d9c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinx-togglebutton/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-togglebutton/default.nix b/pkgs/development/python-modules/sphinx-togglebutton/default.nix
index 99f177604e85..3cf340e92dd3 100644
--- a/pkgs/development/python-modules/sphinx-togglebutton/default.nix
+++ b/pkgs/development/python-modules/sphinx-togglebutton/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "sphinx-togglebutton";
-  version = "0.4.4";
+  version = "0.4.5";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "sphinx_togglebutton";
-    hash = "sha256-BMMyaS/V9TY60CoAHmkzaXZ9bB8OWCeXcKKutXG0cqE=";
+    hash = "sha256-yHDfvTvG4Rm1D/mjemT4mRkCJp6FZyiTHH2Jh36NSz0=";
   };
 
   nativeBuildInputs = [

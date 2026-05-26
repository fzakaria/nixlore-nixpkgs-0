From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.color-parser-py: 0.1.6 -> 0.1.7
Date: Tue, 26 May 2026 05:58:19 +0000
Message-ID: <524324.patch.b622c42ead86@nixpkgs.nixlore.dev>
In-Reply-To: <524324@nixpkgs.nixlore.dev>
References: <524324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524324/commits/b622c42ead8635486e66e326fa0239eac2e8450b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/color-parser-py/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/color-parser-py/default.nix b/pkgs/development/python-modules/color-parser-py/default.nix
index 9f4ae2bc0b00..50746001ec3b 100644
--- a/pkgs/development/python-modules/color-parser-py/default.nix
+++ b/pkgs/development/python-modules/color-parser-py/default.nix
@@ -8,19 +8,19 @@
 
 buildPythonPackage rec {
   pname = "color-parser-py";
-  version = "0.1.6";
+  version = "0.1.7";
   pyproject = true;
 
   # PyPI has Cargo.lock
   src = fetchPypi {
     pname = "color_parser_py";
     inherit version;
-    hash = "sha256-m1qhVAwQNtCwz+DLSAdfKhzkohMLMjvPHxynKhlJfN8=";
+    hash = "sha256-C3Q9vaOa/SE0PtQu5Gw/sk1JMRIlhgbA5VTW+2aC5dU=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-tKXA6sd5gLCJUaqxzFcZ3lePK41Wk2TbLp0HXBacOyo=";
+    hash = "sha256-nyl0Nmf0DNLH3j2XrTTO1u3erBCbRyp/xO0w/USjDHE=";
   };
 
   nativeBuildInputs = [

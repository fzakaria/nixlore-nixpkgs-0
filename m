From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.sqltrie: 0.11.2 -> 0.11.3
Date: Wed, 02 Sep 2026 03:21:31 +0000
Message-ID: <558985.patch.f0ddf5d0a221@nixpkgs.nixlore.dev>
In-Reply-To: <558985@nixpkgs.nixlore.dev>
References: <558985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558985/commits/f0ddf5d0a221780c080c7b52529d4535e12df926
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sqltrie/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqltrie/default.nix b/pkgs/development/python-modules/sqltrie/default.nix
index 673fc70a1628..b551a7ec09f8 100644
--- a/pkgs/development/python-modules/sqltrie/default.nix
+++ b/pkgs/development/python-modules/sqltrie/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "sqltrie";
-  version = "0.11.2";
+  version = "0.11.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "iterative";
     repo = "sqltrie";
     tag = version;
-    hash = "sha256-D1vYXyh/i0wy7sttW117vsMbUlQJ/mq7rlxLMJWoki0=";
+    hash = "sha256-sBu82SDOBqlQLONYgQ4eCw6MVFsLIs5/LfevP4cUDTo=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];

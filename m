From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oca-port: 0.22 -> 0.24
Date: Sat, 24 Oct 2026 12:59:12 +0000
Message-ID: <578317.patch.ee749b05a7d7@nixpkgs.nixlore.dev>
In-Reply-To: <578317@nixpkgs.nixlore.dev>
References: <578317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578317/commits/ee749b05a7d70c01a18accb3df4d4d3c2609c28f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oca-port/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oca-port/default.nix b/pkgs/development/python-modules/oca-port/default.nix
index 59296d0898a3..94d576da257c 100644
--- a/pkgs/development/python-modules/oca-port/default.nix
+++ b/pkgs/development/python-modules/oca-port/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "oca-port";
-  version = "0.22";
+  version = "0.24";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "OCA";
     repo = "oca-port";
     tag = "v${version}";
-    hash = "sha256-8YaWgbq75bvUdnMdgdqNZkPDKZ5PgQ3qYHBeIliyCzI=";
+    hash = "sha256-JTxUn0XvPg6Y1pe+t14j3ZYZ3A/KMA2SH3B1MffW3Gc=";
   };
 
   build-system = [

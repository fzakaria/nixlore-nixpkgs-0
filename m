From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible-lint: 26.11.0 -> 26.11.1
Date: Sun, 06 Dec 2026 11:49:03 +0000
Message-ID: <598292.patch.057e0ae1984e@nixpkgs.nixlore.dev>
In-Reply-To: <598292@nixpkgs.nixlore.dev>
References: <598292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598292/commits/057e0ae1984efea120320220d83d9d2fe3b051e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansible-lint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/ansible-lint/package.nix b/pkgs/by-name/an/ansible-lint/package.nix
index dc689a23a873..872e1f88d296 100644
--- a/pkgs/by-name/an/ansible-lint/package.nix
+++ b/pkgs/by-name/an/ansible-lint/package.nix
@@ -8,13 +8,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "ansible-lint";
-  version = "26.11.0";
+  version = "26.11.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "ansible_lint";
-    hash = "sha256-dIEyA6pUUNcgw9hrnQ1N3FHTDjasaeHw2fdlD1o7XdM=";
+    hash = "sha256-QmT8rWwenrTx2O42kwLQ2QjpOXM48/sggUBxyuWtLU8=";
   };
 
   postPatch = ''

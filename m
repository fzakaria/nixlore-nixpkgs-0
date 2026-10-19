From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-openpyxl: 3.1.5.20260827 -> 3.1.5.20261017
Date: Mon, 19 Oct 2026 17:42:31 +0000
Message-ID: <576056.patch.9bdd93af932e@nixpkgs.nixlore.dev>
In-Reply-To: <576056@nixpkgs.nixlore.dev>
References: <576056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576056/commits/9bdd93af932e10961170a3223f342b582b6185d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-openpyxl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-openpyxl/default.nix b/pkgs/development/python-modules/types-openpyxl/default.nix
index ae3e5c196c73..0853cd3ee22a 100644
--- a/pkgs/development/python-modules/types-openpyxl/default.nix
+++ b/pkgs/development/python-modules/types-openpyxl/default.nix
@@ -6,14 +6,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "types-openpyxl";
-  version = "3.1.5.20260827";
+  version = "3.1.5.20261017";
 
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_openpyxl";
     inherit (finalAttrs) version;
-    hash = "sha256-votgX7mc/X1fVXbUpQjo7ES+LdFbhRV8VZCA3mOEvjQ=";
+    hash = "sha256-Pes7Ynm2WrN5wSbfDuH9J1AMlijtuNlmfXP2N0YpF9w=";
   };
 
   build-system = [ setuptools ];

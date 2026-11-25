From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-openpyxl: 3.1.5.20261017 -> 3.1.5.20261122
Date: Wed, 25 Nov 2026 07:52:07 +0000
Message-ID: <592912.patch.0c544a2826ed@nixpkgs.nixlore.dev>
In-Reply-To: <592912@nixpkgs.nixlore.dev>
References: <592912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592912/commits/0c544a2826edfd8fb62a9ed3e75d72b5d923f5d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-openpyxl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-openpyxl/default.nix b/pkgs/development/python-modules/types-openpyxl/default.nix
index 0853cd3ee22a..30b166b68dad 100644
--- a/pkgs/development/python-modules/types-openpyxl/default.nix
+++ b/pkgs/development/python-modules/types-openpyxl/default.nix
@@ -6,14 +6,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "types-openpyxl";
-  version = "3.1.5.20261017";
+  version = "3.1.5.20261122";
 
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_openpyxl";
     inherit (finalAttrs) version;
-    hash = "sha256-Pes7Ynm2WrN5wSbfDuH9J1AMlijtuNlmfXP2N0YpF9w=";
+    hash = "sha256-ELS1cgIa95P6vYdEZZTmIfyaIi5uZktrH0D9UfY43uM=";
   };
 
   build-system = [ setuptools ];

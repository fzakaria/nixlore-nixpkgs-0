From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] ansible-lint: 25.5.0 -> 25.6.1
Date: Sat, 02 Aug 2025 15:15:05 +0000
Message-ID: <430402.patch.6e5f2b2f9d0d@nixpkgs.nixlore.dev>
In-Reply-To: <430402@nixpkgs.nixlore.dev>
References: <430402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430402/commits/6e5f2b2f9d0d137b6ca2389bd8784523872ac5d9
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c01f4bd6e24e4ecd89e1e5eb5a7d56b953194fc6)
---
 pkgs/by-name/an/ansible-lint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/ansible-lint/package.nix b/pkgs/by-name/an/ansible-lint/package.nix
index e93fa3347c56..9ce52babe8c8 100644
--- a/pkgs/by-name/an/ansible-lint/package.nix
+++ b/pkgs/by-name/an/ansible-lint/package.nix
@@ -8,13 +8,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "ansible-lint";
-  version = "25.5.0";
+  version = "25.6.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "ansible_lint";
-    hash = "sha256-QYJSDyM+70JIvEz0tgdOJc2vW+Ic+b6USqvIXfVAfpw=";
+    hash = "sha256-ah3St6nz8gLJ6SpsgClv8zyoYzSMOs+Xj4D7DUU23OQ=";
   };
 
   postPatch = ''

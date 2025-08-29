From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyfunctional: 1.5.0 -> 1.4.3
Date: Fri, 29 Aug 2025 16:19:03 +0000
Message-ID: <438305.patch.02c2cf51eed1@nixpkgs.nixlore.dev>
In-Reply-To: <438305@nixpkgs.nixlore.dev>
References: <438305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438305/commits/02c2cf51eed159847e5d661d465a336291ae4854
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyfunctional/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyfunctional/default.nix b/pkgs/development/python-modules/pyfunctional/default.nix
index 704870e9e14f..e3a42ca3cd59 100644
--- a/pkgs/development/python-modules/pyfunctional/default.nix
+++ b/pkgs/development/python-modules/pyfunctional/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage {
   pname = "pyfunctional";
-  version = "1.5.0";
+  version = "1.4.3";
   pyproject = true;
 
   src = fetchFromGitHub {

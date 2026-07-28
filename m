From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pylint: 4.0.6-unstable-2026-07-14 -> 4.1.2
Date: Tue, 28 Jul 2026 12:47:23 +0000
Message-ID: <546660.patch.4a516e1ce6d5@nixpkgs.nixlore.dev>
In-Reply-To: <546660@nixpkgs.nixlore.dev>
References: <546660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546660/commits/4a516e1ce6d5f817db740a61211087aadb9bdc51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylint/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pylint/default.nix b/pkgs/development/python-modules/pylint/default.nix
index 3b652e44ba07..3ea316cf356a 100644
--- a/pkgs/development/python-modules/pylint/default.nix
+++ b/pkgs/development/python-modules/pylint/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pylint";
-  version = "4.0.6-unstable-2026-07-14";
+  version = "4.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {

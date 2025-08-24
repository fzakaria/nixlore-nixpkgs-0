From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tubes: 0.2.1-unstable-2023-11-06 -> 0.2.1
Date: Sun, 24 Aug 2025 04:00:29 +0000
Message-ID: <436352.patch.2e117b45a144@nixpkgs.nixlore.dev>
In-Reply-To: <436352@nixpkgs.nixlore.dev>
References: <436352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436352/commits/2e117b45a144b49099ea3926c78a7c907d04a7dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tubes/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tubes/default.nix b/pkgs/development/python-modules/tubes/default.nix
index 36077d1a4d9c..f46cd5510cd6 100644
--- a/pkgs/development/python-modules/tubes/default.nix
+++ b/pkgs/development/python-modules/tubes/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage {
   pname = "tubes";
-  version = "0.2.1-unstable-2023-11-06";
+  version = "0.2.1";
   format = "setuptools";
 
   src = fetchFromGitHub {

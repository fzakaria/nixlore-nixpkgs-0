From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyscf: 2.12.1-unstable-2026-03-21 -> 2.13.0
Date: Thu, 26 Mar 2026 17:21:43 +0000
Message-ID: <503800.patch.485d284cb6b3@nixpkgs.nixlore.dev>
In-Reply-To: <503800@nixpkgs.nixlore.dev>
References: <503800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503800/commits/485d284cb6b3b5344d78602cde21e20b4157ca78
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyscf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
index 06c78b371ff3..9028317762b5 100644
--- a/pkgs/development/python-modules/pyscf/default.nix
+++ b/pkgs/development/python-modules/pyscf/default.nix
@@ -24,7 +24,7 @@
 
 buildPythonPackage {
   pname = "pyscf";
-  version = "2.12.1-unstable-2026-03-21";
+  version = "2.13.0";
   format = "setuptools";
 
   src = fetchFromGitHub {

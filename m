From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sqlalchemy_1_4: 1.4.54-unstable-2025-08-16 -> rel_2_1_0b3
Date: Thu, 16 Apr 2026 11:41:27 +0000
Message-ID: <510564.patch.c14594e3dac7@nixpkgs.nixlore.dev>
In-Reply-To: <510564@nixpkgs.nixlore.dev>
References: <510564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510564/commits/c14594e3dac7067616c711febfa3e3d2ab47a2cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sqlalchemy/1_4.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sqlalchemy/1_4.nix b/pkgs/development/python-modules/sqlalchemy/1_4.nix
index 6797b61694fb..af53f41160f3 100644
--- a/pkgs/development/python-modules/sqlalchemy/1_4.nix
+++ b/pkgs/development/python-modules/sqlalchemy/1_4.nix
@@ -36,7 +36,7 @@
 
 buildPythonPackage rec {
   pname = "sqlalchemy";
-  version = "1.4.54-unstable-2025-08-16";
+  version = "rel_2_1_0b3";
   pyproject = true;
 
   src = fetchFromGitHub {

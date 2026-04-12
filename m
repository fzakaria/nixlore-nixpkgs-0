From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.devpi-ldap: 2.1.1-unstable-2026-01-22 -> 2.1.1
Date: Sun, 12 Apr 2026 04:10:10 +0000
Message-ID: <509168.patch.7847b8f4e570@nixpkgs.nixlore.dev>
In-Reply-To: <509168@nixpkgs.nixlore.dev>
References: <509168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509168/commits/7847b8f4e570695be2125e7c4e3b838af9542813
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/devpi-ldap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/devpi-ldap/default.nix b/pkgs/development/python-modules/devpi-ldap/default.nix
index b70a21907067..9e4c4f6b7f33 100644
--- a/pkgs/development/python-modules/devpi-ldap/default.nix
+++ b/pkgs/development/python-modules/devpi-ldap/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "devpi-ldap";
-  version = "2.1.1-unstable-2026-01-22";
+  version = "2.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {

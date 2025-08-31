From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.devpi-ldap: 2.1.1-unstable-2023-11-28 -> 2.1.1
Date: Sun, 31 Aug 2025 13:10:08 +0000
Message-ID: <438897.patch.842360225bc7@nixpkgs.nixlore.dev>
In-Reply-To: <438897@nixpkgs.nixlore.dev>
References: <438897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438897/commits/842360225bc7dc710575966439598e42c27ec91b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/devpi-ldap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/devpi-ldap/default.nix b/pkgs/development/python-modules/devpi-ldap/default.nix
index 5a6173b2263e..bd662412c111 100644
--- a/pkgs/development/python-modules/devpi-ldap/default.nix
+++ b/pkgs/development/python-modules/devpi-ldap/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "devpi-ldap";
-  version = "2.1.1-unstable-2023-11-28";
+  version = "2.1.1";
   pyproject = true;
 
   disabled = pythonOlder "3.13";

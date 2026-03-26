From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.devpi-ldap: 2.1.1-unstable-2026-01-22 -> 2.1.1
Date: Thu, 26 Mar 2026 02:30:15 +0000
Message-ID: <503571.patch.9945849bf1af@nixpkgs.nixlore.dev>
In-Reply-To: <503571@nixpkgs.nixlore.dev>
References: <503571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503571/commits/9945849bf1afb0203effc26ceb76f1f32536be25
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

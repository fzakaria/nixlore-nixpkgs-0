From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/20] python3Packages.ldap3-ad-auth: remove redundant __structuredAttrs
Date: Fri, 18 Sep 2026 16:53:01 +0000
Message-ID: <564651.patch.c2f705ec3b7a@nixpkgs.nixlore.dev>
In-Reply-To: <564651@nixpkgs.nixlore.dev>
References: <564651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564651/commits/c2f705ec3b7ad81a683575720fab0214c5199d04
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ldap3-ad-auth/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/ldap3-ad-auth/default.nix b/pkgs/development/python-modules/ldap3-ad-auth/default.nix
index 34156d07b176..24b98f4b2c60 100644
--- a/pkgs/development/python-modules/ldap3-ad-auth/default.nix
+++ b/pkgs/development/python-modules/ldap3-ad-auth/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage (finalAttrs: {
   version = "0.1.1";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchPypi {
     pname = "ldap3_ad_auth";
     inherit (finalAttrs) version;

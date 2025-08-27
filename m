From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldapdomaindump: 0.10.0-unstable-2025-04-06 -> 0.10.0
Date: Wed, 27 Aug 2025 07:19:21 +0000
Message-ID: <437425.patch.69fe33d338c7@nixpkgs.nixlore.dev>
In-Reply-To: <437425@nixpkgs.nixlore.dev>
References: <437425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437425/commits/69fe33d338c71b80e9c0d7f51f8401cfd5ae8d2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ldapdomaindump/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ldapdomaindump/default.nix b/pkgs/development/python-modules/ldapdomaindump/default.nix
index b81b2dddafa8..675ac74c603f 100644
--- a/pkgs/development/python-modules/ldapdomaindump/default.nix
+++ b/pkgs/development/python-modules/ldapdomaindump/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "ldapdomaindump";
-  version = "0.10.0-unstable-2025-04-06";
+  version = "0.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {

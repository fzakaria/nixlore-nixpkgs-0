From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] python3Packages.psycopg: 3.3.5 -> 3.3.6
Date: Mon, 28 Sep 2026 12:54:37 +0000
Message-ID: <567863.patch.a3bd483c995b@nixpkgs.nixlore.dev>
In-Reply-To: <567863@nixpkgs.nixlore.dev>
References: <567863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567863/commits/a3bd483c995b5c40183d83aa68468dee172b2db8
X-GitHub-Login: kalishxern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/psycopg/psycopg/blob/3.3.6/docs/news.rst#current-release
---
 pkgs/development/python-modules/psycopg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/psycopg/default.nix b/pkgs/development/python-modules/psycopg/default.nix
index 120fc3ea0b77..201f22feeb8b 100644
--- a/pkgs/development/python-modules/psycopg/default.nix
+++ b/pkgs/development/python-modules/psycopg/default.nix
@@ -34,14 +34,14 @@
 
 let
   pname = "psycopg";
-  version = "3.3.5";
+  version = "3.3.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "psycopg";
     repo = "psycopg";
     tag = version;
-    hash = "sha256-yjfLoichILaKocoAP3IUwkGGJPq910r8qvpdif/oONA=";
+    hash = "sha256-Pv13vV1x4wNQxm+KNdpCMaikCwGb/bAW3ZpT0xlD1uY=";
   };
 
   patches = [

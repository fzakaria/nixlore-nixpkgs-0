From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xml2rfc: unmaintain
Date: Mon, 07 Sep 2026 11:12:12 +0000
Message-ID: <560842.patch.83c8a944fde1@nixpkgs.nixlore.dev>
In-Reply-To: <560842@nixpkgs.nixlore.dev>
References: <560842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560842/commits/83c8a944fde18c9a9bb554a95ea4fa3e0958fb03
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- my usage of this package has been negligible
- it seems relatively unimportant
- I'm chronically overcommitted (even just around NixOS.org)
---
 pkgs/development/python-modules/xml2rfc/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/xml2rfc/default.nix b/pkgs/development/python-modules/xml2rfc/default.nix
index 48722bbf2fbe..48c1e8caeac8 100644
--- a/pkgs/development/python-modules/xml2rfc/default.nix
+++ b/pkgs/development/python-modules/xml2rfc/default.nix
@@ -88,7 +88,6 @@ buildPythonPackage (finalAttrs: {
     # http://metadata.ftp-master.debian.org/changelogs/non-free/x/xml2rfc/xml2rfc_2.9.6-1_copyright
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
-      vcunat
       yrashk
     ];
   };

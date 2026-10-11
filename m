From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] python3Packages.sqlparams: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:57:28 +0000
Message-ID: <572961.patch.44ad113ab74f@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/44ad113ab74f98c6b1a2491faf83e6881811879f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sqlparams/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/sqlparams/default.nix b/pkgs/development/python-modules/sqlparams/default.nix
index e96b562c4c38..3621b700b3c0 100644
--- a/pkgs/development/python-modules/sqlparams/default.nix
+++ b/pkgs/development/python-modules/sqlparams/default.nix
@@ -10,7 +10,6 @@ buildPythonPackage (finalAttrs: {
   pname = "sqlparams";
   version = "6.2.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "cpburnz";

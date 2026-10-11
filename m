From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] python3Packages.stackit-iaas: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:57:40 +0000
Message-ID: <572961.patch.321c26261dfe@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/321c26261dfe5c884d2c5b9fe184d7f747dc90bb
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stackit-iaas/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/stackit-iaas/default.nix b/pkgs/development/python-modules/stackit-iaas/default.nix
index f1d21669c0e1..2e283bc7b75e 100644
--- a/pkgs/development/python-modules/stackit-iaas/default.nix
+++ b/pkgs/development/python-modules/stackit-iaas/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage (finalAttrs: {
   version = "1.6.0";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchPypi {
     pname = "stackit_iaas";
     inherit (finalAttrs) version;

From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tzlocal: fix license
Date: Mon, 23 Mar 2026 13:32:44 +0000
Message-ID: <502643.patch.de1843a28f73@nixpkgs.nixlore.dev>
In-Reply-To: <502643@nixpkgs.nixlore.dev>
References: <502643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502643/commits/de1843a28f73b99c65d95d51ec8a546e0526bc97
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package had MIT license since v1.4, and before that it was CC0 1.0 Universal, not sure where CDDL came from.
---
 pkgs/development/python-modules/tzlocal/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tzlocal/default.nix b/pkgs/development/python-modules/tzlocal/default.nix
index 146167d3bf83..c02cf030eccf 100644
--- a/pkgs/development/python-modules/tzlocal/default.nix
+++ b/pkgs/development/python-modules/tzlocal/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage rec {
     description = "Tzinfo object for the local timezone";
     homepage = "https://github.com/regebro/tzlocal";
     changelog = "https://github.com/regebro/tzlocal/blob/${version}/CHANGES.txt";
-    license = lib.licenses.cddl;
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
 }
